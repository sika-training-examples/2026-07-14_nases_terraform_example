terraform {
  backend "http" {}
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.80.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.9.0"
    }
  }
}

variable "azure_client_secret" {}

provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }

  tenant_id       = "f2d0a0f9-bb6c-4645-80d0-0481dcc90588"
  subscription_id = "200acaec-2d60-43ad-915a-e8f5352a4ba7"
  client_id       = "043a8501-6230-4234-999c-8a4938314494"
  client_secret   = var.azure_client_secret
}
