variable "region" {
  default = "us-east-1"
}

variable "ubuntu_ami" {
  default = "ami-02fffd5f990bcc920"
}

variable "instence_type" {
  default = "t3.micro"
  
}

variable "ec2_ssh_port" {
  default = 22
}

variable "protocol" {
  default = "tcp"
}

variable "env" {
  type = string

  validation {
    condition = contains(["dev","uat","prod"],var.env)
    error_message = "Invalid environment! Allowed values are dev, stage, or prod."
  }
}

variable "bucket_name"{
  default= {
        dev: "uwf-dev-v2",
        uat: "uwf-uat-v2",
        prod: "uwf-prod-v2",
    }
  
}