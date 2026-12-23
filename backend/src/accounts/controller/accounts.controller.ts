import { BadRequestException, Body, Controller, Delete, FileTypeValidator, Get, HttpException, InternalServerErrorException, Logger, MaxFileSizeValidator, Param, ParseFilePipe, Post, Put, Query, Req, UploadedFile, UseGuards, UseInterceptors } from '@nestjs/common';
import { AccountsService } from '../service/accounts.service';
import { CreateAccountDto } from '../dto/create-account.dto';
import { AuthnGuard, CustomRequest, ParseObjectIdPipe, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { UpdateAccountDto } from '../dto/update-account.dto';
import { GetAccountsDto } from '../dto/get-accounts.dto';
import { FileInterceptor } from '@nestjs/platform-express';


@Controller(Routes.accounts)
@UseGuards(AuthnGuard)
export class AccountsController {
    constructor(private readonly accountsService: AccountsService) { }

    @Post()
    async create(@Body() createAccountDto: CreateAccountDto, @Req() request: CustomRequest) {
        try {
            createAccountDto.createdBy = request.user?.username;
            const createdAccount = await this.accountsService.create(createAccountDto);
            return {
                message: 'account created successfully',
                data: createdAccount
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new InternalServerErrorException(error.message ?? 'Error creating accounts');
        }
    }


    @Get()
    async findAll(@Query() getAccountsDto: GetAccountsDto) {
        try {
            const Account = await this.accountsService.findAll(getAccountsDto);
            return {
                message: 'Account fetched successfully',
                data: Account
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new InternalServerErrorException(error.message ?? 'Error get accounts');
        }
    }


    @Get(':id')
    async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
        try {
            const account = await this.accountsService.findOne(id, isActive);
            return {
                message: 'account fetched successfully',
                data: account
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new InternalServerErrorException(error.message ?? 'Error fetching accounts')
        }
    }


    @Put(':id')
    async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateAccountDto: UpdateAccountDto) {
        try {
            const Account = await this.accountsService.update(id, updateAccountDto);
            return {
                message: 'Account updated successfully',
                data: Account
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new InternalServerErrorException(error.message ?? 'Error updating account');
        }
    }


    /** Update the picture of an account.
     * 
     * @param id Account ID
     * @param file Picture
     * @returns
     */
    @Put(':id/picture')
    @UseInterceptors(FileInterceptor('picture'))
    async updateProfilePicture(
        @Param('id', ParseObjectIdPipe) id: Types.ObjectId,
        @UploadedFile(
            new ParseFilePipe({
                validators: [
                    new MaxFileSizeValidator({ maxSize: 1000000 }),
                    new FileTypeValidator({ fileType: 'image/*' }),
                ],
            }),
        )
        file: Express.Multer.File,
    ) {

        try {
            const updateResult = await this.accountsService.updateProfilePicture(id, file.originalname, file.buffer);
            return {
                message: 'Profile picture updated successfully',
                data: updateResult
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new InternalServerErrorException(error.message ?? 'Error updating account profile picture.');
        }

    }


    @Put(':id/activate')
    async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
        try {
            const activatedAccount = await this.accountsService.updateActivate(id, true);

            if (activatedAccount == null) {
                throw new BadRequestException('Can\'t find Account or already activated.');
            }

            return {
                message: 'Account activated successfully',
                data: activatedAccount
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new InternalServerErrorException(
                error.message ?? 'Error activating account'
            )
        }
    }



    @Delete(':id/deactivate')
    async remove(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
        try {
            const deletedAccount = await this.accountsService.updateActivate(id, false);

            if (deletedAccount == null) {
                throw new BadRequestException('Can\'t find Account or already deactivated.');
            }
            return {
                message: 'Account deactivated successfully',
                data: deletedAccount
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new InternalServerErrorException(error.message ?? 'Error deactivating account')
        }
    }
}

