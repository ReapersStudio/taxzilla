import { Recurrence } from "@app/shared/model/schema/recurrence.schema";
import { RecurrenceForPeriod } from "@app/shared/model/enum/recurrence-period.enum";
import { RecurrenceType } from "@app/shared/model/enum/recurrence-type.enum";
import { DateTime } from "luxon";
import { RecurrenceHelper } from "../service/recurrence-helper"; // Assuming your RecurrenceHelper class is in the same directory
import exp from "constants";
import { Logger } from "@nestjs/common";

describe('RecurrenceHelper', () => {

  describe('DAILY', () => {

    it('generates occurrences for daily recurrence (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.DAILY,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.DAILY,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-01-05');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2025-01-02'),
        DateTime.fromISO('2025-01-03'),
        DateTime.fromISO('2025-01-04'),
        DateTime.fromISO('2025-01-05'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-01-02'),
        DateTime.fromISO('2025-01-03'),
        DateTime.fromISO('2025-01-04'),
        DateTime.fromISO('2025-01-05'),
        DateTime.fromISO('2025-01-06'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2025-01-02'),
        DateTime.fromISO('2025-01-03'),
        DateTime.fromISO('2025-01-04'),
        DateTime.fromISO('2025-01-05'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

    it('generates occurrences for daily recurrence (Previous period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.DAILY,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.DAILY,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-01-05');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-01-02'),
        DateTime.fromISO('2025-01-03'),
        DateTime.fromISO('2025-01-04'),
        DateTime.fromISO('2025-01-05'),
        DateTime.fromISO('2025-01-06'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-01-03'),
        DateTime.fromISO('2025-01-04'),
        DateTime.fromISO('2025-01-05'),
        DateTime.fromISO('2025-01-06'),
        DateTime.fromISO('2025-01-07'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-01-02'),
        DateTime.fromISO('2025-01-03'),
        DateTime.fromISO('2025-01-04'),
        DateTime.fromISO('2025-01-05'),
        DateTime.fromISO('2025-01-06'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

    it('generates occurrences for daily recurrence Intrerval (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.DAILY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.DAILY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-01-05');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2025-01-03'),
        DateTime.fromISO('2025-01-05'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-01-03'),
        DateTime.fromISO('2025-01-05'),
        DateTime.fromISO('2025-01-07'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-01-03'),
        DateTime.fromISO('2025-01-05'),
        DateTime.fromISO('2025-01-07'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

    it('generates occurrences for daily recurrence Intrerval (Previous period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.DAILY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.DAILY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-01-05');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-01-03'),
        DateTime.fromISO('2025-01-05'),
        DateTime.fromISO('2025-01-07'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-01-05'),
        DateTime.fromISO('2025-01-07'),
        DateTime.fromISO('2025-01-09'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-01-05'),
        DateTime.fromISO('2025-01-07'),
        DateTime.fromISO('2025-01-09'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

  });

  describe('WEEKLY', () => {

    it('generates occurrences for weekly recurrence with dayOfWeek (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.WEEKLY,
        dayOfWeek: [1, 3],
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.WEEKLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-01-31');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2025-01-06'),
        DateTime.fromISO('2025-01-08'),
        DateTime.fromISO('2025-01-13'),
        DateTime.fromISO('2025-01-15'),
        DateTime.fromISO('2025-01-20'),
        DateTime.fromISO('2025-01-22'),
        DateTime.fromISO('2025-01-27'),
        DateTime.fromISO('2025-01-29'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-01-06'),
        DateTime.fromISO('2025-01-08'),
        DateTime.fromISO('2025-01-13'),
        DateTime.fromISO('2025-01-15'),
        DateTime.fromISO('2025-01-20'),
        DateTime.fromISO('2025-01-22'),
        DateTime.fromISO('2025-01-27'),
        DateTime.fromISO('2025-01-29'),
        DateTime.fromISO('2025-02-03'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-01-15'),
        DateTime.fromISO('2025-01-20'),
        DateTime.fromISO('2025-01-22'),
        DateTime.fromISO('2025-01-27'),
        DateTime.fromISO('2025-01-29'),
        DateTime.fromISO('2025-02-03'),
        DateTime.fromISO('2025-02-05'),
        DateTime.fromISO('2025-02-10'),
        DateTime.fromISO('2025-02-12'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

    it('generates occurrences for weekly recurrence with dayOfWeek[single] (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.WEEKLY,
        dayOfWeek: [1],
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.WEEKLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-01-31');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-01-06'),
        DateTime.fromISO('2025-01-13'),
        DateTime.fromISO('2025-01-20'),
        DateTime.fromISO('2025-01-27'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-01-13'),
        DateTime.fromISO('2025-01-20'),
        DateTime.fromISO('2025-01-27'),
        DateTime.fromISO('2025-02-03'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-01-20'),
        DateTime.fromISO('2025-01-27'),
        DateTime.fromISO('2025-02-03'),
        DateTime.fromISO('2025-02-10'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

    it('generates occurrences for weekly recurrence with dayOfWeek[single] (Previous period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.WEEKLY,
        dayOfWeek: [1],
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.WEEKLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-01-31');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-01-06'),
        DateTime.fromISO('2025-01-13'),
        DateTime.fromISO('2025-01-20'),
        DateTime.fromISO('2025-01-27'),
        DateTime.fromISO('2025-02-03'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-01-13'),
        DateTime.fromISO('2025-01-20'),
        DateTime.fromISO('2025-01-27'),
        DateTime.fromISO('2025-02-03'),
        DateTime.fromISO('2025-02-10'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-01-20'),
        DateTime.fromISO('2025-01-27'),
        DateTime.fromISO('2025-02-03'),
        DateTime.fromISO('2025-02-10'),
        DateTime.fromISO('2025-02-17'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

    it('generates occurrences for weekly recurrence with dayOfWeek[single] (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.WEEKLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.WEEKLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-01-31');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2025-01-15'),
        DateTime.fromISO('2025-01-29'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-01-15'),
        DateTime.fromISO('2025-01-29'),
        DateTime.fromISO('2025-02-12'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-01-15'),
        DateTime.fromISO('2025-01-29'),
        DateTime.fromISO('2025-02-12'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

    it('generates occurrences for weekly recurrence with dayOfWeek[single] (Previous period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.WEEKLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.WEEKLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-01-31');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-01-15'),
        DateTime.fromISO('2025-01-29'),
        DateTime.fromISO('2025-02-12'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-01-29'),
        DateTime.fromISO('2025-02-12'),
        DateTime.fromISO('2025-02-26'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-01-29'),
        DateTime.fromISO('2025-02-12'),
        DateTime.fromISO('2025-02-26'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

  });


  describe('MONTHLY', () => {

    it('generates occurrences for monthly recurrence with dayOfMonth (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.MONTHLY,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.MONTHLY,
        dayOfMonth: 10,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-05-31');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2025-02-01'),
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-04-01'),
        DateTime.fromISO('2025-05-01'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-02-01'),
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-04-01'),
        DateTime.fromISO('2025-05-01'),
        DateTime.fromISO('2025-06-01'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-01-10'),
        DateTime.fromISO('2025-02-10'),
        DateTime.fromISO('2025-03-10'),
        DateTime.fromISO('2025-04-10'),
        DateTime.fromISO('2025-05-10'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

    it('generates occurrences for monthly recurrence with dayOfMonth (Previous period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.MONTHLY,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.MONTHLY,
        dayOfMonth: 10,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-05-31');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-02-01'),
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-04-01'),
        DateTime.fromISO('2025-05-01'),
        DateTime.fromISO('2025-06-01'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-04-01'),
        DateTime.fromISO('2025-05-01'),
        DateTime.fromISO('2025-06-01'),
        DateTime.fromISO('2025-07-01'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-02-10'),
        DateTime.fromISO('2025-03-10'),
        DateTime.fromISO('2025-04-10'),
        DateTime.fromISO('2025-05-10'),
        DateTime.fromISO('2025-06-10'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

    it('generates occurrences for monthly recurrence with Interval (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.MONTHLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.MONTHLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-05-31');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-05-01'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-05-01'),
        DateTime.fromISO('2025-07-01'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-05-01'),
        DateTime.fromISO('2025-07-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });

    it('generates occurrences for monthly recurrence with Interval (Previous period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.MONTHLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.MONTHLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-05-31');

      const expectedOccurrences: DateTime<boolean>[] = [
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-05-01'),
        DateTime.fromISO('2025-07-01'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-05-01'),
        DateTime.fromISO('2025-07-01'),
        DateTime.fromISO('2025-09-01'),

      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-05-01'),
        DateTime.fromISO('2025-07-01'),
        DateTime.fromISO('2025-09-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);

      expect(JSON.stringify(occurrences)).toEqual(JSON.stringify(expectedOccurrences));

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);


    });


  });


  describe('QUATERLY', () => {

    it('generates occurrences for quarterly recurrence with dayOfMonth (Current peroid)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.QUARTERLY,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };
      const dueRecurrence: Recurrence = {
        type: RecurrenceType.QUARTERLY,
        dayOfMonth: 10,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const startDate = DateTime.fromISO('2024-09-01');
      const endDate = DateTime.fromISO('2025-08-31');

      const expectedOccurrences = [
        DateTime.fromISO('2024-09-01'),
        DateTime.fromISO('2024-12-01'),
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-06-01'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2024-12-01'),
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-06-01'),
        DateTime.fromISO('2025-09-01'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2024-09-10'),
        DateTime.fromISO('2024-12-10'),
        DateTime.fromISO('2025-03-10'),
        DateTime.fromISO('2025-06-10'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);
    });

    it('generates occurrences for quarterly recurrence with dayOfMonth (Previous peroid)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.QUARTERLY,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };
      const dueRecurrence: Recurrence = {
        type: RecurrenceType.QUARTERLY,
        dayOfMonth: 10,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };

      const startDate = DateTime.fromISO('2024-09-01');
      const endDate = DateTime.fromISO('2025-08-31');

      const expectedOccurrences = [
        DateTime.fromISO('2024-12-01'),
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-06-01'),
        DateTime.fromISO('2025-09-01'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-03-01'),
        DateTime.fromISO('2025-06-01'),
        DateTime.fromISO('2025-09-01'),
        DateTime.fromISO('2025-12-01'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2024-12-10'),
        DateTime.fromISO('2025-03-10'),
        DateTime.fromISO('2025-06-10'),
        DateTime.fromISO('2025-09-10'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);
    });

    it('generates occurrences for quarterly recurrence with dayOfMonth (Current peroid)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.QUARTERLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };
      const dueRecurrence: Recurrence = {
        type: RecurrenceType.QUARTERLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2025-07-01'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-07-01'),
        DateTime.fromISO('2026-01-01'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-07-01'),
        DateTime.fromISO('2026-01-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);
    });

    it('generates occurrences for quarterly recurrence with dayOfMonth (Previous peroid)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.QUARTERLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };
      const dueRecurrence: Recurrence = {
        type: RecurrenceType.QUARTERLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2025-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2025-07-01'),
      ];

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-07-01'),
        DateTime.fromISO('2026-01-01'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-07-01'),
        DateTime.fromISO('2026-01-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

      const nextOccurrences = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrences).toEqual(expectedNextOccurrences);
    });


  });


  describe('HALFYEARLY', () => {

    it('generates occurrences for half yearly recurrence with monthOfHalfYear and dayOfMonth (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.HALFYEARLY,
        monthOfHalfYearly: 1,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.current
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.HALFYEARLY,
        monthOfHalfYearly: 1,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.current
      }

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2026-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2025-07-01'),
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2026-07-01'),
      ]

      const expectedNextOccurrences = [
        DateTime.fromISO('2025-07-01'),
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2026-07-01'),
        DateTime.fromISO('2027-01-01'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2025-07-01'),
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2026-07-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const nextOccurrence = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrence).toEqual(expectedNextOccurrences);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

    });

    it('generates occurrences for half yearly recurrence with monthOfHalfYear and dayOfMonth (Previous period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.HALFYEARLY,
        monthOfHalfYearly: 1,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.previous
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.HALFYEARLY,
        monthOfHalfYearly: 1,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.previous
      }

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2026-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2025-07-01'),
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2026-07-01'),
        DateTime.fromISO('2027-01-01'),
      ]

      const expectedNextOccurrences = [
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2026-07-01'),
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2027-07-01'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2026-07-01'),
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2027-07-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const nextOccurrence = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrence).toEqual(expectedNextOccurrences);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

    });

    it('generates occurrences for half yearly recurrence with Interval and (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.HALFYEARLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.HALFYEARLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current
      }

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2026-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2026-01-01'),
      ]

      const expectedNextOccurrences = [
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2027-01-01'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2027-01-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const nextOccurrence = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrence).toEqual(expectedNextOccurrences);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

    });

    it('generates occurrences for half yearly recurrence with Interval and (Previous period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.HALFYEARLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.previous
      };

      const dueRecurrence: Recurrence = {
        type: RecurrenceType.HALFYEARLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.previous
      }

      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2026-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2027-01-01'),
      ]

      const expectedNextOccurrences = [
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2028-01-01'),
      ];

      const expectedDueDates = [
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2028-01-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const nextOccurrence = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrence).toEqual(expectedNextOccurrences);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

    });

  });


  describe('YEARLY', () => {

    it('generates occurrences for yearly recurrence with monthOfYear and dayOfMonth (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        monthOfYear: 1,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };
      const dueRecurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        monthOfYear: 1,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.current
      }
      const startDate = DateTime.fromISO('2025-02-01');
      const endDate = DateTime.fromISO('2027-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2027-01-01'),
      ];

      const expectednextOccurrence = [
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2028-01-01'),
      ]

      const expectedDueDates = [
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2027-01-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const nextOccurrence = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrence).toEqual(expectednextOccurrence);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

    });


    it('generates occurrences for yearly recurrence with monthOfYear and weekOfMonth and dayOfWeek (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        monthOfYear: 1,
        weekOfMonth: 1,
        dayOfWeek: [1],
        recurrenceForPeriod: RecurrenceForPeriod.current,
      };
      const dueRecurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        monthOfYear: 1,
        weekOfMonth: 1,
        dayOfWeek: [1],
        recurrenceForPeriod: RecurrenceForPeriod.current
      }
      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2027-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2025-01-06'),
        DateTime.fromISO('2026-01-05'),
        DateTime.fromISO('2027-01-04'),
      ];

      const expectednextOccurrence = [
        DateTime.fromISO('2026-01-05'),
        DateTime.fromISO('2027-01-04'),
        DateTime.fromISO('2028-01-03'),
      ]

      const expectedDueDates = [
        DateTime.fromISO('2025-01-06'),
        DateTime.fromISO('2026-01-05'),
        DateTime.fromISO('2027-01-04'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const nextOccurrence = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrence).toEqual(expectednextOccurrence);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

    });

    it('generates occurrences for yearly recurrence with monthOfYear and weekOfMonth and dayOfWeek (Previous period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        monthOfYear: 1,
        weekOfMonth: 1,
        dayOfWeek: [1],
        recurrenceForPeriod: RecurrenceForPeriod.previous
      };
      const dueRecurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        monthOfYear: 1,
        weekOfMonth: 1,
        dayOfWeek: [1],
        recurrenceForPeriod: RecurrenceForPeriod.previous
      }
      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2027-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2025-12-29'),
        DateTime.fromISO('2026-01-26'),
        DateTime.fromISO('2027-01-25'),
        DateTime.fromISO('2028-01-24'),
      ];

      const expectednextOccurrence = [
        DateTime.fromISO('2026-01-26'),
        DateTime.fromISO('2027-01-25'),
        DateTime.fromISO('2028-01-24'),
        DateTime.fromISO('2029-01-22'),
      ]

      const expectedDueDates = [
        DateTime.fromISO('2025-01-27'),
        DateTime.fromISO('2026-01-26'),
        DateTime.fromISO('2027-01-25'),
        DateTime.fromISO('2028-01-24'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const nextOccurrence = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrence).toEqual(expectednextOccurrence);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

    });


    it('generates occurrences for yearly recurrence with monthOfYear and dayOfMonth (Previous period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        monthOfYear: 1,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.previous,
      };
      const dueRecurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        monthOfYear: 1,
        dayOfMonth: 1,
        recurrenceForPeriod: RecurrenceForPeriod.previous
      }
      const startDate = DateTime.fromISO('2025-02-01');
      const endDate = DateTime.fromISO('2027-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2028-01-01'),
      ];

      const expectednextOccurrence = [
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2028-01-01'),
        DateTime.fromISO('2029-01-01'),
      ]

      const expectedDueDates = [
        DateTime.fromISO('2026-01-01'),
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2028-01-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const nextOccurrence = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrence).toEqual(expectednextOccurrence);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

    });


    it('generates occurrences for yearly recurrence with Interval (Current period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current
      };
      const dueRecurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current
      }
      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2027-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2027-01-01'),
      ];

      const expectednextOccurrence = [
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2029-01-01'),
      ]

      const expectedDueDates = [
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2029-01-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const nextOccurrence = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrence).toEqual(expectednextOccurrence);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

    });

    it('generates occurrences for yearly recurrence with Interval (Previous period)', () => {
      const recurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current
      };
      const dueRecurrence: Recurrence = {
        type: RecurrenceType.YEARLY,
        interval: 2,
        recurrenceForPeriod: RecurrenceForPeriod.current
      }
      const startDate = DateTime.fromISO('2025-01-01');
      const endDate = DateTime.fromISO('2027-12-31');

      const expectedOccurrences = [
        DateTime.fromISO('2025-01-01'),
        DateTime.fromISO('2027-01-01'),
      ];

      const expectednextOccurrence = [
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2029-01-01'),
      ]

      const expectedDueDates = [
        DateTime.fromISO('2027-01-01'),
        DateTime.fromISO('2029-01-01'),
      ];

      const currentOccurrence = RecurrenceHelper.getCurrentOccurrence(recurrence, startDate);
      expect(currentOccurrence).toEqual(expectedOccurrences[0]);

      const occurrences = RecurrenceHelper.generateOccurrences(recurrence, startDate, endDate);
      expect(occurrences).toEqual(expectedOccurrences);

      const nextOccurrence = occurrences.map((occurrence) => RecurrenceHelper.getNextOccurrence(recurrence, occurrence));
      expect(nextOccurrence).toEqual(expectednextOccurrence);

      const dueDates = occurrences.map((occurrence) => RecurrenceHelper.generateDueDate(dueRecurrence, occurrence));
      expect(dueDates).toEqual(expectedDueDates);

    });


  });

  it('throws error for invalid recurrence type', () => {
    const invalidRecurrence: Recurrence = { type: 'invalid' as RecurrenceType, dayOfMonth: 1 };
    const startDate = DateTime.fromISO('2024-09-01');
    const endDate = DateTime.fromISO('2025-08-31');

    expect(() => RecurrenceHelper.generateOccurrences(invalidRecurrence, startDate, endDate)).toThrowError();
  });

});
