variable "ami" {
  default = "ami-02fffd5f990bcc920"
}

variable "key_name" {
  type        = string
  description = "Name of an existing EC2 key pair in the configured AWS region."
}

variable "bastion_ssh_cidr" {
  type        = string
  description = "Your public IPv4 address in CIDR notation, preferably with a /32 mask."

  validation {
    condition     = can(cidrnetmask(var.bastion_ssh_cidr))
    error_message = "bastion_ssh_cidr must be a valid CIDR range, such as 203.0.113.10/32."
  }
}