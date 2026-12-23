# AWS VPC Infrastructure Requirement

## Objective
Generate Terraform code to provision a basic AWS network and EC2 infrastructure.

## Requirements

1. Create one VPC with CIDR block `10.0.0.0/16`.
2. Create two public subnets in different Availability Zones.
3. Create an Internet Gateway and attach it to the VPC.
4. Create a public route table with a default route to the Internet Gateway.
5. Associate both public subnets with the route table.
6. Create a security group:
   - Allow HTTP traffic on port 80 from the internet.
   - Allow SSH traffic on port 22 only from a configurable trusted IP range.
7. Launch one EC2 instance in the first public subnet.
8. Use the latest suitable Amazon Linux 2023 AMI.
9. Enable public IP assignment for the EC2 instance.
10. Add the tag `Project = AI-Terraform-Automation` to resources.

## Terraform requirements

- Use separate files: `main.tf`, `providers.tf`, `variables.tf`, and `outputs.tf`.
- Use variables for configurable values such as AWS region, instance type, and trusted SSH CIDR.
- Define variable types and descriptions.
- Use Terraform data sources where appropriate, including for the Amazon Linux 2023 AMI.
- Do not hardcode AWS credentials.
- Provide outputs for the VPC ID, subnet IDs, security group ID, and EC2 instance ID.

## Important restrictions

- Generate Terraform code only.
- Do not run `terraform apply`.
- Do not create or deploy AWS resources.
- Explain the purpose of each generated file and any required AWS permissions.