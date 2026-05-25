provider "aws" {
  region = "eu-central-1"
}
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
  required_version = ">= 1.15.2"
}

module "exercise_1" {
  source   = "../modules/vpc"
  vpc_cidr = "10.0.0.0/22"  # default
  region   = "eu-central-1" # default
  env      = "example"      # default
}

output "vpc_id" {
  value = module.exercise_1.vpc_id
}

output "public_subnet_ids" {
  value = module.exercise_1.public_subet_ids
}

output "private_subnet_ids" {
  value = module.exercise_1.private_subnet_ids
}
