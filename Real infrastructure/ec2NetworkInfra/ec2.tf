provider "aws" {
  region = local.region
}

resource "tls_private_key" "ec2" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_eip" "eip_ec2" {
  domain = "vpc"
  instance = aws_instance.ec2_create.id
  tags = {
    Name = "ec2-eip"
  }
  depends_on = [ aws_instance.ec2_create ]
}

resource "aws_key_pair" "ec2" {
  key_name   = "${local.env}-ec2-key"
  public_key = tls_private_key.ec2.public_key_openssh
}

resource "local_file" "ec2_private_key" {
  filename        = "${path.module}/${local.env}-ec2-key.pem"
  content         = tls_private_key.ec2.private_key_pem
  file_permission = "0600"
}

resource "aws_instance" "ec2_create" {
  ami           = local.ami
  instance_type = local.instance_type
  key_name      = aws_key_pair.ec2.key_name
  subnet_id     = aws_subnet.public_subnet.id
  vpc_security_group_ids = [
    aws_security_group.ssh_login.id
  ]
}

resource "aws_security_group" "ssh_login" {
  name   = "ssh_login"
  vpc_id = aws_vpc.vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_allowed_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

output "eip_value" {
  value = aws_eip.eip_ec2.public_ip
}