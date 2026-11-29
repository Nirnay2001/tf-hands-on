provider "aws" {
  region = var.region
}

resource "aws_instance" "ec2-01" {
  ami = var.ubuntu_ami
  instance_type = var.instence_type
  tags = {
   Name = "2server01" 
  }
  vpc_security_group_ids = [ aws_security_group.ssh_access.id ]
}

resource "aws_security_group" "ssh_access" {
  name = "ssh_access"
  ingress {
    from_port = var.ec2_ssh_port
    to_port = var.ec2_ssh_port
    protocol = var.protocol
    cidr_blocks = [ "0.0.0.0/0" ]
  }
}