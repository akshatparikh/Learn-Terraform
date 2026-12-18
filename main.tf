terraform {
  required_version = ">=1.12"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~>3.0"
    }
  }
}
provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "main" {
  name     = "rg-tflab"
  location = "canadacentral"
  tags = {
    project = "tf-learning",
    owner   = "akshat"
  }
}

data "azurerm_client_config" "current" {}

data "azurerm_subscription" "current" {}

