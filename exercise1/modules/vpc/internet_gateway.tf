resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id
  # Tags
  tags = merge(
    {
      Name = "${var.env}-gw",
    },
    local.tags,
  )
}
