resource "aws_dynamodb_table" "this" {
  name         = var.table_name
  billing_mode = var.billing_mode
  hash_key     = var.hash_key

  dynamic "range_key" {
    for_each = var.range_key != "" ? [1] : []
    content {
      range_key = var.range_key
    }
  }

  # Attributes
  dynamic "attribute" {
    for_each = var.attributes
    content {
      name = attribute.value.name
      type = attribute.value.type
    }
  }

  # Server-side encryption
  server_side_encryption {
    enabled = true
  }

  tags = merge(
    {
      Name        = var.table_name
      Environment = var.environment
    },
    var.tags
  )
}

