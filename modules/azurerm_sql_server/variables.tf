variable "sql_server" { 
  type        = map(object({
    sql_server_name  = string
    admin_username   = string
    admin_password   = string
    rg_name          = string
    location         = string
    minimum_tls_version = string
    version          = string
    tags            = map(string)
  }))
  description = "sql server for todo app"
}
