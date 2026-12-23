import { Controller, Get, Post, Body, Param, Delete, UseGuards, Req, HttpException, HttpStatus, Query, Put, Logger, Patch } from '@nestjs/common';
import { Types } from 'mongoose';
import { AuthzGuard, AuthnGuard, CustomRequest, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { CreatePasswordSiteDto } from '../dto/create-password-site.dto';
import { UpdatePasswordSiteDto } from '../dto/update-password-site.dto';
import { GetPasswordSitesDto } from '../dto/get-password-sites.dto';
import { PasswordSitesService } from '../service/password-sites.service';

@Controller(Routes.passwordSites)
@UseGuards(AuthnGuard)
export class PasswordSitesController {

  constructor(private readonly passwordSitesService: PasswordSitesService) { }


  @Post()
  @Policy(Policies.optionsPasswordSiteCreatePasswordSite)
  @UseGuards(AuthzGuard)
  async create(@Body() createPasswordSiteDto: CreatePasswordSiteDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }
      const createdPasswordSite = await this.passwordSitesService.create(createPasswordSiteDto, request.user.username);
      return {
        message: 'Password site created successfully.',
        data: createdPasswordSite
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(
        error.message ?? 'Error creating password site.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get()
  @Policy(Policies.optionsPasswordSiteViewPasswordSites)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getPasswordSitesDto: GetPasswordSitesDto) {
    try {
      const passwordSites = await this.passwordSitesService.findAll(getPasswordSitesDto);
      return {
        message: 'Password sites fetched successfully.',
        data: passwordSites
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching password sites.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.optionsPasswordSiteViewPasswordSites)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const passwordSite = await this.passwordSitesService.findOne(id);
      return {
        message: 'password site fetched successfully',
        data: passwordSite
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching password site.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Patch(':id')
  @Policy(Policies.optionsPasswordSiteEditPasswordSite)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updatePasswordSiteDto: UpdatePasswordSiteDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }
      const passwordSite = await this.passwordSitesService.update(id, updatePasswordSiteDto, request.user.username);
      return {
        message: 'Password site updated successfully.',
        data: passwordSite
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating Password site.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Patch(':id/activate')
  @Policy(Policies.optionsPasswordSiteActivatePasswordSite)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }
      const activatedPasswordSite = await this.passwordSitesService.updateActivate(id, true, request.user.username);

      return {
        message: 'Password site activated successfully.',
        data: activatedPasswordSite
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activate password site.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.optionsPasswordSiteDeactivatePasswordSite)
  @UseGuards(AuthzGuard)
  async deactivate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }
      const deactivatedPasswordSite = await this.passwordSitesService.updateActivate(id, false, request.user.username);

      return {
        message: 'Password site deactivated successfully',
        data: deactivatedPasswordSite
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating password site.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
