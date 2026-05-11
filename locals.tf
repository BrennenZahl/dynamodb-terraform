locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    CreatedAt   = "2026-05-11"
  }

  # Separate tables into standard and sandbox based on sandbox flag
  standard_tables = [
    for table in var.dynamodb_tables :
    table if !table.sandbox
  ]

  sandbox_tables = [
    for table in var.dynamodb_tables :
    table if table.sandbox
  ]
}
