import { Module } from '@nestjs/common';
import { HealthController } from './health.controller';
import { TerminusModule } from '@nestjs/terminus';
import { MongooseModule } from '@nestjs/mongoose';
import { HttpModule } from '@nestjs/axios';
import { AppVersionIndicator } from './app-version-indicator.health';

@Module({
    controllers: [HealthController],
    imports: [
        HttpModule,
        TerminusModule,
        MongooseModule.forRoot(process.env.MONGODB_CONNECTION_URI as string),
    ],
    providers: [AppVersionIndicator],
})
export class HealthModule { }