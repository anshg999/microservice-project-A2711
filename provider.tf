terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.54.0"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = "b1905f95-a2fa-411c-8afb-c515e3b94481"
}
