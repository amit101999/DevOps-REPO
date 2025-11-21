resource "aws_dynamodb_table" "basic-dynamodb-table" {
  name           = "my-dynamodb-table"
#   billing_mode   = "PROVISIONED"  means table will run all the time
  billing_mode   = "PAY_PER_REQUEST"  # means table will run when we use it only
  read_capacity  = 20
  write_capacity = 20
#   hash key is lockid that will be used to lock the state file
  hash_key       = "LockID"
  range_key      = "GameTitle"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "dynamodb-table-1"
    Environment = "production"
  }
}