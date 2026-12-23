variable "aws_region" {
  description = "AWS region in which to create the infrastructure."
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block."
  }
}

variable "public_subnet_cidrs" {
  description = "IPv4 CIDR blocks for the two public subnets, in subnet order."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]

  validation {
    condition = length(var.public_subnet_cidrs) == 2 && alltrue([
      for cidr in var.public_subnet_cidrs : can(cidrnetmask(cidr))
    ])
    error_message = "public_subnet_cidrs must contain exactly two valid IPv4 CIDR blocks."
  }
}

variable "trusted_ssh_cidr" {
  description = "Trusted IPv4 CIDR range allowed to connect over SSH, such as 203.0.113.10/32. Keep this as narrow as practical."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.trusted_ssh_cidr))
    error_message = "trusted_ssh_cidr must be a valid IPv4 CIDR block, for example 203.0.113.10/32."
  }
}

variable "instance_type" {
  description = "EC2 instance type for the Amazon Linux 2023 instance."
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "Optional name of an existing EC2 key pair for SSH access. Leave null to launch without a key pair."
  type        = string
  default     = null
  nullable    = true
}

variable "name_prefix" {
  description = "Prefix used in the Name tag for created resources."
  type        = string
  default     = "ai-terraform-automation"
}
