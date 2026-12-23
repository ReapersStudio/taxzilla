import { NestFactory } from '@nestjs/core';
import { AppModule } from './app.module';
import { ValidationPipe, VersioningType } from '@nestjs/common';
import helmet from 'helmet';
import "../libs/shared/src/service/sentry.service";
import { BigIntInterceptor } from '@app/shared/interceptor/bigint-serialization';

async function bootstrap() {
  const app = await NestFactory.create(AppModule);

  app.useGlobalPipes(
    new ValidationPipe({
      stopAtFirstError: true,
      transform: true,
      whitelist: true,
    }),
  );

  app.useGlobalInterceptors(new BigIntInterceptor());

  app.enableVersioning({
    type: VersioningType.URI,
    defaultVersion: '1',
  });

  // CORS must run before helmet
  app.enableCors({
    origin: [
      'http://taxzilla-crm-staging.s3-website.ap-south-1.amazonaws.com',
      'https://taxzilla-crm-staging.s3-website.ap-south-1.amazonaws.com',
      'http://taxzilla-crm-staging.s3-website-ap-south-1.amazonaws.com',
      'https://taxzilla-crm-staging.s3-website-ap-south-1.amazonaws.com',
      'https://staging.taxzilla.in',
    ],
    credentials: true,
    methods: ['GET', 'HEAD', 'PUT', 'PATCH', 'POST', 'DELETE', 'OPTIONS'],
    allowedHeaders: ['Content-Type', 'Authorization'],
    preflightContinue: false,
    optionsSuccessStatus: 204,
  });

  // crossOriginResourcePolicy must be cross-origin or it blocks CORS responses in browsers
  app.use(helmet({
    crossOriginResourcePolicy: { policy: 'cross-origin' },
  }));

  await app.listen(process.env.PORT ?? 4002, '0.0.0.0');

  console.log(`Server running on port ${process.env.PORT ?? 4002}`);
}

bootstrap();
