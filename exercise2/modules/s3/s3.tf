resource "aws_s3_bucket" "backup" {
  region        = var.region
  bucket_prefix = "${var.env}-backup-"
  force_destroy = false # explicitly set

  lifecycle {
    prevent_destroy = true
  }

  tags = merge(
    {
      Name = "${var.env}-backup-s3",
    },
    local.tags
  )
}
