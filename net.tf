module "networks" {
  for_each = { for net in local.networks : net.name => net }

  source = "./modules/net"

  name                = each.key
  address_space       = each.value.address_space
  subnets             = each.value.subnets
  resource_group_name = azurerm_resource_group.rg.name
  location            = local.location
  tags                = local.tags.net
}

