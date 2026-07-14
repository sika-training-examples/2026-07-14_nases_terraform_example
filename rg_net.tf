resource "azurerm_resource_group" "rg" {
  name     = "nases"
  location = local.location

  tags = {
    team         = "network"
    team_contact = "network@nases.sikademo.com"
  }
}

output "rg_id" {
  value = azurerm_resource_group.rg.id
}
