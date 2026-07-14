resource "azurerm_resource_group" "aks" {
  name     = "nases-aks"
  location = local.location

  tags = {
    team         = "devs"
    team_contact = "devs@nases.sikademo.com"
  }
}
