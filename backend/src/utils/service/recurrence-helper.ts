import { Recurrence } from "@app/shared/model/schema/recurrence.schema";
import { RecurrenceForPeriod } from "@app/shared/model/enum/recurrence-period.enum";
import { RecurrenceType } from "@app/shared/model/enum/recurrence-type.enum";
import { Logger } from "@nestjs/common";
import { DateTime, WeekdayNumbers } from "luxon";

export class RecurrenceHelper {

    static getNextOccurrence(recurrence: Recurrence, lastOccurrence: DateTime): DateTime {
        Logger.log(`Generating next occurrence for ${lastOccurrence} and ${JSON.stringify(recurrence)}`, RecurrenceHelper.name);
        switch (recurrence.type) {
            case RecurrenceType.DAILY:
                if (recurrence.interval) {
                    return lastOccurrence.plus({ days: recurrence.interval });
                }
                return lastOccurrence.plus({ days: 1 });
            case RecurrenceType.WEEKLY:
                if (recurrence.interval) {
                    return lastOccurrence.plus({ weeks: recurrence.interval });
                } else if (recurrence.dayOfWeek) {
                    const currentDayOfWeek = lastOccurrence.weekday;
                    const nextDayOfWeek = recurrence.dayOfWeek.find(day => day > currentDayOfWeek) ?? recurrence.dayOfWeek[0];
                    return lastOccurrence.plus({ days: currentDayOfWeek === nextDayOfWeek ? 7 : (7 - currentDayOfWeek + nextDayOfWeek) % 7 });
                }
                return lastOccurrence.plus({ weeks: 1 });
            case RecurrenceType.MONTHLY:
                if (recurrence.interval) {
                    return lastOccurrence.plus({ months: recurrence.interval }).set({ day: recurrence.dayOfMonth });
                }
                return lastOccurrence.plus({ months: 1 }).set({ day: recurrence.dayOfMonth });
            case RecurrenceType.QUARTERLY:
                // Find that month of the current occurrences quarter.
                //  First or Second or Third month of the quarter.
                //  * If 1 then Jan, Apr, July, Oct,
                //  * If 2 then Feb, May, Aug, Nov,
                //  * If 3 then Mar, Jun, Sep, Dec
                if (recurrence.monthOfQuarter) {
                    // 1. Find the current quarter
                    const currentQuarter = Math.ceil(lastOccurrence.month / 3);
                    const targetMonthOfQuarter = currentQuarter * 3 + recurrence.monthOfQuarter;
                    const targetMonth = lastOccurrence.set({ month: targetMonthOfQuarter });
                    const maxPossibleDay = (targetMonth.daysInMonth ?? 0) >= (recurrence.dayOfMonth ?? 32) ? recurrence.dayOfMonth : targetMonth.daysInMonth;
                    const targetDay = targetMonth.set({ day: maxPossibleDay });
                    return targetDay;
                }
                if (recurrence.interval) {
                    return lastOccurrence.plus({ months: recurrence.interval * 3 });
                }

                return lastOccurrence.plus({ months: 3 }).set({ day: recurrence.dayOfMonth });
            case RecurrenceType.HALFYEARLY:
                if (recurrence.monthOfHalfYearly) {
                    // 1. Find the current half year
                    const currentHalfYear = Math.ceil(lastOccurrence.month / 6);
                    const targetMonthOfHalfYearly = currentHalfYear * 6 + recurrence.monthOfHalfYearly;
                    const targetMonth = lastOccurrence.set({ month: targetMonthOfHalfYearly });
                    const maxPossibleDay = (targetMonth.daysInMonth ?? 0) >= (recurrence.dayOfMonth ?? 32) ? recurrence.dayOfMonth : targetMonth.daysInMonth;
                    const targetDay = targetMonth.set({ day: maxPossibleDay });
                    return targetDay;
                }
                if (recurrence.interval) {
                    return lastOccurrence.plus({ months: recurrence.interval * 6 });
                }
                return lastOccurrence.plus({ months: 6 }).set({ day: recurrence.dayOfMonth });
            case RecurrenceType.YEARLY:
                if (recurrence.monthOfYear && recurrence.dayOfMonth) {
                    const targetMonth = lastOccurrence.plus({ years: 1 }).set({ month: recurrence.monthOfYear });
                    const maxPossibleDay = (targetMonth.daysInMonth ?? 0) >= recurrence.dayOfMonth ? recurrence.dayOfMonth : targetMonth.daysInMonth;
                    const targetDay = targetMonth.set({ day: maxPossibleDay });
                    return targetDay;
                } else if (recurrence.monthOfYear && recurrence.weekOfMonth && recurrence.dayOfWeek) {
                    // Specific day of a month
                    const targetMonth = lastOccurrence.plus({ years: 1 }).set({ month: recurrence.monthOfYear });
                    const weekStart = targetMonth.startOf('week');
                    console.log(`Week start ${weekStart}`);
                    const targetDay = weekStart.plus({ weeks: recurrence.weekOfMonth - 1 }).set({ weekday: recurrence.dayOfWeek[0] as WeekdayNumbers });
                    return targetDay;
                } else if (recurrence.dayOfYear) {
                    return lastOccurrence.plus({ years: 1 }).set({ ordinal: recurrence.dayOfYear });
                } else if (recurrence.interval) {
                    return lastOccurrence.plus({ years: recurrence.interval });
                } else {
                    console.log(`Recurrence: ${recurrence}`);
                    throw new Error('Invalid yearly recurrence configuration');
                }
            default:
                throw new Error('Invalid recurrence type');
        }
    }


    static generateDueDate(dueRecurrence: Recurrence, startDate: DateTime): DateTime {
        if (dueRecurrence.day) {
            return DateTime.fromJSDate(dueRecurrence.day);
        } else if (dueRecurrence.interval) {
            switch (dueRecurrence.type) {
                case RecurrenceType.DAILY:
                    return startDate.plus({ days: dueRecurrence.interval });
                case RecurrenceType.WEEKLY:
                    return startDate.plus({ weeks: dueRecurrence.interval });
                case RecurrenceType.MONTHLY:
                    return startDate.plus({ months: dueRecurrence.interval });
                case RecurrenceType.QUARTERLY:
                    return startDate.plus({ months: dueRecurrence.interval * 3 });
                case RecurrenceType.HALFYEARLY:
                    return startDate.plus({ months: dueRecurrence.interval * 6 });
                case RecurrenceType.YEARLY:
                    return startDate.plus({ years: dueRecurrence.interval });
                default:
                    throw new Error('Invalid recurrence type');
            }
        } else {
            switch (dueRecurrence.type) {
                case RecurrenceType.DAILY:
                    return startDate;
                case RecurrenceType.WEEKLY:
                    // handle two cases not find different day 
                    return startDate.set({ weekday: dueRecurrence.dayOfWeek![0] as WeekdayNumbers });
                case RecurrenceType.MONTHLY:
                    let targetday = startDate.set({ day: dueRecurrence.dayOfMonth });
                    if (!targetday.isValid) {
                        targetday = startDate.endOf('month');
                    }
                    return targetday;
                case RecurrenceType.QUARTERLY:
                    if (dueRecurrence.monthOfQuarter) {
                        // 1. Find the current quarter
                        const currentQuarter = Math.floor(startDate.month / 3);
                        const targetMonthOfQuarter = currentQuarter * 3 + dueRecurrence.monthOfQuarter;
                        const targetMonth = startDate.set({ month: targetMonthOfQuarter });
                        const maxPossibleDay = (targetMonth.daysInMonth ?? 0) >= (dueRecurrence.dayOfMonth ?? 32) ? dueRecurrence.dayOfMonth : targetMonth.daysInMonth;
                        console.log(`Max possible day ${maxPossibleDay}.`)
                        const targetDay = targetMonth.set({ day: maxPossibleDay });
                        return targetDay;

                    }
                    const maxPossibleDayInQuarter = (startDate.daysInMonth ?? 0) >= (dueRecurrence.dayOfMonth ?? 32) ? dueRecurrence.dayOfMonth : startDate.daysInMonth;
                    return startDate.set({ day: maxPossibleDayInQuarter });

                case RecurrenceType.HALFYEARLY:
                    if (dueRecurrence.monthOfHalfYearly) {
                        // 1. Find the current half yearly
                        const currentHalfYearly = Math.floor(startDate.month / 6);
                        const targetMonthOfHalfYearly = currentHalfYearly * 6 + dueRecurrence.monthOfHalfYearly;
                        const targetMonth = startDate.set({ month: targetMonthOfHalfYearly });
                        const maxPossibleDay = (targetMonth.daysInMonth ?? 0) >= (dueRecurrence.dayOfMonth ?? 32) ? dueRecurrence.dayOfMonth : targetMonth.daysInMonth;
                        const targetDay = targetMonth.set({ day: maxPossibleDay });
                        return targetDay;
                    }
                    const maxPossibleDayInHalfYearly = (startDate.daysInMonth ?? 0) >= (dueRecurrence.dayOfMonth ?? 32) ? dueRecurrence.dayOfMonth : startDate.daysInMonth;
                    return startDate.set({ day: maxPossibleDayInHalfYearly });
                case RecurrenceType.YEARLY:
                    if (dueRecurrence.monthOfYear && dueRecurrence.dayOfMonth) {
                        const targetMonth = startDate.set({ month: dueRecurrence.monthOfYear });
                        const maxPossibleDay = (targetMonth.daysInMonth ?? 0) >= dueRecurrence.dayOfMonth ? dueRecurrence.dayOfMonth : targetMonth.daysInMonth;
                        const targetDay = targetMonth.set({ day: maxPossibleDay });
                        return targetDay;
                    } else if (dueRecurrence.monthOfYear && dueRecurrence.weekOfMonth && dueRecurrence.dayOfWeek) {
                        // Specific day of a month
                        const targetMonth = startDate.set({ month: dueRecurrence.monthOfYear });
                        const weekStart = targetMonth.startOf('week');
                        const targetDay = weekStart.plus({ weeks: dueRecurrence.weekOfMonth - 1 }).set({ weekday: dueRecurrence.dayOfWeek[0] as WeekdayNumbers });
                        return targetDay;
                    } else if (dueRecurrence.dayOfYear) {
                        return startDate.set({ ordinal: dueRecurrence.dayOfYear });
                    } else if (dueRecurrence.interval) {
                        return startDate.plus({ year: dueRecurrence.interval })
                    } else {
                        Logger.log(`Due Recurrence: ${JSON.stringify(dueRecurrence)}`);
                        throw new Error('Invalid yearly recurrence configuration');
                    }
                default:
                    throw new Error('Invalid recurrence type');
            }
        }
    }

    /// Current occurrence finder
    static getCurrentOccurrence(recurrence: Recurrence, startDate: DateTime): DateTime {

        let currentOccurrence: DateTime<true> = startDate;
        // if (recurrence.recurrenceForPeriod === RecurrenceForPeriod.previous) {
        //     currentOccurrence = RecurrenceHelper.getNextOccurrence(recurrence, startDate);
        // } else {

        if (recurrence.interval) {
            return startDate;
        }
        else {

            // Check if dayOfWeek exists in startDate week
            if (recurrence.type === RecurrenceType.WEEKLY) {
                const currentDayOfWeek = startDate.weekday;
                const nextDayOfWeek = recurrence.dayOfWeek!.find(day => day >= currentDayOfWeek) ?? recurrence.dayOfWeek![0];
                currentOccurrence = startDate.plus({ days: (7 - currentDayOfWeek + nextDayOfWeek) % 7 });
            }

            // Check if dayOfMonth exists in startDate month
            if (recurrence.type === RecurrenceType.MONTHLY) {
                currentOccurrence = currentOccurrence.set({ day: recurrence.dayOfMonth });
                if (!currentOccurrence.isValid) {
                    currentOccurrence = startDate.endOf('month');
                }
            }


            if (recurrence.type === RecurrenceType.QUARTERLY) {
                if (recurrence.monthOfQuarter) {
                    // Find the current quarter
                    const currentQuarter = Math.floor(startDate.month / 3);
                    const targetMonthOfCurrentQuarter = currentQuarter * 3 + recurrence.monthOfQuarter;
                    currentOccurrence = currentOccurrence.set({ month: targetMonthOfCurrentQuarter, day: recurrence.dayOfMonth });
                } else {
                    currentOccurrence = currentOccurrence.set({ day: recurrence.dayOfMonth });
                }
                if (!currentOccurrence.isValid) {
                    currentOccurrence = startDate.endOf('month');
                }
            }


            if (recurrence.type === RecurrenceType.HALFYEARLY) {
                if (recurrence.monthOfHalfYearly && recurrence.dayOfMonth) {
                    // Find the current half yearly
                    const currentHalfYearly = Math.floor(startDate.month / 6);
                    const targetMonthOfCurrentHalfYearly = currentHalfYearly * 6 + recurrence.monthOfHalfYearly;
                    currentOccurrence = currentOccurrence.set({ month: targetMonthOfCurrentHalfYearly, day: recurrence.dayOfMonth });
                } else {
                    currentOccurrence = currentOccurrence.set({ day: recurrence.dayOfMonth });
                }
                if (!currentOccurrence.isValid) {
                    currentOccurrence = startDate.endOf('month');
                }
            }


            if (recurrence.type === RecurrenceType.YEARLY) {
                if (recurrence.dayOfMonth && recurrence.monthOfYear) {
                    currentOccurrence = currentOccurrence.set({ day: recurrence.dayOfMonth, month: recurrence.monthOfYear });
                    if (currentOccurrence < startDate) {
                        currentOccurrence = currentOccurrence.plus({ year: 1 });
                    }
                    if (!currentOccurrence.isValid) {
                        currentOccurrence = startDate.endOf('month');
                    }
                }
                else if (recurrence.monthOfYear && recurrence.weekOfMonth && recurrence.dayOfWeek) {
                    let targetMonth = currentOccurrence.set({ month: recurrence.monthOfYear, day: 1 });
                    let firstDayOfMonth = targetMonth.startOf('month');
                    let firstWeekday = firstDayOfMonth.set({ weekday: recurrence.dayOfWeek[0] as WeekdayNumbers });

                    if (firstWeekday < firstDayOfMonth) {
                        firstWeekday = firstWeekday.plus({ weeks: 1 });
                    }
                    currentOccurrence = firstWeekday.plus({ weeks: recurrence.weekOfMonth - 1 });
                    if (currentOccurrence < startDate) {
                        currentOccurrence = currentOccurrence.plus({ years: 1 });
                    }
                    else if (recurrence.dayOfYear) {
                        currentOccurrence = currentOccurrence.set({ ordinal: recurrence.dayOfYear });
                        if (currentOccurrence < startDate) {
                            currentOccurrence = currentOccurrence.plus({ years: 1 });
                        }
                    }
                }
            }

        }
        // }
        return currentOccurrence;
    }

    static generateOccurrences(recurrence: Recurrence, startDate: DateTime, endDate: DateTime): DateTime[] {
        const occurrences: DateTime[] = [];
        let currentOccurrence: DateTime<true> = this.getCurrentOccurrence(recurrence, startDate);

        // console.log(`Initial Current occurrence ${currentOccurrence}`);

        // If recurrence period is current then calculate nextOccurrence until endDate else calculate untile the next occurrence of endDate.
        while (currentOccurrence <= endDate) {
            occurrences.push(currentOccurrence);
            currentOccurrence = RecurrenceHelper.getNextOccurrence(recurrence, currentOccurrence);
            // console.log(`Calculated Current occurrence ${currentOccurrence}`);
        }

        // console.log(`Current Occurrence ${currentOccurrence} and End Date: ${endDate}`)

        // if (recurrence.recurrenceForPeriod === RecurrenceForPeriod.previous) {
        //     occurrences.push(currentOccurrence);
        // }

        return occurrences;
    }

    test() {
        const recurrence: Recurrence = { type: RecurrenceType.QUARTERLY, dayOfMonth: 1 };
        const dueRecurrence: Recurrence = { type: RecurrenceType.QUARTERLY, dayOfMonth: 31 };

        const startDate = DateTime.fromISO('2024-09-01');
        const endDate = DateTime.fromISO('2025-08-31');

        const recurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
        const dueDate = RecurrenceHelper.generateDueDate(dueRecurrence, recurrences[0]);
        console.log(`Recurring Date ${recurrences[0].toISODate()} Due At:  ${dueDate.toISODate()}`);

        for (const recurDate of recurrences) {
            const dueDate = RecurrenceHelper.generateDueDate(dueRecurrence, recurDate);
            console.log(`Recurring Date ${recurDate.toISODate()} Due At:  ${dueDate.toISODate()}`);
        }

    }

}