#Add validation so env accepts only dev, stage, or prod. Test with a wrong value.
resource "aws_instance" "validate_ec2" {
  ami = var.ubuntu_ami
  instance_type = var.instence_type
  tags = {
    Name = "Validate-ec2"
  }
  vpc_security_group_ids = [ aws_security_group.ssh_entry.id ]

}

resource "aws_security_group" "ssh_entry" {
  name = "ssh_entry"

  ingress {
    from_port = var.ec2_ssh_port
    to_port = var.ec2_ssh_port
    protocol = var.protocol
    cidr_blocks = [ "0.0.0.0/0" ]
  }
}