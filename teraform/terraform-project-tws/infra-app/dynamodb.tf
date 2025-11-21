resource "aws_dynamodb_table" "basic-dynamodb-table" {
  name           = "${var.env}-my-dynamodb-table"
  billing_mode   = "PAY_PER_REQUEST"  # means table will run when we use it only
  hash_key       = var.hash_key

  attribute {
    name = var.hash_key
    type = "S"
  }

  tags = {
    Name        = "${var.env}-dynamodb-table-1"
    Environment = var.env
  }
}