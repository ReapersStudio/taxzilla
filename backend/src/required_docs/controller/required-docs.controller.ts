import { Controller, Get, Body, Patch, Param, UseGuards, HttpException, HttpStatus, Logger, Post, Delete, Req } from '@nestjs/common';
import { RequiredDocsService } from '../service/required-docs.service';
import { AuthnGuard, AuthzGuard, CustomRequest, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { AddRequiredDocDto } from '../dto/add-required-doc.dto';
import { UpdateRequiredDocDto } from '../dto/update-required-doc.dto';
import { RemoveRequiredDocDto } from '../dto/remove-required-doc.dto';

@Controller(Routes.requiredDocs)
@UseGuards(AuthnGuard)
export class RequiredDocsController {

  constructor(private readonly requiredDocsService: RequiredDocsService) { }


  @Get(':id')
  @Policy(Policies.servicesServiceViewServices)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const requiredDocs = await this.requiredDocsService.findOne(id);
      return {
        message: 'Required docs fetched successfully.',
        data: requiredDocs
      }
    } catch (error) {
      Logger.error(error);

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error getting required docs.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Post(':id')
  @Policy(Policies.servicesServiceEditService)
  @UseGuards(AuthzGuard)
  async add(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() addReqDocsDto: AddRequiredDocDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) throw new HttpException('Unauthorized.', HttpStatus.UNAUTHORIZED);

      const updatedReqDoc = await this.requiredDocsService.add(id, addReqDocsDto, request.user.username);
      return {
        message: 'Required docs updated successfully.',
        data: updatedReqDoc
      }
    } catch (error) {
      Logger.error(error);

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating required docs.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Patch(':id')
  @Policy(Policies.servicesServiceEditService)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateRequiredDocDto: UpdateRequiredDocDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) throw new HttpException('Unauthorized.', HttpStatus.UNAUTHORIZED);

      const updatedReqDoc = await this.requiredDocsService.update(id, updateRequiredDocDto, request.user.username);
      return {
        message: 'Required docs updated successfully.',
        data: updatedReqDoc
      }
    } catch (error) {
      Logger.error(error);

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating required docs.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Delete(':id')
  @Policy(Policies.servicesServiceEditService)
  @UseGuards(AuthzGuard)
  async remove(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() removeRequiredDocDto: RemoveRequiredDocDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) throw new HttpException('Unauthorized.', HttpStatus.UNAUTHORIZED);

      const updatedReqDoc = await this.requiredDocsService.remove(id, removeRequiredDocDto, request.user.username);
      return {
        message: 'Required docs updated successfully.',
        data: updatedReqDoc
      }
    } catch (error) {
      Logger.error(error);

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating required doc.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

}
