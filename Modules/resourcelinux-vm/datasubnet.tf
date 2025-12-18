data "azurerm_subnet" "datasubnet" {
for_each = var.vms
 name    = each.value.sub_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}