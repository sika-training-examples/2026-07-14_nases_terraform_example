resource "azurerm_resource_group" "for_each_1" {
  for_each = toset(["bbb", "ccc"])

  name     = "for-each-1-${each.key}"
  location = local.location
  tags = {
    each_value = jsonencode(each.value)
  }
}

resource "azurerm_resource_group" "for_each_2" {
  for_each = {
    bbb = {}
    ccc = ""
  }

  name     = "for-each-2-${each.key}"
  location = local.location
  tags = {
    each_value = jsonencode(each.value)
  }
}

resource "azurerm_resource_group" "for_each_3" {
  for_each = {
    west = {
      location = "westeurope"
      tags = {
        aaa = "bbb"
      }
    }
    ger = {
      location = "germanywestcentral"
      tags = {
        foo = "bar"
      }
    }
  }

  name     = "for-each-3-${each.key}"
  location = each.value.location
  tags = merge({
    each_value = jsonencode(each.value)
    location   = each.value.location
  }, each.value.tags)
}
