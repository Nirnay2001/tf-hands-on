#Create 3 EC2 instances using count. Then create 3 S3 buckets using for_each with a set.

resource "aws_instance" "count_ec2" {
  count = 3
  ami = var.ubuntu_ami
  instance_type = var.instence_type
  tags = {
    Name = "count_server-${count.index}"
  }
}

resource "aws_s3_bucket" "bucket_creation"{
    for_each = var.bucket_name
    bucket = each.value
    tags = {
        environment = each.key
      
    }
  
}