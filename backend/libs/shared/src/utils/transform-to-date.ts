import { BadRequestException } from "@nestjs/common";
import { TransformFnParams } from "class-transformer";
import { isISO8601 } from "class-validator";

// Utility function to transform string to ISO8601 Date.
export function transformToDate(param: TransformFnParams): Date | null {
    if (param.value == null || param.value == undefined) return null;

    const isValidDate = isISO8601(param.value, { strict: true, strictSeparator: true });
    if (!isValidDate) {
        throw new BadRequestException(`${param.key} should be a valid ISO8601 date string.`);
    }
    return new Date(param.value);
}