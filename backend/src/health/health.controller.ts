import { Controller, Get } from '@nestjs/common';
import { HealthCheckService, HealthCheck, MongooseHealthIndicator } from '@nestjs/terminus';
import { AppVersionIndicator } from './app-version-indicator.health';
import { Routes } from '@app/shared';

@Controller(Routes.health)
export class HealthController {

    constructor(
        private readonly appVersionIndicator: AppVersionIndicator,
        private readonly health: HealthCheckService,
        private readonly mongoose: MongooseHealthIndicator,
    ) { }

    @Get()
    @HealthCheck()
    check() {
        return this.health.check([
            async () => this.mongoose.pingCheck('mongoose'),
            () => this.appVersionIndicator.checkHealth('version'),
        ]);
    }
}
