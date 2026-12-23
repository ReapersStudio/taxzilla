import { Request } from 'express';

export interface CustomRequest extends Request {
    user?: CognitoUserPayload;
}

export interface CognitoUserPayload {
    sub?: string,
    device_key?: string,
    iss?: string,
    client_id?: string,
    origin_jti?: string,
    event_id?: string,
    token_use?: string,
    scope?: string,
    auth_time?: number,
    exp?: number,
    iat?: number,
    jti?: string,
    username: string
}