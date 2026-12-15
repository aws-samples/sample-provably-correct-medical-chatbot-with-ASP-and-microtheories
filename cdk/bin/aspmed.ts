#!/usr/bin/env node
import * as cdk from 'aws-cdk-lib';
import { AwsSolutionsChecks } from 'cdk-nag';
import { AspmedStack } from '../lib/aspmed-stack';

const app = new cdk.App();
new AspmedStack(app, 'AspmedStack', {
  env: { account: process.env.CDK_DEFAULT_ACCOUNT, region: process.env.CDK_DEFAULT_REGION ?? 'us-east-1' },
  synthesizer: new cdk.DefaultStackSynthesizer({ qualifier: 'aspmed' }),
  bedrockModelId: app.node.tryGetContext('bedrockModelId'),
  callbackUrl: app.node.tryGetContext('callbackUrl') ?? process.env.ASPMED_CALLBACK_URL,
  cognitoDomainPrefix: app.node.tryGetContext('cognitoDomainPrefix')
    ?? process.env.ASPMED_COGNITO_DOMAIN_PREFIX,
  publicAccessExclusion: String(app.node.tryGetContext('publicAccessExclusion')) === 'true',
  enableWaf: String(app.node.tryGetContext('enableWaf')) === 'true',
  enableBotControl: String(app.node.tryGetContext('enableBotControl')) === 'true',
  enableOriginProtection: String(app.node.tryGetContext('enableOriginProtection')) === 'true',
  enableThreatProtection: String(app.node.tryGetContext('enableThreatProtection')) === 'true',
  enableOperationalTelemetry: String(app.node.tryGetContext('enableOperationalTelemetry')) === 'true',
  enableSecurityAlarms: String(app.node.tryGetContext('enableSecurityAlarms')) === 'true',
  alarmEmail: app.node.tryGetContext('alarmEmail') ?? process.env.ASPMED_ALARM_EMAIL,
});
cdk.Validations.of(app).addPlugins(new AwsSolutionsChecks(app, { verbose: true }));
