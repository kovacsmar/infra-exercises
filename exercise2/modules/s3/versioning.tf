resource "aws_s3_bucket_versioning" "backup" {
  bucket = aws_s3_bucket.backup.id
  region = var.region

  versioning_configuration {
    status = "Enabled"
  }
}
