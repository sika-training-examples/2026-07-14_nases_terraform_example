module "ahoj_net" {
  source = "./modules/net"

  name          = "ahoj"
  address_space = "10.10.0.0/16"
  subnets = {
    mgmt = "10.10.0.0/24"
    vm   = "10.10.1.0/24"
    db   = "10.10.2.0/24"
    aks  = "10.10.3.0/24"
  }

  resource_group_name = azurerm_resource_group.rg.name
  location            = local.location
  tags                = local.tags.net
}

