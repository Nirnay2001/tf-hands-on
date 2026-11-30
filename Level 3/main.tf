module "test-iac" {
  source = "../modules"
  name = "test-module"
  ec2_ami = "ami-02fffd5f990bcc920"
  region = "us-east-1"
}