resource "aws_s3_bucket_policy" "allow_access_from_another_account" {
  bucket = aws_s3_bucket.backup.id
  region = var.region

  policy = jsonencode(
    {
      Version = "2012-10-17"
      Statement = [
        {
          Effect    = "Allow"
          Principal = { AWS = var.upload_arns }
          Action    = ["s3:PutObject"]
          Resource  = "${aws_s3_bucket.backup.arn}/*"
      }]

    }
  )
}
