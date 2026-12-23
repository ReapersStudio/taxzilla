import { Module } from '@nestjs/common';
import { ConfigModule, ConfigService } from '@nestjs/config';
import { CognitoService } from './service/cognito.service';
import { CognitoIdentityProvider, CognitoIdentityProviderClientConfig } from '@aws-sdk/client-cognito-identity-provider';

const cognitoProvider = {
  provide: "COGNITO_APP",
  inject: [ConfigService],
  useFactory: (configService: ConfigService) => {
    const accessKeyId = configService.get<string>('AWS_ACCESS_KEY_ID')?.trim();
    const secretAccessKey = configService.get<string>('AWS_SECRET_ACCESS_KEY')?.trim();
    const awsConfig: CognitoIdentityProviderClientConfig = {
      region: configService.get<string>('AWS_REGION')?.trim(),
    };

    if (accessKeyId && secretAccessKey) {
      awsConfig.credentials = {
        accessKeyId,
        secretAccessKey,
      };
    }

    return new CognitoIdentityProvider(awsConfig);
  },
};

@Module({
  imports: [ConfigModule],
  providers: [cognitoProvider, CognitoService],
  exports: [CognitoService],
})
export class CognitoModule { }
