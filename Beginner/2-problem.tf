#Create a security group with SSH (22) and HTTP (80), and attach it to the EC2.

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "ec2_ssh" {
  ami = "ami-02fffd5f990bcc920"
  instance_type = "t3.micro"
  tags = {
    Name = "Server01" 
  }
  vpc_security_group_ids = [aws_security_group.ssh_access.id]
}

resource "aws_security_group" "ssh_access" {
  name = "ssh_access"
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
  }
}