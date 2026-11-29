#Use user_data to install nginx on EC2. Open the public IP in the browser.

resource "aws_instance" "user_ec2" {
  ami = "ami-02fffd5f990bcc920"
  instance_type = "t3.micro"
  tags = {
    Name = "Ubuntu-nginx" 
  }

  user_data = <<-EOF
  #!/bin/bash
  sudo apt-get update -y
  sudo apt-get install nginx -y
  sudo systemctl enable nginx
  sudo systemctl start nginx
  EOF

  vpc_security_group_ids = [aws_security_group.ssh_user.id]
}

resource "aws_security_group" "ssh_user" {
  name = "ssh_user"
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = [ "0.0.0.0/0" ]
  }
}