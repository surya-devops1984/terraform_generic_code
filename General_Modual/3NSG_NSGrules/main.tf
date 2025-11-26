resource "azurerm_network_security_group" "nsg" {
  for_each = var.nsg
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tags                = each.value.tags
}

resource "azurerm_network_security_rule" "nsg-rule" {
  depends_on = [ azurerm_network_security_group.nsg ]
  for_each = var.nsg_rule
  name                        = each.value.name
  resource_group_name         = each.value.resource_group_name  
  network_security_group_name = each.value.network_security_group_name
  description                 = each.value.description
  protocol                    = each.value.protocol
  source_port_ranges          = each.value.source_port_ranges
  destination_port_ranges     = each.value.destination_port_ranges

#isme input me loockup se search karega ki "source_address_prefixes" feild hai ki nahi aur agar nahi hogy to use terraform ignore kar dega
  source_address_prefixes                    = lookup(each.value, "source_address_prefixes", null)   
  source_application_security_group_ids      = lookup(each.value, "source_application_security_group_ids", null)
  destination_address_prefixes               = lookup(each.value, "destination_address_prefixes", null)
  destination_application_security_group_ids = lookup(each.value, "destination_application_security_group_ids", null)

  access                      = each.value.access
  priority                    = each.value.priority
  direction                   = each.value.direction
    
   
}