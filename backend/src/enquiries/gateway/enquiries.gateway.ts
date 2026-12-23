import { Server } from "@nestjs/microservices";
import { MessageBody, SubscribeMessage, WebSocketGateway, WebSocketServer } from "@nestjs/websockets";

@WebSocketGateway(80, { namespace: 'enquiries' })
export class EnquiriesGateway {

    @WebSocketServer() io: Server;


    @SubscribeMessage('enquiries')
    handleEvent(@MessageBody() data: string): string {
        return data;
    }

}