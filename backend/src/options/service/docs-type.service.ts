import { HttpException, HttpStatus, Injectable, Logger } from '@nestjs/common';
import { UpdateDocTypeDto } from '../dto/doc-type/update-doc-type.dto';
import { Model, Types } from 'mongoose';
import { InjectModel } from '@nestjs/mongoose';
import { Collections, DocOfEntity, Events } from '@app/shared';
import { GetDocTypeDto } from '../dto/doc-type/get-doc-type.dto';
import { CreateDocTypeDto } from '../dto/doc-type/create-doc-type.dto';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import { DocType } from '../entities/doc-type.schema';
import { DocumentModel } from 'src/documents/entities/document.schema';
import { DocumentEntityEvent } from 'src/documents/dto/document-entity.event';



@Injectable()
export class DocsTypeService {

  private readonly populateQuery = [
    {
      path: 'createdBy', select: 'name profilePicture'
    },
    {
      path: 'updatedBy', select: 'name profilePicture'
    },
  ];

  constructor(
    @InjectModel(Collections.optionsDocTypes) private readonly docTypeModel: Model<DocType>,
    private readonly eventEmitter: EventEmitter2,
  ) { }


  /**
   * 
   * @param createDocTypeDto 
   * @returns 
   */
  async create(createDocTypeDto: CreateDocTypeDto, by: string): Promise<DocType> {

    const getDocTypeDto: GetDocTypeDto = new GetDocTypeDto();
    getDocTypeDto.name = createDocTypeDto.name;

    const existingDocTypes = await this.findAll(getDocTypeDto);

    if (existingDocTypes.length > 0) {
      throw new HttpException('Doc Type already exists.', HttpStatus.BAD_REQUEST);
    }

    createDocTypeDto.createdBy = by;

    const createdDocType = new this.docTypeModel(createDocTypeDto);
    await createdDocType.save();

    this.eventEmitter.emit(Events.optionsDocTypeCreated, createdDocType);

    return createdDocType;
  }


  /**
   * 
   * @param getDocTypeDto 
   * @returns 
   */
  async findAll(getDocTypeDto: GetDocTypeDto): Promise<DocType[]> {
    let sort: any = {};
    sort[getDocTypeDto.sortBy] = getDocTypeDto.sortOrder;

    let query: any = {};
    if (getDocTypeDto.isActive != undefined) query.isActive = getDocTypeDto.isActive;
    if (getDocTypeDto.name) query.name = new RegExp(getDocTypeDto.name, 'i');

    return this.docTypeModel.find(query).collation({ locale: "en" }).sort(sort).exec();
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: Types.ObjectId, isActive?: boolean): Promise<DocType | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }

    return await this.docTypeModel.findOne(query).populate(this.populateQuery);
  }


  /**
   * 
   * @param id 
   * @param updateDocTypeDto 
   * @returns 
   */
  async update(id: Types.ObjectId, updateDocTypeDto: UpdateDocTypeDto, by: string): Promise<DocType | null> {
    updateDocTypeDto.updatedBy = by;

    return this.docTypeModel.findOneAndUpdate({ _id: id }, updateDocTypeDto, { new: true }).exec();
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async updateActivate(id: Types.ObjectId, by: string, isActive: boolean = true): Promise<DocType | null> {
    const updatedDocType = await this.docTypeModel.findOne({ _id: id }).exec();

    if (!updatedDocType || updatedDocType.isActive == isActive) {
      return null;
    }

    updatedDocType.isActive = isActive;
    updatedDocType.updatedBy = by;
    await updatedDocType.save();
    return updatedDocType;
  }


  @OnEvent(Events.optionsDocTypeFolderCreated)
  async handleDocTypeFolderCreated(doc: DocumentModel) {
    if (doc.docOf?.entity == DocOfEntity.optionsDocTypes) {
      const docType = await this.docTypeModel.findOneAndUpdate(
        { _id: doc.docOf.id },
        {
          docFolder: doc._id,
          updatedBy: doc.createdBy,
        }
      );

      Logger.log(`Updated doc folder of doc type: ${docType?.name}.`)
    }
  }



  @OnEvent(Events.optionsDocTypeFileUploaded)
  async handleSpecimenUploaded(payload: DocumentEntityEvent) {
    const updatedDocType = await this.docTypeModel.findOneAndUpdate(
      { _id: payload.folder.docOf.id },
      {
        specimen: payload.document._id,
        updatedBy: payload.document.createdBy,
      }
    );

    Logger.log(`Updated specimen of doc type: ${updatedDocType?.name}.`);
  }


}
