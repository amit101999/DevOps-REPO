resource "aws_s3_bucket" "infroa-bucket" {
  
    bucket = "amit-10199--${var.env}-${var.bucket_name}"
    
    tags = {
        Name        = "${var.env}-${var.bucket_name}"
        Environment = var.env
    }
}