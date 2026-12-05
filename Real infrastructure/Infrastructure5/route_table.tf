resource "aws_route_table" "public_table" {
  vpc_id = aws_vpc.vpc.id
  depends_on = [ aws_vpc.vpc ]
}

resource "aws_route" "Internet_access" {
  route_table_id = aws_route_table.public_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.gw.id

  depends_on = [ aws_internet_gateway.gw ]
}

resource "aws_route_table_association" "public_route" {
  subnet_id = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_table.id
  depends_on = [ aws_subnet.public_subnet ]
}

resource "aws_route_table" "private_table" {
  vpc_id = aws_vpc.vpc.id
  depends_on = [ aws_vpc.vpc ]
}

resource "aws_route_table_association" "private_route" {
  subnet_id = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_table.id
  depends_on = [ aws_subnet.private_subnet ]
}