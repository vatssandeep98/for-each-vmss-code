terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
  # backend "azurerm" {
  #   resource_groups_name = "chandra-rg"
  #   storage_account_name = "pradhanji"
  #   container_name       = "tfstate"
  #   key                  = "dev-vmss.tfstate"
  # }
}

provider "azurerm" {
  features {}
  subscription_id = "2af63522-f4cf-47c6-a535-08dbd21adcad"
}