import { HttpException, HttpStatus, Injectable } from '@nestjs/common';
import { CreateVendorTypeDto } from '../dto/vendor-type/create-vendor-type.dto';
import { UpdateVendorTypeDto } from '../dto/vendor-type/update-vendor-type.dto';
import { Model, Types } from 'mongoose';
import { InjectModel } from '@nestjs/mongoose';
import { Collections, PaginationResponse } from '@app/shared';
import { GetVendorTypesDto } from '../dto/vendor-type/get-vendor-types.dto';
import { VendorType } from '../entities/vendor-type.schema';

@Injectable()
export class VendorTypesService {

    private readonly populateQuery = [
        {
            path: 'createdBy', select: 'name profilePicture'
        }
    ];

    constructor(@InjectModel(Collections.optionsVendorTypes) private vendorTypeModel: Model<VendorType>) { }


    /** Creates a new user document in mongodb.
     * 
     * @param {CreateVendorTypeDto} createVendorTypeDto - VendorType basic info
     * @returns {Promise<VendorType>} VendorType
     */
    async create(createVendorTypeDto: CreateVendorTypeDto, createdBy: string): Promise<VendorType> {
        createVendorTypeDto.createdBy = createdBy;

        const existingVendorType = await this.vendorTypeModel.find({ name: createVendorTypeDto.name }).exec();

        if (existingVendorType.length > 0) {
            throw new HttpException('Vendor type already exists', HttpStatus.CONFLICT);
        }

        const createdVendorType = new this.vendorTypeModel(createVendorTypeDto);
        return (await createdVendorType.save()).populate(this.populateQuery);
    }


    /**
     * 
     * @param getVendorTypesDto 
     * @returns 
     */
    async findAll(getVendorTypesDto: GetVendorTypesDto): Promise<PaginationResponse<VendorType[]>> {
        let query = {};
        let sort: any = {};
        sort[getVendorTypesDto.sortBy] = getVendorTypesDto.sortOrder;

        if (getVendorTypesDto.isActive != undefined) query = { isActive: getVendorTypesDto.isActive };
        const vendorTypes = await this.vendorTypeModel.find(query).collation({ locale: "en" }).sort(sort).populate(this.populateQuery);
        const totalCount = await this.vendorTypeModel.countDocuments(query);

        return {
            items: vendorTypes,
            total: totalCount,
            page: getVendorTypesDto.page,
            limit: getVendorTypesDto.limit,
        }
    }


    /**
     * 
     * @param id 
     * @param isActive 
     * @returns 
     */
    async findOne(id: Types.ObjectId, isActive: boolean): Promise<VendorType | null> {
        let query: any = {};
        query._id = id;

        if (isActive !== undefined) {
            query.isActive = isActive;
        }
        return this.vendorTypeModel.findOne(query).populate(this.populateQuery).exec();
    }


    /**
     * 
     * @param id 
     * @param updateVendorTypeDto 
     * @returns 
     */
    async update(id: Types.ObjectId, updateVendorTypeDto: UpdateVendorTypeDto): Promise<VendorType | null> {
        return this.vendorTypeModel.findOneAndUpdate({ _id: id }, updateVendorTypeDto, { new: true }).populate(this.populateQuery).exec();
    }


    /**
     * 
     * @param id 
     * @param isActive 
     * @returns 
     */
    async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<VendorType | null> {
        const updatedVendorType = await this.vendorTypeModel.findOne({ _id: id }).exec();

        if (!updatedVendorType || updatedVendorType.isActive == isActive) {
            return null;
        }
        updatedVendorType.isActive = isActive;
        await updatedVendorType.save();
        return updatedVendorType.populate(this.populateQuery);
    }
}