resource "azurerm_virtual_network" "miroslavjuhas" {
  lifecycle {
    ignore_changes = [
      tags["created_date"],
      tags["created_time"],
    ]
  }

  name                = "miroslavjuhas"
  address_space       = ["10.99.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  tags = local.tags.net
}

resource "azurerm_subnet" "miroslavjuhas_vm" {
  name                 = "default"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.miroslavjuhas.name
  address_prefixes     = ["10.99.0.0/24"]
}
