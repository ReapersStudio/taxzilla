import { Controller, Get, Post, Body, Patch, Param, Delete, UseGuards, Req, HttpException, HttpStatus, Query, UseInterceptors, MaxFileSizeValidator, ParseFilePipe, UploadedFiles, Logger } from '@nestjs/common';
import { DocumentsService } from '../service/documents.service';
import { CreateDocumentDto } from '../dto/create-document.dto';
import { UpdateDocumentDto } from '../dto/update-document.dto';
import { AuthnGuard, AuthzGuard, CustomRequest, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { CreateFolderDto } from '../dto/create-folder.dto';
import { GetDocumentsDto } from '../dto/get-documents.dto';
import { FilesInterceptor } from '@nestjs/platform-express';
import { Types } from 'mongoose';
import { RejectDocumentDto } from '../dto/reject-document.dto';

@Controller(Routes.documents)
@UseGuards(AuthnGuard)
export class DocumentsController {

  constructor(private readonly documentsService: DocumentsService) { }


  /**
   * 
   * @param id 
   * @param file 
   * @param createDocumentDto 
   * @param request 
   * @returns 
   */
  @Post('files')
  @Policy(Policies.clientsDocumentCreateDocument)
  @UseGuards(AuthzGuard)
  @UseInterceptors(FilesInterceptor('files'))
  async createFile(
    @Body() createDocumentDto: CreateDocumentDto,
    @Req() request: CustomRequest,
    @UploadedFiles(
      new ParseFilePipe({
        validators: [
          new MaxFileSizeValidator({ maxSize: 100000000 }),
        ],
      }),
    ) files: Array<Express.Multer.File>,
  ) {

    if (request.user == undefined) {
      throw new HttpException('Unauthorized to create File', HttpStatus.UNAUTHORIZED);
    }

    try {
      const createdFile = await this.documentsService.createFiles(createDocumentDto, files, request.user.username);

      return {
        message: 'File created successfully',
        data: createdFile,
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(error.message ?? 'Error creating file.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  /**
   * 
   * @param createFolderDto 
   * @param request 
   * @returns 
   */
  @Post('folder')
  @Policy(Policies.clientsDocumentCreateDocument)
  @UseGuards(AuthzGuard)
  async createFolder(@Body() createFolderDto: CreateFolderDto, @Req() request: CustomRequest) {

    try {
      if (request.user == undefined) {
        throw new HttpException('Unauthorized to create folder', HttpStatus.UNAUTHORIZED);
      }
      const createdFolder = await this.documentsService.createFolder(createFolderDto, request.user.username);

      return {
        message: 'Folder created successfully',
        data: createdFolder,
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(error.message ?? 'Error creating folder.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  /**
   * 
   * @param getDocumentsDto 
   * @returns 
   */
  @Get()
  @Policy(Policies.clientsDocumentViewDocuments)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getDocumentsDto: GetDocumentsDto) {
    try {
      const documents = await this.documentsService.findAll(getDocumentsDto);

      return {
        message: 'Documents fetched successfully',
        data: documents,
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(error.message ?? 'Error fetching documents.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Get(':id')
  @Policy(Policies.clientsDocumentViewDocuments)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const document = await this.documentsService.getDocumentById(id);

      return {
        message: 'Document fetched successfully',
        data: document,
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(error.message ?? 'Error fetching document.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  /**
   * 
   * @param id 
   * @returns 
   */
  @Get(':id/download')
  @Policy(Policies.clientsDocumentViewDocuments)
  @UseGuards(AuthzGuard)
  async getDownloadURL(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const downloadLink = await this.documentsService.download(id);

      return {
        message: 'Download link generated successfully',
        data: downloadLink,
      };
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(error.message ?? 'Error creating download link.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  /**
   * 
   * @param id 
   * @param updateDocumentDto 
   * @returns 
   */
  @Patch(':id')
  @Policy(Policies.clientsDocumentEditDocument)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateDocumentDto: UpdateDocumentDto) {

    try {
      const updatedDocument = await this.documentsService.update(id, updateDocumentDto);

      return {
        message: 'Document updated successfully',
        data: updatedDocument,
      };
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(error.message ?? 'Error updating document.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  // TODO: Implement authorization.
  @Post(':id/approve')
  async approve(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Req() request: CustomRequest) {
    try {
      if (request.user == undefined) {
        throw new HttpException('Unauthorized to approve document', HttpStatus.UNAUTHORIZED);
      }
      const approvedDocument = await this.documentsService.approveDocument(id, request.user.username);

      return {
        message: 'Document approved successfully',
        data: approvedDocument,
      };
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(error.message ?? 'Error approving document.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  // TODO: Implement authorization.
  @Post(':id/reject')
  async reject(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() rejectDocumentDto: RejectDocumentDto, @Req() request: CustomRequest) {
    try {
      if (request.user == undefined) {
        throw new HttpException('Unauthorized to reject document.', HttpStatus.UNAUTHORIZED);
      }
      const rejectedDocument = await this.documentsService.rejectDocument(id, rejectDocumentDto, request.user.username);

      return {
        message: 'Document rejected successfully.',
        data: rejectedDocument,
      };
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;

      throw new HttpException(error.message ?? 'Error rejecting document.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  /** 
   * 
   * @param id 
   * @returns 
   */
  @Delete(':id')
  @Policy(Policies.clientsDocumentDeactivateDocument)
  @UseGuards(AuthzGuard)
  remove(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    // TODO: Implement Document delete action.
    throw new HttpException(
      'Not implemented.',
      HttpStatus.NOT_IMPLEMENTED
    )
  }
}
