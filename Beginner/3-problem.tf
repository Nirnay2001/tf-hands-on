#Add outputs: EC2 public IP and bucket ARN. Print them with terraform output.
resource "aws_instance" "ec2_output" {
  ami = "ami-02fffd5f990bcc920"
  instance_type = "t3.micro"
  tags = {
    Name = "server02"

  }
  vpc_security_group_ids = [aws_security_group.ssh_access.id]
}

resource "aws_security_group" "ssh_login" {
    name = "ssh_login"
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = [ "0.0.0.0/0" ]
    }
}

output "public_ip" {
  value = aws_instance.create_ec2.public_ip
}