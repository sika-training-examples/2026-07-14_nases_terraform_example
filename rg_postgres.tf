resource "azurerm_resource_group" "postgres" {
  lifecycle {
    ignore_changes = [
      tags["created_date"],
      tags["created_time"],
    ]
  }

  name     = "nases-postgres"
  location = local.location

  tags = local.tags.db
}

import {
  to = azurerm_resource_group.postgres
  id = "/subscriptions/200acaec-2d60-43ad-915a-e8f5352a4ba7/resourceGroups/nases-postgres"
}
