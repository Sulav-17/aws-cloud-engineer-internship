# Week 10 – CI/CD with GitHub Actions

## Summary

This week, I set up a CI/CD pipeline using GitHub Actions to automate deploying PropertyLite. Previously, I had to manually build the Docker image, push it to Amazon ECR, and update the ECS service. Now, pushing changes to the main branch triggers those steps automatically. I connected GitHub to AWS using OIDC, which gives the workflow temporary credentials instead of storing permanent AWS access keys in the repository. One challenge was that AWS initially rejected the login. After checking the workflow and IAM trust policy, I found that GitHub was sending an identity containing my account and repository IDs, while the policy only included their names. I updated the policy to match, and authentication worked. To verify the full process, I changed the health endpoint to return version 1.1, pushed the change, and confirmed that ECS deployed it and the running application showed the updated version. This helped me understand how code moves from a repository into a running application and how to troubleshoot authentication when the deployment gets blocked.

## What I Did

Set up GitHub Actions to automatically deploy PropertyLite when I push changes to main. The workflow builds the Docker image, pushes it to Amazon ECR, and updates the ECS service.

GitHub connects to AWS through OIDC and an IAM role. This uses temporary credentials, so I don’t need to store AWS access keys in GitHub.

## Deployment Flow

Push to main → GitHub Actions → Build Docker image → Push to ECR → Deploy to ECS

## Challenge and Fix

The workflow initially failed because AWS rejected the login. GitHub included my account and repository IDs in its identity, but the role’s trust policy only had their names.

I checked the identity GitHub was sending and updated the trust policy to match my repository and main branch. Authentication worked after that.


## What I Learned

I learned how a code change can trigger an automatic deployment and how the IAM trust policy controls which GitHub repository can access AWS.
