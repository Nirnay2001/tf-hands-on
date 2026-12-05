resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.vpc.id
    cidr_block = "10.0.1.0/24"
    availability_zone = local.zone1
    map_public_ip_on_launch = true

    tags = {
      Name = "${local.env}-subnet-public"
    }
    depends_on = [ aws_vpc.vpc ]
}

resource "aws_subnet" "private_subnet" {
  vpc_id = aws_vpc.vpc.id
  cidr_block = "10.0.10.0/24"
  availability_zone = local.zone1

  tags = {
    Name = "${local.env}-subnet-private"
  }
  depends_on = [ aws_vpc.vpc ]
}