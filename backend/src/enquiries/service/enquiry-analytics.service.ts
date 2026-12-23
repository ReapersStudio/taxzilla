import { Collections, EnquiryStatus, ManagedBy } from "@app/shared";
import { InjectModel } from "@nestjs/mongoose";
import { Model } from "mongoose";
import { GetAnalyticsOfEnquiriesByAgentDto } from "../dto/get-analytics-of-enquiries-by-agent.dto";
import { Enquiry } from "../entities/enquiry.schema";
import { GetAnalyticsOfEnquiriesStatusByEmployeeDto } from "../dto/get-analytics-of-enquiries-status-by-employee.dto";

export class EnquiryAnalyticsService {

    constructor(
        @InjectModel(Collections.enquiries) private readonly enqModel: Model<Enquiry>,
    ) { }

    async getEnquiriesOfAgentManagedAccounts(getAnalyticsOfEnquiriesByAgentDto: GetAnalyticsOfEnquiriesByAgentDto) {

        const enquiries = await this.enqModel.aggregate([
            {
                '$match': {
                    'enquiredOn': {
                        '$gte': getAnalyticsOfEnquiriesByAgentDto.startDate,
                        '$lte': getAnalyticsOfEnquiriesByAgentDto.endDate
                    }
                }
            }, {
                '$lookup': {
                    'from': Collections.accounts,
                    'localField': 'account',
                    'foreignField': '_id',
                    'as': 'accountDetails'
                }
            }, {
                '$unwind': '$accountDetails'
            },
            {
                '$match': {
                    '$or': [
                        {
                            'accountDetails.agent': {
                                '$eq': getAnalyticsOfEnquiriesByAgentDto.agent
                            },
                            'accountDetails.managedBy': ManagedBy.agent
                        }, {
                            'accountDetails.agent': {
                                '$eq': getAnalyticsOfEnquiriesByAgentDto.agent
                            },
                            'accountDetails.managedBy': ManagedBy.taxzilla,
                            '$expr': {
                                '$lt': [
                                    '$enquiredOn', '$accountDetails.managedUntil'
                                ]
                            }
                        }
                    ]
                }
            }, {
                '$project': {
                    '_id': 1,
                    'enquiryId': 1,
                    'enquiredOn': 1,
                    'assignedTo': 1,
                    'service': 1,
                    'status': 1,
                    'accountName': '$accountDetails.name'
                }
            }
        ]);

        return {
            count: enquiries.length,
            enquiries
        }

    }


    async getAnalyticsOfEnquiriesByEmployee(getAnalyticsOfEnquiriesStatusByEmployeeDto: GetAnalyticsOfEnquiriesStatusByEmployeeDto) {

        const { employee, startDate, endDate } = getAnalyticsOfEnquiriesStatusByEmployeeDto;

        const pendingCounts = await this.enqModel.countDocuments({
            followup: {
                $gte: startDate,
                $lte: endDate,
            },
            status: EnquiryStatus.pending,
            assignedTo: employee,

        });

        const overdueCounts = await this.enqModel.countDocuments({
            followup: {
                $lte: endDate
            },
            status: EnquiryStatus.overdue,
            assignedTo: employee,
        });

        const ongoingCounts = await this.enqModel.countDocuments({
            closedOn: {
                $gte: startDate,
                $lte: endDate,
            },
            status: EnquiryStatus.ongoing,
            assignedTo: employee,
        })

        return {
            pending: pendingCounts,
            overdue: overdueCounts,
            ongoing: ongoingCounts,
        }
    }

    async getAnalyticsOfEnquiriesByAgent(getAnalyticsOfEnquiriesByAgentDto: GetAnalyticsOfEnquiriesByAgentDto) {
        const { agent, startDate, endDate } = getAnalyticsOfEnquiriesByAgentDto;

        const enquiriesByAgent = await this.enqModel.countDocuments({
            createdAt: {
                $gte: startDate,
                $lte: endDate,
            },
            agent
        })

        return {
            agent,
            totalEnquiriesByAgent: enquiriesByAgent
        }
    }
}
