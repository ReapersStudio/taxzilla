import * as fs from 'fs';
import * as path from 'path';
import { randomBytes, randomUUID } from 'crypto';
import mongoose from 'mongoose';
import {
  AdminConfirmSignUpCommand,
  AdminCreateUserCommand,
  AdminEnableUserCommand,
  AdminGetUserCommand,
  AdminSetUserPasswordCommand,
  AdminUpdateUserAttributesCommand,
  CognitoIdentityProvider,
  ListUsersCommand,
} from '@aws-sdk/client-cognito-identity-provider';
import { EmployeeUserPermissionSchema } from '../src/employees/entities/employee-user-permission.schema';
import { EmployeeSchema } from '../src/employees/entities/employee.schema';
import { defaultUserPermissions } from '../src/employees/service/employee-permission.service';
import { UserSchema } from '../src/users/entities/user.schema';

type EnvMap = Record<string, string>;

function loadEnvFile(): EnvMap {
  const envPath = path.resolve(__dirname, '..', '.env');
  const content = fs.readFileSync(envPath, 'utf8');
  const env: EnvMap = {};

  for (const rawLine of content.split(/\r?\n/)) {
    const line = rawLine.trim();
    if (!line || line.startsWith('#')) continue;

    const separatorIndex = line.indexOf('=');
    if (separatorIndex === -1) continue;

    const key = line.slice(0, separatorIndex).trim();
    const value = line.slice(separatorIndex + 1).trim();
    env[key] = value;
    process.env[key] ??= value;
  }

  return env;
}

function getArg(name: string): string | undefined {
  const prefix = `--${name}=`;
  const arg = process.argv.find((value) => value.startsWith(prefix));
  return arg?.slice(prefix.length)?.trim();
}

function hasFlag(name: string): boolean {
  return process.argv.includes(`--${name}`);
}

function buildPhoneQueries(identifier: string): Array<Record<string, unknown>> {
  const digits = identifier.replace(/\D/g, '');
  if (!digits) {
    return [];
  }

  const queries: Array<Record<string, unknown>> = [];

  if (digits.length >= 4) {
    queries.push({
      'contactNumber.number': BigInt(digits),
    });
  }

  const maxCountryCodeLength = Math.min(4, digits.length - 4);
  for (let countryCodeLength = 1; countryCodeLength <= maxCountryCodeLength; countryCodeLength++) {
    const countryCode = digits.slice(0, countryCodeLength);
    const number = digits.slice(countryCodeLength);

    if (!number) continue;

    queries.push({
      'contactNumber.countryCode': Number(countryCode),
      'contactNumber.number': BigInt(number),
    });
  }

  return queries;
}

function escapeRegex(value: string): string {
  return value.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
}

function inferFirstName(email?: string): string {
  const localPart = email?.split('@')[0]?.trim();
  const seed = localPart || 'User';
  const normalized = seed
    .replace(/[^a-zA-Z0-9]+/g, ' ')
    .trim()
    .split(/\s+/)
    .filter(Boolean)[0] || 'User';

  return normalized.charAt(0).toUpperCase() + normalized.slice(1);
}

function generatePassword(): string {
  return `Txz!${randomBytes(6).toString('base64url')}9aA`;
}

function buildUserLookupQuery(identifier: string): Record<string, unknown> {
  const trimmed = identifier.trim();
  const queries: Array<Record<string, unknown>> = [];

  if (/^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i.test(trimmed)) {
    queries.push({ _id: trimmed });
  }

  if (trimmed.includes('@')) {
    queries.push({
      email: new RegExp(`^${escapeRegex(trimmed)}$`, 'i'),
    });
  }

  queries.push(...buildPhoneQueries(trimmed));

  if (queries.length === 0) {
    throw new Error('Identifier must be a UUID, email, or phone number.');
  }

  return { $or: queries };
}

function setAllBooleansTrue(value: unknown): unknown {
  if (Array.isArray(value)) {
    return value.map(setAllBooleansTrue);
  }

  if (value && typeof value === 'object') {
    const output: Record<string, unknown> = {};
    for (const [key, child] of Object.entries(value as Record<string, unknown>)) {
      output[key] = setAllBooleansTrue(child);
    }
    return output;
  }

  if (typeof value === 'boolean') {
    return true;
  }

  return value;
}

async function main() {
  loadEnvFile();

  const identifier =
    getArg('identifier') ||
    process.env.PROMOTE_ADMIN_IDENTIFIER ||
    getArg('email') ||
    getArg('phone');
  if (!identifier) {
    throw new Error('Usage: npm run promote-admin -- --identifier=<email|phone|uuid>');
  }

  const createIfMissing =
    hasFlag('create-if-missing') ||
    process.env.PROMOTE_ADMIN_CREATE_IF_MISSING?.toLowerCase() === 'true';

  const mongoUri = process.env.MONGODB_CONNECTION_URI;
  if (!mongoUri) {
    throw new Error('Missing MONGODB_CONNECTION_URI');
  }

  const awsRegion = process.env.AWS_REGION?.trim();
  const userPoolId = process.env.AWS_COGNITO_USER_POOL_ID?.trim();
  const accessKeyId = process.env.AWS_ACCESS_KEY_ID?.trim();
  const secretAccessKey = process.env.AWS_SECRET_ACCESS_KEY?.trim();

  if (!awsRegion || !userPoolId || !accessKeyId || !secretAccessKey) {
    throw new Error('Missing AWS Cognito environment variables.');
  }

  await mongoose.connect(mongoUri);

  const db = mongoose.connection.db!;
  const users = db.collection<any>('users');
  const employees = db.collection<any>('employees');
  const employeePermissions = db.collection<any>('employees.permission');
  const cognito = new CognitoIdentityProvider({
    region: awsRegion,
    credentials: {
      accessKeyId,
      secretAccessKey,
    },
  });

  let user = await users.findOne(buildUserLookupQuery(identifier));

  let createdPassword: string | undefined;
  if (!user?._id && createIfMissing) {
    const email = (getArg('email') || (identifier.includes('@') ? identifier : '')).trim();
    const phoneDigits = (getArg('phone') || (!identifier.includes('@') ? identifier : '')).replace(/\D/g, '');
    const countryCode = Number(getArg('countryCode') || process.env.PROMOTE_ADMIN_COUNTRY_CODE || '91');
    const firstName = (getArg('firstName') || inferFirstName(email)).trim();
    const middleName = (getArg('middleName') || '').trim();
    const lastName = (getArg('lastName') || '').trim();
    const gender = (getArg('gender') || 'Unknown').trim();
    const createdBy = (getArg('createdBy') || process.env.PROMOTE_ADMIN_CREATED_BY || '').trim();
    const password = (getArg('password') || process.env.PROMOTE_ADMIN_PASSWORD || generatePassword()).trim();

    if (!email) {
      throw new Error('Email is required to create a missing user.');
    }

    if (!phoneDigits) {
      throw new Error('Phone number is required to create a missing user.');
    }

    const conflictQueries: Record<string, unknown>[] = [
      { email: new RegExp(`^${escapeRegex(email)}$`, 'i') },
      ...buildPhoneQueries(`${countryCode}${phoneDigits}`),
      ...buildPhoneQueries(phoneDigits),
    ];

    const conflictingUser = await users.findOne({ $or: conflictQueries });
    if (conflictingUser?._id) {
      throw new Error(`A user already exists for the provided email or phone: ${conflictingUser._id}`);
    }

    const phoneNumber = `+${countryCode}${phoneDigits}`;
    const existingByEmail = await cognito.send(
      new ListUsersCommand({
        UserPoolId: userPoolId,
        Filter: `email = "${email}"`,
        Limit: 1,
      }),
    );
    const existingByPhone =
      existingByEmail.Users?.[0] ||
      (await cognito.send(
        new ListUsersCommand({
          UserPoolId: userPoolId,
          Filter: `phone_number = "${phoneNumber}"`,
          Limit: 1,
        }),
      )).Users?.[0];

    const userId = existingByPhone?.Username || randomUUID();
    const fullName = [firstName, middleName, lastName].filter(Boolean).join(' ');

    if (!existingByPhone?.Username) {
      const temporaryPassword = generatePassword();
      await cognito.send(
        new AdminCreateUserCommand({
          UserPoolId: userPoolId,
          Username: userId,
          TemporaryPassword: temporaryPassword,
          MessageAction: 'SUPPRESS',
          UserAttributes: [
            { Name: 'name', Value: fullName },
            { Name: 'preferred_username', Value: `${firstName.toLowerCase()}_${phoneDigits.slice(-4)}` },
            { Name: 'email', Value: email },
            { Name: 'email_verified', Value: 'true' },
            { Name: 'phone_number', Value: phoneNumber },
            { Name: 'phone_number_verified', Value: 'true' },
            { Name: 'gender', Value: gender || 'Unknown' },
            { Name: 'custom:is_approved', Value: 'true' },
            { Name: 'custom:is_employee', Value: 'true' },
          ],
        }),
      );
    }

    await cognito.send(
      new AdminSetUserPasswordCommand({
        UserPoolId: userPoolId,
        Username: userId,
        Password: password,
        Permanent: true,
      }),
    );

    const userModel =
      mongoose.models.PromoteAdminUser ||
      mongoose.model('PromoteAdminUser', UserSchema);

    const userTemplate = new userModel({
      _id: userId,
      createdBy: createdBy || userId,
      email,
      contactNumber: {
        countryCode,
        number: BigInt(phoneDigits),
        isPrimary: true,
        isWhatsApp: false,
      },
      gender,
      isActive: true,
      isEmployee: true,
      isEmailVerified: true,
      isPhoneNumberVerified: true,
      name: {
        first: firstName,
        middle: middleName,
        last: lastName,
      },
      registrationStatus: 'approved',
    }).toObject({ depopulate: true });

    delete userTemplate._id;
    delete userTemplate.createdAt;
    delete userTemplate.updatedAt;

    const now = new Date();
    await users.updateOne(
      { _id: userId },
      {
        $set: {
          ...userTemplate,
          updatedAt: now,
        },
        $setOnInsert: {
          createdAt: now,
        },
      },
      { upsert: true },
    );

    user = await users.findOne({ _id: userId });
    createdPassword = password;
  }

  if (!user?._id) {
    throw new Error(`User not found for identifier: ${identifier}`);
  }

  const userId = String(user._id);
  const phoneNumber =
    user.contactNumber?.countryCode && user.contactNumber?.number
      ? `+${user.contactNumber.countryCode}${user.contactNumber.number}`
      : undefined;

  const cognitoUser = await cognito.send(
    new AdminGetUserCommand({
      UserPoolId: userPoolId,
      Username: userId,
    }),
  );

  if (cognitoUser.UserStatus !== 'CONFIRMED') {
    await cognito.send(
      new AdminConfirmSignUpCommand({
        UserPoolId: userPoolId,
        Username: userId,
      }),
    );
  }

  if (cognitoUser.Enabled === false) {
    await cognito.send(
      new AdminEnableUserCommand({
        UserPoolId: userPoolId,
        Username: userId,
      }),
    );
  }

  const cognitoAttributes = [
    { Name: 'custom:is_approved', Value: 'true' },
    { Name: 'custom:is_employee', Value: 'true' },
  ];

  if (user.email) {
    cognitoAttributes.push({ Name: 'email', Value: String(user.email) });
    cognitoAttributes.push({ Name: 'email_verified', Value: 'true' });
  }

  if (phoneNumber) {
    cognitoAttributes.push({ Name: 'phone_number', Value: phoneNumber });
    cognitoAttributes.push({ Name: 'phone_number_verified', Value: 'true' });
  }

  await cognito.send(
    new AdminUpdateUserAttributesCommand({
      UserPoolId: userPoolId,
      Username: userId,
      UserAttributes: cognitoAttributes,
    }),
  );

  const permissionModel =
    mongoose.models.PromoteAdminEmployeePermission ||
    mongoose.model('PromoteAdminEmployeePermission', EmployeeUserPermissionSchema);

  const { _id: _defaultPermissionId, ...defaultPermissions } = defaultUserPermissions();
  const permissionTemplate = new permissionModel({
    ...defaultPermissions,
    _id: userId,
  }).toObject({ depopulate: true });

  const allPermissions = setAllBooleansTrue(permissionTemplate) as Record<string, unknown>;
  delete allPermissions._id;
  delete allPermissions.createdAt;
  delete allPermissions.updatedAt;

  const now = new Date();

  await users.updateOne(
    { _id: userId },
    {
      $set: {
        isActive: true,
        isEmployee: true,
        isEmailVerified: Boolean(user.email),
        isPhoneNumberVerified: Boolean(phoneNumber),
        registrationStatus: 'approved',
        updatedAt: now,
      },
    },
  );

  const employeeModel =
    mongoose.models.PromoteAdminEmployee ||
    mongoose.model('PromoteAdminEmployee', EmployeeSchema);

  const employeeTemplate = new employeeModel({
    _id: userId,
    user: userId,
    isActive: true,
    joinedOn: now,
  }).toObject({ depopulate: true });

  delete employeeTemplate._id;
  delete employeeTemplate.createdAt;
  delete employeeTemplate.updatedAt;

  await employees.updateOne(
    { _id: userId },
    {
      $set: {
        ...employeeTemplate,
        user: userId,
        isActive: true,
        updatedAt: now,
      },
      $setOnInsert: {
        _id: userId,
        createdAt: now,
      },
    },
    { upsert: true },
  );

  await employeePermissions.updateOne(
    { _id: userId },
    {
      $set: {
        ...allPermissions,
        updatedAt: now,
      },
      $setOnInsert: {
        _id: userId,
        createdAt: now,
      },
    },
    { upsert: true },
  );

  const verifiedCognitoUser = await cognito.send(
    new AdminGetUserCommand({
      UserPoolId: userPoolId,
      Username: userId,
    }),
  );

  const mongoUser = await users.findOne(
    { _id: userId },
    {
      projection: {
        _id: 1,
        email: 1,
        isActive: 1,
        isEmployee: 1,
        isEmailVerified: 1,
        isPhoneNumberVerified: 1,
        registrationStatus: 1,
      },
    },
  );
  const mongoEmployee = await employees.findOne({ _id: userId }, { projection: { _id: 1, user: 1, isActive: 1 } });
  const mongoPermission = await employeePermissions.findOne(
    { _id: userId },
    { projection: { _id: 1, 'organization.employee.access': 1, 'services.service.approveService': 1, 'work.job.viewAllJobs': 1 } },
  );

  const attrs = Object.fromEntries((verifiedCognitoUser.UserAttributes || []).map((attribute) => [attribute.Name, attribute.Value]));

  console.log(
    JSON.stringify(
      {
        promotedUserId: userId,
        created: Boolean(createdPassword),
        loginPassword: createdPassword,
        mongoUser,
        mongoEmployee,
        mongoPermission,
        cognito: {
          status: verifiedCognitoUser.UserStatus,
          enabled: verifiedCognitoUser.Enabled,
          email_verified: attrs.email_verified,
          phone_number_verified: attrs.phone_number_verified,
          'custom:is_approved': attrs['custom:is_approved'],
          'custom:is_employee': attrs['custom:is_employee'],
        },
      },
      null,
      2,
    ),
  );
}

main()
  .catch(async (error) => {
    console.error(error instanceof Error ? error.message : error);
    process.exitCode = 1;
  })
  .finally(async () => {
    if (mongoose.connection.readyState !== 0) {
      await mongoose.disconnect();
    }
  });
