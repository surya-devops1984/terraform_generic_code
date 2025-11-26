variable "pip" {
    description = "Complete PIP definition map"
    type = map(object({
        name = string
        resource_group_name = string
        location = string
        allocation_method = optional(string, "Static" )

        zones = optional(list(string), null)
        ddos_protection_mode = optional(string, null)
        ddos_protection_plan_id = optional(string, null)
        domain_name_label = optional(string, null)
        domain_name_label_scope = optional(string, null)
        edge_zone = optional(string, null)
        idle_timeout_in_minutes = optional(number, null)
        ip_tags = optional(map(string), null)
        ip_version = optional(string, null)
        public_ip_prefix_id = optional(string, null)
        reverse_fqdn = optional(string, null)
        sku = optional(string, "Standard")
        sku_tier = optional(string, "Regional")
        tags = optional(map(string), null)

    }))
}