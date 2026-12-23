import { Collections } from '@app/shared';
import { JobStatus } from '@app/shared/model/enum/job-status.enum';
import { BadRequestException, Injectable } from '@nestjs/common';
import { PipelineStage, Types } from 'mongoose';
import { JobsAnalyticsEmployeeFilterDto, JobsAnalyticsFilterDto } from '../dto/jobs-analytics.dto';
import { JobsRepository } from '../repository/jobs.repository';

export interface JobAnalyticsItem {
    id: string | null;
    label: string;
    total: number;
    assigned: number;
    pending: number;
    overdue: number;
    completed: number;
    meta?: Record<string, unknown>;
}

@Injectable()
export class JobsAnalyticsService {

    constructor(
        private readonly jobsRepository: JobsRepository,
    ) { }

    async getEmployeeAnalytics(dto: JobsAnalyticsEmployeeFilterDto): Promise<JobAnalyticsItem[]> {
        this.ensureValidDateRange(dto);

        const preGroupStages: PipelineStage[] = [
            { $unwind: '$assignedTo' },
            { $match: { assignedTo: { $ne: null } } },
        ];

        if (dto.employeeIds?.length) {
            preGroupStages.push({ $match: { assignedTo: { $in: dto.employeeIds } } });
        }

        const raw = await this.runGroupedAnalytics(dto, {
            groupBy: '$assignedTo',
            assignedExpression: 1,
            preGroupStages,
            postGroupStages: [
                {
                    $lookup: {
                        from: Collections.users,
                        localField: '_id',
                        foreignField: '_id',
                        as: 'user',
                        pipeline: [{
                            $project: {
                                _id: 1,
                                name: 1,
                                profilePicture: 1,
                            },
                        }],
                    },
                },
                { $unwind: { path: '$user', preserveNullAndEmptyArrays: true } },
            ],
        });

        return raw.map((item: any) => {
            const label = item.user ? (this.formatPersonName(item.user.name) || 'Unnamed Employee') : 'Unassigned Employee';
            const meta = item.user ? { profilePicture: item.user.profilePicture } : undefined;
            return this.toAnalyticsItem(item, label, meta);
        });
    }

    async getAccountAnalytics(dto: JobsAnalyticsFilterDto): Promise<JobAnalyticsItem[]> {
        this.ensureValidDateRange(dto);

        const raw = await this.runGroupedAnalytics(dto, {
            groupBy: '$account',
            assignedExpression: this.hasAssigneeExpression(),
            postGroupStages: [
                {
                    $lookup: {
                        from: Collections.accounts,
                        localField: '_id',
                        foreignField: '_id',
                        as: 'account',
                        pipeline: [{
                            $project: {
                                _id: 1,
                                name: 1,
                                branch: 1,
                            },
                        }],
                    },
                },
                { $unwind: { path: '$account', preserveNullAndEmptyArrays: true } },
            ],
        });

        return raw.map((item: any) => {
            const label = item.account?.name ?? 'Unassigned Account';
            const meta: Record<string, unknown> = {};
            if (item.account?.branch) {
                meta.branchId = this.stringifyId(item.account.branch);
            }
            return this.toAnalyticsItem(item, label, Object.keys(meta).length ? meta : undefined);
        });
    }

    async getBranchAnalytics(dto: JobsAnalyticsFilterDto): Promise<JobAnalyticsItem[]> {
        this.ensureValidDateRange(dto);

        const raw = await this.runGroupedAnalytics(dto, {
            groupBy: '$branch',
            assignedExpression: this.hasAssigneeExpression(),
            postGroupStages: [
                {
                    $lookup: {
                        from: Collections.branches,
                        localField: '_id',
                        foreignField: '_id',
                        as: 'branch',
                        pipeline: [{
                            $project: {
                                _id: 1,
                                name: 1,
                            },
                        }],
                    },
                },
                { $unwind: { path: '$branch', preserveNullAndEmptyArrays: true } },
            ],
        });

        return raw.map((item: any) => {
            const label = item.branch?.name ?? 'Unassigned Branch';
            return this.toAnalyticsItem(item, label);
        });
    }

    async getServiceAnalytics(dto: JobsAnalyticsFilterDto): Promise<JobAnalyticsItem[]> {
        this.ensureValidDateRange(dto);

        const raw = await this.runGroupedAnalytics(dto, {
            groupBy: '$service',
            assignedExpression: this.hasAssigneeExpression(),
            postGroupStages: [
                {
                    $lookup: {
                        from: Collections.services,
                        localField: '_id',
                        foreignField: '_id',
                        as: 'service',
                        pipeline: [{
                            $project: {
                                _id: 1,
                                name: 1,
                            },
                        }],
                    },
                },
                { $unwind: { path: '$service', preserveNullAndEmptyArrays: true } },
            ],
        });

        return raw.map((item: any) => {
            const label = item.service?.name ?? 'Unassigned Service';
            return this.toAnalyticsItem(item, label);
        });
    }

    private async runGroupedAnalytics(
        dto: JobsAnalyticsFilterDto,
        config: {
            groupBy: string;
            assignedExpression: any;
            preGroupStages?: PipelineStage[];
            postGroupStages?: PipelineStage[];
        },
    ): Promise<any[]> {
        const now = new Date();
        const match = this.buildBaseMatch(dto);

        const pipeline: PipelineStage[] = [
            { $match: match },
            ...(config.preGroupStages ?? []),
            this.buildGroupStage({
                groupBy: config.groupBy,
                assignedExpression: config.assignedExpression,
                now,
            }),
            ...(config.postGroupStages ?? []),
            { $sort: { assigned: -1, total: -1, _id: 1 } },
        ];

        return this.jobsRepository.aggregate<any>(pipeline);
    }

    private buildGroupStage(params: { groupBy: string; assignedExpression: any; now: Date; }): PipelineStage {
        return {
            $group: {
                _id: params.groupBy,
                total: { $sum: 1 },
                assigned: { $sum: params.assignedExpression },
                pending: {
                    $sum: {
                        $cond: [
                            this.buildPendingCondition(params.now),
                            1,
                            0,
                        ],
                    },
                },
                overdue: {
                    $sum: {
                        $cond: [
                            this.buildOverdueCondition(params.now),
                            1,
                            0,
                        ],
                    },
                },
                completed: {
                    $sum: {
                        $cond: [
                            { $eq: ['$status', JobStatus.history] },
                            1,
                            0,
                        ],
                    },
                },
            },
        };
    }

    private buildPendingCondition(now: Date): Record<string, unknown> {
        return {
            $and: [
                { $ne: ['$status', JobStatus.history] },
                { $ne: ['$status', JobStatus.cancelled] },
                {
                    $or: [
                        { $eq: ['$dueAt', null] },
                        { $gte: ['$dueAt', now] },
                    ],
                },
            ],
        };
    }

    private buildOverdueCondition(now: Date): Record<string, unknown> {
        return {
            $and: [
                { $ne: ['$status', JobStatus.history] },
                { $ne: ['$status', JobStatus.cancelled] },
                { $lt: ['$dueAt', now] },
            ],
        };
    }

    private hasAssigneeExpression(): Record<string, unknown> {
        return {
            $cond: [
                {
                    $gt: [
                        { $size: { $ifNull: ['$assignedTo', []] } },
                        0,
                    ],
                },
                1,
                0,
            ],
        };
    }

    private buildBaseMatch(dto: JobsAnalyticsFilterDto): Record<string, unknown> {
        const match: Record<string, unknown> = {};
        const created: Record<string, Date> = {};

        if (dto.startDate) {
            created.$gte = dto.startDate;
        }

        if (dto.endDate) {
            created.$lte = dto.endDate;
        }

        if (Object.keys(created).length) {
            match.createdAt = created;
        }

        if (!dto.includeInactive) {
            match.isActive = true;
        }

        if (dto.statuses?.length) {
            match.status = { $in: dto.statuses };
        } else if (!dto.includeCancelled) {
            match.status = { $nin: [JobStatus.cancelled] };
        }

        const branchIds = this.toObjectIds(dto.branchIds);
        if (branchIds) {
            match.branch = { $in: branchIds };
        }

        const accountIds = this.toObjectIds(dto.accountIds);
        if (accountIds) {
            match.account = { $in: accountIds };
        }

        const serviceIds = this.toObjectIds(dto.serviceIds);
        if (serviceIds) {
            match.service = { $in: serviceIds };
        }

        return match;
    }

    private ensureValidDateRange(dto: JobsAnalyticsFilterDto): void {
        if (dto.startDate && dto.endDate && dto.startDate > dto.endDate) {
            throw new BadRequestException('startDate cannot be after endDate.');
        }
    }

    private toObjectIds(ids?: string[]): Types.ObjectId[] | undefined {
        if (!ids?.length) {
            return undefined;
        }
        return ids.map((id) => new Types.ObjectId(id));
    }

    private formatPersonName(name?: { first?: string; middle?: string; last?: string }): string {
        if (!name) {
            return '';
        }
        const parts = [name.first, name.middle, name.last]
            .map((part) => part?.trim())
            .filter((part): part is string => !!part);
        return parts.join(' ');
    }

    private stringifyId(id: unknown): string {
        if (typeof id === 'string') {
            return id;
        }

        if (id instanceof Types.ObjectId) {
            return id.toHexString();
        }

        if (id && typeof (id as { toString?: () => string }).toString === 'function') {
            return (id as { toString: () => string }).toString();
        }

        return String(id);
    }

    private toAnalyticsItem(raw: any, label: string, meta?: Record<string, unknown>, idOverride?: unknown): JobAnalyticsItem {
        const identifier = idOverride !== undefined ? idOverride : raw._id;
        const id = identifier === null || identifier === undefined ? null : this.stringifyId(identifier);

        const result: JobAnalyticsItem = {
            id,
            label,
            total: raw.total ?? 0,
            assigned: raw.assigned ?? 0,
            pending: raw.pending ?? 0,
            overdue: raw.overdue ?? 0,
            completed: raw.completed ?? 0,
        };

        if (meta && Object.keys(meta).length > 0) {
            result.meta = meta;
        }

        return result;
    }

}