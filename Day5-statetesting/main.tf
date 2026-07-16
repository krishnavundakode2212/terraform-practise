resource "aws_s3_bucket" "name" {
  bucket = "my-s3-buckefewefweft"
}

resource "aws_s3_object" "upload_file" {
  bucket = "my-s3-buckefewefweft"

  key    = "files/test.txt"
  source = "./test.txt"

  etag = filemd5("./test.txt")
}

resource "aws_s3_object" "upload_file1" {
  bucket = "my-s3-buckefewefweft"

  key    = "files/file1.txt"
  source = "./file1.txt"

  etag = filemd5("./file1.txt")
}

resource "aws_s3_object" "upload_file2" {
  bucket = "my-s3-buckefewefweft"

  key    = "files/file2.txt"
  source = "./file2.txt"

  etag = filemd5("./file2.txt")
}
