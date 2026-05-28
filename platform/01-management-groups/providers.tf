terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

# The "data" block retrieves information from Azure instead of creating resources.
# Here we retrieve information about the identity running Terraform
# (to automatically obtain the tenant ID).
data "azurerm_client_config" "current" {}