provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "create_backup" {
  bucket = "nirnay-terraform-state-unique-12345"
  tags = {
   Name = "terraform-state" 
  }
}

resource "aws_s3_bucket_versioning" "version" {
  bucket = aws_s3_bucket.create_backup.id
  versioning_configuration {
    status = "Enabled"
  }
}

