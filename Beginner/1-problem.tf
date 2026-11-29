#Launch one EC2 (t2.micro) with a Name tag. Change the tag and see the plan.
provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "create_ec2" {
  ami = "ami-02fffd5f990bcc920"
  instance_type = "t3.micro"
  tags = {
    Name = "Webapp"
  }
}