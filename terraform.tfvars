aws_region   = "us-east-1"
environment  = "production"
project_name = "mustard-app"

dynamodb_tables = [
  {
    name         = "mustard"
    hash_key     = "key_one"
    billing_mode = "PAY_PER_REQUEST"
    attributes = [
      { name = "key_one", type = "S" }
    ]
    global_secondary_indexes = []
    sandbox                  = false
    tags = {
      Purpose = "main-data-store"
    }
  }
]
