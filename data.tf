
# Discover Project 1 VPC

data "aws_vpc" "main" {
  filter {
    name   = "tag:Name"
    values = ["enterprise-network-vpc"]
  }

  filter {
    name   = "tag:Project"
    values = [var.vpc_project_tag]
  }
}

# Discover Public Subnets

data "aws_subnets" "public" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }

  filter {
    name   = "tag:Tier"
    values = ["Public"]
  }

  filter {
    name   = "tag:Project"
    values = [var.vpc_project_tag]
  }
}

# Discover Private Subnets

data "aws_subnets" "private" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }

  filter {
    name   = "tag:Tier"
    values = ["Private"]
  }

  filter {
    name   = "tag:Project"
    values = [var.vpc_project_tag]
  }
}

# Discover latest Amazon Linux 2023 AMI

data "aws_ssm_parameter" "amazon_linux" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

locals {
  public_subnet_ids = sort(data.aws_subnets.public.ids)

  private_subnet_ids = sort(data.aws_subnets.private.ids)

  ami_id = data.aws_ssm_parameter.amazon_linux.value
}
