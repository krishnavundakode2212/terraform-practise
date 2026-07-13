resource "aws_instance" "t1" {
 ami           = var.ami_id
 instance_type = var.instance_type
 tags = {
   Name = var.tags
 }
}
resource "aws_instance" "t2" {
 ami           = var.ami_id_2
 instance_type = var.instance_type_2
 tags = {
   Name = var.tags_2
 }
}
