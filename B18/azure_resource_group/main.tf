resource "azurerm_resource_group" "block-rg" {
    for_each = var.prode_rg
  name     = each.value.name
  location = each.value.location
}

resource "azurerm_resource_group" "block-rg1" {
    for_each = var.prode_rg
  name     = each.value.name
  location = each.value.location
}