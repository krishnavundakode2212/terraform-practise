resource "aws_vpc" "dev" {
  cidr_block = "10.0.0.0/16"
}


resource "aws_s3_bucket" "logs" {
  bucket = "my-logs-bucket-12345232fgerge"
}

