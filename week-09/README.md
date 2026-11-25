# Week 9: Containers and ECS Fargate

## Summary

This week, I packaged PropertyLite into a Docker image, uploaded it to Amazon ECR, and used Terraform to deploy it on ECS Fargate with its own network. I confirmed the container was running and tested the health endpoint successfully. One challenge was getting Docker working in Ubuntu, which I fixed by enabling WSL integration and updating my user permissions. I learned how Docker packages an application, how ECR stores the image, and how Fargate runs it without me managing an EC2 server.

## What I Did

- Created a Dockerfile using Python 3.12.
- Built the image locally and pushed it to ECR.
- Created the VPC, ECS cluster, execution role, security group, task definition, and service using Terraform.
- Allowed access to port 8080 from my public IP only.
- Confirmed one task was running and tested the application.
- Exported the task definition and saved screenshots.

## How It Works

ECR stores the Docker image. ECS manages the service, and Fargate provides the compute needed to run the container. The task runs in a public subnet, and its security group controls access to the application.

## Build Command

Run from the repository root:

    docker build -f week-09/Dockerfile -t property-api ./propertylite
