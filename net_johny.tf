resource "azurerm_virtual_network" "hello_jm" {
  lifecycle {
    ignore_changes = [
      tags["created_date"],
      tags["created_time"],
    ]
  }

  name                = "hello_jm"
  address_space       = ["10.100.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  tags = local.tags.net
}

resource "azurerm_subnet" "hello-mgmt_jm" {
  name                 = "${azurerm_virtual_network.hello_jm.name}-mgmt"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.hello_jm.name
  address_prefixes     = ["10.100.0.0/24"]
}

