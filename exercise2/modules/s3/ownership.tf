resource "aws_s3_bucket_ownership_controls" "backup" {
  bucket = aws_s3_bucket.backup.id
  region = var.region

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}
