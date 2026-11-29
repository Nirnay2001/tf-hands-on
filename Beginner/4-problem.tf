data "aws_ami" "amazon_linux" {
  most_recent      = true
  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "amazon_ec2" {
  ami = data.aws_ami.amazon_linux.name
  instance_type = "t3.micro"

  tags = {
   Name = "AmazonServer01" 
  }
  vpc_security_group_ids = [aws_security_group.ssh_access_amazon.id]
}

resource "aws_security_group" "ssh_access_amazon" {
  name = "ssh_access_amazon"
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
  }
}

output "ip_public" {
  value = aws_instance.amazon_ec2.public_ip
}