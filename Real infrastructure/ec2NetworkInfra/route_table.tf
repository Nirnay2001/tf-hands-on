resource "aws_route_table" "public_table" {
  vpc_id = aws_vpc.vpc.id
}

resource "aws_route" "internet_access" {
  route_table_id = aws_route_table.public_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public_subnet_route" {
  subnet_id = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_table.id
}