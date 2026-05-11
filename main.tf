terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Standard tables using base module
module "standard_tables" {
  for_each = {
    for table in local.standard_tables :
    table.name => table
  }

  source = "./modules/dynamodb_table"

  table_name           = each.value.name
  billing_mode         = each.value.billing_mode
  read_capacity        = each.value.read_capacity
  write_capacity       = each.value.write_capacity
  hash_key             = each.value.hash_key
  range_key            = each.value.range_key
  attributes           = each.value.attributes
  global_secondary_indexes = each.value.global_secondary_indexes
  tags                 = merge(local.common_tags, each.value.tags)
  environment          = var.environment
}

# Sandbox tables using sandbox module
module "sandbox_tables" {
  for_each = {
    for table in local.sandbox_tables :
    table.name => table
  }

  source = "./modules/dynamodb_table_sandbox"

  table_name           = each.value.name
  billing_mode         = each.value.billing_mode
  read_capacity        = each.value.read_capacity
  write_capacity       = each.value.write_capacity
  hash_key             = each.value.hash_key
  range_key            = each.value.range_key
  attributes           = each.value.attributes
  global_secondary_indexes = each.value.global_secondary_indexes
  ttl_attribute_name   = each.value.ttl_attribute_name
  tags                 = merge(local.common_tags, each.value.tags)
  environment          = var.environment
}
