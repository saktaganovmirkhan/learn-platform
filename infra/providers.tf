terraform {
  required_version = ">= 1.9"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "tfstatemirkhan01"
    container_name       = "tfstate"
    key                  = "learn-platform.tfstate"
    use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {}
}