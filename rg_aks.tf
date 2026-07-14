resource "azurerm_resource_group" "aks" {
  name     = "nases-aks"
  location = local.location

  tags = local.team_tags.devs
}
