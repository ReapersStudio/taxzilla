import { CanActivate, ExecutionContext, Injectable, Logger } from "@nestjs/common";
import { WsException } from "@nestjs/websockets";
import { CognitoJwtVerifier } from "aws-jwt-verify";
import { Socket } from "socket.io";

@Injectable()
export class WSAuthnGuard implements CanActivate {

    async canActivate(context: ExecutionContext): Promise<boolean> {

        if (context.getType() !== 'ws') {
            return true;
        }
        
        const socket: Socket = context.switchToWs().getClient();

        try {
            const payload = await WSAuthnGuard.validateToken(socket);

            socket.data.user = payload;

            return true;
        } catch {
            console.error('WSAuthnGuard: Invalid token');
            return false;
        }
    }


    static async validateToken(socket: Socket) {
        const authorization = socket.handshake.query.authorization as string;
        if (!authorization) {
            throw new WsException('No token provided');
        }
        const token: string = authorization.split(' ')[1];

        const verifier = CognitoJwtVerifier.create({
            userPoolId: process.env.AWS_COGNITO_USER_POOL_ID as string,
            tokenUse: "access",
            clientId: process.env.AWS_APP_CLIENT_ID as string,
        });


        try {
            const payload = await verifier.verify(token);

            socket.data.user = payload;

            return payload;
        } catch (error) {
            Logger.error(`CognitoAuthGuard: Invalid token : ${error}`);
            throw new WsException('Invalid token');
        }
    }

}