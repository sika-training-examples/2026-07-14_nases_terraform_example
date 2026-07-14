resource "azurerm_resource_group" "aks" {
  name     = "nases-aks"
  location = "germanywestcentral"

  tags = {
    team         = "kubernetes"
    team_contact = "kubernetes@nases.sikademo.com"
  }
}
