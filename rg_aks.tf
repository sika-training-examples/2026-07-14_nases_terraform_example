resource "azurerm_resource_group" "aks" {
  lifecycle {
    ignore_changes = [
      tags["created_date"],
      tags["created_time"],
    ]
  }

  name     = "nases-aks"
  location = local.location

  tags = local.tags.devs
}
