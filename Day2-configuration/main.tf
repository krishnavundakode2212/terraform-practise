resource "aws_vpc" "dev" {
    cidr_block = var.cidr_block
    tags = {
        Name = "dev-vpc"
    }

}

resource "aws_subnet" "dev" {
        vpc_id     = aws_vpc.dev.id
        cidr_block = "10.0.1.0/24"
        tags = {
            Name = "dev-subnet"
        }   
    }

resource "aws_vpc" "test" {
    cidr_block = "10.0.0.0/24"
    tags = {
        Name = "test-vpc"
    }

}

resource "aws_s3_bucket" "mybucket wefwefw" {
    bucket = var.tag
    acl    = "private"
}