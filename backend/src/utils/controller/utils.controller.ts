import { Controller, Post, Body, Logger, HttpException, HttpStatus } from '@nestjs/common';
import { UtilsService } from '../service/utils.service';
import { CalculateRecurrenceDto } from '../dto/calculate-recurrence.dto';
import { Routes } from '@app/shared';

@Controller(Routes.utils)
export class UtilsController {
  constructor(private readonly utilsService: UtilsService) { }

  @Post('calculate-recurrence')
  calculateRecurrence(@Body() calculateRecurrenceDto: CalculateRecurrenceDto) {
    try {
      const dates = this.utilsService.calculateRecurrence(calculateRecurrenceDto);
      return {
        message: 'Recurrence calculated successfully',
        data: dates
      }
    } catch (error) {
      Logger.error(error);
      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error calculating recurrence',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
