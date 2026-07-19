resource "aws_instance" "t1" {
 ami           = var.ami_id
 instance_type = var.instance_type
 tags = {
   Name = var.tags
 }
}

