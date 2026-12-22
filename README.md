
# Project 02 - Enterprise EC2 and Auto Scaling

## Objective

Build a highly available AWS application hosting environment.

## AWS Services

- Amazon EC2
- Application Load Balancer
- Auto Scaling Group
- Launch Template
- IAM
- Systems Manager
- CloudWatch
- Security Groups
- Elastic Load Balancing

## Existing Infrastructure

Reuses Project 01 Enterprise VPC.

## Architecture

- Region: ap-south-1
- Availability Zones: 2
- Public Subnets: 2
- Private Subnets: 2
- ALB: Internet-facing
- EC2: Private
- Minimum instances: 2
- Maximum instances: 4
- Application: Nginx

## Deployment

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

## Verification

```bash
terraform output
terraform state list
terraform show
```

## Cleanup

```bash
terraform destroy
```
