resource "azurerm_resource_group" "rg" {
  lifecycle {
    ignore_changes = [
      tags["created_date"],
      tags["created_time"],
    ]
  }

  name     = "nases"
  location = local.location

  tags = local.tags.net
}

output "rg_id" {
  value = azurerm_resource_group.rg.id
}
