terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  # Credentials are resolved through the standard AWS credential chain
  # (environment, shared config, IAM role, etc.); none are stored here.
  default_tags {
    tags = {
      Project   = "AI-Terraform-Automation"
      ManagedBy = "Terraform"
    }
  }
}
