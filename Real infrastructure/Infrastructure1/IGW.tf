resource "aws_internet_gateway" "gw" {
    vpc_id = aws_vpc.vpc.id
    tags = {
     Name = "main-gw" 
    }
    depends_on = [ aws_vpc.vpc ]
  
}