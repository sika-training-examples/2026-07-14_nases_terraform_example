resource "azurerm_resource_group" "vm" {
  name     = "nases-vm"
  location = local.location

  tags = {
    team         = "devs"
    team_contact = "devs@nases.sikademo.com"
  }
}
