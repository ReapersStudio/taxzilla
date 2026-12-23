import { Injectable } from '@nestjs/common';
import { Connection } from 'libs/shared/src/model/schema/connection.schema';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { Collections } from '@app/shared';

@Injectable()
export class ConnectionService {
    constructor(
        @InjectModel(Collections.connections)
        private readonly connectionModel: Model<Connection>,
    ) { }

    async create(connection: Connection): Promise<Connection> {
        const con = new this.connectionModel(connection);
        return con.save();
    }

    async findByUserId(userId: number): Promise<Connection[]> {
        return this.connectionModel.find({
            where: {
                connectedUser: {
                    id: userId,
                },
            },
        });
    }

    async deleteBySocketId(socketId: string) {
        return this.connectionModel.deleteOne({ socketId });
    }

    async deleteAll() {
        await this.connectionModel.deleteMany().exec();
    }

    async findAll(): Promise<Connection[]> {
        return this.connectionModel.find();
    }
}