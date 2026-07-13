resource "aws_instance" "t1" {
 ami           = "ami-002192a70217ac181"
 instance_type = "t2.medium"
 tags = {
   Name = "saikrishna"
 }
}