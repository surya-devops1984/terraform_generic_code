output "rg_names" {
  value = { for k, rg in azurerm_resource_group.rg : k => rg.name }  # k = key (jo tumne tfvars me map ka key diya, jaise app1, app2)
}                 #rg = ek single resource instance object (jis me .name, .id, .location jaise attributes hote)

output "rg_ids" {
  value = { for k, rg in azurerm_resource_group.rg : k => rg.id }
}

output "rg_locations" {
  value = { for k, rg in azurerm_resource_group.rg : k => rg.location }
}
