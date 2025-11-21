terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.15.0"
    }
  }

# this is for remote state management
# we have created s3 bucket named my-s3-bucket check terraform-exmple-2/s3.tf
# now this way our state file will be stored in s3 bucket
  backend "s3" {
    bucket = "my-s3-bucket"
    key = "terraform.tfstate"
    region = "us-east-1"
    dynamodb_table = "my-dynamodb-table"
  }

}