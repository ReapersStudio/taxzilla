import { BadRequestException, Injectable, Logger } from '@nestjs/common';
import { CalculateRecurrenceDto } from '../dto/calculate-recurrence.dto';
import { RecurrenceHelper } from 'src/utils/service/recurrence-helper';
import { DateTime } from 'luxon';

@Injectable()
export class UtilsService {

    calculateRecurrence(calculateRecurrenceDto: CalculateRecurrenceDto) {

        try {

            const startAt = DateTime.fromJSDate(calculateRecurrenceDto.startDate);
            const endAt = DateTime.fromJSDate(calculateRecurrenceDto.endDate);

            const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(calculateRecurrenceDto.recurrence, startAt);

            const occurrences = RecurrenceHelper.generateOccurrences(calculateRecurrenceDto.recurrence, startAt, endAt);

            const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(calculateRecurrenceDto.recurrence, occurrence));

            const dueDate = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(calculateRecurrenceDto.dueRecurrence, occurrence));

            return {
                currentOccurrence, occurrences, nextOccurrences, dueDate
            };

        }
        catch (error) {
            throw new BadRequestException(error.message);
        }
    }
}
