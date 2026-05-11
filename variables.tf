variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)"
  type        = string
}

variable "project_name" {
  description = "Project name for resource naming and tagging"
  type        = string
}

variable "dynamodb_tables" {
  description = "List of DynamoDB table configurations"
  type = list(object({
    name                     = string
    billing_mode             = optional(string, "PAY_PER_REQUEST")
    read_capacity            = optional(number)
    write_capacity           = optional(number)
    hash_key                 = string
    range_key                = optional(string)
    attributes               = list(object({
      name = string
      type = string
    }))
    global_secondary_indexes = optional(list(object({
      index_name     = string
      hash_key       = string
      range_key      = optional(string)
      read_capacity  = optional(number)
      write_capacity = optional(number)
    })), [])
    sandbox                  = optional(bool, false)
    ttl_attribute_name       = optional(string)
    tags                     = optional(map(string), {})
  }))
  default = []
}
