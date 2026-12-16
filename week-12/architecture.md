# PropertyLite – Capstone Architecture

## Objective

Deploy PropertyLite as a production-style application on AWS,
combining the infrastructure, security, automation, and monitoring
implemented throughout the internship.

## Architecture

- VPC with public and private subnets across two availability zones.
- Internet Gateway and NAT Gateway for network connectivity.
- Application Load Balancer to distribute incoming requests.
- ECS Fargate to run containerized PropertyLite instances.
- ECR to store Docker images.
- DynamoDB to store property listings instead of the local CSV.
- IAM roles and security groups to control access.
- GitHub Actions with OIDC for automated deployments.
- CloudWatch and SNS for monitoring and alerts.
- Terraform for infrastructure provisioning and teardown.

## Advanced Features

1. Blue/green deployment: Test new application versions before
   redirecting traffic, with the ability to roll back.

2. Disaster recovery: Simulate an availability zone failure,
   verify service recovery, and document RTO and RPO.

## Expected Outcome

A repeatable AWS deployment that supports automated releases,
secure access, fault recovery, monitoring, and cost control.# PropertyLite – Capstone Architecture

## Objective

Deploy PropertyLite as a production-style application on AWS,
combining the infrastructure, security, automation, and monitoring
implemented throughout the internship.

## Architecture

- VPC with public and private subnets across two availability zones.
- Internet Gateway and NAT Gateway for network connectivity.
- Application Load Balancer to distribute incoming requests.
- ECS Fargate to run containerized PropertyLite instances.
- ECR to store Docker images.
- DynamoDB to store property listings instead of the local CSV.
- IAM roles and security groups to control access.
- GitHub Actions with OIDC for automated deployments.
- CloudWatch and SNS for monitoring and alerts.
- Terraform for infrastructure provisioning and teardown.

## Advanced Features

1. Blue/green deployment: Test new application versions before
   redirecting traffic, with the ability to roll back.

2. Disaster recovery: Simulate an availability zone failure,
   verify service recovery, and document RTO and RPO.
