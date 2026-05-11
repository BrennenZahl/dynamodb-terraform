resource "aws_dynamodb_table" "sandbox_table" {
  name           = var.table_name
  billing_mode   = var.billing_mode
  hash_key       = var.hash_key
  range_key      = var.range_key

  read_capacity  = var.billing_mode == "PROVISIONED" ? var.read_capacity : null
  write_capacity = var.billing_mode == "PROVISIONED" ? var.write_capacity : null

  dynamic "attribute" {
    for_each = var.attributes
    content {
      name = attribute.value.name
      type = attribute.value.type
    }
  }

  dynamic "global_secondary_index" {
    for_each = var.global_secondary_indexes
    content {
      name            = global_secondary_index.value.index_name
      hash_key        = global_secondary_index.value.hash_key
      range_key       = global_secondary_index.value.range_key
      read_capacity   = var.billing_mode == "PROVISIONED" ? global_secondary_index.value.read_capacity : null
      write_capacity  = var.billing_mode == "PROVISIONED" ? global_secondary_index.value.write_capacity : null
      projection_type = "ALL"
    }
  }

  # Sandbox-specific: Enable TTL for automatic cleanup
  dynamic "ttl" {
    for_each = var.ttl_attribute_name != null ? [1] : []
    content {
      attribute_name = var.ttl_attribute_name
      enabled        = true
    }
  }

  # Sandbox-specific: Disable PITR and encryption for faster development
  point_in_time_recovery {
    enabled = false
  }

  server_side_encryption {
    enabled = false
  }

  # Sandbox-specific: Allow destroy for quick iteration
  lifecycle {
    prevent_destroy = false
  }

  tags = merge(
    var.tags,
    {
      Sandbox = "true"
    }
  )
}
