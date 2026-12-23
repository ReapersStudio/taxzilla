import { Body, Controller, Delete, Get, HttpException, HttpStatus, Logger, Param, Post, Put, Query, UseGuards } from '@nestjs/common';
import { BranchesService } from '../service/branches.service';
import { CreateBranchDto } from '../dto/create-branch.dto';
import { UpdateBranchDto } from '../dto/update-branch.dto';
import { Types } from 'mongoose';
import { ParseObjectIdPipe } from 'libs/shared/src/pipe/parse-object-id.pipe';
import { AuthzGuard, AuthnGuard, Policy, Policies, Routes } from '@app/shared';
import { GetBranchesDto } from '../dto/get-branches.dto';

@Controller(Routes.branches)
@UseGuards(AuthnGuard)
export class BranchesController {
  constructor(private readonly branchService: BranchesService) { }

  @Post()
  @Policy(Policies.organizationBranchCreateBranch)
  @UseGuards(AuthzGuard)
  async create(@Body() createBranchDto: CreateBranchDto) {
    try {
      const createdBranch = await this.branchService.create(createBranchDto);
      return {
        message: 'Branch created successfully',
        data: createdBranch
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating branch',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get()
  @Policy(Policies.organizationBranchViewBranches)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getBranchesDto: GetBranchesDto) {
    try {
      const branches = await this.branchService.findAll(getBranchesDto);
      return {
        message: 'Branches fetched successfully',
        data: branches
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating branch',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.organizationBranchViewBranches)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
    try {
      const branch = await this.branchService.findOne(id, isActive);
      return {
        message: 'Branch fetched successfully',
        data: branch
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating branch',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Put(':id')
  @Policy(Policies.organizationBranchEditBranch)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateBranchDto: UpdateBranchDto) {
    try {
      const branch = await this.branchService.update(id, updateBranchDto);
      return {
        message: 'Branch updated successfully',
        data: branch
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating branch', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/activate')
  @Policy(Policies.organizationBranchActivateBranch)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedBranch = await this.branchService.updateActivate(id, true);

      if (activatedBranch == null) {
        throw new HttpException('Can\'t find branches or already activated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Branch activated successfully',
        data: activatedBranch
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activating branch',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.organizationBranchDeactivateBranch)
  @UseGuards(AuthzGuard)
  async deactivate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deletedBranch = await this.branchService.updateActivate(id, false);

      if (deletedBranch == null) {
        throw new HttpException('Can\'t find branches or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Branch deactivated successfully',
        data: deletedBranch
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating branch',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}