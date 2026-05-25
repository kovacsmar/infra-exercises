locals {
  source = "exercise2"

  tags = {
    Terraform   = "true"
    Source      = local.source
    Environment = var.env
  }
}
