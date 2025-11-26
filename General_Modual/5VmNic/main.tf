#------------------Network Interface Card Code---------------------
resource "azurerm_network_interface" "nic" {
  for_each = var.nic
   name = each.value.name
   location = each.value.location
   resource_group_name = each.value.resource_group_name
   auxiliary_mode = each.value.auxiliary_mode
   auxiliary_sku = each.value.auxiliary_sku
   dns_servers = each.value.dns_servers
   edge_zone = each.value.edge_zone
   ip_forwarding_enabled = each.value.ip_forwarding_enabled
   accelerated_networking_enabled = each.value.accelerated_networking_enabled
   internal_dns_name_label = each.value.internal_dns_name_label
   tags = each.value.tags
  dynamic "ip_configuration" {
    for_each = each.value.ip_configuration
    content {
    name = ip_configuration.value.name
    gateway_load_balancer_frontend_ip_configuration_id = ip_configuration.value.gateway_load_balancer_frontend_ip_configuration_id
    subnet_id = var.subnet_ids[each.value.vnet_name][ip_configuration.value.subnet_name]     #Subnet module me output banao-->Parent me subnet module ko call karo aur output ko NIC module me pass kar do-->NIC block me specific subnet choose karne ke liye-->parent tfvars me sirf subnet key ka naam doge
    private_ip_address_version = ip_configuration.value.private_ip_address_version
    private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
    private_ip_address = ip_configuration.value.private_ip_address
    public_ip_address_id = ip_configuration.value.public_ip_address_id
    primary = ip_configuration.value.primary
    }
   }  
 }

#------------------NIC to NSG Association---------------------
resource "azurerm_network_interface_security_group_association" "ngs_nic_association" {
  for_each = var.nic
  network_interface_id      = azurerm_network_interface.nic[each.key].id
  network_security_group_id = var.nsg_ids[each.value.nsg_name]
}

#------------------Azure Linux VM Code---------------------
resource "azurerm_linux_virtual_machine" "vm_linux" {
  for_each = var.vm_linux
  location = each.value.location
  license_type = each.value.license_type
  name = each.value.name
  network_interface_ids = [azurerm_network_interface.nic[each.key].id,]
  resource_group_name = each.value.resource_group_name
  size = each.value.size
  admin_username = each.value.admin_username
  admin_password = each.value.admin_password
  allow_extension_operations = each.value.allow_extension_operations
  availability_set_id = each.value.availability_set_id
  bypass_platform_safety_checks_on_user_schedule_enabled = each.value.bypass_platform_safety_checks_on_user_schedule_enabled
  capacity_reservation_group_id = each.value.capacity_reservation_group_id
  computer_name = each.value.computer_name
  custom_data = each.value.custom_data
  dedicated_host_id = each.value.dedicated_host_id
  dedicated_host_group_id = each.value.dedicated_host_group_id
  disable_password_authentication = each.value.disable_password_authentication
  disk_controller_type = each.value.disk_controller_type
  edge_zone = each.value.edge_zone
  encryption_at_host_enabled = each.value.encryption_at_host_enabled
  eviction_policy = each.value.eviction_policy
  extensions_time_budget = each.value.extensions_time_budget
  platform_fault_domain = each.value.platform_fault_domain
  priority = each.value.priority
  provision_vm_agent = each.value.provision_vm_agent
  proximity_placement_group_id = each.value.proximity_placement_group_id
  reboot_setting = each.value.reboot_setting
  secure_boot_enabled = each.value.secure_boot_enabled
  source_image_id = each.value.source_image_id
  os_managed_disk_id = each.value.os_managed_disk_id
  patch_assessment_mode = each.value.patch_assessment_mode
  patch_mode = each.value.patch_mode
  max_bid_price = each.value.max_bid_price
  user_data = each.value.user_data
  virtual_machine_scale_set_id = each.value.virtual_machine_scale_set_id
  zone = each.value.zone
  tags = each.value.tags

  dynamic "admin_ssh_key" {  
    for_each = each.value.admin_ssh_key
    content {
      public_key = admin_ssh_key.value.public_key
      username = admin_ssh_key.value.username
    }
  }

  dynamic "additional_capabilities" {
    for_each = each.value.additional_capabilities
    content {
      ultra_ssd_enabled = additional_capabilities.value.ultra_ssd_enabled
      hibernation_enabled = additional_capabilities.value.hibernation_enabled
    }
   }

  dynamic "os_disk" {
    for_each = each.value.os_disk
    content {
      caching = os_disk.value.caching
      storage_account_type = os_disk.value.storage_account_type
      disk_encryption_set_id = os_disk.value.disk_encryption_set_id
      disk_size_gb = os_disk.value.disk_size_gb
      name = os_disk.value.name
      secure_vm_disk_encryption_set_id = os_disk.value.secure_vm_disk_encryption_set_id
      security_encryption_type = os_disk.value.security_encryption_type
      dynamic "diff_disk_settings" { 
        for_each = os_disk.value.diff_disk_settings
        content {
          option = diff_disk_settings.value.option
          placement = diff_disk_settings.value.placement
        }
      }
    }
  }
  
 dynamic "boot_diagnostics" { 
    for_each = each.value.boot_diagnostics
    content {
      storage_account_uri = boot_diagnostics.value.storage_account_uri
    }
 }
 

 dynamic "gallery_application" { 
  for_each = each.value.gallery_application
  content {
    version_id = gallery_application.value.version_id
    automatic_upgrade_enabled = gallery_application.value.automatic_upgrade_enabled
    configuration_blob_uri = gallery_application.value.configuration_blob_uri
    order = gallery_application.value.order
    tag = gallery_application.value.tag
    treat_failure_as_deployment_failure_enabled = gallery_application.value.treat_failure_as_deployment_failure_enabled
  }
 }
 dynamic "identity" {
    for_each = each.value.identity
    content {
      type = identity.value.type
      identity_ids = identity.value.identity_ids
    }
 }

 dynamic "plan" { 
    for_each = each.value.plan
    content {
      name = plan.value.name
      product = plan.value.product
      publisher = plan.value.publisher
    }
 }

 dynamic "secret" { 
   for_each = each.value.secret
   content {
     dynamic "certificate" {
       for_each = secret.value.certificate
       content {
         url = certificate.value.url
       }
     }
     key_vault_id = secret.value.key_vault_id
   }
 }

 dynamic "source_image_reference" { 
   for_each = each.value.source_image_reference
   content {
     publisher = source_image_reference.value.publisher
     offer = source_image_reference.value.offer
     sku = source_image_reference.value.sku
     version = source_image_reference.value.version
   }
 }

 dynamic "os_image_notification" { 
   for_each = each.value.os_image_notification
   content {
     timeout = os_image_notification.value.timeout
   }
 }

 dynamic "termination_notification" { 
  for_each = each.value.termination_notification
  content {
    enabled = termination_notification.value.enabled
    timeout = termination_notification.value.timeout
  }
 }
}








# resource "azurerm_linux_virtual_machine" "linux-vm" {
#   depends_on = [ azurerm_network_interface.nic-agra ]
#   name = var.vm_name
#   location = data.azurerm_resource_group.rg.location
#   resource_group_name = data.azurerm_resource_group.rg.name
#   size = "Standard_F2"
#   admin_username      = var.vm_admin_username
#   admin_password      = var.vm_admin_userpassword
#   disable_password_authentication = false
#   network_interface_ids = [
#     azurerm_network_interface.nic-agra.id, 
#     ]

#   os_disk {
#     caching = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#  source_image_reference {
#    publisher = "canonical"                  #Publisher ID
#    offer = "ubuntu-24_04-lts"   #Product ID
#    sku = "ubuntu-pro-gen1"                    #Plan ID
#    version = "latest"
#  }
# }

# # resource "azurerm_network_interface_backend_address_pool_association" "nic_lb_backendpool" {
# #   ip_configuration_name = "Internal"
# #   network_interface_id = azurerm_network_interface.nic-agra.id
# #   backend_address_pool_id = data.azurerm_lb_backend_address_pool.lb_backend_pool.id
  
# # }