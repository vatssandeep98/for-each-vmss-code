module "rg" {
    source = "../../module/rg"
    rgs = var.rgs
}

module "storage_account" {
    depends_on = [ module.rg ]
    source = "../../module/storage_account"
    storage_accounts = var.storage_accounts
}

module "vnet" {
    depends_on = [ module.rg ]
    source = "../../module/vnet"
    vnets = var.vnets
  
}