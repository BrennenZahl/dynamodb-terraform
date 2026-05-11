output "standard_table_names" {
  description = "Names of standard DynamoDB tables created"
  value       = {
    for name, module_instance in module.standard_tables :
    name => module_instance.table_name
  }
}

output "standard_table_arns" {
  description = "ARNs of standard DynamoDB tables created"
  value       = {
    for name, module_instance in module.standard_tables :
    name => module_instance.table_arn
  }
}

output "sandbox_table_names" {
  description = "Names of sandbox DynamoDB tables created"
  value       = {
    for name, module_instance in module.sandbox_tables :
    name => module_instance.table_name
  }
}

output "sandbox_table_arns" {
  description = "ARNs of sandbox DynamoDB tables created"
  value       = {
    for name, module_instance in module.sandbox_tables :
    name => module_instance.table_arn
  }
}
