variable "region" {
  type = string
}

variable "ec2_ami" {
  type = string
}
variable "instence_type" {
  default = "t3.micro"
}

variable "name" {
  type = string
}