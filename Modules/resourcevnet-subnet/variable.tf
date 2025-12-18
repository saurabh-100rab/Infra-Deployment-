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