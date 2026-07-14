resource "azurerm_resource_group" "vm" {
  name     = "nases-vm"
  location = local.location

  tags = local.team_tags.devs
}
