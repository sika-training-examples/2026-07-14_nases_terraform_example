terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.80.0"
    }
  }
}

variable "name" {
  type = string
}

variable "location" {
  type = string
}

variable "tags" {}

resource "azurerm_resource_group" "this" {
  lifecycle {
    ignore_changes = [
      tags["created_date"],
      tags["created_time"],
    ]
  }

  name     = var.name
  location = var.location

  tags = var.tags
}
