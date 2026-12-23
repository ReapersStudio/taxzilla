import { Injectable } from '@nestjs/common';
import { HealthIndicator, HealthIndicatorResult } from '@nestjs/terminus';

@Injectable()
export class AppVersionIndicator extends HealthIndicator {

    async checkHealth(key: string): Promise<HealthIndicatorResult> {
        const version = process.env.npm_package_version;
        return this.getStatus(key, true, { version });
    }

}