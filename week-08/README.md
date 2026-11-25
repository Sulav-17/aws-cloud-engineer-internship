# Week 8: Infrastructure as Code

## Summary

This week, I recreated the network from Week 5 using Terraform instead of setting everything up manually in the AWS console. I reviewed the plan, created 19 resources, and checked that Terraform was tracking them correctly. Running the plan again showed no changes, confirming the network matched my code. 

## What I Did

I used Terraform to create a VPC with two public subnets, two private subnets, an internet gateway, and one NAT gateway across two Availability Zones. 

## Terraform Commands

- `terraform init`: Downloads the provider and module needed for the configuration.
- `terraform plan`: Shows what Terraform would create, change, or delete.
- `terraform apply`: Makes the planned changes in AWS.
- `terraform state list`: Lists the resources Terraform manages.
- `terraform destroy`: Removes the resources managed by this configuration.

## What I Learned

Terraform lets me define infrastructure in code and recreate it without repeating console steps. State links the code to the actual AWS resources. I checked the state list and ran another plan, which confirmed that the infrastructure matched the configuration.

Drift happens when actual resources differ from the code, such as when someone changes them manually in the console.
