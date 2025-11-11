terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.49.0"
    }
  }
  # backend "azurerm" {
  #   resource_group_name  = "jeet-rg"
  #   subscription_id = "e18988e4-e1f4-4f06-9339-c63c8a22d3d9"
  #   storage_account_name = "tfstatejeettest"
  #   container_name       = "tfstates"
  #   key                  = "dev.terraform.tfstate"
  # }
}

provider "azurerm" {
  features {}
  subscription_id = "e18988e4-e1f4-4f06-9339-c63c8a22d3d9"
}
