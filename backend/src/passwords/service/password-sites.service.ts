import { Injectable, Logger } from '@nestjs/common';
import { Collections, Events, PaginationResponse } from '@app/shared';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { PasswordSite } from 'src/passwords/entities/password-site.schema';
import { CreatePasswordSiteDto } from '../dto/create-password-site.dto';
import { GetPasswordSitesDto } from '../dto/get-password-sites.dto';
import { UpdatePasswordSiteDto } from '../dto/update-password-site.dto';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import axios from 'axios';
import { S3Service } from '@app/s3';

@Injectable()
export class PasswordSitesService {

  private readonly populateQuery = [
    { path: 'createdBy', select: 'name profilePicture' },
  ];

  constructor(
    @InjectModel(Collections.passwordSites) private readonly passwordSitesModel: Model<PasswordSite>,
    private readonly eventEmitter: EventEmitter2,
    private readonly s3Service: S3Service
  ) { }

  async create(createPasswordSiteDto: CreatePasswordSiteDto, createdBy: string): Promise<PasswordSite> {
    createPasswordSiteDto.createdBy = createdBy;
    const createdPasswordSite = await this.passwordSitesModel.create(createPasswordSiteDto);

    this.eventEmitter.emit(Events.optionsPasswordSiteCreated, createdPasswordSite);

    return await createdPasswordSite.populate(this.populateQuery);
  }

  async findAll(getPasswordSitesDto: GetPasswordSitesDto): Promise<PaginationResponse<PasswordSite[]>> {

    let passwordsQuery: any = {};

    if (getPasswordSitesDto.isActive != null) {
      passwordsQuery.isActive = getPasswordSitesDto.isActive;
    }

    const passwords = await this.passwordSitesModel.find(passwordsQuery)
      .skip((getPasswordSitesDto.page - 1) * getPasswordSitesDto.limit)
      .limit(getPasswordSitesDto.limit).populate(this.populateQuery);

    const totalPasswords = await this.passwordSitesModel.countDocuments(passwordsQuery);


    return {
      items: passwords,
      total: totalPasswords,
      page: getPasswordSitesDto.page,
      limit: getPasswordSitesDto.limit
    }
  }

  async findOne(id: Types.ObjectId): Promise<PasswordSite | null> {
    return await this.passwordSitesModel.findOne({ _id: id }).populate(this.populateQuery);
  }

  async update(id: Types.ObjectId, updatePasswordSiteDto: UpdatePasswordSiteDto, by: string): Promise<PasswordSite | null> {
    const updatedPasswordSite = await this.passwordSitesModel.findOneAndUpdate({ _id: id }, {
      ...updatePasswordSiteDto, updatedBy: by
    }, { new: true }).populate(this.populateQuery);

    this.eventEmitter.emit(Events.optionsPasswordSiteUpdated, updatedPasswordSite);

    return updatedPasswordSite;
  }

  async updateActivate(id: Types.ObjectId, isActive: boolean, by: string): Promise<PasswordSite | null> {
    return await this.passwordSitesModel.findOneAndUpdate({ _id: id }, { isActive, updatedBy: by }, { new: true }).populate(this.populateQuery);
  }


  // Fetch favicon of the url and copy that to s3 and save the same to passwordSite.
  @OnEvent(Events.optionsPasswordSiteCreated)
  @OnEvent(Events.optionsPasswordSiteUpdated)
  async fetchAndUpdateFavIconForPasswordSite(passwordSite: PasswordSite) {

    if (!passwordSite.url) {
      Logger.log('No url found for password site');
    }

    try {
      // Construct favicon URL (assuming standard location)
      const response = await axios.get(passwordSite.url);
      const html = response.data;

      // Parse the HTML to find the <link rel="icon"> tag
      const iconLink = html.match(/<link rel="icon" href="([^"]+)"(?:[^>]+)?>/);

      if (iconLink) {
        const faviconUrl = iconLink[1];

        // Fetch the favicon from the extracted URL
        const faviconResponse = await axios.get(faviconUrl, { responseType: 'arraybuffer' });
        const faviconData = faviconResponse.data;

        // Extract the filename from the URL (assuming the last segment is the filename)
        const filenameParts = faviconUrl.split('/');
        const filenameWithExtension = filenameParts[filenameParts.length - 1];

        // Extract the file extension from the filename
        const fileExtension = filenameWithExtension.split('.')[1].split('?')[0];

        // Upload favicon to S3
        const s3Key: string = `password-sites/${passwordSite._id}/favicon.${fileExtension}`;
        await this.s3Service.upload(s3Key, faviconData, true);

        const pictureUrl = `https://${process.env.AWS_BUCKET}.s3.${process.env.AWS_REGION}.amazonaws.com/${s3Key}`;

        await this.passwordSitesModel.updateOne({ _id: passwordSite._id }, { $set: { favIcon: pictureUrl } });
      } else {
        Logger.warn('Icon link not found in HTML');
      }

    } catch (error) {
      Logger.error(error);
    }

  }
}