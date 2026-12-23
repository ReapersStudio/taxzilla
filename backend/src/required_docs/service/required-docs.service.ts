import { BadRequestException, Injectable, Logger } from '@nestjs/common';
import { AddRequiredDocDto } from '../dto/add-required-doc.dto';
import { UpdateRequiredDocDto } from '../dto/update-required-doc.dto';
import { InjectModel } from '@nestjs/mongoose';
import { Collections, Events } from '@app/shared';
import { Model, Types } from 'mongoose';
import { RequiredDocument } from 'src/required_docs/entities/required-document.schema';
import { RemoveRequiredDocDto } from '../dto/remove-required-doc.dto';
import { ServicesService } from 'src/services/service/services.service';
import { OnEvent } from '@nestjs/event-emitter';
import { DocumentEntityEvent } from 'src/documents/dto/document-entity.event';

@Injectable()
export class RequiredDocsService {

  private readonly populateQuery = [
    { path: 'documents', populate: { path: 'docType', select: 'name specimen' }, }
  ];

  constructor(
    @InjectModel(Collections.serviceRequiredDocuments) private readonly reqDocsModel: Model<RequiredDocument>,
    private readonly servicesService: ServicesService,
  ) { }

  async add(id: Types.ObjectId, createRequiredDocDto: AddRequiredDocDto, by: string): Promise<RequiredDocument> {
    const service = await this.servicesService.findOne(id);
    if (!service) {
      throw new BadRequestException(`Invalid service id `);
    }

    const existingDoc = await this.reqDocsModel.findOne(
      {
        _id: id,
        'documents.docType': createRequiredDocDto.docType
      });

    if (existingDoc) {
      throw new BadRequestException(`Document Type already exists for this service`);
    }

    const requiredDocs = await this.reqDocsModel.findOneAndUpdate({ _id: id },
      {
        $addToSet: { documents: createRequiredDocDto },
        $set: { updatedBy: by },
        $setOnInsert: {
          _id: id
        }
      },
      { new: true, upsert: true }
    );

    return await requiredDocs.populate(this.populateQuery);
  }

  async findOne(id: Types.ObjectId): Promise<RequiredDocument | null> {
    return await this.reqDocsModel.findById(id).populate(this.populateQuery);
  }

  async update(id: Types.ObjectId, updateRequiredDocDto: UpdateRequiredDocDto, by: string): Promise<RequiredDocument | null> {
    return await this.reqDocsModel.findOneAndUpdate({ _id: id, 'documents.docType': updateRequiredDocDto.docType }, {
      $set: {
        'documents.$.note': updateRequiredDocDto.note,
        'documents.$.isMandatory': updateRequiredDocDto.isMandatory,
        updatedBy: by
      }
    }, { new: true }).populate(this.populateQuery);
  }

  async remove(id: Types.ObjectId, removeRequiredDocDto: RemoveRequiredDocDto, by: string): Promise<RequiredDocument | null> {
    return await this.reqDocsModel.findOneAndUpdate({ _id: id }, {
      $pull: {
        documents: { docType: removeRequiredDocDto.docType }
      },
      $set: { updatedBy: by }
    }, { new: true }).populate(this.populateQuery);
  }

  @OnEvent(Events.requiredDocsSpecimenUploaded)
  async handleSpecimenUploaded(payload: DocumentEntityEvent) {
    const updatedDocType = await this.reqDocsModel.findOneAndUpdate(
      {
        _id: payload.document.docOf.childId,
        'documents.docType': payload.document.docOf.id
      },
      {
        'documents.$.specimen': payload.document._id,
        updatedBy: payload.document.createdBy,
      }
    );

    Logger.log(`Updated: ${updatedDocType?._id}.`)
  }
}
