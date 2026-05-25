terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0"
    }
  }
  required_version = ">= 1.15.2"
}

provider "aws" {
  region = "eu-central-1"
}

module "backup_bucket" {
  source = "./modules/s3"

  region      = "eu-central-1"                                     # default
  env         = "example"                                          # default
  upload_arns = ["arn:aws:iam::123456789012:role/backup_uploader"] # default
}

output "bucket_id" {
  value       = module.backup_bucket.backup_bucket_id
  description = "ID of the backup bucket"
}

output "bucket_arn" {
  value       = module.backup_bucket.backup_bucket_arn
  description = "ARN of the backup bucket"
}
