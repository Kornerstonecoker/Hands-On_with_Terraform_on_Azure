terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=3.43.0"
    }
  }
  cloud {

    organization = "simon-dev-environment"

    workspaces {
      name = "Hands-On_With_Terraform_On_Azure"
    }
  }
}

provider "azurerm" {
  features {

  }
  skip_provider_registration = true
}


resource "azurerm_resource_group" "rg" {
  name     = "813-92b2ce80-hands-on-with-terraform-on-azure"
  location = "West US"
}



module "securestorage" {
  source  = "app.terraform.io/simon-dev-environment/securestorage/azurerm"
  version = "3.0.0"
  resource_group_name  = azurerm_resource_group.rg.name
  location             = azurerm_resource_group.rg.location
  storage_account_name = "uniquestorageaccoun123456"
}