output "sql_database_ids" {
  description = "The IDs of the SQL Databases"
  value       = { for k, v in azurerm_mssql_database.sql_db : k => v.id }
}