import { AuthzGuard, AuthnGuard, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { Controller, Post, Body, Get, Query, Param, Put, Delete, UseGuards, HttpException, HttpStatus, Logger } from '@nestjs/common';
import { Types } from 'mongoose';
import { CreateVerticalDto } from '../dto/vertical/create-vertical.dto';
import { UpdateVerticalDto } from '../dto/vertical/update-vertical.dto';
import { GetVerticalDto } from '../dto/vertical/get-verticals.dto';
import { VerticalsService } from '../service/verticals.service';



@Controller(Routes.optionsVerticals)
@UseGuards(AuthnGuard)
export class VerticalsController {

    constructor(private readonly verticalsServices: VerticalsService) { }

    @Post()
    @Policy(Policies.servicesVerticalCreateVertical)
    @UseGuards(AuthzGuard)
    async create(@Body() createVerticalDto: CreateVerticalDto) {
        try {
            const createdVertical = await this.verticalsServices.create(createVerticalDto);
            return {
                message: 'vertical created successfully',
                data: createdVertical
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(
                error.message ?? 'Error creating vertical',
                HttpStatus.INTERNAL_SERVER_ERROR
            )
        }
    }

    @Get()
    @Policy(Policies.servicesVerticalViewVerticals)
    @UseGuards(AuthzGuard)
    async findAll(@Query() getVerticalDto: GetVerticalDto) {
        try {
            const verticals = await this.verticalsServices.findAll(getVerticalDto);
            return {
                message: 'verticals fetched successfully',
                data: verticals
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(
                error.message ?? 'Error fetching verticals',
                HttpStatus.INTERNAL_SERVER_ERROR
            )
        }
    }

    @Get(':id')
    @Policy(Policies.servicesVerticalViewVerticals)
    @UseGuards(AuthzGuard)
    async findOne(@Param("id", ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
        try {
            const vertical = await this.verticalsServices.findOne(id, isActive);
            return {
                message: 'vertical fetched successfully',
                data: vertical
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(
                error.message ?? 'Error fetching vertical',
                HttpStatus.INTERNAL_SERVER_ERROR
            )
        }
    }

    @Put(':id')
    @Policy(Policies.servicesVerticalEditVertical)
    @UseGuards(AuthzGuard)
    async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateVerticalDto: UpdateVerticalDto) {
        try {
            const Vertical = await this.verticalsServices.update(id, updateVerticalDto);
            return {
                message: 'Vertlical successfully',
                data: Vertical
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(
                error.message ?? 'Error updating vertical',
                HttpStatus.INTERNAL_SERVER_ERROR
            )
        }
    }


    @Put(':id/activate')
    @Policy(Policies.servicesVerticalActivateVertical)
    @UseGuards(AuthzGuard)
    async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
        try {
            const activatedVertical = await this.verticalsServices.updateActivate(id, true);

            if (activatedVertical == null) {
                throw new HttpException('Can\'t find Vertical or already activated.', HttpStatus.BAD_REQUEST)
            }

            return {
                message: 'Vertical activated successfully',
                data: activatedVertical
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(
                error.message ?? 'Error activating vertical',
                HttpStatus.INTERNAL_SERVER_ERROR
            )
        }
    }


    @Delete(':id/deactivate')
    @Policy(Policies.servicesVerticalDeactivateVertical)
    @UseGuards(AuthzGuard)
    async remove(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
        try {
            const deletedVertical = await this.verticalsServices.updateActivate(id, false);

            if (deletedVertical == null) {
                throw new HttpException('Can\'t find Vertical or already deactivated.', HttpStatus.BAD_REQUEST)
            }

            return {
                message: 'Vertical deactivated successfully',
                data: deletedVertical
            }
        } catch (error) {
            Logger.error(error)

            if (error instanceof HttpException) throw error;
            throw new HttpException(
                error.message ?? 'Error deactivating vertical',
                HttpStatus.INTERNAL_SERVER_ERROR
            )
        }
    }
}



