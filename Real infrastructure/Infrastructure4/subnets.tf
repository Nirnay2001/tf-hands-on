resource "aws_subnet" "public_subnet_1" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.1.0/24"
  availability_zone = local.zone1
  map_public_ip_on_launch = true

  tags = {
    Name = "${local.env}-public"
  }
}

resource "aws_subnet" "private_subnet_1" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.2.0/24"
  availability_zone = local.zone1

  tags = {
    Name = "${local.env}-private"
  }
}
