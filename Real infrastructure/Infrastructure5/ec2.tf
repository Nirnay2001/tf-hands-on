provider "aws" {
  region = local.region
}

resource "aws_instance" "bastion_ec2" {
  ami = local.ami
  instance_type = local.instance_type
  subnet_id = aws_subnet.public_subnet.id
  key_name = var.key_name
  tags = {
    Name = "${local.env}-bastion"
  }
  vpc_security_group_ids = [ aws_security_group.bastion_ssh.id ]
  
  depends_on = [ aws_security_group.bastion_ssh ]

}

resource "aws_instance" "private_ec2" {
  ami = local.ami
  instance_type = local.instance_type
  subnet_id = aws_subnet.private_subnet.id
  tags = {
    Name = "${local.env}-private"
  }
  vpc_security_group_ids = [ aws_security_group.private_ssh.id ]

  depends_on = [ aws_security_group.private_ssh ]
}

resource "aws_security_group" "bastion_ssh" {
  name = "bastion_ssh"
  vpc_id = aws_vpc.vpc.id
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = [var.bastion_ssh_cidr]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = [ "0.0.0.0/0" ]
  }
  tags = {
    Name = "${local.env}-sw"
  }
}

resource "aws_security_group" "private_ssh" {
  name = "private_ssh"
  vpc_id = aws_vpc.vpc.id
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    security_groups = [ aws_security_group.bastion_ssh.id ]
  }

  egress {
    from_port = "0"
    to_port = "0"
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.env}-sg"
  }
}