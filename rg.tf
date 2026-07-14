resource "azurerm_resource_group" "rg" {
  name     = "nases"
  location = "germanywestcentral"
}

output "rg_id" {
  value = azurerm_resource_group.rg.id
}
