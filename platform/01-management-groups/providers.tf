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

# "data"-block hämtar information från Azure istället för att skapa något.
# Här hämtar vi info om vem som kör Terraform (för att få tenant-ID automatiskt).
data "azurerm_client_config" "current" {}