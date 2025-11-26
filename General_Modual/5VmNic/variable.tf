variable "nic" {
    description = "nic variables"
    type = map(object({
        name = string
        location = string
        resource_group_name = string
        auxiliary_mode = optional(string, null)
        auxiliary_sku = optional(string, null)
        dns_servers = optional(list(string), null)
        edge_zone = optional(string, null)
        ip_forwarding_enabled = optional(bool, false)
        accelerated_networking_enabled = optional(bool, false)
        internal_dns_name_label = optional(string, null)
        tags = optional(map(string), null)
        vnet_name = string
        ip_configuration = list(object({
                name = string
                subnet_name = string
                gateway_load_balancer_frontend_ip_configuration_id = optional(string, null)
                private_ip_address_version = optional(string, "IPv4")
                private_ip_address_allocation = optional(string, "Dynamic")
                private_ip_address = optional(string, null)
                public_ip_address_id = optional(string, null)
                primary =optional(bool, false)
        }))
        nsg_name = string
            }))
}
variable "subnet_ids" {}
variable "nsg_ids" {}
variable "vm_linux" {
    description = "Variable belongs to linux vm"
    type = map(object({
        location = string
        license_type = optional(string, null)
        name = string
        # network_interface_ids = 
        resource_group_name = string
        size = string
        admin_username = optional(string, null)
        admin_password = optional(string, null)
        allow_extension_operations = optional(bool, true)
        availability_set_id = optional(string, null)
        bypass_platform_safety_checks_on_user_schedule_enabled = optional(bool, false)
        capacity_reservation_group_id = optional(string, null)
        computer_name = optional(string, "surya-linux-vm")
        custom_data = optional(string, null)
        dedicated_host_id = optional(string, null)
        dedicated_host_group_id = optional(string, null)
        disable_password_authentication = optional(bool, true)
        disk_controller_type = optional(string, "SCSI")
        edge_zone = optional(string, null)
        encryption_at_host_enabled = optional(bool, false)
        eviction_policy = optional(string, "Deallocate")
        extensions_time_budget = optional(string, "PT1H30M")
        platform_fault_domain = optional(number, null)
        priority = optional(string, "Regular")
        provision_vm_agent = optional(bool, true)
        proximity_placement_group_id = optional(string, null)
        reboot_setting = optional(string, "IfRequired")
        secure_boot_enabled = optional(bool, false)
        source_image_id = optional(string, null)
        os_managed_disk_id = optional(string, null)
        patch_assessment_mode = optional(string, null)
        patch_mode = optional(string, null)
        max_bid_price = optional(number, null)
        user_data = optional(string, null)
        virtual_machine_scale_set_id = optional(string, null)
        zone = optional(string, null)
        tags = optional(map(string), {})

# ---------- admin_ssh_key BLOCK ----------
        admin_ssh_key = optional(list(object({
            username = string
            public_key = string
        })), [])

# ---------- additional_capabilities BLOCK ----------
        additional_capabilities = optional(list(object({
            ultra_ssd_enabled = optional(bool, false)
            hibernation_enabled = optional(bool, false)
        })), [])

# ---------- os_disk BLOCK ----------
     os_disk = optional(list(object({
        caching = string
        storage_account_type = string
        disk_encryption_set_id = optional(string, null)
        disk_size_gb = optional(number, null)
        name = optional(string, null)
        secure_vm_disk_encryption_set_id = optional(string, null)
        security_encryption_type = optional(string, null)

        diff_disk_settings = optional(list(object({
            option = string
            placement = optional(string, null)
        })), [])
     })), [])  

# ---------- boot_diagnostics BLOCK ----------
        boot_diagnostics = optional(list(object({
            storage_account_uri = string
        })), [])

# ---------- boot_diagnostics BLOCK ----------       
        gallery_application = optional(list(object({
            version_id = string
            automatic_upgrade_enabled = optional(bool, null)
            configuration_blob_uri = optional(string, null)
            order = optional(number, null)
            tag = optional(string, null)
            treat_failure_as_deployment_failure_enabled = optional(bool, false)
        })), [])

# ---------- identity BLOCK ----------       
        identity = optional(list(object({
        type = string
        identity_ids = optional(list(string), [])
        })), [])

# ---------- plan BLOCK ----------
        plan = optional(list(object({
        name = string
        product = string
        publisher = string
        })), [])

# ---------- secret BLOCK ----------
        secret = optional(list(object({
            certificate = list(object({
                url = string
            }))
            key_vault_id = string
        })), [])

# ---------- source_image_reference BLOCK ----------
    source_image_reference = optional(list(object({
        publisher = string
        offer = string
        sku = string
        version = string      
    })), [])

# ---------- os_image_notification BLOCK ----------
    os_image_notification = optional(list(object({
        timeout = optional(string, "PT15M")
    })), [])

# ---------- termination_notification BLOCK ----------
    termination_notification = optional(list(object({
      enabled = bool
      timeout = optional(string, null)
    })), [])



    }))
  
}