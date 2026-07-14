resource "azurerm_resource_group" "count_example" {
  count = 2

  name     = "count-example-${count.index}"
  location = local.location
}

resource "random_pet" "count_example" {
  count = 2
}

output "random_pet_count_example" {
  value = random_pet.count_example[*].id
}
