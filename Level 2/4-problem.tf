#Create the NAT gateway only when env == "prod" using a conditional.

resource "aws_vpc" "vpc" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_internet_gateway" "gateway" {
  vpc_id = aws_vpc.vpc.id
}

resource "aws_nat_gateway" "nat" {
    count = var.env == "prod" ? 1 : 0
  vpc_id            = aws_vpc.vpc.id
  availability_mode = "regional"
}