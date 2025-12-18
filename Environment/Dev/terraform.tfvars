# -------------------------------
# RG + Storage
# -------------------------------
vm = {
  vm1 = {
    rg_name                  = "saurabh_rg1"
    location                 = "japaneast"
    stgname                  = "stgsaurabh100rab001"
    account_tier             = "Standard"
    account_replication_type = "GRS"
    container_name           = "sharma"
  }
}

# -------------------------------
# VNet + Subnets
# -------------------------------
vnet = {
  vnet1 = {
    vnet_name     = "gitanjali_vnet-1"
    location      = "japaneast"
    rg_name       = "saurabh_rg1"
    address_space = ["10.1.0.0/16"]
    nsg_name      = "gitanjali-nsg-1"

    subnets = {
      subnet1 = {
        sub_name       = "subnet1"
        address_prefix = "10.1.2.0/24"
      }
      subnet2 = {
        sub_name       = "subnet2"
        address_prefix = "10.1.3.0/24"
      }
    }
  }
}

# -------------------------------
# Linux VM
# -------------------------------
vms = {
  vm1 = {
    nic_name        = "saurabh-nic"
    location        = "japaneast"
    rg_name         = "saurabh_rg1"
    sub_name        = "subnet1"
    vnet_name       = "gitanjali_vnet-1"
    vm_name         = "saurabh-vm"
    size            = "Standard_B1s"
    admin_username  = "username"
    admin_password  = "Password@1234"
  }
}

# -------------------------------
# SQL
# -------------------------------
sqlvar = {
  mysql = {
    name        = "saurabhsqlserver-11"
    rg_name     = "saurabh_rg1"
    location    = "japaneast"
    name_mssql  = "frountend"
  }
}

# -------------------------------
# Key Vault
# -------------------------------
keyvault = {
  kv = {
    name                        = "saurabhkeyvault"
    location                    = "japaneast"
    resource_group_name         = "saurabh_rg1"
    sku_name                    = "standard"
    enabled_for_disk_encryption = true
    soft_delete_retention_days  = 30
    purge_protection_enabled    = true
  }
}

# -------------------------------
# Secrets
# -------------------------------
secret = {
  kvs1 = {
    key_vault_secret_name  = "vm-username"
    key_vault_secret_value = "username"
    key_vault_name         = "saurabhkeyvault"
    resource_group_name    = "saurabh_rg1"
  }

  kvs2 = {
    key_vault_secret_name  = "vm-password"
    key_vault_secret_value = "Pass@3110"
    key_vault_name         = "saurabhkeyvault"
    resource_group_name    = "saurabh_rg1"
  }
}
