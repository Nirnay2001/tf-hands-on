resource "aws_vpc" "vpc" {
  cidr_block = "10.0.0.0/16"
  enable_dns_support = false
  enable_dns_hostnames = false

  tags = {
    Name = "${local.env}-vpc"
  }
}