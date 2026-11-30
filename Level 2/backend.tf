terraform {
  backend "s3" {
    bucket       = "nirnay-terraform-state-unique-12345"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}