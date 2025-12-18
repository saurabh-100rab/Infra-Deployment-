
resource "azurerm_key_vault" "keyvault" {
  for_each = var.keyvault

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = each.value.sku_name

  enabled_for_disk_encryption     = try(each.value.enabled_for_disk_encryption, false)
  soft_delete_retention_days      = try(each.value.soft_delete_retention_days, 7)
  purge_protection_enabled        = try(each.value.purge_protection_enabled, false)

  enabled_for_deployment          = try(each.value.enabled_for_deployment, false)
  enabled_for_template_deployment = try(each.value.enabled_for_template_deployment, false)
  rbac_authorization_enabled      = try(each.value.rbac_authorization_enabled, false)
  public_network_access_enabled   = try(each.value.public_network_access_enabled, true)

  tags = try(each.value.tags, {})

 dynamic "network_acls" {
  for_each = each.value.network_acls == null ? {} : {
    default = each.value.network_acls
  }

  content {
    bypass                     = network_acls.value.bypass
    default_action             = network_acls.value.default_action
    ip_rules                   = try(network_acls.value.ip_rules, null)
    virtual_network_subnet_ids = try(network_acls.value.virtual_network_subnet_ids, null)
  }
}

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = ["Get", "List"]
    secret_permissions = [
      "Get", "List", "Set", "Delete", "Purge", "Recover", "Restore"
    ]
    storage_permissions     = ["Get", "List"]
    certificate_permissions = ["Get", "List"]
  }
}