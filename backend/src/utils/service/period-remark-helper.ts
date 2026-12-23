import { RecurrencePeriodType, RecurrenceForPeriod } from "@app/shared/model/enum/recurrence-period.enum";
import { DateTime } from "luxon";
import { RecurPeriod } from "src/services/entities/recur-period.schema";

export class PeriodRemarkHelper {

  /**
   * Generate period remark based on recurPeriod configuration and job start date
   * 
   * @param recurPeriod The recurrence period configuration from service
   * @param startDate The job start date
   * @returns The formatted period remark string
   */
  static generatePeriodRemark(recurPeriod: RecurPeriod, startDate: DateTime): string {
    if (!recurPeriod?.period || !recurPeriod?.type) {
      return '';
    }

    const type = recurPeriod.type;
    const period = recurPeriod.period;

    switch (period) {
      case RecurrenceForPeriod.month:
        return this.generateMonthRemark(startDate, type);
      
      case RecurrenceForPeriod.quarter:
        return this.generateQuarterRemark(startDate, type);
      
      case RecurrenceForPeriod.quarterMonth:
        return this.generateQuarterMonthRemark(startDate, type);
      
      case RecurrenceForPeriod.halfYear:
        return this.generateHalfYearRemark(startDate, type);
      
      case RecurrenceForPeriod.year:
        return this.generateYearRemark(startDate, type);
      
      case RecurrenceForPeriod.financialYear:
        return this.generateFinancialYearRemark(startDate, type);
      
      case RecurrenceForPeriod.fyQuarter:
        return this.generateFYQuarterRemark(startDate, type);
      
      case RecurrenceForPeriod.fyQuarterMonth:
        return this.generateFYQuarterMonthRemark(startDate, type);
      
      case RecurrenceForPeriod.assessmentYear:
        return this.generateAssessmentYearRemark(startDate, type);
      
      default:
        return '';
    }
  }

  /**
   * Generate month remark (e.g., "Dec-24", "Jan-25")
   */
  private static generateMonthRemark(startDate: DateTime, type: string): string {
    let targetDate = startDate;
    
    switch (type) {
      case RecurrencePeriodType.previous:
        targetDate = startDate.minus({ months: 1 });
        break;
      case RecurrencePeriodType.next:
        targetDate = startDate.plus({ months: 1 });
        break;
      case RecurrencePeriodType.current:
      default:
        // Use current month
        break;
    }
    
    return targetDate.toFormat('MMM-yy');
  }

  /**
   * Generate quarter remark (e.g., "Q1 2025", "Q4 2024")
   */
  private static generateQuarterRemark(startDate: DateTime, type: string): string {
    let targetDate = startDate;
    
    switch (type) {
      case RecurrencePeriodType.previous:
        targetDate = startDate.minus({ quarters: 1 });
        break;
      case RecurrencePeriodType.next:
        targetDate = startDate.plus({ quarters: 1 });
        break;
      case RecurrencePeriodType.current:
      default:
        // Use current quarter
        break;
    }
    
    const quarter = Math.ceil(targetDate.month / 3);
    return `Q${quarter} ${targetDate.year}`;
  }

  /**
   * Generate quarter month remark (e.g., "Jan-Mar 2025", "Oct-Dec 2024")
   */
  private static generateQuarterMonthRemark(startDate: DateTime, type: string): string {
    let targetDate = startDate;
    
    switch (type) {
      case RecurrencePeriodType.previous:
        targetDate = startDate.minus({ quarters: 1 });
        break;
      case RecurrencePeriodType.next:
        targetDate = startDate.plus({ quarters: 1 });
        break;
      case RecurrencePeriodType.current:
      default:
        // Use current quarter
        break;
    }
    
    const quarter = Math.ceil(targetDate.month / 3);
    const startMonth = (quarter - 1) * 3 + 1;
    const endMonth = quarter * 3;
    
    const startMonthName = DateTime.fromObject({ month: startMonth }).toFormat('MMM');
    const endMonthName = DateTime.fromObject({ month: endMonth }).toFormat('MMM');
    
    return `${startMonthName}-${endMonthName} ${targetDate.year}`;
  }

  /**
   * Generate half year remark (e.g., "H1 2025", "H2 2024")
   */
  private static generateHalfYearRemark(startDate: DateTime, type: string): string {
    let targetDate = startDate;
    
    switch (type) {
      case RecurrencePeriodType.previous:
        targetDate = startDate.minus({ months: 6 });
        break;
      case RecurrencePeriodType.next:
        targetDate = startDate.plus({ months: 6 });
        break;
      case RecurrencePeriodType.current:
      default:
        // Use current half year
        break;
    }
    
    const halfYear = targetDate.month <= 6 ? 1 : 2;
    return `H${halfYear} ${targetDate.year}`;
  }

  /**
   * Generate year remark (e.g., "2025", "2024")
   */
  private static generateYearRemark(startDate: DateTime, type: string): string {
    let targetDate = startDate;
    
    switch (type) {
      case RecurrencePeriodType.previous:
        targetDate = startDate.minus({ years: 1 });
        break;
      case RecurrencePeriodType.next:
        targetDate = startDate.plus({ years: 1 });
        break;
      case RecurrencePeriodType.current:
      default:
        // Use current year
        break;
    }
    
    return targetDate.year.toString();
  }

  /**
   * Generate financial year remark (e.g., "FY2025-26", "FY2024-25")
   * Financial year starts from April 1st
   */
  private static generateFinancialYearRemark(startDate: DateTime, type: string): string {
    let fyStartYear: number;
    
    // Determine the financial year based on the date
    if (startDate.month >= 4) {
      // April onwards is current FY
      fyStartYear = startDate.year;
    } else {
      // Jan-Mar is previous calendar year's FY
      fyStartYear = startDate.year - 1;
    }
    
    switch (type) {
      case RecurrencePeriodType.previous:
        fyStartYear -= 1;
        break;
      case RecurrencePeriodType.next:
        fyStartYear += 1;
        break;
      case RecurrencePeriodType.current:
      default:
        // Use current FY
        break;
    }
    
    const fyEndYear = fyStartYear + 1;
    return `FY${fyStartYear}-${fyEndYear.toString().slice(-2)}`;
  }

  /**
   * Generate FY quarter remark (e.g., "Q1 FY2025-26", "Q4 FY2024-25")
   */
  private static generateFYQuarterRemark(startDate: DateTime, type: string): string {
    let targetDate = startDate;
    
    switch (type) {
      case RecurrencePeriodType.previous:
        targetDate = startDate.minus({ quarters: 1 });
        break;
      case RecurrencePeriodType.next:
        targetDate = startDate.plus({ quarters: 1 });
        break;
      case RecurrencePeriodType.current:
      default:
        // Use current quarter
        break;
    }
    
    // Calculate FY quarter (April-March)
    let fyMonth = targetDate.month >= 4 ? targetDate.month - 3 : targetDate.month + 9;
    const fyQuarter = Math.ceil(fyMonth / 3);
    
    // Get FY year
    let fyStartYear: number;
    if (targetDate.month >= 4) {
      fyStartYear = targetDate.year;
    } else {
      fyStartYear = targetDate.year - 1;
    }
    
    const fyEndYear = fyStartYear + 1;
    return `Q${fyQuarter} FY${fyStartYear}-${fyEndYear.toString().slice(-2)}`;
  }

  /**
   * Generate FY quarter month remark (e.g., "APR-JUN FY2025-26", "JAN-MAR FY2024-25")
   */
  private static generateFYQuarterMonthRemark(startDate: DateTime, type: string): string {
    let targetDate = startDate;
    
    switch (type) {
      case RecurrencePeriodType.previous:
        targetDate = startDate.minus({ quarters: 1 });
        break;
      case RecurrencePeriodType.next:
        targetDate = startDate.plus({ quarters: 1 });
        break;
      case RecurrencePeriodType.current:
      default:
        // Use current quarter
        break;
    }
    
    // Calculate FY quarter (April-March)
    let fyMonth = targetDate.month >= 4 ? targetDate.month - 3 : targetDate.month + 9;
    const fyQuarter = Math.ceil(fyMonth / 3);
    
    // Get FY quarter months
    const quarterMonths = [
      ['APR', 'JUN'], // Q1
      ['JUL', 'SEP'], // Q2
      ['OCT', 'DEC'], // Q3
      ['JAN', 'MAR']  // Q4
    ];
    
    const [startMonth, endMonth] = quarterMonths[fyQuarter - 1];
    
    // Get FY year
    let fyStartYear: number;
    if (targetDate.month >= 4) {
      fyStartYear = targetDate.year;
    } else {
      fyStartYear = targetDate.year - 1;
    }
    
    const fyEndYear = fyStartYear + 1;
    return `${startMonth}-${endMonth} FY${fyStartYear}-${fyEndYear.toString().slice(-2)}`;
  }

  /**
   * Generate assessment year remark (e.g., "AY 2025-26", "AY 2024-25")
   * Assessment year is same as financial year
   */
  private static generateAssessmentYearRemark(startDate: DateTime, type: string): string {
    const fyRemark = this.generateFinancialYearRemark(startDate, type);
    return fyRemark.replace('FY', 'AY ');
  }
}
