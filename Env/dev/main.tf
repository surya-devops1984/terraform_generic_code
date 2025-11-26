module "rg" {
source = "../../General_Modual/1Resource Group"
rgs = var.rgs
}
module "vnet" {
  depends_on = [ module.rg ]
  source = "../../General_Modual/2Vnet-subnet"
  vnets = var.vnets
}

module "nsg" {
  depends_on = [ module.rg ]
  source = "../../General_Modual/3NSG_NSGrules"
  nsg = var.nsg
  nsg_rule = var.nsg_rule 
}

resource "azurerm_subnet_network_security_group_association" "subnet_assoc" {
  depends_on = [ module.nsg, module.vnet ]
  for_each = var.subnet_nsg_map
  subnet_id                 = module.vnet.subnet_ids[each.key]
  network_security_group_id = module.nsg.nsg_ids[each.value]
}

module "pip" {
  depends_on = [module.vnet]
  source = "../../General_Modual/4PublicIPaddress"
  pip = var.pip

}

module "linux_vm_nic" {
 depends_on = [ var.pip ]
 source = "../../General_Modual/5VmNic"
 nic = var.nic
 subnet_ids = module.vnet.subnet_ids
 nsg_ids = module.nsg.nsg_ids
 vm_linux = var.vm_linux
}
  


