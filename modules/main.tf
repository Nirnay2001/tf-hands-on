provider "aws" {
  region = var.region
}
resource "aws_instance" "ec2_add" {
  ami = var.ec2_ami
  instance_type = var.instence_type
  tags = {
    Name = var.name
  }
}