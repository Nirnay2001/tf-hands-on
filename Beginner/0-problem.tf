#Create one S3 bucket. Run init, plan, apply, then destroy.

resource "aws_s3_bucket" "create_s3" {
  bucket = "uwf-uat-us-east-1"
  tags = {
    Name = "My bucket"
    Environment = "UAT"
  }
}