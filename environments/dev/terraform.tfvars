rgs = {
  rg1 = {
    name       = "rg-pilu-dev-todoapp-01"
    location   = "centralindia"
    managed_by = "Terraform"
    tags = {
      env = "dev"
    }
  }
}

networks = {
  vnet1 = {
    name                = "vnet-todo"
    location            = "West Central US"
    resource_group_name = "jeet-rg"
    address_space       = ["10.0.0.0/16"]
    tags = {
      environment = "dev"
    }
    subnets = [
      {
        name             = "frontend-subnet"
        address_prefixes = ["10.0.1.0/24"]
      },
      {
        name             = "backend-subnet"
        address_prefixes = ["10.0.2.0/24"]
      }
    ]
  }
}

public_ips = {
  app1 = {
    name                = "pip-todoapp-01"
    resource_group_name = "jeet-rg"
    location            = "West Central US"
    allocation_method   = "Static"
    tags = {
      app = "frontend"
      env = "prod"
    }
  }
  app2 = {
    name                = "pip-todoapp-02"
    resource_group_name = "jeet-rg"
    location            = "West Central US"
    allocation_method   = "Static"
    tags = {
      app = "frontend"
      env = "prod"
    }
  }
}


key_vaults = {
  kv1 = {
    kv_name  = "kv-todo-test"
    location = "West Central US"
    rg_name  = "jeet-rg"
  }
}

vms = {
  vm1 = {
    nic_name    = "nic-frontend-vm-01"
    location    = "West Central US"
    rg_name     = "jeet-rg"
    vnet_name   = "vnet-todo"
    subnet_name = "frontend-subnet"
    pip_name    = "pip-todoapp-01"
    vm_name     = "frontend-vm"
    size        = "Standard_F2"
    kv_name     = "kv-todoapp-01"
    admin_username = "vm-username"
    admin_password = "vm-password"
    custom_data_file = "nginx.sh"
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
  vm2 = {
    nic_name    = "nic-frontend-vm-02"
    location    = "centralindia"
    rg_name     = "jeet-rg"
    vnet_name   = "vnet-todo"
    subnet_name = "backend-subnet"
    pip_name    = "pip-todoapp-02"
    kv_name     = "kv-todoapp-01"
    vm_name     = "backend-vm"
    size        = "Standard_F2"
    custom_data_file = "python.sh"
    admin_username = "vm-username"
    admin_password = "vm-password"
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
}

sql_server = {
  sql1 = {
    sql_server_name      = "sql-dev-todoapp-786"
    rg_name              = "jeet-rg"
    location             = "centralindia"
    admin_username       = "devopsadmin"
    admin_password       = "P@ssw01rd@123"
    minimum_tls_version  = "1.2"
    version              = "12.0"
     tags            = {
      app = "frontend"
      env = "prod"
     }
  }
}

sql_db = {
  db1 = {
    name         = "sqldb-todoapp-01"
    collation    = "SQL_Latin1_General_CP1_CI_AS"
    license_type = "LicenseIncluded"
    sql_server_name = "sql-dev-todoapp-786"
    sql_server_rg = "jeet-rg"
    max_size_gb  = 10
    sku_name     = "S0"
    enclave_type = "VBS"
    tags = {
      app = "frontend"
      env = "prod"
    }
  }
}
