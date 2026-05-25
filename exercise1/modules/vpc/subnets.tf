# The 4 subnets, publics first then privates
# subnets are calculated to each have 4 x /24 subnet from vpc_cidr
locals {
  bits        = 24 - tonumber(split("/", var.vpc_cidr)[1])
  subnet_list = cidrsubnets(var.vpc_cidr, [for i in range(4) : local.bits]...)

  public = {
    for i in range(2) : "public-${i}" => {
      cidr = local.subnet_list[i],
      az   = data.aws_availability_zones.azs.names[i],
    }
  }
  private = {
    for i in range(2) : "private-${i}" => {
      cidr = local.subnet_list[i + 2],
      az   = data.aws_availability_zones.azs.names[i],
    }
  }
}

# Public subnets
resource "aws_subnet" "public" {
  for_each = local.public

  vpc_id            = aws_vpc.main.id
  availability_zone = each.value.az
  cidr_block        = each.value.cidr
  # Public access in this subnet
  map_public_ip_on_launch = true
  # Tags
  tags = merge(
    {
      Name = "${var.env}-${each.key}",
    },
    local.tags,
  )
}

# Private subnets
resource "aws_subnet" "private" {
  for_each = local.private

  vpc_id            = aws_vpc.main.id
  availability_zone = each.value.az
  cidr_block        = each.value.cidr
  # Tags
  tags = merge(
    {
      Name = "${var.env}-${each.key}",
    },
    local.tags,
  )
}

