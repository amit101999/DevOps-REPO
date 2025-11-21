resource "aws_s3_bucket"  "remote_s3" {
  bucket = "my-s3-bucket"

  tags = {
    Name        = "My-bucket"
    Environment = "Dev"
  }
  
}