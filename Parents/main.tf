# Azure Resource Group
module "rg_name" {
  source = "../Child/Azure_Resource_Group"
  sonu   = var.sonu
}

# Azure Storage Account
module "stg_account_name" {
  depends_on        = [module.rg_name]
  source            = "../Child/Azure_Storage_Account"
  stg_account_names = var.stg_account_names
}

# Azure Storage container
module "container" {
  depends_on        = [module.stg_account_name]
  source            = "../Child/Azure_Storage_Container"
  containers        = var.containers
  stg_account_names = module.stg_account_name.stg_account_names
}

# Azure Virtual Network (VNet)
module "vnet" {
  depends_on = [module.rg_name]
  source     = "../Child/Azure_VNet"
  vnets      = var.vnets
}

# Azure Subnet 
module "sub" {
  depends_on = [module.vnet]
  source     = "../Child/Azure_SubNet"
  subnets    = var.subnets

}

# Azure Network Interface Card (NIC)
module "nics" {
  depends_on = [module.sub, module.rg_name]
  source     = "../Child/Azure_NIC"
  nics       = var.nics
  subnets    = module.sub.subnets
  pips       = module.pips.pips
}

# Azure Network Security Group (NSG)
module "nsgs" {
  depends_on = [module.rg_name]
  source     = "../Child/Azure_NSG"
  nsgs       = var.nsgs
}

# Azure Public IP (PIP)
module "pips" {
  depends_on = [module.rg_name]
  source     = "../Child/Azure_Public_IP"
  pips       = var.pips
}

# Azure Associations (NSG + Subnet)
module "association" {
  depends_on   = [module.rg_name, module.sub, module.nsgs]
  source       = "../Child/Azure Association"
  associations = var.associations
  subnets      = module.sub.subnets
  nsgs         = module.nsgs.nsgs
}

# Azure Virtual Machine (VM)
module "vmn" {
  depends_on = [module.rg_name, module.vnet, module.nics]
  source     = "../Child/Azure_Virtual_Machine"
  vms        = var.vms
  nics       = module.nics.nics
}