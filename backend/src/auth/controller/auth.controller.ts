import { BadRequestException, Body, Controller, HttpException, HttpStatus, Logger, Post } from '@nestjs/common';
import { AuthService } from '../service/auth.service';
import { Routes } from '@app/shared';
import { SignInDto } from '../dto/signin.dto';
import { RegisterDto } from '../dto/register.dto';
import { ResolveUsernameDto } from '../dto/resolve-username.dto';

@Controller(Routes.auth)
export class AuthController {

  constructor(
    private readonly authService: AuthService
  ) { }


  @Post('register')
  async register(@Body() registerDto: RegisterDto) {
    try {
      const result = await this.authService.register(registerDto);
      return { message: 'User registered', data: result.user };
    } catch (e) {
      if (e instanceof HttpException) throw e;
      throw new BadRequestException(e.message);
    }
  }

  @Post('resolve-username')
  async resolveUsername(@Body() resolveUsernameDto: ResolveUsernameDto) {
    try {
      const data = await this.authService.resolveUsername(resolveUsernameDto);
      return { message: 'Resolved username', data };
    } catch (e) {
      if (e instanceof HttpException) throw e;
      throw new BadRequestException(e.message);
    }
  }


  @Post('signin')
  async signIn(@Body() signInDto: SignInDto) {
    try {
      const data = await this.authService.signIn(signInDto);
      return { message: 'User Signed In', data: data };
    } catch (e) {
      throw new BadRequestException(e.message);
    }
  }

  @Post('resend-confirmation-code')
  async resendConfirmationCode(@Body() body: { username: string }) {
    const { username } = body;
    if (!username) {
      throw new BadRequestException('Username is required.');
    }
    try {
      return await this.authService.resendConfirmationCode(username);
    } catch (error) {
      throw new BadRequestException(error.message);
    }
  }
}
