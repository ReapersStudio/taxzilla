import { AdminCreateUserCommandOutput, PasswordHistoryPolicyViolationException, SignUpCommandOutput } from '@aws-sdk/client-cognito-identity-provider';
import { PutObjectCommandOutput } from '@aws-sdk/client-s3';
import { BadRequestException, ForbiddenException, forwardRef, HttpException, HttpStatus, Inject, Injectable, NotFoundException, UnauthorizedException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { Collections, Policies, RegistrationStatus, UserType, Events } from '@app/shared';
import { EmployeePermissionService } from 'src/employees/service/employee-permission.service';
import { CreateUserDto } from '../dto/create-user.dto';
import { GetUsersDto } from '../dto/get-users.dto';
import { UpdateContactDto } from '../dto/update-contact-info.dto';
import { UpdateUserDto } from '../dto/update-user.dto';
import { UserFilterOptions } from '../dto/user-filter-options';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import { CognitoService } from '@app/cognito';
import { S3Service } from '@app/s3'
import { PopulatedUser, User } from '../entities/user.schema';
import { ProfilePictureUpdatedEvent } from '../dto/profile-picture-updated.event';
import * as JSONBig from "json-bigint"

@Injectable()
export class UserService {

  private readonly populateQuery = [
    { path: 'createdBy', select: 'name profilePicture' },
    { path: 'referredBy', select: 'name profilePicture' }
  ];


  constructor(
    @InjectModel(Collections.users) private readonly userModel: Model<User>,
    @Inject(forwardRef(() => EmployeePermissionService)) private readonly employeePermissionService: EmployeePermissionService,
    @Inject(forwardRef(() => CognitoService)) private readonly cognitoService: CognitoService,
    private readonly eventEmitter: EventEmitter2,
    @Inject(forwardRef(() => S3Service)) private readonly s3Service: S3Service,
  ) { }

  async findOneByLoginIdentifier(identifier: string): Promise<User | null> {
    const trimmedIdentifier = identifier.trim();
    const queries: any[] = [];

    if (!trimmedIdentifier) {
      return null;
    }

    if (/^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i.test(trimmedIdentifier)) {
      queries.push({ _id: trimmedIdentifier });
    }

    if (trimmedIdentifier.includes('@')) {
      queries.push({
        email: new RegExp(`^${this.escapeRegex(trimmedIdentifier)}$`, 'i'),
      });
    }

    queries.push(...this.buildPhoneIdentifierQueries(trimmedIdentifier));

    if (queries.length === 0) {
      return null;
    }

    return this.userModel.findOne({ $or: queries }).exec();
  }

  private buildPhoneIdentifierQueries(identifier: string): any[] {
    const digits = identifier.replace(/\D/g, '');

    if (!digits) {
      return [];
    }

    const queries: any[] = [];

    if (digits.length >= 4) {
      queries.push({
        'contactNumber.number': BigInt(digits),
      });
    }

    const maxCountryCodeLength = Math.min(4, digits.length - 4);
    for (let countryCodeLength = 1; countryCodeLength <= maxCountryCodeLength; countryCodeLength++) {
      const countryCode = digits.slice(0, countryCodeLength);
      const number = digits.slice(countryCodeLength);

      if (!number) {
        continue;
      }

      queries.push({
        'contactNumber.countryCode': Number(countryCode),
        'contactNumber.number': BigInt(number),
      });
    }

    return queries;
  }

  private escapeRegex(value: string): string {
    return value.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
  }


  /** Create a user.
   * 
   * @param createUserDto 
   * @param createdBy 
   * @param referredBy 
   * @returns 
   */
  async createUser(createUserDto: CreateUserDto, createdBy?: string, referredBy?: string): Promise<{ user: PopulatedUser, createUserResult: AdminCreateUserCommandOutput | null, signUpResult: SignUpCommandOutput | null }> {

    let query: any = [
      {
        $and: [
          { 'contactNumber.number': createUserDto.contactNumber.number },
          { 'contactNumber.countryCode': createUserDto.contactNumber.countryCode }
        ]
      }
    ];

    if (createUserDto.email != null && createUserDto.email != undefined) {
      query.push({
        email: createUserDto.email
      });
    }


    let users = await this.userModel.find({
      $or: query
    }).populate<PopulatedUser>(this.populateQuery);

    if (users.length > 0) {
      throw new HttpException({
        message: 'User already exists for this email / phone number',
        data: JSONBig.parse(JSONBig.stringify(users))
      }, HttpStatus.CONFLICT);
    }


    let createdUser = new this.userModel(createUserDto);
    createdUser.registrationStatus = RegistrationStatus.pending;

    switch (createUserDto.userType) {
      case UserType.employee:
        createdUser.isEmployee = true;
        break;
      case UserType.client:
        createdUser.isClient = true;
        break;
      case UserType.agent:
        createdUser.isAgent = true;
        break;
      case UserType.vendor:
        createdUser.isVendor = true;
        break;
      case UserType.jobSeeker:
        createdUser.isJobSeeker = true;
        break;
    }

    if (createdBy) {
      let createdByUser = await this.userModel.findOne({ _id: createdBy });
      if (!createdByUser || !createdByUser.isEmployee || !createdByUser.isActive) {
        throw new ForbiddenException('You are not authorized to create a user.');
      }
      createdUser.createdBy = createdByUser._id;
      createdUser.registrationStatus = RegistrationStatus.adminCreated;
    } else {
      createdUser.createdBy = createdUser._id;
    }

    if (referredBy || createUserDto.referredBy) {
      let referredByUser = await this.userModel.findOne({ _id: referredBy || createUserDto.referredBy });
      if (referredByUser != null) {
        createdUser.referredBy = referredByUser._id;
      }
    }


    let signUpResult: SignUpCommandOutput | null = null;
    let createUserResult: AdminCreateUserCommandOutput | null = null;

    if (createUserDto.userType === UserType.employee) {
      let name = createdUser.name.first;
      if (createdUser.name.middle) name += " " + createdUser.name.middle;
      if (createdUser.name.last) name += " " + createdUser.name.last;
      const phoneNumber = "+" + createdUser.contactNumber.countryCode + createdUser.contactNumber.number;

      if (createdUser._id != createdUser.createdBy) {
        createdUser.registrationStatus = RegistrationStatus.approved;
        createdUser.isActive = true;
        createUserResult = await this.cognitoService.createUser(
          createdUser._id,
          name,
          phoneNumber,
          createdUser.email,
          createUserDto.password,
          undefined,
          createUserDto.userType
        );
      } else {
        signUpResult = await this.cognitoService.signUp(createdUser._id, name, phoneNumber, createdUser.email, createUserDto.password);
        await this.cognitoService.adminConfirmSignUp(createdUser._id);
      }

    }

    await createdUser.save();

    const user = await createdUser.populate<PopulatedUser>(this.populateQuery);

    return {
      user: JSONBig.parse(JSONBig.stringify(user)),
      createUserResult: createUserResult,
      signUpResult: signUpResult
    };
  }


  /** Find all users.
   * 
   * @param getUsersDto 
   * @returns 
   */
  async findAll(getUsersDto: GetUsersDto, by?: string): Promise<User[]> {

    if (by) {
      const currentUser = await this.userModel.findOne({ _id: by });
      if (!currentUser || !(currentUser.isEmployee && (currentUser.registrationStatus == RegistrationStatus.approved || currentUser.registrationStatus == RegistrationStatus.adminCreated))) throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED);
    }

    let query: UserFilterOptions = {};
    if (getUsersDto.country) query['address.country'] = getUsersDto.country;
    if (getUsersDto.createdBy) query.createdBy = getUsersDto.createdBy;
    if (getUsersDto.district) query['address.district'] = getUsersDto.district;
    if (getUsersDto.isActive != undefined) query.isActive = getUsersDto.isActive;
    if (getUsersDto.isAgent != undefined) query.isAgent = getUsersDto.isAgent;
    if (getUsersDto.isClient != undefined) query.isClient = getUsersDto.isClient;
    if (getUsersDto.isEmployee != undefined) query.isEmployee = getUsersDto.isEmployee;
    if (getUsersDto.isVendor != undefined) query.isVendor = getUsersDto.isVendor;
    if (getUsersDto.isJobSeeker != undefined) query.isJobSeeker = getUsersDto.isJobSeeker;
    if (getUsersDto.isEmailVerified != undefined) query.isEmailVerified = getUsersDto.isEmailVerified;
    if (getUsersDto.isPhoneNumberVerified != undefined) query.isPhoneNumberVerified = getUsersDto.isPhoneNumberVerified;
    if (getUsersDto.registrationStatus) query.registrationStatus = getUsersDto.registrationStatus;
    if (getUsersDto.referredBy) query.referredBy = getUsersDto.referredBy;
    if (getUsersDto.search) {
      const digitsRegex = /^\d*$/;
      if (digitsRegex.exec(getUsersDto.search)) {
        query['contactNumber.number'] = getUsersDto.search;
      } else {
        const regex = new RegExp(getUsersDto.search, 'i');
        query.$or = [
          { 'name.first': regex },
          { 'name.last': regex },
          { 'name.middle': regex },
          { 'email': regex },
        ];
      }
    }
    if (getUsersDto.state) query['address.state'] = getUsersDto.state;

    return await this.userModel.find(query).populate(this.populateQuery).exec();
  }


  /** Find single user by id.
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: string, isActive?: boolean): Promise<User | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== null && isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.userModel.findOne(query).populate(this.populateQuery).exec();
  }


  /** Update a user info.
   * 
   * @param id 
   * @param updateUserDto 
   * @param updatedBy 
   * @returns 
   */
  async update(id: string, updateUserDto: UpdateUserDto, updatedBy: string): Promise<User> {

    const user = await this.userModel.findOne({ _id: id }).exec();

    if (user == null) {
      throw new HttpException('User not found', HttpStatus.BAD_REQUEST);
    }

    if (id != updatedBy) {
      const havePermission = await this.canEditUser(user, updatedBy);
      if (!havePermission) {
        throw new HttpException('You are not authorized to update this user.', HttpStatus.UNAUTHORIZED);
      }
    }


    if (updateUserDto.name) user.name = updateUserDto.name;
    if (updateUserDto.address) user.address = updateUserDto.address;
    if (updateUserDto.gender) user.gender = updateUserDto.gender;
    if (updateUserDto.referredBy) user.referredBy = updateUserDto.referredBy;
    if (updateUserDto.dob) user.dob = updateUserDto.dob;

    // TODO: Handle admin created employee cognito update.
    if (user.registrationStatus != RegistrationStatus.adminCreated) {
      let name = user.name.first;
      if (user.name.middle) name += " " + user.name.middle;
      if (user.name.last) name += " " + user.name.last;
      await this.cognitoService.updateUser(
        user._id,
        {
          name: name,
          gender: user.gender,
          birthdate: user.dob,
        }
      );
    }


    await user.save();

    return user.populate(this.populateQuery);
  }


  /** Update user's type.
   * 
   * @param id 
   * @param userType 
   * @param updatedBy 
   * @returns 
   */
  async updateUserType(id: string, userType: UserType, updatedBy: string): Promise<User> {

    const user = await this.userModel.findOne({ _id: id }).exec();

    if (user == null) {
      throw new HttpException('User not found', HttpStatus.BAD_REQUEST);
    }

    if (id != updatedBy) {
      const havePermission = await this.canCreateUser(userType, updatedBy);
      if (!havePermission) {
        throw new HttpException('You are not authorized to update this user type.', HttpStatus.UNAUTHORIZED);
      }
    }


    let userAttributes;

    switch (userType) {
      case UserType.employee:
        user.isEmployee = true;
        userAttributes = {
          isEmployee: true
        };
        break;
      case UserType.client:
        user.isClient = true;
        userAttributes = {
          isClient: true
        };
        break;
      case UserType.agent:
        user.isAgent = true;
        userAttributes = {
          isAgent: true
        };
        break;
      case UserType.vendor:
        user.isVendor = true;
        userAttributes = {
          isVendor: true
        };
        break;
      case UserType.jobSeeker:
        user.isJobSeeker = true;
        userAttributes = {
          isJobSeeker: true
        };
        break;
    }

    if (user.registrationStatus != RegistrationStatus.adminCreated) {
      await this.cognitoService.updateUserCustomAttributes(user._id,
        userAttributes
      )
    }

    await user.save();

    return user.populate(this.populateQuery);
  }


  /** Update contact info of a user.
   * 
   * @param id 
   * @param updateContactDto 
   * @param updatedBy 
   * @returns 
   */
  async updateContactInfo(id: string, updateContactDto: UpdateContactDto, updatedBy: string): Promise<User> {

    const user = await this.userModel.findOne({ _id: id }).exec();

    if (user == null) {
      throw new NotFoundException('User not found');
    }

    if (id != updatedBy) {
      const havePermission = await this.canEditUser(user, updatedBy);
      if (!havePermission) {
        throw new UnauthorizedException('You are not authorized to change the contact info.');
      }
    }

    let query = [];

    if (updateContactDto.email) {
      query.push({ email: updateContactDto.email });
    }

    if (updateContactDto.contactNumber) {
      query.push({
        $and: [
          { 'contactNumber.number': updateContactDto.contactNumber.number },
          { 'contactNumber.countryCode': updateContactDto.contactNumber.countryCode }
        ]
      });
    }

    if (query.length == 0) {
      throw new BadRequestException('Invalid contact info.');
    }

    const users = await this.userModel.find({
      $or: query
    });

    if (users.length > 1 || (users.length == 1 && users[0].id != id)) {
      throw new BadRequestException('Contact Info already used by other user.');
    }

    if (updateContactDto.email) user.email = updateContactDto.email;
    if (updateContactDto.contactNumber) user.contactNumber = updateContactDto.contactNumber;

    if (user.registrationStatus != RegistrationStatus.adminCreated) {

      await this.cognitoService.updateUser(
        user._id,
        {
          email: user.email,
          phoneNumber: "+" + user.contactNumber.countryCode + user.contactNumber.number
        }
      );

    }

    await user.save();


    return user.populate(this.populateQuery);
  }


  /** Update profile picture of a user.
   * 
   * @param id 
   * @param fileName 
   * @param file 
   * @param updatedBy 
   * @returns 
   */
  async updateProfilePicture(id: string, fileName: string, file: Buffer, updatedBy: string): Promise<PutObjectCommandOutput | null> {
    const user = await this.userModel.findOne({ _id: id }).exec();

    if (!user) {
      throw new HttpException('User not found', HttpStatus.BAD_REQUEST);
    }

    if (id != updatedBy) {
      const havePermission = await this.canEditUser(user, updatedBy);
      if (!havePermission) {
        throw new HttpException('You are not authorized to change the profile picture.', HttpStatus.UNAUTHORIZED);
      }
    }

    const location: string = "users/" + user._id + "/profile-picture/" + fileName;
    const uploadResult: PutObjectCommandOutput = await this.s3Service.upload(location, file, true);
    const profilePictureUrl = `https://${process.env.AWS_BUCKET}.s3.${process.env.AWS_REGION}.amazonaws.com/${location}`;

    const existingProfilePicture = user.profilePicture
    user.profilePicture = profilePictureUrl;
    await user.save();

    // Emit event
    const profilePictureUpdatedEvent = new ProfilePictureUpdatedEvent()
    profilePictureUpdatedEvent.user = user;
    profilePictureUpdatedEvent.oldProfilePicture = existingProfilePicture;
    this.eventEmitter.emit(Events.profilePictureUpdated, profilePictureUpdatedEvent);

    return uploadResult;

  }


  async resetPassword(id: string, password: string, updatedBy: string): Promise<User> {
    const user = await this.userModel.findOne({ _id: id }).exec();

    if (!user) {
      throw new BadRequestException('User not found');
    }


    const canEdit = id == updatedBy || await this.canEditUser(user, updatedBy);

    if (!canEdit) {
      throw new UnauthorizedException('You are not authorized to reset the password.');
    }

    const cognitoUser = await this.cognitoService.getUser(user._id);

    if (!cognitoUser) {
      throw new BadRequestException('User login details not found');
    }

    try {
      const changedPassword = await this.cognitoService.adminSetUserPassword(
        user._id,
        password,
        true
      );

      if (!changedPassword) {
        throw new BadRequestException(`Failed: to change password`);
      }

      return user.populate(this.populateQuery);
    } catch (error) {

      if (error instanceof PasswordHistoryPolicyViolationException) {
        throw new BadRequestException(error.message);
      }

      throw new BadRequestException(`${error}`);
    }

  }


  async checkAndUpdateVerificationStatus(id: string) {
    const user = await this.userModel.findOne({ _id: id }).exec();

    if (user == null) {
      throw new HttpException('User not found.', HttpStatus.BAD_REQUEST);
    }

    let isAlreadyVerified: boolean = (user.isPhoneNumberVerified ?? false) && (user.isEmailVerified ?? false);

    const cognitoUser = await this.cognitoService.getUser(user._id);

    user.isEmailVerified = cognitoUser.UserAttributes?.find(attr => attr.Name == 'email_verified')?.Value?.toLowerCase() == 'true';
    user.isPhoneNumberVerified = cognitoUser.UserAttributes?.find(attr => attr.Name == 'phone_number_verified')?.Value?.toLowerCase() == 'true';

    if (!isAlreadyVerified && (user.isPhoneNumberVerified ?? false) && (user.isEmailVerified ?? false)) {
      this.eventEmitter.emit(Events.userVerified, user);
    }

    await user.save();
  }


  /** Activate or deactivate a user.
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async updateActivate(id: string, isActive: boolean) {

    const user = await this.userModel.findOne({ _id: id }).exec();

    if (!user) {
      throw new HttpException('User not found', HttpStatus.BAD_REQUEST);
    }

    user.isActive = isActive;
    if (user.registrationStatus != RegistrationStatus.adminCreated) {

      if (isActive) {
        await this.cognitoService.enableUser(user._id);
      } else {
        await this.cognitoService.disableUser(user._id);
      }
    }

    return await user.save();
  }


  async canEditUser(user: User, updatedBy: string): Promise<boolean> {
    let havePermission = false;
    if (user.isEmployee) {
      const employeeEditPermission = await this.employeePermissionService.getPermission(updatedBy, Policies.organizationEmployeeEditEmployee)
      if (employeeEditPermission) {
        havePermission = true;
      }
    }
    if (user.isClient) {
      const clientEditPermission = await this.employeePermissionService.getPermission(updatedBy, Policies.clientsClientEditClient)
      if (clientEditPermission) {
        havePermission = true;
      }
    }
    if (user.isAgent) {
      const agentEditPermission = await this.employeePermissionService.getPermission(updatedBy, Policies.externalAgentEditAgent)
      if (agentEditPermission) {
        havePermission = true;
      }
    }
    if (user.isVendor) {
      const vendorEditPermission = await this.employeePermissionService.getPermission(updatedBy, Policies.externalVendorEditVendor)
      if (vendorEditPermission) {
        havePermission = true;
      }
    }
    if (user.isJobSeeker) {
      // TODO: Implement job seeker edit policy.
      // 
      // const jobSeekerEditPermission = await this.employeePermissionService.getPermission(updatedBy, Policies.externalJobSeekerEditJobSeeker)
      // if (jobSeekerEditPermission) {
      //   havePermission = true;
      // }
    }
    return havePermission;
  }


  async canCreateUser(userType: UserType, updatedBy: string): Promise<boolean> {
    let havePermission = false;
    if (userType == UserType.agent) {
      const createAgentPermission = await this.employeePermissionService.getPermission(updatedBy, Policies.externalAgentCreateAgent)
      if (createAgentPermission) {
        havePermission = true;
      }
    } else if (userType == UserType.client) {
      const createClientPermission = await this.employeePermissionService.getPermission(updatedBy, Policies.clientsClientCreateClient)
      if (createClientPermission) {
        havePermission = true;
      }
    } else if (userType == UserType.employee) {
      const createEmployeePermission = await this.employeePermissionService.getPermission(updatedBy, Policies.organizationEmployeeCreateEmployee)
      if (createEmployeePermission) {
        havePermission = true;
      }
    } else if (userType == UserType.vendor) {
      const createVendorPermission = await this.employeePermissionService.getPermission(updatedBy, Policies.externalVendorCreateVendor)
      if (createVendorPermission) {
        havePermission = true;
      }
    } else if (userType == UserType.jobSeeker) {
      // TODO: Replace permission with correct one.
      const createJobSeekerPermission = await this.employeePermissionService.getPermission(updatedBy, Policies.organizationEmployeeCreateEmployee)
      if (createJobSeekerPermission) {
        havePermission = true;
      }
    }
    return havePermission;
  }

  // Update profilepicture in cognito
  @OnEvent(Events.profilePictureUpdated)
  async onUserProfilePictureUpdated(event: ProfilePictureUpdatedEvent) {

    if (event.user.registrationStatus != RegistrationStatus.adminCreated) {
      await this.cognitoService.updateUser(
        event.user._id,
        {
          picture: event.user.profilePicture
        }
      );
    }
  }


  @OnEvent(Events.profilePictureUpdated)
  async deleteOldProfilePicture(event: ProfilePictureUpdatedEvent) {

    if (event.oldProfilePicture) {
      const s3keyDeletePicture = event.oldProfilePicture.split(`https://${process.env.AWS_BUCKET}.s3.${process.env.AWS_REGION}.amazonaws.com/`)[1];
      await this.s3Service.delete(s3keyDeletePicture);
    }

  }

}
