import { Injectable, CanActivate, ExecutionContext, Logger } from '@nestjs/common';
import { Request } from 'express';
import { CognitoJwtVerifier } from "aws-jwt-verify";
import { CustomRequest } from '@app/shared';

@Injectable()
export class AuthnGuard implements CanActivate {

    async canActivate(context: ExecutionContext): Promise<boolean> {
        const request = context.switchToHttp().getRequest<CustomRequest>();
        const token = this.extractTokenFromHeader(request);

        if (!token) {
            return false;
        }


        // Verifier that expects valid access tokens:
        const verifier = CognitoJwtVerifier.create({
            userPoolId: process.env.AWS_COGNITO_USER_POOL_ID as string,
            tokenUse: "access",
            clientId: process.env.AWS_APP_CLIENT_ID as string,
        });

        try {
            const payload = await verifier.verify(token);
            request.user = payload;

            // TODO: Handle users who are not verified.

            return true;
        } catch (error) {
            Logger.error(error);
            console.error('CognitoAuthGuard: Invalid token');
            return false;
        }
    }

    private extractTokenFromHeader(request: Request): string | undefined {
        const [type, token] = request.headers.authorization?.split(' ') ?? [];
        return type === 'Bearer' ? token : undefined;
    }

}