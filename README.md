
# Enterprise AWS Networking using Terraform

## Objective

Provision enterprise-style AWS networking infrastructure
using Terraform.

## AWS Services

- Amazon VPC
- Public and Private Subnets
- Internet Gateway
- NAT Gateway
- Elastic IP
- Route Tables
- Security Groups
- Network ACL
- S3 Gateway VPC Endpoint

## Architecture

- Region: us-east-1
- Availability Zones: 2
- VPC CIDR: 10.0.0.0/16
- Public Subnets: 2
- Private Subnets: 2
- NAT Gateways: 1 (development lab)

## Deployment

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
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

## Learning Objectives

- Terraform lifecycle
- AWS networking
- CIDR addressing
- Subnet architecture
- Routing
- Internet Gateway
- NAT Gateway
- Security Groups
- Network ACL
- VPC Endpoints
