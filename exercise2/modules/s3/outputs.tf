output "backup_bucket_id" {
  value       = aws_s3_bucket.backup.id
  description = "ID of the backup bucket"
}
output "backup_bucket_arn" {
  value       = aws_s3_bucket.backup.arn
  description = "ARN of the backup bucket"
}
