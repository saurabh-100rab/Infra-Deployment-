variable "vm" {
  type = map(object({
    rg_name                  = string
    location                 = string
    stgname                  = string
    account_tier             = string
    account_replication_type = string
    container_name           = string
  }))
}
variable "vnet" {
  
type = map(object({
    rg_name       = string
    vnet_name     = string
    address_space = list(string)
    location      = string
    nsg_name      = string    
    subnets = map(object({
      sub_name       = string
      address_prefix = string
    }))   
  }))
}   
variable "vms" {
  type = map(object({
    nic_name        = string
    location        = string
    rg_name         = string
    sub_name        = string
    vnet_name       = string
    vm_name         = string
    size            = string
    admin_username  = string
    admin_password  = string
  }))
}
variable "sqlvar" {
    type = map(object({
        name        = string
        rg_name     = string
        location    = string   
        name_mssql  = string
    }))  
}
variable "keyvault" {
  type = map(object({
    name                            = string
    location                        = string
    resource_group_name             = string
    sku_name                        = string
    enabled_for_disk_encryption     = optional(bool) 
    soft_delete_retention_days      = optional(number)
    purge_protection_enabled        = optional(bool)
    enabled_for_deployment          = optional(bool) 
    enabled_for_template_deployment = optional(bool) 
    public_network_access_enabled   = optional(bool)
    rbac_authorization_enabled      = optional(bool, false) 
    tags                            = optional(map(string))

    network_acls = optional(map(object({
      bypass                     = string
      default_action             = string
      ip_rules                   = optional(string)
      virtual_network_subnet_ids = optional(list(string))

    })))
  }))
}
variable "secret" {
    type = map(object({
  key_vault_secret_name         = string
  key_vault_secret_value        = string
  key_vault_name = string
  resource_group_name = string
    }))
}