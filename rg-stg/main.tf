resource "azurerm_resource_group" "rg1" {
  for_each = var.vm
  name     = each.value.rg_name
  location = each.value.location
}
output "resource_group_ids" {
  value = { for k, rg in azurerm_resource_group.rg1 : k => rg.id }
}

output "resource_group_names" {
  value = { for k, rg in azurerm_resource_group.rg1 : k => rg.name }
}
resource "azurerm_storage_account" "stg1" {
  for_each                 = var.vm
  name                     = each.value.stgname
  resource_group_name      = each.value.rg_name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
  depends_on               = [azurerm_resource_group.rg1]

  tags = {
    environment = "stg"
  }
}

resource "azurerm_storage_container" "cont1" {
  for_each              = var.vm
  name                  = each.value.container_name
  storage_account_id    = azurerm_storage_account.stg1[each.key].id
  container_access_type = "private"
  depends_on            = [azurerm_storage_account.stg1]
}
output "storage_account_ids" {
  value = { for k, stg in azurerm_storage_account.stg1 : k => stg.id }
}