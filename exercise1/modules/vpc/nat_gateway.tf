resource "aws_eip" "natgw" {
  domain = "vpc"


  tags = merge(
    {
      Name = "${var.env}-eip",
    },
    local.tags,
  )

  depends_on = [aws_internet_gateway.gw]
}

resource "aws_nat_gateway" "natgw" {
  allocation_id = aws_eip.natgw.id
  subnet_id     = aws_subnet.public["public-0"].id

  tags = merge(
    {
      Name = "${var.env}-natgw",
    },
    local.tags,
  )

  depends_on = [aws_internet_gateway.gw]
}
