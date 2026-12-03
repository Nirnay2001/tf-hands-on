resource "aws_subnet" "public_subnet-1" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = "10.0.1.0/24"
  availability_zone = local.zone1
  map_public_ip_on_launch = true
  tags = {
    Name = "${local.env}-public-subnet-1"
  }
  depends_on = [ aws_vpc.vpc ]
}

resource "aws_subnet" "public_subnet-2" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.16.0/24"
  availability_zone = local.zone2
  map_public_ip_on_launch = true
  tags = {
    Name = "${local.env}-public-subnet-2"  
  }
  depends_on = [ aws_vpc.vpc ]
}

resource "aws_subnet" "private_subnet-1" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.21.0/24"
  availability_zone = local.zone1
  
  tags = {
    Name = "${local.env}-private-subnet-1"
  }
  depends_on = [ aws_vpc.vpc ]
}

resource "aws_subnet" "private_subnet-2" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.31.0/24"
  availability_zone = local.zone2
  tags = {
    Name = "${local.env}-private-subnet-2"
  }
  depends_on = [ aws_vpc.vpc ]
}