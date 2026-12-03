resource "aws_route_table" "route_table" {
  vpc_id = aws_vpc.test.id

  # since this is exactly the route AWS will create, the route will be adopted
  route {
    cidr_block = "10.0.21.0/24"
    gateway_id = "local"
  }
  route {
    cidr_block = "10.0.31.0/24"
    gateway_id = "local"
  }
  route {
    cidr_block = "10.0.16.0/24"
    gateway_id = aws_internet_gateway.gw.id
  }
  route {
    cidr_block = "10.0.1.0/24"
    gateway_id = aws_internet_gateway.gw.id
  }

  depends_on = [ aws_subnet.private_subnet-1, aws_subnet.private_subnet-2, aws_subnet.public_subnet-1, aws_subnet.public_subnet-2 ]
}