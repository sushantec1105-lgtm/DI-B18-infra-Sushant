data "azurerm_subnet" "subnet" {
  for_each             = var.dugguvm
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}

data "azurerm_public_ip" "public_ip" {
  for_each            = var.dugguvm
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
}

data "azurerm_network_interface" "duggunic1" {
  for_each            = var.dugguvm
  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}