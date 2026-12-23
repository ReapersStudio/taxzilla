import { forwardRef, HttpException, HttpStatus, Inject, Injectable, Logger, NotFoundException } from '@nestjs/common';
import { SignInDto } from '../dto/signin.dto';
import { RegisterDto } from '../dto/register.dto';
import { ResolveUsernameDto } from '../dto/resolve-username.dto';
import { CreateUserDto } from 'src/users/dto/create-user.dto';
import { UserService } from 'src/users/service/user.service';
import { AdminCreateUserCommandOutput, SignUpCommandOutput } from '@aws-sdk/client-cognito-identity-provider';
import { CognitoService } from '@app/cognito';
import { PopulatedUser, User } from 'src/users/entities/user.schema';

@Injectable()
export class AuthService {

  constructor(
    @Inject(UserService) private readonly userService: UserService,
    @Inject(forwardRef(() => CognitoService)) private readonly cognitoService: CognitoService,
  ) { }

  async register(registerDto: RegisterDto) {
    return await this.userService.createUser(registerDto as unknown as CreateUserDto);
  }

  async resolveUsername(resolveUsernameDto: ResolveUsernameDto) {
    const user = await this.userService.findOneByLoginIdentifier(
      resolveUsernameDto.identifier,
    );

    if (!user?._id) {
      throw new NotFoundException('User not found. Please register first.');
    }

    return { username: user._id };
  }

  async signIn(signInDto: SignInDto) {
    try {
      return await this.cognitoService.adminInitiateAuth(signInDto.username, signInDto.password);
    } catch (error) {
      Logger.error('Error signing in:', error);
      throw error;
    }
  }

  async resendConfirmationCode(username: string) {
    try {
      return await this.cognitoService.resendConfirmationCode(username)
    } catch (error) {
      throw error;
    }
  }

}
