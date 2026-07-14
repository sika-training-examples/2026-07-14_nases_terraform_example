resource "azurerm_resource_group" "aks" {
  name     = "nases-aks"
  location = "germanywestcentral"

  tags = {
    team         = "devs"
    team_contact = "devs@nases.sikademo.com"
  }
}
