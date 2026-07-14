module "mysql_rg" {
  source = "./modules/rg"

  name     = "nases-mysql"
  location = local.location
  tags     = local.tags.db
}

import {
  to = module.mysql_rg.azurerm_resource_group.this
  id = "/subscriptions/200acaec-2d60-43ad-915a-e8f5352a4ba7/resourceGroups/nases-mysql"
}
