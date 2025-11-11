# resource "azurerm_mssql_database" "sql_db" {
#   name         = var.sql_db_name
#   server_id    = var.server_id
#   collation    = "SQL_Latin1_General_CP1_CI_AS"
#   license_type = "LicenseIncluded"
#   max_size_gb  = var.max_size_gb
#   sku_name     = "S0"
#   enclave_type = "VBS"

#   tags = var.tags
# }

# 🔹 Fetch existing SQL Server using its name + RG
data "azurerm_mssql_server" "sql_server" {
  for_each = var.sql_db
  name                = each.value.sql_server_name
  resource_group_name = each.value.sql_server_rg
}


resource "azurerm_mssql_database" "sql_db" {
  for_each = var.sql_db
  name         = each.value.name
  server_id    = data.azurerm_mssql_server.sql_server[each.key].id
  collation    = each.value.collation
  license_type = each.value.license_type
  max_size_gb  = each.value.max_size_gb
  sku_name     = each.value.sku_name
  enclave_type = each.value.enclave_type

  tags = each.value.tags
}
