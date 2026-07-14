resource "azurerm_resource_group" "rg" {
  name     = "nases"
  location = "germanywestcentral"

  tags = {
    team         = "network"
    team_contact = "network@nases.sikademo.com"
  }
}

data "azurerm_resource_group" "storage" {
  name = "manual-nases-storage"
}

output "rg_id" {
  value = azurerm_resource_group.rg.id
}

output "rg_contacts" {
  value = [
    azurerm_resource_group.rg.tags.team_contact,
    data.azurerm_resource_group.storage.tags.team_contact,
  ]
}
