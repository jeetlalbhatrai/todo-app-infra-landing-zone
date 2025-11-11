variable "sql_db" {
  type        = map(object({
    name        = string
  #  server_id   = string
    license_type = string
    collation    = string
    max_size_gb  = number
    sku_name     = string
    enclave_type = string
    sql_server_name = string
    sql_server_rg   = string
    tags        = map(string)
  }))
  description = "description"
}
