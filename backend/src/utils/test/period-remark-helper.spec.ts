import { DateTime } from 'luxon';
import { PeriodRemarkHelper } from '../service/period-remark-helper';

describe('PeriodRemarkHelper', () => {
  
  describe('generatePeriodRemark', () => {
    
    it('should generate correct month remark for previous type', () => {
      const recurPeriod = {
        type: "previous",
        period: "month"
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 1, day: 1 });
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Dec-24');
    });

    it('should generate correct financial year remark for current type', () => {
      const recurPeriod = {
        type: "current",
        period: "financialYear"
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 4, day: 1 });
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('FY2025-26');
    });

    it('should generate correct quarter remark for current type', () => {
      const recurPeriod = {
        type: "current",
        period: "quarter"
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 1, day: 1 });
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Q1 2025');
    });

    it('should generate correct quarter month remark for current type', () => {
      const recurPeriod = {
        type: "current",
        period: "quarterMonth"
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 2, day: 15 });
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Jan-Mar 2025');
    });

    it('should generate correct FY quarter remark for current type', () => {
      const recurPeriod = {
        type: "current",
        period: "fyQuarter"
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 4, day: 1 });
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Q1 FY2025-26');
    });

    it('should generate correct FY quarter month remark for current type', () => {
      const recurPeriod = {
        type: "current",
        period: "fyQuarterMonth"
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 5, day: 15 });
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('APR-JUN FY2025-26');
    });

    it('should generate correct assessment year remark for current type', () => {
      const recurPeriod = {
        type: "current",
        period: "assessmentYear"
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 4, day: 1 });
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('AY 2025-26');
    });

    it('should generate correct year remark for current type', () => {
      const recurPeriod = {
        type: "current",
        period: "year"
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 6, day: 15 });
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('2025');
    });

    it('should generate correct half year remark for previous type', () => {
      const recurPeriod = {
        type: "previous",
        period: "halfYear"
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 8, day: 15 });
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('H1 2025');
    });

    it('should generate correct next month remark for next type', () => {
      const recurPeriod = {
        type: "next",
        period: "month"
      };
      const startDate = DateTime.fromObject({ year: 2024, month: 12, day: 15 });
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Jan-25');
    });

    it('should return empty string for missing period or type', () => {
      const recurPeriod = {
        type: "current"
        // period is missing
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 1, day: 1 });
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('');
    });

    it('should handle financial year crossing calendar year correctly', () => {
      const recurPeriod = {
        type: "current",
        period: "financialYear"
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 1, day: 15 }); // Jan 2025 is in FY2024-25
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('FY2024-25');
    });

    it('should handle FY quarter correctly for Q4 (Jan-Mar)', () => {
      const recurPeriod = {
        type: "current",
        period: "fyQuarter"
      };
      const startDate = DateTime.fromObject({ year: 2025, month: 2, day: 15 }); // Feb 2025 is Q4 of FY2024-25
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Q4 FY2024-25');
    });

  });

  describe('Month Period Edge Cases', () => {
    
    it('should handle leap year February correctly for previous month', () => {
      const recurPeriod = { type: "previous", period: "month" };
      const startDate = DateTime.fromObject({ year: 2024, month: 3, day: 1 }); // March 2024, previous is Feb (leap year)
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Feb-24');
    });

    it('should handle year boundary for next month', () => {
      const recurPeriod = { type: "next", period: "month" };
      const startDate = DateTime.fromObject({ year: 2024, month: 12, day: 31 }); // Dec 2024, next is Jan 2025
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Jan-25');
    });

    it('should handle year boundary for previous month', () => {
      const recurPeriod = { type: "previous", period: "month" };
      const startDate = DateTime.fromObject({ year: 2025, month: 1, day: 1 }); // Jan 2025, previous is Dec 2024
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Dec-24');
    });

  });

  describe('Quarter Period Edge Cases', () => {
    
    it('should handle Q1 boundaries correctly', () => {
      const recurPeriod = { type: "current", period: "quarter" };
      
      // January (Q1)
      let result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 1, day: 1 }));
      expect(result).toBe('Q1 2025');
      
      // March (Q1)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 3, day: 31 }));
      expect(result).toBe('Q1 2025');
    });

    it('should handle Q4 to Q1 transition for next quarter', () => {
      const recurPeriod = { type: "next", period: "quarter" };
      const startDate = DateTime.fromObject({ year: 2024, month: 12, day: 15 }); // Q4 2024, next is Q1 2025
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Q1 2025');
    });

    it('should handle Q1 to Q4 transition for previous quarter', () => {
      const recurPeriod = { type: "previous", period: "quarter" };
      const startDate = DateTime.fromObject({ year: 2025, month: 1, day: 15 }); // Q1 2025, previous is Q4 2024
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Q4 2024');
    });

  });

  describe('Quarter Month Period Edge Cases', () => {
    
    it('should handle all quarters correctly', () => {
      const recurPeriod = { type: "current", period: "quarterMonth" };
      
      // Q1 (Jan-Mar)
      let result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 2, day: 15 }));
      expect(result).toBe('Jan-Mar 2025');
      
      // Q2 (Apr-Jun)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 5, day: 15 }));
      expect(result).toBe('Apr-Jun 2025');
      
      // Q3 (Jul-Sep)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 8, day: 15 }));
      expect(result).toBe('Jul-Sep 2025');
      
      // Q4 (Oct-Dec)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 11, day: 15 }));
      expect(result).toBe('Oct-Dec 2025');
    });

    it('should handle quarter boundaries for previous quarter month', () => {
      const recurPeriod = { type: "previous", period: "quarterMonth" };
      const startDate = DateTime.fromObject({ year: 2025, month: 4, day: 1 }); // Q2 2025, previous is Q1
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, startDate);
      expect(result).toBe('Jan-Mar 2025');
    });

  });

  describe('Financial Year Edge Cases', () => {
    
    it('should handle FY boundary dates correctly', () => {
      const recurPeriod = { type: "current", period: "financialYear" };
      
      // March 31st (last day of FY2024-25)
      let result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 3, day: 31 }));
      expect(result).toBe('FY2024-25');
      
      // April 1st (first day of FY2025-26)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 4, day: 1 }));
      expect(result).toBe('FY2025-26');
    });

    it('should handle FY transitions for previous/next', () => {
      const startDate = DateTime.fromObject({ year: 2025, month: 6, day: 15 }); // FY2025-26
      
      // Previous FY
      let result = PeriodRemarkHelper.generatePeriodRemark({ type: "previous", period: "financialYear" } as any, startDate);
      expect(result).toBe('FY2024-25');
      
      // Next FY
      result = PeriodRemarkHelper.generatePeriodRemark({ type: "next", period: "financialYear" } as any, startDate);
      expect(result).toBe('FY2026-27');
    });

  });

  describe('FY Quarter Edge Cases', () => {
    
    it('should handle all FY quarters correctly', () => {
      const recurPeriod = { type: "current", period: "fyQuarter" };
      
      // Q1 FY (Apr-Jun)
      let result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 5, day: 15 }));
      expect(result).toBe('Q1 FY2025-26');
      
      // Q2 FY (Jul-Sep)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 8, day: 15 }));
      expect(result).toBe('Q2 FY2025-26');
      
      // Q3 FY (Oct-Dec)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 11, day: 15 }));
      expect(result).toBe('Q3 FY2025-26');
      
      // Q4 FY (Jan-Mar of next calendar year)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2026, month: 2, day: 15 }));
      expect(result).toBe('Q4 FY2025-26');
    });

    it('should handle FY quarter boundaries', () => {
      const recurPeriod = { type: "current", period: "fyQuarter" };
      
      // March 31st (last day of Q4 FY2024-25)
      let result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 3, day: 31 }));
      expect(result).toBe('Q4 FY2024-25');
      
      // April 1st (first day of Q1 FY2025-26)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 4, day: 1 }));
      expect(result).toBe('Q1 FY2025-26');
    });

    it('should handle FY quarter transitions for previous/next', () => {
      const startDate = DateTime.fromObject({ year: 2025, month: 4, day: 15 }); // Q1 FY2025-26
      
      // Previous FY quarter (Q4 FY2024-25)
      let result = PeriodRemarkHelper.generatePeriodRemark({ type: "previous", period: "fyQuarter" } as any, startDate);
      expect(result).toBe('Q4 FY2024-25');
      
      // Next FY quarter (Q2 FY2025-26)
      result = PeriodRemarkHelper.generatePeriodRemark({ type: "next", period: "fyQuarter" } as any, startDate);
      expect(result).toBe('Q2 FY2025-26');
    });

  });

  describe('FY Quarter Month Edge Cases', () => {
    
    it('should handle all FY quarter months correctly', () => {
      const recurPeriod = { type: "current", period: "fyQuarterMonth" };
      
      // Q1 FY (APR-JUN)
      let result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 5, day: 15 }));
      expect(result).toBe('APR-JUN FY2025-26');
      
      // Q2 FY (JUL-SEP)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 8, day: 15 }));
      expect(result).toBe('JUL-SEP FY2025-26');
      
      // Q3 FY (OCT-DEC)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 11, day: 15 }));
      expect(result).toBe('OCT-DEC FY2025-26');
      
      // Q4 FY (JAN-MAR of next calendar year)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2026, month: 2, day: 15 }));
      expect(result).toBe('JAN-MAR FY2025-26');
    });

    it('should handle FY quarter month transitions', () => {
      const startDate = DateTime.fromObject({ year: 2025, month: 1, day: 15 }); // Q4 FY2024-25 (JAN-MAR)
      
      // Previous FY quarter month (Q3 FY2024-25: OCT-DEC)
      let result = PeriodRemarkHelper.generatePeriodRemark({ type: "previous", period: "fyQuarterMonth" } as any, startDate);
      expect(result).toBe('OCT-DEC FY2024-25'); 
      
      // Next FY quarter month (Q1 FY2025-26: APR-JUN) 
      result = PeriodRemarkHelper.generatePeriodRemark({ type: "next", period: "fyQuarterMonth" } as any, startDate);
      expect(result).toBe('APR-JUN FY2025-26'); // Next quarter after Q4 FY2024-25 is Q1 FY2025-26
    });

  });

  describe('Half Year Edge Cases', () => {
    
    it('should handle H1/H2 boundaries correctly', () => {
      const recurPeriod = { type: "current", period: "halfYear" };
      
      // H1 (Jan-Jun)
      let result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 3, day: 15 }));
      expect(result).toBe('H1 2025');
      
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 6, day: 30 }));
      expect(result).toBe('H1 2025');
      
      // H2 (Jul-Dec)
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 7, day: 1 }));
      expect(result).toBe('H2 2025');
      
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 12, day: 31 }));
      expect(result).toBe('H2 2025');
    });

    it('should handle half year transitions', () => {
      const startDate = DateTime.fromObject({ year: 2025, month: 8, day: 15 }); // H2 2025
      
      // Previous half year (H1 2025)
      let result = PeriodRemarkHelper.generatePeriodRemark({ type: "previous", period: "halfYear" } as any, startDate);
      expect(result).toBe('H1 2025');
      
      // Next half year (H1 2026)
      result = PeriodRemarkHelper.generatePeriodRemark({ type: "next", period: "halfYear" } as any, startDate);
      expect(result).toBe('H1 2026');
    });

  });

  describe('Year Edge Cases', () => {
    
    it('should handle leap years correctly', () => {
      const recurPeriod = { type: "current", period: "year" };
      
      // Leap year
      let result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2024, month: 2, day: 29 }));
      expect(result).toBe('2024');
      
      // Non-leap year
      result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2025, month: 2, day: 28 }));
      expect(result).toBe('2025');
    });

    it('should handle century transitions', () => {
      const recurPeriod = { type: "current", period: "year" };
      
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.fromObject({ year: 2100, month: 6, day: 15 }));
      expect(result).toBe('2100');
    });

  });

  describe('Assessment Year Edge Cases', () => {
    
    it('should handle AY exactly like FY', () => {
      const startDate = DateTime.fromObject({ year: 2025, month: 4, day: 1 });
      
      // Current AY should match current FY pattern
      let ayResult = PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "assessmentYear" } as any, startDate);
      let fyResult = PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "financialYear" } as any, startDate);
      
      expect(ayResult).toBe('AY 2025-26');
      expect(fyResult).toBe('FY2025-26');
      expect(ayResult.replace('AY ', 'FY')).toBe(fyResult);
    });

    it('should handle AY transitions correctly', () => {
      const startDate = DateTime.fromObject({ year: 2025, month: 2, day: 15 }); // AY2024-25
      
      // Previous AY
      let result = PeriodRemarkHelper.generatePeriodRemark({ type: "previous", period: "assessmentYear" } as any, startDate);
      expect(result).toBe('AY 2023-24');
      
      // Next AY
      result = PeriodRemarkHelper.generatePeriodRemark({ type: "next", period: "assessmentYear" } as any, startDate);
      expect(result).toBe('AY 2025-26');
    });

  });

  describe('Invalid Input Edge Cases', () => {
    
    it('should return empty string for null input', () => {
      const result = PeriodRemarkHelper.generatePeriodRemark(null as any, DateTime.now());
      expect(result).toBe('');
    });

    it('should return empty string for undefined input', () => {
      const result = PeriodRemarkHelper.generatePeriodRemark(undefined as any, DateTime.now());
      expect(result).toBe('');
    });

    it('should return empty string for missing type', () => {
      const recurPeriod = { period: "month" };
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.now());
      expect(result).toBe('');
    });

    it('should return empty string for missing period', () => {
      const recurPeriod = { type: "current" };
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.now());
      expect(result).toBe('');
    });

    it('should return empty string for invalid period', () => {
      const recurPeriod = { type: "current", period: "invalidPeriod" };
      const result = PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, DateTime.now());
      expect(result).toBe('');
    });

    it('should handle invalid date gracefully', () => {
      const recurPeriod = { type: "current", period: "month" };
      const invalidDate = DateTime.fromObject({ year: 2025, month: 13, day: 1 }); // Invalid month
      
      // This should handle invalid dates gracefully - exact behavior may vary
      expect(() => {
        PeriodRemarkHelper.generatePeriodRemark(recurPeriod as any, invalidDate);
      }).not.toThrow();
    });

  });

  describe('Comprehensive Integration Tests', () => {
    
    it('should generate consistent results for all period types on same date', () => {
      const startDate = DateTime.fromObject({ year: 2025, month: 6, day: 15 }); // Mid-year date
      
      const results = {
        month: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "month" } as any, startDate),
        quarter: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "quarter" } as any, startDate),
        quarterMonth: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "quarterMonth" } as any, startDate),
        halfYear: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "halfYear" } as any, startDate),
        year: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "year" } as any, startDate),
        financialYear: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "financialYear" } as any, startDate),
        fyQuarter: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "fyQuarter" } as any, startDate),
        fyQuarterMonth: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "fyQuarterMonth" } as any, startDate),
        assesmentYear: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "assessmentYear" } as any, startDate)
      };
      
      expect(results.month).toBe('Jun-25');
      expect(results.quarter).toBe('Q2 2025');
      expect(results.quarterMonth).toBe('Apr-Jun 2025');
      expect(results.halfYear).toBe('H1 2025');
      expect(results.year).toBe('2025');
      expect(results.financialYear).toBe('FY2025-26');
      expect(results.fyQuarter).toBe('Q1 FY2025-26');
      expect(results.fyQuarterMonth).toBe('APR-JUN FY2025-26');
      expect(results.assesmentYear).toBe('AY 2025-26');
    });

    it('should handle all period types across FY boundary', () => {
      const fyBoundaryDate = DateTime.fromObject({ year: 2025, month: 3, day: 31 }); // Last day of FY2024-25
      
      const results = {
        financialYear: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "financialYear" } as any, fyBoundaryDate),
        fyQuarter: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "fyQuarter" } as any, fyBoundaryDate),
        fyQuarterMonth: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "fyQuarterMonth" } as any, fyBoundaryDate),
        assesmentYear: PeriodRemarkHelper.generatePeriodRemark({ type: "current", period: "assessmentYear" } as any, fyBoundaryDate)
      };
      
      expect(results.financialYear).toBe('FY2024-25');
      expect(results.fyQuarter).toBe('Q4 FY2024-25');
      expect(results.fyQuarterMonth).toBe('JAN-MAR FY2024-25');
      expect(results.assesmentYear).toBe('AY 2024-25');
    });

  });
  
});
