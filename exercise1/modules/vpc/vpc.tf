resource "aws_vpc" "main" {
  region               = var.region
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  # Tags
  tags = merge({
    Name = "${var.env}-vpc",
    },
    local.tags,
  )
}

