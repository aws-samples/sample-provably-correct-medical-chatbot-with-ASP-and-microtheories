import * as crypto from 'crypto';
import * as fs from 'fs';
import * as path from 'path';
import * as cdk from 'aws-cdk-lib';
import * as cognito from 'aws-cdk-lib/aws-cognito';
import * as budgets from 'aws-cdk-lib/aws-budgets';
import * as cloudfront from 'aws-cdk-lib/aws-cloudfront';
import * as cloudwatch from 'aws-cdk-lib/aws-cloudwatch';
import * as cloudwatchActions from 'aws-cdk-lib/aws-cloudwatch-actions';
import * as origins from 'aws-cdk-lib/aws-cloudfront-origins';
import * as ecr_assets from 'aws-cdk-lib/aws-ecr-assets';
import * as ec2 from 'aws-cdk-lib/aws-ec2';
import * as ecs from 'aws-cdk-lib/aws-ecs';
import * as ecsPatterns from 'aws-cdk-lib/aws-ecs-patterns';
import * as elbv2 from 'aws-cdk-lib/aws-elasticloadbalancingv2';
import * as iam from 'aws-cdk-lib/aws-iam';
import * as lambda from 'aws-cdk-lib/aws-lambda';
import * as logs from 'aws-cdk-lib/aws-logs';
import * as s3 from 'aws-cdk-lib/aws-s3';
import * as secretsmanager from 'aws-cdk-lib/aws-secretsmanager';
import * as sns from 'aws-cdk-lib/aws-sns';
import * as subscriptions from 'aws-cdk-lib/aws-sns-subscriptions';
import * as wafv2 from 'aws-cdk-lib/aws-wafv2';
import * as cr from 'aws-cdk-lib/custom-resources';
import * as dynamodb from 'aws-cdk-lib/aws-dynamodb';
import { Construct } from 'constructs';

export interface AspmedStackProps extends cdk.StackProps {
  /** Bedrock model or inference-profile ID used to write queries and answers. */
  bedrockModelId?: string;
  /** Exact SPA callback/logout URL registered for Cognito authorization-code PKCE. */
  callbackUrl?: string;
  /** Globally unique Cognito managed-login domain prefix. */
  cognitoDomainPrefix?: string;
  /** Add VPC Block Public Access exclusions needed by the private VPC origin and NAT path. */
  publicAccessExclusion?: boolean;
  /** Attach paid WAF managed/rate rules to CloudFront. */
  enableWaf?: boolean;
  /** Add Common Bot Control to the WAF; kept separate because its current subscription is paid. */
  enableBotControl?: boolean;
  /** Store a generated origin header in Secrets Manager and reject requests without it. */
  enableOriginProtection?: boolean;
  /** Enable paid Cognito Plus threat protection. */
  enableThreatProtection?: boolean;
  /** Enable paid VPC, container, load-balancer and CloudFront telemetry plus DynamoDB PITR. */
  enableOperationalTelemetry?: boolean;
  /** Enable paid CloudWatch custom metrics and alarms for quota blocks/server errors. */
  enableSecurityAlarms?: boolean;
  /** Optional account administrator address for security alarm notifications. */
  alarmEmail?: string;
}

const DEFAULT_MODEL = 'us.anthropic.claude-haiku-4-5-20251001-v1:0';

interface BedrockGrant {
  resources: string[];
  conditions?: Record<string, Record<string, string>>;
}

function bedrockGrants(modelId: string, region: string, account: string): BedrockGrant[] {
  let profileId = modelId;
  let profileArn: string | undefined;
  if (modelId.startsWith('arn:')) {
    const parsed = modelId.match(/^arn:[^:]+:bedrock:([^:]*):([^:]*):(foundation-model|inference-profile)\/(.+)$/);
    if (!parsed) throw new Error(`Unsupported Bedrock model ARN: ${modelId}`);
    if (parsed[3] === 'foundation-model') return [{ resources: [modelId] }];
    profileArn = modelId;
    profileId = parsed[4];
  }
  if (!profileId.startsWith('us.') && !profileId.startsWith('global.')) {
    if (profileArn) {
      throw new Error('A full inference-profile ARN must identify a us.* or global.* system profile');
    }
    return [{ resources: [`arn:aws:bedrock:${region}::foundation-model/${profileId}`] }];
  }

  profileArn ??= `arn:aws:bedrock:${region}:${account}:inference-profile/${profileId}`;
  const foundationId = profileId.substring(profileId.indexOf('.') + 1);
  const foundationResources = profileId.startsWith('global.')
    ? [
      `arn:aws:bedrock:${region}::foundation-model/${foundationId}`,
      `arn:aws:bedrock:::foundation-model/${foundationId}`,
    ]
    : [`arn:aws:bedrock:*::foundation-model/${foundationId}`];
  return [
    { resources: [profileArn] },
    {
      resources: foundationResources,
      conditions: { StringEquals: { 'bedrock:InferenceProfileArn': profileArn } },
    },
  ];
}

function acknowledgeIamFindings(role: iam.IRole, findings: string[], reason: string): void {
  const policy = role.node.tryFindChild('DefaultPolicy');
  if (!policy) throw new Error(`Expected a default policy for ${role.node.path}`);
  const policyResource = policy.node.defaultChild;
  if (!policyResource) throw new Error(`Expected a policy resource for ${policy.node.path}`);
  for (const finding of findings) {
    cdk.Validations.of(policyResource).acknowledge({
      id: `AwsSolutions::AwsSolutions-IAM5[${finding}]`,
      reason,
    });
  }
}

function inlineCspHash(html: string, tag: 'style' | 'script'): string {
  const matches = [...html.matchAll(new RegExp(`<${tag}>([\\s\\S]*?)</${tag}>`, 'g'))];
  if (matches.length !== 1) throw new Error(`Expected exactly one inline ${tag} block`);
  return `'sha256-${crypto.createHash('sha256').update(matches[0][1]).digest('base64')}'`;
}

// Debian classifies these Trixie util-linux findings as minor/no-DSA issues. Their vulnerable
// mount/nsenter paths also require local privileges and capabilities absent from this non-root
// Fargate task. The gate still blocks every other HIGH finding and every CRITICAL finding.
// CPAN::Meta::YAML's quadratic-whitespace parser is not reachable: the runtime is Python-only,
// accepts no YAML, invokes no Perl tooling, and the binary `perl` package is not installed.
// ECR attributes the Debian perl-base source package to `perl`, so the exact CVE is allowlisted.
const ALLOWED_HIGH_IMAGE_FINDINGS: Record<string, string> = {
  'CVE-2026-148636': 'perl',
  'CVE-2026-76642': 'util-linux',
  'CVE-2026-78408': 'util-linux',
  'CVE-2026-78409': 'util-linux',
  'CVE-2026-78410': 'util-linux',
};

const IMAGE_SCAN_PROVIDER_CODE = String.raw`
const {
  ECRClient,
  PutImageScanningConfigurationCommand,
  StartImageScanCommand,
  DescribeImageScanFindingsCommand,
} = require('@aws-sdk/client-ecr');
const ecr = new ECRClient({});
const sleep = (milliseconds) => new Promise((resolve) => setTimeout(resolve, milliseconds));

exports.onEvent = async (event) => {
  const p = event.ResourceProperties;
  const physicalId = p.RepositoryName + ':' + p.ImageTag;
  if (event.RequestType === 'Delete') return { PhysicalResourceId: physicalId };

  await ecr.send(new PutImageScanningConfigurationCommand({
    repositoryName: p.RepositoryName,
    imageScanningConfiguration: { scanOnPush: true },
  }));
  try {
    await ecr.send(new StartImageScanCommand({
      repositoryName: p.RepositoryName,
      imageId: { imageTag: p.ImageTag },
    }));
  } catch (error) {
    if (!['LimitExceededException', 'ScanAlreadyExistsException'].includes(error.name)) throw error;
  }

  for (let attempt = 0; attempt < 30; attempt += 1) {
    let response;
    try {
      response = await ecr.send(new DescribeImageScanFindingsCommand({
        repositoryName: p.RepositoryName,
        imageId: { imageTag: p.ImageTag },
        maxResults: 1000,
      }));
    } catch (error) {
      if (error.name === 'ScanNotFoundException') {
        await sleep(10000);
        continue;
      }
      throw error;
    }
    const status = response.imageScanStatus && response.imageScanStatus.status;
    if (status === 'IN_PROGRESS') {
      await sleep(10000);
      continue;
    }
    if (status !== 'COMPLETE') throw new Error('ECR image scan ended with status ' + status);

    const allowed = JSON.parse(p.AllowedHighFindings);
    const findings = response.imageScanFindings || {};
    const blocked = (findings.findings || []).filter((finding) => {
      if (!['CRITICAL', 'HIGH'].includes(finding.severity)) return false;
      const attributes = Object.fromEntries((finding.attributes || []).map((item) => [item.key, item.value]));
      return finding.severity === 'CRITICAL' || allowed[finding.name] !== attributes.package_name;
    });
    if (blocked.length) {
      throw new Error('ECR image scan gate blocked: ' + blocked.map((item) => item.name).join(', '));
    }
    const counts = findings.findingSeverityCounts || {};
    return {
      PhysicalResourceId: physicalId,
      Data: {
        Critical: String(counts.CRITICAL || 0),
        High: String(counts.HIGH || 0),
        Medium: String(counts.MEDIUM || 0),
      },
    };
  }
  throw new Error('ECR image scan did not complete within five minutes');
};
`;

export class AspmedStack extends cdk.Stack {
  constructor(scope: Construct, id: string, props: AspmedStackProps = {}) {
    super(scope, id, props);
    cdk.Tags.of(this).add('Application', 'aspmed');
    const modelId = props.bedrockModelId ?? DEFAULT_MODEL;
    const callbackUrl = props.callbackUrl;
    if (!callbackUrl || (!callbackUrl.startsWith('https://')
      && !callbackUrl.startsWith('http://localhost:'))) {
      throw new Error('callbackUrl/ASPMED_CALLBACK_URL must be an HTTPS URL (or localhost)');
    }
    const domainPrefix = props.cognitoDomainPrefix ?? `aspmed-${this.account}`;
    if (!/^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$/.test(domainPrefix)) {
      throw new Error('cognitoDomainPrefix must be 1-63 lowercase letters, digits or hyphens');
    }
    const hostedUiDomain = `https://${domainPrefix}.auth.${this.region}.amazoncognito.com`;
    const html = fs.readFileSync(
      path.join(__dirname, '..', '..', 'src', 'aspmed', 'web', 'static', 'index.html'),
      'utf8',
    );
    const styleHash = inlineCspHash(html, 'style');
    const scriptHash = inlineCspHash(html, 'script');
    if (props.enableBotControl && !props.enableWaf) {
      throw new Error('enableBotControl requires enableWaf=true');
    }
    if (props.enableWaf && this.region !== 'us-east-1') {
      throw new Error('CloudFront-scope WAF must be deployed from a stack in us-east-1');
    }

    // Sign-in: admin-created users only, email as the user name.
    const pool = new cognito.UserPool(this, 'Users', {
      selfSignUpEnabled: false,
      signInAliases: { email: true },
      autoVerify: { email: true },
      passwordPolicy: { minLength: 12, requireLowercase: true, requireUppercase: true, requireDigits: true, requireSymbols: true },
      accountRecovery: cognito.AccountRecovery.EMAIL_ONLY,
      mfa: cognito.Mfa.REQUIRED,
      mfaSecondFactor: { sms: false, otp: true },
      featurePlan: props.enableThreatProtection ? cognito.FeaturePlan.PLUS : undefined,
      standardThreatProtectionMode: props.enableThreatProtection
        ? cognito.StandardThreatProtectionMode.FULL_FUNCTION
        : cognito.StandardThreatProtectionMode.NO_ENFORCEMENT,
      removalPolicy: cdk.RemovalPolicy.RETAIN,
    });
    const poolResource = pool.node.defaultChild as cognito.CfnUserPool;
    poolResource.userPoolTagsRaw = { Application: 'aspmed' };
    pool.addDomain('Domain', { cognitoDomain: { domainPrefix } });
    const client = pool.addClient('Web', {
      generateSecret: false,
      preventUserExistenceErrors: true,
      supportedIdentityProviders: [cognito.UserPoolClientIdentityProvider.COGNITO],
      oAuth: {
        flows: { authorizationCodeGrant: true },
        scopes: [
          cognito.OAuthScope.OPENID,
          cognito.OAuthScope.EMAIL,
          cognito.OAuthScope.PROFILE,
        ],
        callbackUrls: [callbackUrl],
        logoutUrls: [callbackUrl],
      },
      enableTokenRevocation: true,
      accessTokenValidity: cdk.Duration.hours(1),
      idTokenValidity: cdk.Duration.hours(1),
      refreshTokenValidity: cdk.Duration.hours(8),
    });

    const vpc = new ec2.Vpc(this, 'Vpc', { maxAzs: 2, natGateways: 1 });
    // An account with VPC Block Public Access in block-ingress mode drops everything that comes
    // in through the internet gateway, CloudFront included, so the load balancer never answers.
    // An exclusion on each public subnet lets that traffic in.
    const privateAccessExclusions: cdk.CfnResource[] = [];
    if (props.publicAccessExclusion) {
      vpc.publicSubnets.forEach((subnet, i) => {
        new cdk.CfnResource(this, `PublicAccessExclusion${i}`, {
          type: 'AWS::EC2::VPCBlockPublicAccessExclusion',
          properties: { InternetGatewayExclusionMode: 'allow-bidirectional', SubnetId: subnet.subnetId },
        });
      });
      vpc.privateSubnets.forEach((subnet, i) => {
        const exclusion = new cdk.CfnResource(this, `PrivateAccessExclusion${i}`, {
          type: 'AWS::EC2::VPCBlockPublicAccessExclusion',
          properties: { InternetGatewayExclusionMode: 'allow-bidirectional', SubnetId: subnet.subnetId },
        });
        privateAccessExclusions.push(exclusion);
      });
    }
    if (props.enableOperationalTelemetry) {
      const flowLogGroup = new logs.LogGroup(this, 'VpcFlowLogs', {
        retention: logs.RetentionDays.ONE_WEEK,
        removalPolicy: cdk.RemovalPolicy.DESTROY,
      });
      vpc.addFlowLog('FlowLog', {
        destination: ec2.FlowLogDestination.toCloudWatchLogs(flowLogGroup),
        trafficType: ec2.FlowLogTrafficType.ALL,
      });
    }
    const cluster = new ecs.Cluster(this, 'Cluster', {
      vpc,
      containerInsightsV2: props.enableOperationalTelemetry
        ? ecs.ContainerInsights.ENABLED
        : ecs.ContainerInsights.DISABLED,
    });
    const accessLogsBucket = props.enableOperationalTelemetry
      ? new s3.Bucket(this, 'AccessLogs', {
        bucketName: `aspmed-access-logs-${this.account}-${this.region}`,
        blockPublicAccess: s3.BlockPublicAccess.BLOCK_ALL,
        encryption: s3.BucketEncryption.S3_MANAGED,
        enforceSSL: true,
        objectOwnership: s3.ObjectOwnership.OBJECT_WRITER,
        lifecycleRules: [{
          expiration: cdk.Duration.days(30),
          abortIncompleteMultipartUploadAfter: cdk.Duration.days(1),
        }],
        removalPolicy: cdk.RemovalPolicy.RETAIN,
      })
      : undefined;

    const imageAsset = new ecr_assets.DockerImageAsset(this, 'WebImage', {
      directory: path.join(__dirname, '..', '..'),
      file: 'cdk/docker/Dockerfile',
      platform: ecr_assets.Platform.LINUX_ARM64,
      // cdk/docker/Dockerfile must stay in the context; only the CDK app's own build output goes.
      exclude: ['cdk/node_modules', 'cdk/dist', 'cdk/cdk.out', '.venv', '.git', 'data/work', 'data/eval', 'data/faithfulness', '.pytest_cache', '.ruff_cache', '**/__pycache__', 'node_modules'],
    });
    const scanLogs = new logs.LogGroup(this, 'ImageScanLogs', {
      retention: logs.RetentionDays.ONE_WEEK,
      removalPolicy: cdk.RemovalPolicy.DESTROY,
    });
    const scanRole = new iam.Role(this, 'ImageScanRole', {
      assumedBy: new iam.ServicePrincipal('lambda.amazonaws.com'),
    });
    scanRole.addToPolicy(new iam.PolicyStatement({
      actions: ['logs:CreateLogStream', 'logs:PutLogEvents'],
      resources: [`${scanLogs.logGroupArn}:*`],
    }));
    scanRole.addToPolicy(new iam.PolicyStatement({
      actions: [
        'ecr:PutImageScanningConfiguration',
        'ecr:StartImageScan',
        'ecr:DescribeImageScanFindings',
      ],
      resources: [imageAsset.repository.repositoryArn],
    }));
    const scanOnEvent = new lambda.Function(this, 'ImageScanOnEvent', {
      runtime: lambda.Runtime.NODEJS_26_X,
      handler: 'index.onEvent',
      code: lambda.Code.fromInline(IMAGE_SCAN_PROVIDER_CODE),
      timeout: cdk.Duration.minutes(6),
      memorySize: 128,
      role: scanRole,
      logGroup: scanLogs,
    });
    const providerLogs = new logs.LogGroup(this, 'ImageScanProviderLogs', {
      retention: logs.RetentionDays.ONE_WEEK,
      removalPolicy: cdk.RemovalPolicy.DESTROY,
    });
    const providerRole = new iam.Role(this, 'ImageScanProviderRole', {
      assumedBy: new iam.ServicePrincipal('lambda.amazonaws.com'),
    });
    providerRole.addToPolicy(new iam.PolicyStatement({
      actions: ['logs:CreateLogStream', 'logs:PutLogEvents'],
      resources: [`${providerLogs.logGroupArn}:*`],
    }));
    const scanProvider = new cr.Provider(this, 'ImageScanProvider', {
      onEventHandler: scanOnEvent,
      logGroup: providerLogs,
      frameworkOnEventRole: providerRole,
    });
    const providerFrameworkFunction = scanProvider.node.findChild(
      'framework-onEvent',
    ) as lambda.Function;
    const providerFrameworkResource = providerFrameworkFunction.node.defaultChild as lambda.CfnFunction;
    providerFrameworkResource.runtime = 'nodejs26.x';
    const imageScanGate = new cdk.CustomResource(this, 'ImageScanGate', {
      serviceToken: scanProvider.serviceToken,
      properties: {
        RepositoryName: imageAsset.repository.repositoryName,
        ImageTag: imageAsset.imageTag,
        AllowedHighFindings: JSON.stringify(ALLOWED_HIGH_IMAGE_FINDINGS),
      },
    });
    imageScanGate.node.addDependency(imageAsset);

    const webLogs = new logs.LogGroup(this, 'WebLogs', {
      retention: logs.RetentionDays.ONE_WEEK,
      removalPolicy: cdk.RemovalPolicy.DESTROY,
    });
    const usageTable = new dynamodb.Table(this, 'UsageTable', {
      partitionKey: { name: 'pk', type: dynamodb.AttributeType.STRING },
      sortKey: { name: 'sk', type: dynamodb.AttributeType.STRING },
      billingMode: dynamodb.BillingMode.PAY_PER_REQUEST,
      encryption: dynamodb.TableEncryption.AWS_MANAGED,
      pointInTimeRecoverySpecification: props.enableOperationalTelemetry
        ? { pointInTimeRecoveryEnabled: true }
        : undefined,
      timeToLiveAttribute: 'expires_at',
      removalPolicy: cdk.RemovalPolicy.RETAIN,
    });

    // One task holds both theories in memory. clingo solves each question in well under a
    // second, so the cost of an answer is the two model calls.
    const service = new ecsPatterns.ApplicationLoadBalancedFargateService(this, 'Service', {
      cluster,
      cpu: 1024,
      memoryLimitMiB: 2048,
      desiredCount: 1,
      circuitBreaker: { rollback: true },
      minHealthyPercent: 100,
      maxHealthyPercent: 200,
      publicLoadBalancer: false,
      listenerPort: 80,
      protocol: elbv2.ApplicationProtocol.HTTP,
      targetProtocol: elbv2.ApplicationProtocol.HTTP,
      // The HTTP listener is reachable only through the private CloudFront VPC origin.
      openListener: false,
      runtimePlatform: {
        cpuArchitecture: ecs.CpuArchitecture.ARM64,
        operatingSystemFamily: ecs.OperatingSystemFamily.LINUX,
      },
      taskImageOptions: {
        image: ecs.ContainerImage.fromDockerImageAsset(imageAsset),
        containerPort: 8000,
        environment: {
          COGNITO_REGION: this.region,
          COGNITO_USER_POOL_ID: pool.userPoolId,
          COGNITO_CLIENT_ID: client.userPoolClientId,
          COGNITO_HOSTED_UI_DOMAIN: hostedUiDomain,
          COGNITO_REDIRECT_URI: callbackUrl,
          ASPMED_LLM: 'bedrock',
          ASPMED_ENV: 'production',
          ASPMED_BEDROCK_MODEL: modelId,
          ASPMED_MAX_ROUTED_THEORIES: '3',
          ASPMED_REQUESTS_PER_MINUTE: '20',
          ASPMED_REQUESTS_PER_DAY: '200',
          ASPMED_DAILY_BEDROCK_USD: '5',
          ASPMED_BEDROCK_RESERVE_USD: '0.10',
          ASPMED_MAX_INFLIGHT_PER_USER: '1',
          ASPMED_USAGE_TABLE: usageTable.tableName,
          ASPMED_CLINGO_MAX_CONCURRENT: '1',
          AWS_REGION: this.region,
        },
        logDriver: ecs.LogDrivers.awsLogs({
          streamPrefix: 'Service',
          logGroup: webLogs,
        }),
      },
      healthCheckGracePeriod: cdk.Duration.seconds(120),
    });
    if (accessLogsBucket) {
      service.loadBalancer.logAccessLogs(accessLogsBucket, 'alb');
    }
    privateAccessExclusions.forEach((exclusion) => {
      service.loadBalancer.node.addDependency(exclusion);
    });
    const targetGroup = service.targetGroup.node.defaultChild as elbv2.CfnTargetGroup;
    targetGroup.overrideLogicalId('AspmedPrivateTargetGroup');
    usageTable.grantReadWriteData(service.taskDefinition.taskRole);
    usageTable.grant(service.taskDefinition.taskRole, 'dynamodb:TransactWriteItems');
    service.taskDefinition.node.addDependency(imageScanGate);

    if (props.enableSecurityAlarms) {
      let alarmAction: cloudwatchActions.SnsAction | undefined;
      if (props.alarmEmail) {
        const topic = new sns.Topic(this, 'SecurityAlerts');
        topic.addToResourcePolicy(new iam.PolicyStatement({
          effect: iam.Effect.DENY,
          principals: [new iam.AnyPrincipal()],
          actions: ['sns:Publish'],
          resources: [topic.topicArn],
          conditions: { Bool: { 'aws:SecureTransport': 'false' } },
        }));
        topic.addSubscription(new subscriptions.EmailSubscription(props.alarmEmail));
        alarmAction = new cloudwatchActions.SnsAction(topic);
        new budgets.CfnBudget(this, 'BedrockDailyBudget', {
          budget: {
            budgetName: `${this.stackName}-BedrockDailyBudget`,
            budgetType: 'COST',
            timeUnit: 'DAILY',
            budgetLimit: { amount: 5, unit: 'USD' },
            costFilters: { Service: ['Amazon Bedrock'] },
          },
          notificationsWithSubscribers: [{
            notification: {
              comparisonOperator: 'GREATER_THAN',
              notificationType: 'ACTUAL',
              threshold: 80,
              thresholdType: 'PERCENTAGE',
            },
            subscribers: [{
              address: props.alarmEmail,
              subscriptionType: 'EMAIL',
            }],
          }],
        });
      }
      const quotaMetric = new logs.MetricFilter(this, 'QuotaBlocks', {
        logGroup: webLogs,
        metricNamespace: 'Aspmed/Security',
        metricName: 'QuotaBlocks',
        filterPattern: logs.FilterPattern.stringValue('$.event', '=', 'quota_blocked'),
        metricValue: '1',
      });
      const quotaAlarm = new cloudwatch.Alarm(this, 'QuotaBlockAlarm', {
        metric: quotaMetric.metric({ statistic: 'Sum', period: cdk.Duration.minutes(5) }),
        threshold: 1,
        evaluationPeriods: 1,
        treatMissingData: cloudwatch.TreatMissingData.NOT_BREACHING,
      });
      const errorMetric = new logs.MetricFilter(this, 'ServerErrors', {
        logGroup: webLogs,
        metricNamespace: 'Aspmed/Security',
        metricName: 'ServerErrors',
        filterPattern: logs.FilterPattern.stringValue('$.event', '=', 'server_error'),
        metricValue: '1',
      });
      const errorAlarm = new cloudwatch.Alarm(this, 'ServerErrorAlarm', {
        metric: errorMetric.metric({ statistic: 'Sum', period: cdk.Duration.minutes(5) }),
        threshold: 5,
        evaluationPeriods: 1,
        treatMissingData: cloudwatch.TreatMissingData.NOT_BREACHING,
      });
      const authFailureMetric = new logs.MetricFilter(this, 'AuthFailures', {
        logGroup: webLogs,
        metricNamespace: 'Aspmed/Security',
        metricName: 'AuthFailures',
        filterPattern: logs.FilterPattern.all(
          logs.FilterPattern.stringValue('$.event', '=', 'api_access'),
          logs.FilterPattern.numberValue('$.status', '=', 401),
        ),
        metricValue: '1',
      });
      const authFailureAlarm = new cloudwatch.Alarm(this, 'AuthFailureAlarm', {
        metric: authFailureMetric.metric({ statistic: 'Sum', period: cdk.Duration.minutes(5) }),
        threshold: 10,
        evaluationPeriods: 1,
        treatMissingData: cloudwatch.TreatMissingData.NOT_BREACHING,
      });
      const validationFailureMetric = new logs.MetricFilter(this, 'ValidationFailures', {
        logGroup: webLogs,
        metricNamespace: 'Aspmed/Security',
        metricName: 'ValidationFailures',
        filterPattern: logs.FilterPattern.all(
          logs.FilterPattern.stringValue('$.event', '=', 'api_access'),
          logs.FilterPattern.numberValue('$.status', '=', 422),
        ),
        metricValue: '1',
      });
      const validationFailureAlarm = new cloudwatch.Alarm(this, 'ValidationFailureAlarm', {
        metric: validationFailureMetric.metric({ statistic: 'Sum', period: cdk.Duration.minutes(5) }),
        threshold: 20,
        evaluationPeriods: 1,
        treatMissingData: cloudwatch.TreatMissingData.NOT_BREACHING,
      });
      if (alarmAction) {
        quotaAlarm.addAlarmAction(alarmAction);
        errorAlarm.addAlarmAction(alarmAction);
        authFailureAlarm.addAlarmAction(alarmAction);
        validationFailureAlarm.addAlarmAction(alarmAction);
      }
    }

    // Permit the private VPC-origin ENI path to the ALB's HTTP listener. The managed prefix list
    // is available before CloudFront creates its more restrictive service-managed security group.
    const sdkResourceLogs = new logs.LogGroup(this, 'SdkCustomResourceLogs', {
      retention: logs.RetentionDays.ONE_WEEK,
      removalPolicy: cdk.RemovalPolicy.DESTROY,
    });
    const sdkResourceRole = new iam.Role(this, 'SdkCustomResourceRole', {
      assumedBy: new iam.ServicePrincipal('lambda.amazonaws.com'),
    });
    sdkResourceRole.addToPolicy(new iam.PolicyStatement({
      actions: ['logs:CreateLogStream', 'logs:PutLogEvents'],
      resources: [`${sdkResourceLogs.logGroupArn}:*`],
    }));
    sdkResourceRole.addToPolicy(new iam.PolicyStatement({
      actions: ['ec2:DescribeManagedPrefixLists'],
      resources: ['*'],
    }));
    const prefixList = new cr.AwsCustomResource(this, 'CloudFrontPrefixList', {
      installLatestAwsSdk: false,
      onUpdate: {
        service: 'EC2',
        action: 'describeManagedPrefixLists',
        parameters: {
          Filters: [{ Name: 'prefix-list-name', Values: ['com.amazonaws.global.cloudfront.origin-facing'] }],
        },
        physicalResourceId: cr.PhysicalResourceId.of('cloudfront-origin-facing-prefix-list'),
      },
      role: sdkResourceRole,
      logGroup: sdkResourceLogs,
    });
    const sdkProviderFunction = this.node.findChild(
      'AWS679f53fac002430cb0da5b7982bd2287',
    ) as lambda.Function;
    const sdkProviderResource = sdkProviderFunction.node.defaultChild as lambda.CfnFunction;
    sdkProviderResource.runtime = 'nodejs26.x';
    service.loadBalancer.connections.allowFrom(
      ec2.Peer.prefixList(prefixList.getResponseField('PrefixLists.0.PrefixListId')),
      ec2.Port.tcp(80),
      'CloudFront origin-facing',
    );

    service.targetGroup.configureHealthCheck({ path: '/healthz', healthyHttpCodes: '200' });

    const modelGrants = bedrockGrants(modelId, this.region, this.account);
    for (const grant of modelGrants) {
      service.taskDefinition.taskRole.addToPrincipalPolicy(
        new iam.PolicyStatement({
          actions: ['bedrock:InvokeModel'],
          resources: grant.resources,
          conditions: grant.conditions,
        }),
      );
    }
    service.taskDefinition.taskRole.addToPrincipalPolicy(
      new iam.PolicyStatement({
        actions: ['bedrock:InvokeModel'],
        resources: [`arn:aws:bedrock:${this.region}::foundation-model/amazon.titan-embed-text-v2:0`],
      }),
    );

    const responseHeaders = new cloudfront.ResponseHeadersPolicy(this, 'SecurityHeaders', {
      securityHeadersBehavior: {
        contentSecurityPolicy: {
          contentSecurityPolicy: `default-src 'self'; connect-src 'self' https://cognito-idp.${this.region}.amazonaws.com ${hostedUiDomain}; img-src 'self' data:; style-src 'self' ${styleHash}; script-src 'self' ${scriptHash}; object-src 'none'; base-uri 'none'; frame-ancestors 'none'; form-action 'self'`,
          override: true,
        },
        contentTypeOptions: { override: true },
        frameOptions: { frameOption: cloudfront.HeadersFrameOption.DENY, override: true },
        referrerPolicy: {
          referrerPolicy: cloudfront.HeadersReferrerPolicy.NO_REFERRER,
          override: true,
        },
        strictTransportSecurity: {
          accessControlMaxAge: cdk.Duration.days(365),
          includeSubdomains: true,
          preload: true,
          override: true,
        },
        xssProtection: { protection: true, modeBlock: true, override: true },
      },
    });

    let customHeaders: Record<string, string> | undefined;
    if (props.enableOriginProtection) {
      const originSecret = new secretsmanager.Secret(this, 'OriginHeaderSecret', {
        generateSecretString: { passwordLength: 48, excludePunctuation: true },
        removalPolicy: cdk.RemovalPolicy.DESTROY,
      });
      cdk.Validations.of(originSecret).acknowledge({
        id: 'AwsSolutions::AwsSolutions-SMG4',
        reason: 'The opaque header is an optional defense-in-depth value for a private VPC origin. Rotation requires an atomic CloudFront and ALB listener update, so stack replacement performs rotation instead.',
      });
      const headerValue = originSecret.secretValue.unsafeUnwrap();
      customHeaders = { 'X-Aspmed-Origin': headerValue };
      const listener = service.listener.node.defaultChild as elbv2.CfnListener;
      listener.defaultActions = [{
        type: 'fixed-response',
        fixedResponseConfig: { statusCode: '403', contentType: 'text/plain', messageBody: 'Forbidden' },
      }];
      new elbv2.ApplicationListenerRule(this, 'CloudFrontOriginOnly', {
        listener: service.listener,
        priority: 1,
        conditions: [elbv2.ListenerCondition.httpHeader('X-Aspmed-Origin', [headerValue])],
        action: elbv2.ListenerAction.forward([service.targetGroup]),
      });
    }

    let webAclId: string | undefined;
    if (props.enableWaf) {
      const rules: wafv2.CfnWebACL.RuleProperty[] = [
        {
          name: 'RateLimit',
          priority: 0,
          action: { block: {} },
          statement: { rateBasedStatement: { aggregateKeyType: 'IP', limit: 1000 } },
          visibilityConfig: {
            cloudWatchMetricsEnabled: true, metricName: 'AspmedRateLimit', sampledRequestsEnabled: true,
          },
        },
        {
          name: 'CommonRules',
          priority: 1,
          overrideAction: { none: {} },
          statement: { managedRuleGroupStatement: { vendorName: 'AWS', name: 'AWSManagedRulesCommonRuleSet' } },
          visibilityConfig: {
            cloudWatchMetricsEnabled: true, metricName: 'AspmedCommonRules', sampledRequestsEnabled: true,
          },
        },
      ];
      if (props.enableBotControl) {
        rules.push({
          name: 'BotControl',
          priority: 2,
          overrideAction: { none: {} },
          statement: { managedRuleGroupStatement: { vendorName: 'AWS', name: 'AWSManagedRulesBotControlRuleSet' } },
          visibilityConfig: {
            cloudWatchMetricsEnabled: true, metricName: 'AspmedBotControl', sampledRequestsEnabled: true,
          },
        });
      }
      const webAcl = new wafv2.CfnWebACL(this, 'WebAcl', {
        scope: 'CLOUDFRONT',
        defaultAction: { allow: {} },
        visibilityConfig: {
          cloudWatchMetricsEnabled: true,
          metricName: 'AspmedWebAcl',
          sampledRequestsEnabled: true,
        },
        rules,
      });
      webAclId = webAcl.attrArn;
    }

    const cdnOrigin = origins.VpcOrigin.withApplicationLoadBalancer(service.loadBalancer, {
      protocolPolicy: cloudfront.OriginProtocolPolicy.HTTP_ONLY,
      httpPort: 80,
      readTimeout: cdk.Duration.seconds(60),
      customHeaders,
    });

    // CloudFront terminates viewer TLS, then uses HTTP through its private VPC-origin ENI to the
    // internal ALB. Nothing is cached, and the origin may take up to a minute to answer.
    const dist = new cloudfront.Distribution(this, 'Cdn', {
      webAclId,
      enableLogging: Boolean(accessLogsBucket),
      logBucket: accessLogsBucket,
      logFilePrefix: accessLogsBucket ? 'cloudfront/' : undefined,
      defaultBehavior: {
        origin: cdnOrigin,
        viewerProtocolPolicy: cloudfront.ViewerProtocolPolicy.REDIRECT_TO_HTTPS,
        allowedMethods: cloudfront.AllowedMethods.ALLOW_ALL,
        cachePolicy: cloudfront.CachePolicy.CACHING_DISABLED,
        originRequestPolicy: cloudfront.OriginRequestPolicy.ALL_VIEWER,
        responseHeadersPolicy: responseHeaders,
      },
    });

    if (!props.enableThreatProtection) {
      cdk.Validations.of(pool).acknowledge({
        id: 'AwsSolutions::AwsSolutions-COG8',
        reason: 'Cognito Plus threat protection is a paid option enabled by enableThreatProtection=true. Required TOTP MFA, managed login and PKCE remain enforced by default.',
      });
    }
    if (!props.enableWaf) {
      cdk.Validations.of(dist).acknowledge({
        id: 'AwsSolutions::AwsSolutions-CFR2',
        reason: 'AWS WAF is a paid option enabled by enableWaf=true. Cognito authentication, durable quotas and CloudFront security headers remain enabled by default.',
      });
    }
    if (!props.enableOperationalTelemetry) {
      cdk.Validations.of(vpc).acknowledge({
        id: 'AwsSolutions::AwsSolutions-VPC7',
        reason: 'VPC Flow Logs are a paid operational-telemetry option. The default sample keeps application audit events and enables flow logs with enableOperationalTelemetry=true.',
      });
      cdk.Validations.of(cluster).acknowledge({
        id: 'AwsSolutions::AwsSolutions-ECS4',
        reason: 'Container Insights is a paid operational-telemetry option enabled by enableOperationalTelemetry=true; application logs and security alarms remain available by default.',
      });
      cdk.Validations.of(usageTable).acknowledge({
        id: 'AwsSolutions::AwsSolutions-DDB3',
        reason: 'The retained table stores reconstructible quota counters rather than source or user content. Paid PITR is enabled by enableOperationalTelemetry=true.',
      });
      cdk.Validations.of(service.loadBalancer).acknowledge({
        id: 'AwsSolutions::AwsSolutions-ELB2',
        reason: 'ALB access logs are a paid operational-telemetry option enabled by enableOperationalTelemetry=true; correlated application access events remain enabled by default.',
      });
      cdk.Validations.of(dist).acknowledge({
        id: 'AwsSolutions::AwsSolutions-CFR3',
        reason: 'CloudFront standard access logs are a paid operational-telemetry option enabled by enableOperationalTelemetry=true; WAF and application audit events remain available by default.',
      });
    }
    if (accessLogsBucket) {
      cdk.Validations.of(accessLogsBucket).acknowledge({
        id: 'AwsSolutions::AwsSolutions-S1',
        reason: 'This dedicated bucket is itself the terminal sink for ALB and CloudFront access logs. Sending its own access logs to itself would recurse.',
      });
    }
    cdk.Validations.of(dist).acknowledge({
      id: 'AwsSolutions::AwsSolutions-CFR1',
      reason: 'The research sample has an international user scope, so geographic allow or deny restrictions are not appropriate.',
    });
    cdk.Validations.of(dist).acknowledge({
      id: 'AwsSolutions::AwsSolutions-CFR4',
      reason: 'The sample uses the default CloudFront domain and AWS-managed viewer certificate, which does not expose a configurable minimum TLS policy. Viewer HTTPS redirect and HSTS are enforced; the internal ALB is reachable only through the private VPC origin.',
    });
    cdk.Validations.of(service.taskDefinition).acknowledge({
      id: 'AwsSolutions::AwsSolutions-ECS2',
      reason: 'The task environment contains identifiers, limits and feature configuration only. Credentials and secret values are not stored in environment variables.',
    });
    acknowledgeIamFindings(
      scanRole,
      [`Resource::<${this.getLogicalId(scanLogs.node.defaultChild as logs.CfnLogGroup)}.Arn>:*`],
      'The log-stream suffix wildcard is limited to the dedicated image-scan log group; all ECR permissions use the exact asset repository ARN.',
    );
    acknowledgeIamFindings(
      providerRole,
      [
        `Resource::<${this.getLogicalId(providerLogs.node.defaultChild as logs.CfnLogGroup)}.Arn>:*`,
        `Resource::<${this.getLogicalId(scanOnEvent.node.defaultChild as lambda.CfnFunction)}.Arn>:*`,
      ],
      'The provider can write only to its dedicated log streams and invoke version or alias forms of the dedicated image-scan Lambda ARN.',
    );
    acknowledgeIamFindings(
      service.taskDefinition.taskRole,
      modelGrants.flatMap((grant) => grant.resources)
        .filter((resource) => resource.includes('*'))
        .map((resource) => `Resource::${resource}`),
      'The regional foundation-model wildcard is required by a US cross-region inference profile and constrained by the exact bedrock:InferenceProfileArn condition.',
    );
    if (service.taskDefinition.executionRole) {
      acknowledgeIamFindings(
        service.taskDefinition.executionRole,
        ['Resource::*'],
        'The ECS execution role requires ecr:GetAuthorizationToken on Resource * because that AWS API does not support resource-level permissions; all other grants are asset-scoped.',
      );
    }
    acknowledgeIamFindings(
      sdkResourceRole,
      [
        'Resource::*',
        `Resource::<${this.getLogicalId(sdkResourceLogs.node.defaultChild as logs.CfnLogGroup)}.Arn>:*`,
      ],
      'ec2:DescribeManagedPrefixLists is a read-only lookup API that does not support resource-level permissions; the other wildcard is limited to this role dedicated log-group streams.',
    );

    new cdk.CfnOutput(this, 'Url', { value: `https://${dist.distributionDomainName}` });
    new cdk.CfnOutput(this, 'UserPoolId', { value: pool.userPoolId });
    new cdk.CfnOutput(this, 'UserPoolClientId', { value: client.userPoolClientId });
  }
}
