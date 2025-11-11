output "sql_server_ids" {
  description = "The IDs of all created Azure SQL Servers."
  value       = { for k, v in azurerm_mssql_server.sql_server : k => v.id }
}

output "sql_server_names" {
  description = "The names of all created Azure SQL Servers."
  value       = { for k, v in azurerm_mssql_server.sql_server : k => v.name }
}

output "sql_server_fqdns" {
  description = "The fully qualified domain names (FQDNs) of all SQL Servers."
  value       = { for k, v in azurerm_mssql_server.sql_server : k => v.fully_qualified_domain_name }
}

output "sql_server_administrator_logins" {
  description = "The administrator usernames of each SQL Server."
  value       = { for k, v in azurerm_mssql_server.sql_server : k => v.administrator_login }
}
