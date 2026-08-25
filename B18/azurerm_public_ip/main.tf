resource "azurerm_public_ip" "duggu-pip" {
  for_each            = var.pip
  name                = each.value.name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method

}