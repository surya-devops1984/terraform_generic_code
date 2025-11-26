resource "azurerm_virtual_network" "vnet" {
for_each = var.vnets

name = each.value.name
resource_group_name = each.value.resource_group_name
location = each.value.location


# Either address_space OR ip_address_pools (IPAM)
address_space = lookup(each.value, "address_space", [])
dns_servers = lookup(each.value, "dns_servers", [])


# Optional VNet-wide settings
bgp_community = lookup(each.value, "bgp_community", null)
edge_zone = lookup(each.value, "edge_zone", null)
flow_timeout_in_minutes = lookup(each.value, "flow_timeout_in_minutes", null)
private_endpoint_vnet_policies = lookup(each.value, "private_endpoint_vnet_policies", null)


tags = lookup(each.value, "tags", {})


# DDoS Plan
dynamic "ddos_protection_plan" {
for_each = lookup(each.value, "ddos_protection_plan", null) != null ? [each.value.ddos_protection_plan] : []
content {
id = ddos_protection_plan.value.id
enable = ddos_protection_plan.value.enable
}
}


# Encryption
dynamic "encryption" {
for_each = lookup(each.value, "encryption", null) != null ? [each.value.encryption] : []
content {
enforcement = encryption.value.enforcement
}
}


# IP Address Pools (Network Manager IPAM)
dynamic "ip_address_pool" {
for_each = coalesce(each.value.ip_address_pools, [])
content {
id = ip_address_pool.value.id
number_of_ip_addresses = ip_address_pool.value.number_of_ip_addresses
}
}


# Subnets
dynamic "subnet" {
for_each = coalesce(each.value.subnets, [])
content {
name = subnet.value.name
address_prefixes = subnet.value.address_prefixes
default_outbound_access_enabled = lookup(subnet.value, "default_outbound_access_enabled", null)
private_endpoint_network_policies = lookup(subnet.value, "private_endpoint_network_policies", null)
private_link_service_network_policies_enabled = lookup(subnet.value, "private_link_service_network_policies_enabled", null)
route_table_id = lookup(subnet.value, "route_table_id", null)
service_endpoints = lookup(subnet.value, "service_endpoints", null)
service_endpoint_policy_ids = lookup(subnet.value, "service_endpoint_policy_ids", null)


# Subnet Delegations
dynamic "delegation" {
for_each = coalesce(subnet.value.delegations, [])
content {
name = delegation.value.name


service_delegation {
name = delegation.value.service_delegation.name
actions = lookup(delegation.value.service_delegation, "actions", null)
}
}
}
}
}
}