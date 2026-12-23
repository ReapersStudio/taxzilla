import { HttpException, HttpStatus, Injectable, Logger } from '@nestjs/common';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { v4 as uuidv4 } from 'uuid';
import { Collections, Events } from '@app/shared';
import { ReviewStatus } from '@app/shared/model/enum/review-status.enum';
import { DefaultFolder, DocOfEntity, DocumentType, FileType } from '@app/shared/model/enum/docs.enum';
import { DocumentModel } from '../entities/document.schema';
import { DocumentOf } from '../entities/document-of.schema';
import { Review } from '../entities/review.schema';
import { AccountCreatedEvent } from 'src/accounts/dto/account-created.event';
import { CreateDocumentDto, DocOfDto } from '../dto/create-document.dto';
import { CreateFolderDto } from '../dto/create-folder.dto';
import { GetDocumentsDto } from '../dto/get-documents.dto';
import { UpdateDocumentDto } from '../dto/update-document.dto';
import { RejectDocumentDto } from '../dto/reject-document.dto';
import { DocType } from 'src/options/entities/doc-type.schema';
import { S3Service } from '@app/s3';
import { Job } from 'src/jobs/entities/schema/job.schema';
import { DocumentEntityEvent } from '../dto/document-entity.event';
import { Task } from 'src/tasks/entities/task.schema';


@Injectable()
export class DocumentsService {

  private readonly populateQuery = [
    { path: 'createdBy', select: 'name profilePicture' },
    {
      path: 'reqDocType', select: 'name'
    }
  ];

  constructor(
    @InjectModel(Collections.documents) private readonly documentModel: Model<DocumentModel>,
    private readonly eventEmitter: EventEmitter2,
    private readonly s3Service: S3Service,
  ) { }


  /** Create a Folder document.
   * 
   * @param createFolderDto 
   * @param userId 
   * @returns 
   */
  async createFolder(createFolderDto: CreateFolderDto, userId?: string): Promise<DocumentModel> {

    let query: any = {};
    query.name = createFolderDto.name;

    if (createFolderDto.account != undefined) query.account = createFolderDto.account;
    if (createFolderDto.parent != undefined) query.parent = createFolderDto.parent;
    if (createFolderDto.docOfEntity != undefined) query['docOf.entity'] = createFolderDto.docOfEntity;
    if (createFolderDto.docOfEntityId != undefined) query['docOf.id'] = createFolderDto.docOfEntityId;

    const existingFolder = await this.documentModel.findOne(query);

    if (existingFolder) {
      throw new HttpException(`File / Folder with the name ${createFolderDto.name} already exists.`, HttpStatus.BAD_REQUEST);
    }

    const createdFolder = new this.documentModel(createFolderDto);
    if (userId != null) {
      createdFolder.createdBy = userId;
    }
    createdFolder.docType = DocumentType.folder;

    if (createFolderDto.docOfEntity) {
      const docOf = new DocumentOf();
      docOf.entity = createFolderDto.docOfEntity;
      docOf.childId = createFolderDto.docOfEntityChildId ? new Types.ObjectId(createFolderDto.docOfEntityChildId) : undefined;
      docOf.id = new Types.ObjectId(createFolderDto.docOfEntityId);
      createdFolder.docOf = docOf;
    }

    await createdFolder.save();

    return await createdFolder.populate(this.populateQuery);

  }


  /** Create a file document.
   * 
   * @param createDocumentDto 
   * @param fileName 
   * @param file 
   * @param userId 
   * @returns 
   */
  async createFiles(createDocumentDto: CreateDocumentDto, files: Array<Express.Multer.File>, userId: string): Promise<DocumentModel[]> {


    let response: DocumentModel[] = [];

    for (const file of files) {

      const createdFile = await this.createFile(createDocumentDto, file.originalname, file.buffer, userId);

      response.push(createdFile);

    }

    return response;

  }

  async createFile(createDocumentDto: CreateDocumentDto, fileName: string, file: Uint8Array | Buffer, userId: string): Promise<DocumentModel> {

    const createdFile = new this.documentModel(createDocumentDto);

    const uuid = uuidv4();

    let location: string;
    let parentFolder: DocumentModel | null;

    if (!createDocumentDto.account) {

      if (!createDocumentDto.parent) {
        throw new HttpException(`Parent is required.`, HttpStatus.BAD_REQUEST);
      }

      parentFolder = await this.getDocumentById(new Types.ObjectId(createDocumentDto.parent));
      if (parentFolder == null) {
        throw new HttpException(`Parent folder not found.`, HttpStatus.BAD_REQUEST);
      }

      createdFile.docOf = parentFolder.docOf;
      if (createDocumentDto.child) {
        createdFile.docOf.entity = createDocumentDto.entity??parentFolder.docOf.entity;
        createdFile.docOf.childId = new Types.ObjectId(createDocumentDto.child);
      }

      if (parentFolder.account == null || parentFolder.account == undefined) {
        location = `documents/${parentFolder.docOf.entity}/${createDocumentDto.parent}/${uuid}-${fileName}`;
      } else {
        createDocumentDto.account = parentFolder.account.toString();
        createdFile.account = parentFolder.account;
        location = `accounts/${createDocumentDto.account}/documents/${createDocumentDto.parent ?? "root"}/${uuid}-${fileName}`;
      }
    } else {
      location = `accounts/${createDocumentDto.account}/documents/${createDocumentDto.parent ?? "root"}/${uuid}-${fileName}`;
    }

    const fileUrl = `https://${process.env.AWS_BUCKET}.s3.${process.env.AWS_REGION}.amazonaws.com/${location}`;

    await this.s3Service.upload(location, file, false);

    createdFile.createdBy = userId;
    createdFile.docType = DocumentType.file;
    createdFile.fileName = fileName;
    createdFile.fileSize = file.byteLength;
    createdFile.fileType = fileName.split('.').pop() ?? FileType.unknown;
    createdFile.name = fileName;
    createdFile.s3Bucket = process.env.AWS_BUCKET ?? "";
    createdFile.s3Key = location;
    createdFile.s3Url = fileUrl;

    await createdFile.save();
    this.eventEmitter.emit(Events.documentUploaded, createdFile);

    return await createdFile.populate(this.populateQuery);
  }


  /** Find documents of a client.
   * 
   * @param getDocumentsDto 
   * @returns 
   */
  async findAll(getDocumentsDto: GetDocumentsDto): Promise<DocumentModel[]> {

    let query: any = {};

    if (getDocumentsDto.account != undefined) query.account = getDocumentsDto.account;
    if (getDocumentsDto.docType) query.docType = getDocumentsDto.docType;
    if (getDocumentsDto.fileType) query.fileType = getDocumentsDto.fileType;
    if (getDocumentsDto.id) query._id = getDocumentsDto.id;
    if (getDocumentsDto.name) query.name = getDocumentsDto.name;
    if (getDocumentsDto.isActive != undefined) query.isActive = getDocumentsDto.isActive;

    query.parent = getDocumentsDto.parent ?? null;

    return await this.documentModel.find(query).select({ s3Key: 0, s3Bucket: 0, s3Url: 0 }).populate(this.populateQuery).exec();
  }


  /**
   * 
   * @param id 
   * @returns 
   */
  async getDocumentById(id: Types.ObjectId): Promise<DocumentModel | null> {
    return await this.documentModel.findById(id).populate(this.populateQuery).exec();
  }


  /**
   * 
   * @param id 
   * @returns 
   */
  async download(id: Types.ObjectId): Promise<string> {
    const document = await this.documentModel.findById(id).exec();

    if (!document) {
      throw new HttpException(`Document with id ${id} not found.`, HttpStatus.NOT_FOUND);
    }

    const downloadLink = await this.s3Service.getDownloadUrl(document.s3Key);
    return downloadLink;
  }


  /**
   * 
   * @param id 
   * @param updateDocumentDto 
   * @returns 
   */
  async update(id: Types.ObjectId, updateDocumentDto: UpdateDocumentDto): Promise<DocumentModel> {
    const document = await this.documentModel.findById(id).exec();

    if (!document) {
      throw new HttpException(`Document with id ${id} not found.`, HttpStatus.NOT_FOUND);
    }

    document.set(updateDocumentDto);

    await document.save()

    return await document.populate(this.populateQuery);
  }


  /** Approve document
   * 
   * @param id 
   * @param userId 
   * @returns 
   */
  async approveDocument(id: Types.ObjectId, userId: string): Promise<DocumentModel> {
    const document = await this.documentModel.findById(id).exec();

    if (!document) {
      throw new HttpException(`Document with id ${id} not found.`, HttpStatus.NOT_FOUND);
    }

    if (document.review == undefined) {
      document.review = new Review();
    }

    document.review.status = ReviewStatus.approved;
    document.review.reviewedBy = userId;

    await document.save()

    this.eventEmitter.emit(Events.documentApproved, document);
    return await document.populate(this.populateQuery);
  }


  /** Reject document
   * 
   * @param id 
   * @param reason 
   * @param userId 
   * @returns 
   */
  async rejectDocument(id: Types.ObjectId, rejectDocumentDto: RejectDocumentDto, userId: string): Promise<DocumentModel> {
    const document = await this.documentModel.findById(id).exec();

    if (!document) {
      throw new HttpException(`Document with id ${id} was not found.`, HttpStatus.NOT_FOUND);
    }

    if (document.review == undefined) {
      document.review = new Review();
    }

    document.review.status = ReviewStatus.rejected;
    document.review.reason = rejectDocumentDto.reason;
    document.review.reviewedBy = userId;

    await document.save();

    this.eventEmitter.emit(Events.documentRejected, document);
    return await document.populate(this.populateQuery);
  }


  /**
   * 
   * @param id 
   * @returns 
   */
  async remove(id: Types.ObjectId) {
    const document = await this.documentModel.findById(id).exec();

    if (!document) {
      throw new HttpException(`Document with id ${id} not found.`, HttpStatus.NOT_FOUND);
    }

    await this.s3Service.delete(document.s3Key);

    await this.documentModel.findOneAndDelete({ _id: id });

    return await document.populate(this.populateQuery);
  }



  @OnEvent(Events.documentUploaded)
  async handleDocumentUploaded(doc: DocumentModel) {
    try {
      const isEntityDoc = await this.isEntityDocument(doc);

      if (!isEntityDoc.isEntity) return;
      if (isEntityDoc.parent == null || isEntityDoc.parent == undefined) return;

      const documentEntityEvent: DocumentEntityEvent = new DocumentEntityEvent();
      documentEntityEvent.document = doc;
      documentEntityEvent.folder = isEntityDoc.parent;

      switch (doc?.docOf.entity ?? isEntityDoc.parent?.docOf.entity) {
        case DocOfEntity.jobs:
          return this.eventEmitter.emit(Events.jobDocumentUploaded, documentEntityEvent);
        case DocOfEntity.tasks:
          return this.eventEmitter.emit(Events.taskDocumentUploaded, documentEntityEvent);
        case DocOfEntity.optionsDocTypes:
          return this.eventEmitter.emit(Events.optionsDocTypeFileUploaded, documentEntityEvent);
        case DocOfEntity.requiredDocsSpecimen:
          return this.eventEmitter.emit(Events.requiredDocsSpecimenUploaded, documentEntityEvent);
        case DocOfEntity.enquiries:
          break;
        default:
          break;
      }
    } catch (error) {
      Logger.error(error);
      throw error;
    }
  }


  @OnEvent(Events.documentApproved)
  async handleDocumentApproved(doc: DocumentModel) {
    try {
      const isEntityDoc = await this.isEntityDocument(doc);

      if (!isEntityDoc.isEntity) return;
      if (isEntityDoc.parent == null || isEntityDoc.parent == undefined) return;

      const documentEntityEvent: DocumentEntityEvent = new DocumentEntityEvent();
      documentEntityEvent.document = doc;
      documentEntityEvent.folder = isEntityDoc.parent;

      switch (isEntityDoc.parent?.docOf.entity) {
        case DocOfEntity.tasks:
          return this.eventEmitter.emit(Events.taskDocumentApproved, documentEntityEvent);
        case DocOfEntity.enquiries:
          break;
        case DocOfEntity.jobs:
          return this.eventEmitter.emit(Events.jobDocumentApproved, documentEntityEvent);
        default:
          break;
      }
    } catch (error) {
      Logger.error(error);
      throw error;
    }
  }

  @OnEvent(Events.documentRejected)
  async handleDocumentRejected(doc: DocumentModel) {
    try {
      const isEntityDoc = await this.isEntityDocument(doc);

      if (!isEntityDoc.isEntity) return;
      if (isEntityDoc.parent == null || isEntityDoc.parent == undefined) return;

      const documentEntityEvent: DocumentEntityEvent = new DocumentEntityEvent();
      documentEntityEvent.document = doc;
      documentEntityEvent.folder = isEntityDoc.parent;

      switch (isEntityDoc.parent?.docOf.entity) {
        case DocOfEntity.tasks:
          return this.eventEmitter.emit(Events.taskDocumentRejected, documentEntityEvent);
        case DocOfEntity.enquiries:
          break;
        case DocOfEntity.jobs:
          return this.eventEmitter.emit(Events.jobDocumentRejected, documentEntityEvent);
        default:
          break;
      }
    } catch (error) {
      Logger.error(error);
      throw error;
    }
  }

  async isEntityDocument(doc: DocumentModel): Promise<{ isEntity: boolean, parent?: DocumentModel | null }> {
    if (doc.parent == null || doc.parent == undefined) return { isEntity: false };

    const parentFolder = await this.getDocumentById(doc.parent);

    if (parentFolder == null) return { isEntity: false };

    if (parentFolder.docOf == null || parentFolder.docOf == undefined) return { isEntity: false };

    return { isEntity: true, parent: parentFolder };
  }


  @OnEvent(Events.accountCreated)
  async handleAccountCreation(payload: AccountCreatedEvent) {

    const account = payload.account;

    const folders = [DefaultFolder.enquiries, DefaultFolder.id, DefaultFolder.jobs];

    folders.forEach(async (folder) => {
      const createFolderDto = new CreateFolderDto();
      createFolderDto.account = account._id.toString();
      createFolderDto.name = folder;
      await this.createFolder(createFolderDto, account.createdBy);
    });
  }


  /** When a new job created create folder for them.
   * 
   * @param job 
   */
  @OnEvent(Events.jobCreated)
  async handleJobCreation(job: Job) {

    try {

      if (job == null) return;

      // Check if parent folder is exists.
      const getDocumentsDto: GetDocumentsDto = new GetDocumentsDto();
      getDocumentsDto.docType = DocumentType.folder;
      getDocumentsDto.name = DefaultFolder.jobs;
      getDocumentsDto.parent = null;
      getDocumentsDto.account = job.account._id.toString();

      const parentFolder = await this.findAll(getDocumentsDto);

      // If parent folder not exist then create one.
      if (parentFolder.length == 0) {
        const createFolderDto: CreateFolderDto = new CreateFolderDto();
        createFolderDto.account = job.account._id.toString();
        createFolderDto.name = DefaultFolder.jobs;
        const folder = await this.createFolder(createFolderDto);
        parentFolder.push(folder);
      }

      // Create folder for the job.
      const createJobFolderDto: CreateFolderDto = new CreateFolderDto();
      createJobFolderDto.name = job.jobId?.toString() ?? job.name;
      createJobFolderDto.account = job.account._id.toString();
      createJobFolderDto.parent = parentFolder[0]._id.toString();
      createJobFolderDto.docOfEntity = DocOfEntity.jobs;
      createJobFolderDto.docOfEntityId = job._id.toString();

      const jobFolder = await this.createFolder(createJobFolderDto);

      this.eventEmitter.emit(Events.jobDocumentFolderCreated, jobFolder);
    } catch (error) {
      Logger.error(`Error in handling account creation: ${error}`);
    }

  }


  /* Create folder for task */
  @OnEvent(Events.taskCreated)
  async handleTaskCreation(task: Task) {

    try {

      if (task == null) return;

      // Check if parent folder is exists.
      const getDocumentsDto: GetDocumentsDto = new GetDocumentsDto();
      getDocumentsDto.docType = DocumentType.folder;
      getDocumentsDto.name = DefaultFolder.tasks;
      getDocumentsDto.parent = null;

      const parentFolder = await this.findAll(getDocumentsDto);

      // If parent folder not exist then create one.
      if (parentFolder.length == 0) {
        const createFolderDto: CreateFolderDto = new CreateFolderDto();
        createFolderDto.name = DefaultFolder.tasks;
        const folder = await this.createFolder(createFolderDto);
        parentFolder.push(folder);
      }

      // Create folder for the task.
      const createTaskFolderDto: CreateFolderDto = new CreateFolderDto();
      createTaskFolderDto.name = task.taskId?.toString() ?? task.name;
      createTaskFolderDto.parent = parentFolder[0]._id.toString();
      createTaskFolderDto.docOfEntity = DocOfEntity.tasks;
      createTaskFolderDto.docOfEntityId = task._id.toString();

      const taskFolder = await this.createFolder(createTaskFolderDto);

      this.eventEmitter.emit(Events.taskDocumentFolderCreated, taskFolder);
    } catch (error) {
      Logger.error(`Error in handling account creation: ${error}`);
    }

  }

  /** When a new Task created create folder for them.
 * 
 * @param docType 
 */
  @OnEvent(Events.optionsDocTypeCreated)
  async handleDocTypeCreation(docType: DocType) {

    try {

      // Check if parent folder is exists.
      const getDocumentsDto: GetDocumentsDto = new GetDocumentsDto();
      getDocumentsDto.docType = DocumentType.folder;
      getDocumentsDto.name = DefaultFolder.specimens;
      getDocumentsDto.parent = null;
      getDocumentsDto.account = null;

      const parentFolder = await this.findAll(getDocumentsDto);

      // If parent folder not exist then create one.
      if (parentFolder.length == 0) {
        const createFolderDto: CreateFolderDto = new CreateFolderDto();
        createFolderDto.name = DefaultFolder.specimens;
        const folder = await this.createFolder(createFolderDto);
        parentFolder.push(folder);
      }

      // Create folder for the doc type.
      const createDocFolderDto: CreateFolderDto = new CreateFolderDto();
      createDocFolderDto.name = docType.name;
      createDocFolderDto.parent = parentFolder[0]._id.toString();
      createDocFolderDto.docOfEntity = DocOfEntity.optionsDocTypes;
      createDocFolderDto.docOfEntityId = docType._id.toString();

      const docTypeFolder = await this.createFolder(createDocFolderDto);

      this.eventEmitter.emit(Events.optionsDocTypeFolderCreated, docTypeFolder);

    } catch (error) {
      Logger.error(`Error in handling account creation: ${error}`);
    }

  }

}