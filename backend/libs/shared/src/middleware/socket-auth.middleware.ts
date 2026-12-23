import { Socket } from 'socket.io';
import { WSAuthnGuard } from '../guard';
import { CognitoUserPayload } from '../model/dto/custom-request';

export interface CustomSocket extends Socket {
    user: CognitoUserPayload;
}

export type SocketIOMiddleware = {
    (client: Socket, next: (err?: Error) => void): any;
};

export const SocketAuthMiddleware = (): SocketIOMiddleware => {

    return (client, next) => {
        try {
            WSAuthnGuard.validateToken(client);
            next();
        } catch (error) {
            next(error);
        }
    };

};