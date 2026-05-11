# DynamoDB Terraform Project

A modular Terraform project for creating and managing DynamoDB tables with support for both standard production tables and sandbox development tables.

## Architecture

### Module Types

1. **Base Module** (`modules/dynamodb_table/`)
   - Standard DynamoDB table configuration
   - Enables Point-in-Time Recovery (PITR)
   - Enables Server-Side Encryption (SSE)
   - Prevents accidental destruction (`prevent_destroy = true`)
   - Suitable for production tables

2. **Sandbox Module** (`modules/dynamodb_table_sandbox/`)
   - Development-oriented DynamoDB table configuration
   - Supports TTL for automatic data cleanup
   - Disables PITR and encryption for cost efficiency
   - Allows destruction for rapid iteration
   - Suitable for development/testing tables

### Shared Configuration

All tables share:
- Flexible billing mode (on-demand or provisioned capacity)
- Support for hash key and optional range key
- Global secondary indexes
- Automatic tagging with environment and project metadata

## Usage

### 1. Configure AWS Credentials

Ensure your AWS credentials are configured:

```bash
export AWS_ACCESS_KEY_ID="your-access-key"
export AWS_SECRET_ACCESS_KEY="your-secret-key"
export AWS_DEFAULT_REGION="us-east-1"
```

### 2. Customize terraform.tfvars

Edit `terraform.tfvars` with your specific table configurations.

### 3. Initialize Terraform

```bash
terraform init
```

### 4. Plan Deployment

```bash
terraform plan
```

### 5. Apply Configuration

```bash
terraform apply
```

## Table Configuration Reference

### Required Fields

- `name` (string): Unique table name
- `hash_key` (string): Attribute name for the hash key
- `attributes` (list): List of attribute definitions with `name` and `type` (S, N, or B)

### Optional Fields

- `billing_mode` (string): `PAY_PER_REQUEST` (default) or `PROVISIONED`
- `read_capacity` (number): For PROVISIONED mode (default: 5 for standard, 1 for sandbox)
- `write_capacity` (number): For PROVISIONED mode (default: 5 for standard, 1 for sandbox)
- `range_key` (string): Optional range key attribute name
- `global_secondary_indexes` (list): GSI configurations
- `sandbox` (boolean): If true, uses sandbox module; if false, uses base module (default: false)
- `ttl_attribute_name` (string): Attribute for TTL (sandbox tables only)
- `tags` (map): Custom tags to merge with automatic tags

## Examples

### Production User Table with GSI

```hcl
{
  name      = "users"
  hash_key  = "user_id"
  billing_mode = "PAY_PER_REQUEST"
  attributes = [
    { name = "user_id", type = "S" }
    { name = "email", type = "S" }
  ]
  global_secondary_indexes = [
    {
      index_name = "email-index"
      hash_key   = "email"
    }
  ]
  sandbox = false
}
```

### Provisioned Capacity Table

```hcl
{
  name      = "orders"
  hash_key  = "order_id"
  range_key = "created_at"
  billing_mode = "PROVISIONED"
  read_capacity  = 25
  write_capacity = 10
  attributes = [
    { name = "order_id", type = "S" }
    { name = "created_at", type = "N" }
  ]
  sandbox = false
}
```

### Sandbox Table with TTL

```hcl
{
  name      = "test-events"
  hash_key  = "event_id"
  billing_mode = "PAY_PER_REQUEST"
  attributes = [
    { name = "event_id", type = "S" }
    { name = "ttl", type = "N" }
  ]
  sandbox = true
  ttl_attribute_name = "ttl"
}
```

## Key Differences: Standard vs Sandbox

| Feature | Standard | Sandbox |
|---------|----------|----------|
| Point-in-Time Recovery | ✅ Enabled | ❌ Disabled |
| Encryption | ✅ Enabled | ❌ Disabled |
| TTL Support | ⚠️ Not configured | ✅ Configurable |
| Prevent Destroy | ✅ Yes | ❌ No |
| Ideal For | Production | Development/Testing |

## Outputs

Retrieve output values:

```bash
terraform output standard_table_names
terraform output standard_table_arns
terraform output sandbox_table_names
terraform output sandbox_table_arns
```

## Directory Structure

```
.
├── main.tf
├── variables.tf
├── locals.tf
├── outputs.tf
├── terraform.tfvars
├── modules/
│   ├── dynamodb_table/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── dynamodb_table_sandbox/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── README.md
```

## License

MIT
