resource "aws_subnet" "public_subnet_1" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.1.0/24"
  availability_zone = local.zone1
  map_public_ip_on_launch = true

  tags = {
    Name = "${local.env}-public-subne-1"
  }
  depends_on = [ aws_vpc.vpc ]
}

resource "aws_subnet" "public_subnet_2" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.10.0/24"
  availability_zone = local.zone2
  map_public_ip_on_launch = true

  tags = {
    Name = "${local.env}-public-subnet-2"
  }
  depends_on = [ aws_vpc.vpc ]
}

resource "aws_subnet" "private_subnet_1" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.24.0/24"
  availability_zone = local.zone1
  tags = {
    Name = "${local.env}-private-subnet-1"
  }
  depends_on = [ aws_vpc.vpc ]
}

resource "aws_subnet" "private_subnet_2" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.31.0/24"
  availability_zone = local.zone2
  tags = {
    Name = "${local.env}-private-subnet-2"
  }
  depends_on = [ aws_vpc.vpc ]
}
