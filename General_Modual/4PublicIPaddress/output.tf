output "public_ip_ids" {
  description = "Map of Public IP resource IDs"
  value = {
    for k, v in azurerm_public_ip.pip : k => v.id
  }
}

output "public_ip_addresses" {
  description = "Map of Public IP actual IP addresses"
  value = {
    for k, v in azurerm_public_ip.pip : k => v.ip_address
  }
}

output "public_ip_fqdns" {
  description = "Map of Public IP FQDNs"
  value = {
    for k, v in azurerm_public_ip.pip : k => v.fqdn
  }
}
