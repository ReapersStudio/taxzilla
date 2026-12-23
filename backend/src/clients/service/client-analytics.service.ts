import { Collections } from "@app/shared";
import { InjectModel } from "@nestjs/mongoose";
import { Model } from "mongoose";
import { Client } from "../entities/client.schema";
import { GetAnalyticsOfClientsByAgentDto } from "../dto/get-analytics-of-clients-by-agent.dto";
import { GetAnalyticsOfClientsByAgentsDto } from "../dto/get-analytics-of-clients-by-agents.dto";

export class ClientAnalyticsService {
    constructor(
        @InjectModel(Collections.clients) private readonly clientModel: Model<Client>
    ) { }

    async getAnalyticsOfClientsByAgents(getAnalyticsOfClientsByAgentDto: GetAnalyticsOfClientsByAgentsDto) {
        const { startDate, endDate } = getAnalyticsOfClientsByAgentDto;

        const clients: any[] = await this.clientModel.aggregate([
            {
                $match: {
                    createdAt: {
                        $gte: startDate,
                        $lte: endDate,
                    },
                    agent: {
                        $ne: null
                    }
                }
            },
            {
                $group: {
                    _id: '$agent',
                    count: { $sum: 1 }
                }
            },
            {
                $lookup: {
                    from: Collections.users,
                    localField: '_id',
                    foreignField: '_id',
                    as: 'agentDetails'
                }
            },
            {
                $unwind: '$agentDetails',
            },
            {
                $project: {
                    _id: 0,
                    agent: 1,
                    clientCount: '$count',
                }
            },
            {
                $sort: { clientCount: -1 }
            }
        ]);

        return clients;
    }

    async getAnalyticsOfClientsByAgent(getAnalyticsOfClientsByAgentDto: GetAnalyticsOfClientsByAgentDto) {
        const { agent, startDate, endDate } = getAnalyticsOfClientsByAgentDto;

        const clients = await this.clientModel.countDocuments({
            createdAt: {
                $gte: startDate,
                $lte: endDate,
            },
            agent
        });

        return {
            agent,
            totalClientsOfAgent: clients
        }
    }
}