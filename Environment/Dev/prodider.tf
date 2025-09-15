terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.43.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  subscription_id = "74282b2c-f351-49d2-8fc1-345ec077bafb"
  features {}
}