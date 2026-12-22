
variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project identifier"
  type        = string
  default     = "enterprise-network"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_project_tag" {
  description = "Project 1 VPC project tag"
  type        = string
  default     = "enterprise-network"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "min_size" {
  description = "Minimum ASG instances"
  type        = number
  default     = 2
}

variable "desired_capacity" {
  description = "Desired ASG instances"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum ASG instances"
  type        = number
  default     = 4
}

variable "target_cpu_utilization" {
  description = "Target average CPU utilization"
  type        = number
  default     = 50
}

variable "health_check_grace_period" {
  description = "ASG health check grace period"
  type        = number
  default     = 180
}

variable "allowed_http_cidr" {
  description = "Public clients allowed to access the demo ALB"
  type        = string
  default     = "0.0.0.0/0"
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs"
  type        = list(string)

  default = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs"
  type        = list(string)

  default = [
    "10.0.11.0/24",
    "10.0.12.0/24"
  ]
}

variable "enable_nat_gateway" {
  description = "Enable NAT Gateway"
  type        = bool
  default     = true
}

variable "enable_s3_endpoint" {
  description = "Enable S3 Gateway VPC Endpoint"
  type        = bool
  default     = true
}

variable "allowed_application_cidr" {
  description = "Trusted network allowed to access application workloads"
  type        = string
  default     = "10.0.0.0/16"
}
