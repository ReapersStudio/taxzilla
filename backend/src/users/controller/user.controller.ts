import { Controller, Get, Body, Param, Query, HttpException, HttpStatus, UseGuards, Put, UseInterceptors, UploadedFile, ParseFilePipe, MaxFileSizeValidator, FileTypeValidator, Req, Post, Delete, Logger, ParseUUIDPipe, UnauthorizedException, InternalServerErrorException } from '@nestjs/common';
import { UserService } from '../service/user.service';
import { AuthnGuard, CustomRequest, Routes } from '@app/shared';
import { UpdateUserDto } from '../dto/update-user.dto';
import { UpdateContactDto } from '../dto/update-contact-info.dto';
import { FileInterceptor } from '@nestjs/platform-express';
import { AddFcmTokenDto } from '../dto/add-fcm-token.dto';
import { RemoveFcmTokenDto } from '../dto/remove-fcm-token.dto';
import { UserAppInstanceService } from '../service/user-app-instance.service';
import { GetUsersDto } from '../dto/get-users.dto';
import { ResetPasswordDto } from '../dto/reset-password.dto';
import { CreateUserDto } from '../dto/create-user.dto';


@Controller(Routes.users)
@UseGuards(AuthnGuard)
export class UserController {

  constructor(
    private readonly userService: UserService,
    private readonly userAppInstanceService: UserAppInstanceService
  ) { }

  @Post()
  async createUser(@Body() createUserDto: CreateUserDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new UnauthorizedException('Unauthorized');
      }
      const user = await this.userService.createUser(createUserDto, request.user.username);
      return {
        message: 'user created successfully',
        data: user
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating user',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get()
  async getUsers(@Query() getUsersDto: GetUsersDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED);
      }
      const users = await this.userService.findAll(getUsersDto, request.user.username);
      return {
        message: 'users fetched successfully.',
        data: users
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error getting users',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Get(':id')
  async findOne(@Param('id', ParseUUIDPipe) id: string, @Query('isActive') isActive: boolean) {
    try {
      const user = await this.userService.findOne(id, isActive);
      return {
        message: 'user fetched successfully',
        data: user
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(
        error.message ?? 'Error getting user',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Post(':id/fcmTokens')
  async addFcmToken(@Param('id', ParseUUIDPipe) id: string, @Body() addFcmTokenDto: AddFcmTokenDto, @Req() request: CustomRequest) {
    try {
      if (request.user == null || request.user.username != id.toString()) {
        throw new HttpException('Unauthorized to add token.', HttpStatus.UNAUTHORIZED)
      }

      const userAppInstance = await this.userAppInstanceService.addFcmToken(id, addFcmTokenDto);
      return {
        message: 'Fcm token added successfully.',
        data: userAppInstance
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(
        error.message ?? 'Error adding fcm token.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Delete(':id/fcmTokens')
  async removeFcmToken(@Param('id', ParseUUIDPipe) id: string, @Body() removeFcmTokenDto: RemoveFcmTokenDto, @Req() request: CustomRequest) {
    try {
      if (request.user == null || request.user.username != id.toString()) {
        throw new HttpException('Unauthorized to remove token.', HttpStatus.UNAUTHORIZED)
      }

      const userAppInstance = await this.userAppInstanceService.removeFcmToken(id, removeFcmTokenDto);
      return {
        message: 'Fcm token removed successfully.',
        data: userAppInstance
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(
        error.message ?? 'Error removing fcm token.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Put(':id')
  async updateBasicInfo(@Param('id', ParseUUIDPipe) id: string, @Body() updateUserDto: UpdateUserDto, @Req() request: CustomRequest) {
    if (!request.user) {
      throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    }
    try {
      const user = await this.userService.update(id, updateUserDto, request.user.username);
      return {
        message: 'user updated successfully',
        data: user
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(
        error.message ?? 'Error updating user',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Put(':id/verificationStatus')
  async updateVerificationStatus(@Param('id', ParseUUIDPipe) id: string, @Req() request: CustomRequest) {
    try {
      if (request.user == null || request.user.username != id) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }
      const user = await this.userService.checkAndUpdateVerificationStatus(id);
      return {
        message: 'user updated successfully.',
        data: user
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(
        error.message ?? 'Error updating user.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Put(':id/contact')
  async updateContactInfo(@Param('id', ParseUUIDPipe) id: string, @Body() updateContactDto: UpdateContactDto, @Req() request: CustomRequest) {
    if (!request.user) {
      throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    }
    try {
      const user = await this.userService.updateContactInfo(id, updateContactDto, request.user.username);
      return {
        message: 'user updated successfully',
        data: user
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new InternalServerErrorException(error.message ?? 'Error updating user')
    }
  }


  @Put(':id/profilePicture')
  @UseInterceptors(FileInterceptor('profilePicture'))
  async updateProfilePicture(
    @Param('id', ParseUUIDPipe) id: string,
    @UploadedFile(
      new ParseFilePipe({
        validators: [
          new MaxFileSizeValidator({ maxSize: 1000000 }),
          new FileTypeValidator({ fileType: 'image/*' }),
        ],
      }),
    )
    file: Express.Multer.File,
    @Req() request: CustomRequest
  ) {
    if (!request.user) {
      throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    }
    try {
      await this.userService.updateProfilePicture(id, file.originalname, file.buffer, request.user.username);
      return {
        message: 'Profile picture updated successfully'
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(error.message ?? 'Error updating user profile picture.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  @Post(':id/resetPassword')
  async resetPassword(@Param('id', ParseUUIDPipe) id: string, @Body() resetPasswordDto: ResetPasswordDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new UnauthorizedException();
      }

      const user = await this.userService.resetPassword(id, resetPasswordDto.password, request.user.username);
      return {
        message: 'Password reset successfully',
        data: user
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error resetting password',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
