variable "region" {
  default = "us-east-1"
}

variable "ubuntu_ami" {
  default = "ami-02fffd5f990bcc920"
}

variable "instence_type" {
  #default = "t3.micro"
  type = string
}

variable "ec2_ssh_port" {
  default = 22
}

variable "protocol" {
  default = "tcp"
}