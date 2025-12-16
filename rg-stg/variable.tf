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