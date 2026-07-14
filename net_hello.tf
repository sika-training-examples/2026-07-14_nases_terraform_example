module "hello_net" {
  source = "./modules/net"

  name          = "hello"
  address_space = "10.10.0.0/16"
  subnets = {
    mgmt = "10.10.0.0/24"
    db   = "10.10.1.0/24"
    vm   = "10.10.2.0/24"
    aks  = "10.10.3.0/24"
  }

  resource_group_name = azurerm_resource_group.rg.name
  location            = local.location
  tags                = local.tags.net
}

moved {
  from = azurerm_subnet.hello-aks
  to   = module.hello_net.azurerm_subnet.this["aks"]
}

moved {
  from = azurerm_subnet.hello-db
  to   = module.hello_net.azurerm_subnet.this["db"]
}

moved {
  from = azurerm_subnet.hello-mgmt
  to   = module.hello_net.azurerm_subnet.this["mgmt"]
}

moved {
  from = azurerm_subnet.hello-vm
  to   = module.hello_net.azurerm_subnet.this["vm"]
}

moved {
  from = azurerm_virtual_network.hello
  to   = module.hello_net.azurerm_virtual_network.this
}
