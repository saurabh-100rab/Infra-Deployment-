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