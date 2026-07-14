resource "azurerm_resource_group" "rg" {
  name     = "nases"
  location = local.location

  tags = local.team_tags.net
}

output "rg_id" {
  value = azurerm_resource_group.rg.id
}
