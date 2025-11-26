output "vnet_ids" {
description = "Map of all VNet IDs."
value = { for k, v in azurerm_virtual_network.vnet : k => v.id }
}


output "subnet_ids" {
  value = merge([
    for vnet_key, vnet in azurerm_virtual_network.vnet : {
      for subnet in vnet.subnet :
      subnet.name => subnet.id
    }
  ]...)
}

output "subnets" {
description = "Export subnet objects grouped per VNet."
value = { for k, v in azurerm_virtual_network.vnet : k => v.subnet }
}


output "ip_address_pools" {
description = "Export allocated IPAM prefixes for each VNet."
value = { for k, v in azurerm_virtual_network.vnet : k => v.ip_address_pool }
}

