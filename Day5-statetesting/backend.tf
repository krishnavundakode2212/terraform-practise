terraform {
    backend "s3" {
        bucket = "terraform-practise-state-lockingfwfewfwe"
        key    = "terraform.tfstate"
        region = "us-east-1"  
        use_lockfile = false
        ##dynamodb_table = "terraform-state-locking"
}
}