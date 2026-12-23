import { Inject, Injectable, Logger } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import {
  AdminConfirmSignUpCommandInput,
  AdminCreateUserCommandInput,
  AdminCreateUserCommandOutput,
  AdminDisableUserCommandInput,
  AdminEnableUserCommandInput,
  AdminGetUserCommandInput,
  AdminGetUserCommandOutput,
  AdminInitiateAuthCommandInput,
  AdminSetUserPasswordCommandInput,
  AdminUpdateUserAttributesCommandInput,
  AttributeType,
  AuthFlowType,
  CognitoIdentityProvider,
  ConfirmSignUpCommand,
  MessageActionType,
  SignUpCommandInput,
  SignUpCommandOutput
} from "@aws-sdk/client-cognito-identity-provider";
import { UserType } from '@app/shared/model/enum/user-type.enum';

@Injectable()
export class CognitoService {
  private readonly clientId: string;
  private readonly userPoolId: string;

  constructor(
    @Inject("COGNITO_APP") private readonly cognitoIdentity: CognitoIdentityProvider,
    private readonly configService: ConfigService,
  ) {
    this.clientId = this.getRequiredConfig('AWS_APP_CLIENT_ID');
    this.userPoolId = this.getRequiredConfig('AWS_COGNITO_USER_POOL_ID');
  }

  private getRequiredConfig(key: string): string {
    const value = this.configService.get<string>(key)?.trim();

    if (!value) {
      throw new Error(`Missing required environment variable: ${key}`);
    }

    return value;
  }

  // TODO: use DTO for createUser.
  public async createUser(username: string, name: string, phoneNumber: string, email?: string, temporaryPassword?: string, messageAction?: MessageActionType, userType?: UserType): Promise<AdminCreateUserCommandOutput> {

    const randomNumber: number = Math.floor(Math.random() * (9998 - 1111 + 1)) + 1111;

    const preferredUsername = name.replaceAll(" ", "_") + "_" + randomNumber;

    let userAttributes: AttributeType[] = [
      {
        "Name": "name",
        "Value": name
      },
      {
        "Name": "preferred_username",
        "Value": preferredUsername
      },
      {
        "Name": "phone_number",
        "Value": phoneNumber
      },
      {
        "Name": "phone_number_verified",
        "Value": "True"
      },
      {
        "Name": "gender",
        "Value": "Unknown"
      },
      {
        "Name": "custom:is_approved",
        "Value": "True"
      },
    ];


    if (email != null) {
      userAttributes.push(
        {
          "Name": "email",
          "Value": email
        },
        {
          "Name": "email_verified",
          "Value": "True"
        }
      )
    }


    switch (userType) {
      case UserType.employee:
        userAttributes.push({
          "Name": "custom:is_employee",
          "Value": "True"
        });
        break;
      case UserType.client:
        userAttributes.push({
          "Name": "custom:is_client",
          "Value": "True"
        });
        break;
      case UserType.agent:
        userAttributes.push({
          "Name": "custom:is_agent",
          "Value": "True"
        });
        break;
      case UserType.vendor:
        userAttributes.push({
          "Name": "custom:is_vendor",
          "Value": "True"
        });
        break;
      case UserType.jobSeeker:
        userAttributes.push({
          "Name": "custom:is_job_seeker",
          "Value": "True"
        });
        break;
    }


    let params: AdminCreateUserCommandInput = {
      MessageAction: messageAction,
      TemporaryPassword: temporaryPassword,
      Username: username,
      UserPoolId: this.userPoolId,
      UserAttributes: userAttributes,
    }

    try {
      const createUserResult: AdminCreateUserCommandOutput = await this.cognitoIdentity.adminCreateUser(params)
      return createUserResult;
    } catch (error) {
      Logger.error(error)
      throw error
    }
  }


  public async signUp(username: string, name: string, phoneNumber: string, email: string, password?: string): Promise<SignUpCommandOutput> {

    let params: SignUpCommandInput = {
      ClientId: this.clientId,
      Username: username,
      Password: password,
      UserAttributes: [
        {
          "Name": "name",
          "Value": name
        },
        {
          "Name": "phone_number",
          "Value": phoneNumber
        },
        {
          "Name": "email",
          "Value": email
        },
        {
          "Name": "gender",
          "Value": "Unknown"
        },
      ],
    }

    try {
      const signUpResult: SignUpCommandOutput = await this.cognitoIdentity.signUp(params)
      return signUpResult;
    } catch (error) {
      Logger.error(error)
      throw error
    }

  }


  public async getUser(username: string): Promise<AdminGetUserCommandOutput> {

    let params: AdminGetUserCommandInput = {
      Username: username,
      UserPoolId: this.userPoolId,
    };

    try {
      return await this.cognitoIdentity.adminGetUser(params)
    } catch (error) {
      Logger.error(error)
      throw error
    }

  }


  /** 
   * 
   * ref: https://openid.net/specs/openid-connect-core-1_0.html#StandardClaims
   * 
   * @param username 
   * @param name 
   * @param phoneNumber 
   * @param email 
   * @param gender 
   * @param picture 
   * @returns 
   */
  public async updateUser(username: string, attributes: {
    name?: string,
    phoneNumber?: string,
    email?: string,
    gender?: string,
    picture?: string,
    birthdate?: Date,
  } = {}) {

    let userAttributes: AttributeType[] = [];
    if (attributes.name) userAttributes.push({ "Name": "name", "Value": attributes.name })
    if (attributes.email) userAttributes.push({ "Name": "email", "Value": attributes.email })
    if (attributes.email) userAttributes.push({ "Name": "email_verified", "Value": "True" })
    if (attributes.gender) userAttributes.push({ "Name": "gender", "Value": attributes.gender })
    if (attributes.picture) userAttributes.push({ "Name": "picture", "Value": attributes.picture })
    if (attributes.phoneNumber) userAttributes.push({ "Name": "phone_number", "Value": attributes.phoneNumber })
    if (attributes.phoneNumber) userAttributes.push({ "Name": "phone_number_verified", "Value": "True" })
    if (attributes.birthdate) userAttributes.push({ "Name": "birthdate", "Value": attributes.birthdate.toISOString().split('T')[0] });


    let params: AdminUpdateUserAttributesCommandInput = {
      Username: username,
      UserPoolId: this.userPoolId,
      UserAttributes: userAttributes,
    }

    try {
      const data = await this.cognitoIdentity.adminUpdateUserAttributes(params)
      console.log(data)
      return true
    } catch (error) {
      Logger.error(error)
      throw error
    }

  }


  /** 
 * 
 * ref: https://openid.net/specs/openid-connect-core-1_0.html#StandardClaims
 * 
 * @param username 
 * @param isAgent
 * @param isApproved 
 * @param isClient 
 * @param isEmployee 
 * @returns 
 */
  public async updateUserCustomAttributes(username: string, attributes: {
    isAgent?: boolean,
    isApproved?: boolean,
    isClient?: boolean,
    isEmployee?: boolean,
    isVendor?: boolean,
    isJobSeeker?: boolean,
  } = {}) {

    let userAttributes: AttributeType[] = [];
    if (attributes.isAgent != undefined || attributes.isAgent != null) userAttributes.push({ "Name": "custom:is_agent", "Value": attributes.isAgent ? "True" : "False" })
    if (attributes.isApproved != undefined || attributes.isApproved != null) userAttributes.push({ "Name": "custom:is_approved", "Value": attributes.isApproved ? "True" : "False" })
    if (attributes.isClient != undefined || attributes.isClient != null) userAttributes.push({ "Name": "custom:is_client", "Value": attributes.isClient ? "True" : "False" })
    if (attributes.isEmployee != undefined || attributes.isEmployee != null) userAttributes.push({ "Name": "custom:is_employee", "Value": attributes.isEmployee ? "True" : "False" })
    if (attributes.isVendor != undefined || attributes.isVendor != null) userAttributes.push({ "Name": "custom:is_vendor", "Value": attributes.isVendor ? "True" : "False" })
    if (attributes.isJobSeeker != undefined || attributes.isJobSeeker != null) userAttributes.push({ "Name": "custom:is_job_seeker", "Value": attributes.isJobSeeker ? "True" : "False" })

    let params: AdminUpdateUserAttributesCommandInput = {
      Username: username,
      UserPoolId: this.userPoolId,
      UserAttributes: userAttributes,
    }

    try {
      const data = await this.cognitoIdentity.adminUpdateUserAttributes(params)
      console.log(data)
      return true
    } catch (error) {
      Logger.error(error)
      throw error
    }

  }


  public async disableUser(username: string): Promise<boolean> {

    let params: AdminDisableUserCommandInput = {
      UserPoolId: this.userPoolId,
      Username: username,
    }

    try {
      const data = await this.cognitoIdentity.adminDisableUser(params)
      console.log(data)
      return true
    } catch (error) {
      Logger.error(error)
      throw error
    }

  }


  public async enableUser(username: string): Promise<boolean> {

    let params: AdminEnableUserCommandInput = {
      UserPoolId: this.userPoolId,
      Username: username,
    }

    try {
      const data = await this.cognitoIdentity.adminEnableUser(params)
      console.log(data)
      return true
    } catch (error) {
      Logger.error(error)
      throw error
    }

  }


  public async adminInitiateAuth(username: string, password: string) {

    let params: AdminInitiateAuthCommandInput = {
      AuthFlow: AuthFlowType.ADMIN_USER_PASSWORD_AUTH,
      AuthParameters: {
        "USERNAME": username,
        "PASSWORD": password
      },
      ClientId: this.clientId,
      UserPoolId: this.userPoolId,
    }

    try {
      return await this.cognitoIdentity.adminInitiateAuth(params);
    } catch (error) {
      Logger.error(error)
      throw error
    }

  }

  public async confirmSignUp(username: string, confirmationCode: string) {

    const param = {
      ClientId: this.clientId,
      ConfirmationCode: confirmationCode,
      Username: username
    }
    const common = new ConfirmSignUpCommand(param);

    try {
      const confirm = await this.cognitoIdentity.send(common);
      return confirm;
    }
    catch (error) {
      if (error.name === 'CodeMismatchException') {
        console.error("Code Mismatch Details:", error);
        
        throw new Error("Invalid verification code. Please try again.");
       } else {
        throw error;
       }
    }
  }

  public async resendConfirmationCode(username: string) {
    const param = {
      ClientId: this.clientId,
      Username: username
    }
    try {
      const resendCode = await this.cognitoIdentity.resendConfirmationCode(param);
      console.log(resendCode);
      return resendCode;
    } catch (error) {
      throw error;
    }
  }
  
  public async adminSetUserPassword(username: string, password: string, forceChangePassword?: boolean) {
    let params: AdminSetUserPasswordCommandInput = {
      UserPoolId: this.userPoolId,
      Username: username,
      Permanent: !forceChangePassword,
      Password: password
    }

    try {
      const data = await this.cognitoIdentity.adminSetUserPassword(params)
      console.log(data)
      return true
    } catch (error) {
      Logger.error(error)
      throw error
    }
  }

  public async adminConfirmSignUp(username: string) {
    const params: AdminConfirmSignUpCommandInput = {
      UserPoolId: this.userPoolId,
      Username: username,
    };

    try {
      await this.cognitoIdentity.adminConfirmSignUp(params);
      return true;
    } catch (error) {
      Logger.error(error);
      throw error;
    }
  }
}
