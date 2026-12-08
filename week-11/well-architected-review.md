# Well-Architected Review

PropertyLite is a Python Flask API that serves real estate listings. The project covers deploying, securing, scaling, and operating the application on AWS using infrastructure as code and automated deployments.

## 1. Operational Excellence
Terraform makes infrastructure repeatable, and GitHub Actions automates application deployment.
The deployment workflow lacks automated application tests. Adding them would help catch errors before changes reach the running service.

## 2. Security
IAM permissions, security groups, and temporary credentials control access to AWS resources.
Some deployment permissions are broader than necessary. Restricting them to specific resources and actions would reduce exposure.

## 3. Reliability
The project explores load balancing, Auto Scaling, and backups to support availability and recovery.
These capabilities need to be combined into a complete deployment, with recovery tests to confirm the application can withstand failures.

## 4. Performance Efficiency
EC2, Lambda, and ECS Fargate provide different options for running application workloads.
Consistent performance benchmarks are missing. Load testing would help select suitable compute resources based on response times and demand.

## 5. Cost Optimization
Budget alerts and resource cleanup help control spending throughout the project.
Shared account usage makes project costs harder to identify. Consistent resource tags would improve cost tracking and reveal unnecessary spending.

## 6. Sustainability
Small lab environments and resource cleanup limit unnecessary infrastructure usage.
Resource sizing is not yet based on sustained workload measurements. Matching capacity to actual demand would reduce idle resources and waste.