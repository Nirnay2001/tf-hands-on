provider "aws" {
  region = local.region
}

resource "aws_instance" "bastion_ec2" {
  ami                         = var.ami
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public_subnet_1.id
  associate_public_ip_address = true
  key_name                    = var.key_name

  tags = {
    Name = "${local.env}-Bastion"
  }
  vpc_security_group_ids = [aws_security_group.bastion_security.id]

  depends_on = [aws_route_table_association.public_route]
}

resource "aws_instance" "private_ec2_res" {
  ami           = var.ami
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.private_subnet_1.id
  key_name      = var.key_name

  tags = {
    Name = "${local.env}-private-ec2"
  }
  vpc_security_group_ids = [aws_security_group.private_ec2.id]

  depends_on = [aws_route_table_association.private_subnet]
}

resource "aws_security_group" "bastion_security" {
  name   = "ssh_login"
  vpc_id = aws_vpc.vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.bastion_ssh_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg-bastion_ec2"
  }
}

resource "aws_security_group" "private_ec2" {
  name   = "private_ec2_sg"
  vpc_id = aws_vpc.vpc.id

  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.bastion_security.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "sg-private_ec2"
  }
}