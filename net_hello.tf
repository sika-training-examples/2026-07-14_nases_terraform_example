resource "azurerm_virtual_network" "hello" {
  lifecycle {
    ignore_changes = [
      tags["created_date"],
      tags["created_time"],
    ]
  }

  name                = "hello"
  address_space       = ["10.10.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  tags = local.tags.net
}

resource "azurerm_subnet" "hello-mgmt" {
  name                 = "${azurerm_virtual_network.hello.name}-mgmt"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.hello.name
  address_prefixes     = ["10.10.0.0/24"]
}

resource "azurerm_subnet" "hello-db" {
  name                 = "${azurerm_virtual_network.hello.name}-db"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.hello.name
  address_prefixes     = ["10.10.1.0/24"]
}

resource "azurerm_subnet" "hello-vm" {
  name                 = "${azurerm_virtual_network.hello.name}-vm"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.hello.name
  address_prefixes     = ["10.10.2.0/24"]
}

resource "azurerm_subnet" "hello-aks" {
  name                 = "${azurerm_virtual_network.hello.name}-aks"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.hello.name
  address_prefixes     = ["10.10.3.0/24"]
}
