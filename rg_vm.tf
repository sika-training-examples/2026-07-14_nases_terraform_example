resource "azurerm_resource_group" "vm" {
  lifecycle {
    ignore_changes = [
      tags["created_date"],
      tags["created_time"],
    ]
  }

  name     = "nases-vm"
  location = local.location

  tags = local.tags.devs
}
