import { BadRequestException, HttpException, InternalServerErrorException, Logger, UnauthorizedException } from "@nestjs/common";
import { CustomRequest } from "../model";
import { MongooseError, Types } from "mongoose";

export async function handleOwnResourceRequest(payload: { request: CustomRequest, id: Types.ObjectId | Types.UUID | string, data: any, error: string, success: string }) {
    try {
        if (!payload.request.user || (payload.id.toString() != payload.request.user.username)) {
            throw new UnauthorizedException();
        }
        return {
            message: payload.success,
            data: await payload.data()
        }
    } catch (error) {
        Logger.error(error)

        if (error instanceof HttpException) throw error;
        
        throw new InternalServerErrorException(error.message ?? payload.error)
    }
}


export async function handleAuthedRequest(payload: { request: CustomRequest, data: any, error: string, success: string }) {
    try {
        if (!payload.request.user) throw new UnauthorizedException();

        return {
            message: payload.success,
            data: await payload.data()
        }
    } catch (error) {
        Logger.error(error)

        if (error instanceof HttpException) throw error;

        if (error instanceof MongooseError) throw new BadRequestException(error.message);

        throw new InternalServerErrorException(error.message ?? payload.error)
    }
}

export async function handleOptionalAuthedRequest(payload: { request: CustomRequest, data: any, error: string, success: string }) {
    try {
        return {
            message: payload.success,
            data: await payload.data()
        }
    } catch (error) {
        Logger.error(error)

        if (error instanceof HttpException) throw error;

        if (error instanceof MongooseError) throw new BadRequestException(error.message);

        throw new InternalServerErrorException(error.message ?? payload.error)
    }
}

export async function handleUnauthedRequest(payload: { request: CustomRequest, data: any, error: string, success: string }) {
    try {
        return {
            message: payload.success,
            data: await payload.data()
        }
    } catch (error) {
        Logger.error(error)

        if (error instanceof HttpException) throw error;

        throw new InternalServerErrorException(error.message ?? payload.error)
    }
}