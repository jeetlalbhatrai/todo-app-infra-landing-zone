variable "rgs" {
  type = map(object({
    name       = string
    location   = string
    managed_by = string
    tags       = map(string)
  }))
}

variable "networks" {}
variable "public_ips" {}
variable "key_vaults" {
  
}

variable "vms" {
  type = map(object(
    {
      nic_name               = string
      location               = string
      rg_name                = string
      vnet_name              = string
      subnet_name            = string
      pip_name               = string
      vm_name                = string
      size                   = string
      admin_username         = string
      admin_password         = string
       kv_name   = string
      custom_data_file       = string
      source_image_reference = map(string)
    }
  ))
}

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

variable "sql_db" {
  type        = map(object({
    name        = string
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
