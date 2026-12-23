import { Employee } from "../entities/employee.schema";
import { Types } from "mongoose";

export class EmployeeDeactivatedEventDto {

    employee: Employee;

    migrateTo: string;

    migratedBy: string;

}