variable "region" {
  description = "AWS region for the VPC"
  type        = string
  default     = "eu-central-1"
}

variable "env" {
  description = "Environment name"
  type        = string
  default     = "example"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC, minimum /22 to create 4 /24 subnets"
  type        = string
  default     = "10.0.0.0/22"
  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0)) && tonumber(split("/", var.vpc_cidr)[1]) >= 16 && tonumber(split("/", var.vpc_cidr)[1]) <= 22
    error_message = "Must be a valid CIDR with prefix /16 to /22."
  }
}


