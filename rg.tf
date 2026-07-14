output "rg_contacts" {
  value = [
    azurerm_resource_group.rg.tags.team_contact,
    data.azurerm_resource_group.storage.tags.team_contact,
  ]
}
