resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "${local.env}-igw"
  }
  depends_on = [ aws_vpc.vpc ]
}