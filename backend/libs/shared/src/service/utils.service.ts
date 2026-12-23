export function currentFYPeriod(forDate?: Date): { start: Date, end: Date } {
    const financialYearStartMonth = 3;

    const currentDate = forDate ?? new Date();

    const financialYearStartDate = new Date(
        currentDate.getFullYear(),
        financialYearStartMonth,
        1,
        0, 0, 0, 0
    );

    if (currentDate.getMonth() < financialYearStartMonth) {
        financialYearStartDate.setFullYear(financialYearStartDate.getFullYear() - 1);
    }

    const financialYearEndDate = new Date(
        financialYearStartDate.getFullYear() + 1,
        financialYearStartMonth,
        0,
        0, 0, 0, 0
    );

    return { start: financialYearStartDate, end: financialYearEndDate };

}