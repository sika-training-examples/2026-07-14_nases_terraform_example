resource "azurerm_virtual_network" "jakubdurech" {
  lifecycle {
    ignore_changes = [
      tags["created_date"],
      tags["created_time"],
    ]
  }

  name                = "jakubdurech"
  address_space       = ["10.70.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  tags = local.tags.net
}

resource "azurerm_subnet" "jakubdurech" {
  name                 = "default"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.jakubdurech.name
  address_prefixes     = ["10.70.0.0/24"]
}

