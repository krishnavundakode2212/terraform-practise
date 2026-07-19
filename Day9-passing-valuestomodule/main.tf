module "dev" {
  source ="../Day9-Modules"
  ami_id = "ami-002192a70217ac181"
    instance_type = "t2.micro"
    tags = "Dev Instance"
} 