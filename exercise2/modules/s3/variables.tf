variable "region" {
  description = "AWS region for the S3 bucket"
  type        = string
  default     = "eu-central-1"
}

variable "env" {
  description = "Environment name"
  type        = string
  default     = "example"
}

variable "upload_arns" {
  description = "List of ARNs that can put object to the bucket"
  type        = list(string)
  default     = ["arn:aws:iam::123456789012:role/backup_uploader"]
}
