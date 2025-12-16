resource "azurerm_resource_group" "rg1" {
    for_each = var.vnet
  name     = each.value.rg_name
  location = each.value.location
}
resource "azurerm_network_security_group" "nsg" {
    for_each = var.vnet
  name                = each.value.nsg_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  depends_on = [ azurerm_resource_group.rg1 ]
}

resource "azurerm_virtual_network" "vnet" {
    for_each = var.vnet
  name                = each.value.vnet_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  address_space       = each.value.address_space
  dns_servers         = ["10.0.0.4", "10.0.0.5"]
  depends_on = [ azurerm_network_security_group.nsg ]
     dynamic "subnet" {
      for_each = each.value.subnets
      content {
        name               = subnet.value.sub_name
        address_prefixes   = [subnet.value.address_prefix]
      }
    }
  }