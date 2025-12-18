resource "azurerm_key_vault_secret" "keyvault_secret" {
  for_each     = var.secret
  name         = each.value.key_vault_secret_name
  value        = each.value.key_vault_secret_value
  key_vault_id = data.azurerm_key_vault.keyvault[each.key].id
}