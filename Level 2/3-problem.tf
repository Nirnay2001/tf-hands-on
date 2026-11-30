#Use locals for common tags (env, owner, project) and use merge() on every resource.

resource "aws_instance" "test_common_local" {
  ami = var.ubuntu_ami
  instance_type = var.instence_type
  tags = merge(local.common_tags,{
    Name = "Test-001"
  })
}