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

