# AWS DynamoDB Table Module

This module creates a DynamoDB table with:
- On-demand billing (PAY_PER_REQUEST)
- Server-side encryption
- Optional sort key
- Tags support

## Usage

```hcl
module "dynamodb" {
  source = "github.com/artisantek/terraform-modules//aws-dynamodb-table"

  table_name = "users-table"
  hash_key   = "user_id"

  attributes = [
    {
      name = "user_id"
      type = "S"
    }
  ]
}

