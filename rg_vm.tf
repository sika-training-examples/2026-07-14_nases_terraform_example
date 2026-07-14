resource "azurerm_resource_group" "vm" {
  name     = "nases"
  location = "germanywestcentral"

  tags = {
    team         = "vm"
    team_contact = "vm@nases.sikademo.com"
  }
}
