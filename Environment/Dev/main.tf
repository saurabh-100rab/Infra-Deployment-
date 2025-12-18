module "resourcerg-stg" {
    source ="../../Modules/resourcerg-stg"
    vm     = var.vm
}
module "resourcevnet-subnet" {
    source = "../../Modules/resourcevnet-subnet"
    vnet  = var.vnet
    depends_on = [ module.resourcerg-stg ]
}
module "resourcedatabase" {
    source = "../../Modules/resourcedatabase"
    sqlvar    = var.sqlvar
    depends_on = [ module.resourcerg-stg ]
}
module "resourcelinuxvm" {
    source = "../../Modules/resourcelinux-vm"
    vms    = var.vms
    depends_on = [ module.resourcevnet-subnet ]
}
module "resourcekeyvault" {
    source = "../../Modules/resourcekeyvault"
    keyvault    = var.keyvault
    depends_on = [ module.resourcerg-stg ]
}
module "resourcesecret" {
    source = "../../Modules/resourcekeysecrets"
    secret = var.secret
    depends_on = [ module.resourcekeyvault ]
  
}