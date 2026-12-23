import { TransformFnParams } from "class-transformer";

// Utility function to transform string to boolean
export function transformToBoolean(param: TransformFnParams): boolean | undefined {
    if (param.value === 'true') return true;
    if (param.value === 'false') return false;
    return undefined;
}