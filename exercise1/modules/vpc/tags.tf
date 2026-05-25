locals {
  source = "exercise1"

  tags = {
    Terraform   = "true"
    Source      = local.source
    Environment = var.env
  }
}
