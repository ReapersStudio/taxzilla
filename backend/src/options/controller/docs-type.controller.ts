import { Controller, Get, Post, Body, Param, Delete, Query, Put, UseGuards, HttpException, HttpStatus, Logger, Req } from '@nestjs/common';
import { AuthzGuard, AuthnGuard, ParseObjectIdPipe, Policies, Policy, Routes, CustomRequest } from '@app/shared';
import { Types } from 'mongoose';
import { DocsTypeService } from '../service/docs-type.service';
import { CreateDocTypeDto } from '../dto/doc-type/create-doc-type.dto';
import { UpdateDocTypeDto } from '../dto/doc-type/update-doc-type.dto';
import { GetDocTypeDto } from '../dto/doc-type/get-doc-type.dto';

@Controller(Routes.optionsDocsType)
@UseGuards(AuthnGuard)
export class DocsTypeController {

  constructor(private readonly docsTypeService: DocsTypeService) { }

  @Post()
  @Policy(Policies.optionsDocTypeCreateDocType)
  @UseGuards(AuthzGuard)
  async create(@Body() createDocTypeDto: CreateDocTypeDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new HttpException('Unauthorized.', HttpStatus.UNAUTHORIZED)
      }
      const createdDocType = await this.docsTypeService.create(createDocTypeDto, request.user.username);
      return {
        message: 'Doc Type created successfully.',
        data: createdDocType
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error creating doc type.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Get()
  @Policy(Policies.optionsDocTypeViewDocTypes)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getDocTypeDto: GetDocTypeDto) {
    try {
      const docTypes = await this.docsTypeService.findAll(getDocTypeDto);
      return {
        message: 'Doc Types fetched successfully',
        data: docTypes
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error fetching doc types.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Get(':id')
  @Policy(Policies.optionsDocTypeViewDocTypes)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
    try {
      const docType = await this.docsTypeService.findOne(id, isActive);
      return {
        message: 'Doc Type fetched successfully',
        data: docType
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error fetching doc type.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id')
  @Policy(Policies.optionsDocTypeEditDocType)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateDocTypeDto: UpdateDocTypeDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new HttpException('Unauthorized.', HttpStatus.UNAUTHORIZED)
      }
      const docType = await this.docsTypeService.update(id, updateDocTypeDto, request.user.username);
      return {
        message: 'Doc Type updated successfully',
        data: docType
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating Doc Type', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  @Put(':id/activate')
  @Policy(Policies.optionsDocTypeActivateDocType)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new HttpException('Unauthorized.', HttpStatus.UNAUTHORIZED)
      }
      const activatedDocType = await this.docsTypeService.updateActivate(id, request.user.username, true);

      if (activatedDocType == null) {
        throw new HttpException('Can\'t find doc type or already activated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Doc Type activated successfully',
        data: activatedDocType
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error activating doc type.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.optionsDocTypeDeactivateDocType)
  @UseGuards(AuthzGuard)
  async deactivate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Req() request: CustomRequest) {
    try {
      if (!request.user) {
        throw new HttpException('Unauthorized.', HttpStatus.UNAUTHORIZED)
      }

      const deactivatedDocType = await this.docsTypeService.updateActivate(id, request.user.username, false);

      if (deactivatedDocType == null) {
        throw new HttpException('Can\'t find doc type or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Doc Type deactivated successfully.',
        data: deactivatedDocType
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error deactivating doc type.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }
}
