output "rg_contacts" {
  value = [
    azurerm_resource_group.rg.tags.team_contact,
    data.azurerm_resource_group.storage.tags.team_contact,
    azurerm_resource_group.vm.tags.team_contact,
    azurerm_resource_group.aks.tags.team_contact,
  ]
}
