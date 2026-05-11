output "table_name" {
  description = "Name of the created sandbox DynamoDB table"
  value       = aws_dynamodb_table.sandbox_table.name
}

output "table_arn" {
  description = "ARN of the created sandbox DynamoDB table"
  value       = aws_dynamodb_table.sandbox_table.arn
}

output "table_id" {
  description = "ID of the created sandbox DynamoDB table"
  value       = aws_dynamodb_table.sandbox_table.id
}
