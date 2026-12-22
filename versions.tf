
terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  # Add the backend block right here:
  backend "s3" {
    bucket       = "rohit-terraform-state-22122026"
    key          = "ec2-autoscaling/dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

