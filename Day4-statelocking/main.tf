resource "aws_instance" "t1" {
 ami           = "ami-002192a70217ac181"
 instance_type = "t2.medium"
 tags = {
   Name = "testingg"
 }
}

resource "aws_vpc" "t1" {
 cidr_block = "10.0.0.0/16"
 tags = {
   Name = "devvsai"
 }
}
