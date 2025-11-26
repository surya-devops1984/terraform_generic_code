variable "nsg" {
    description = "network security group"
    type = map(object({
        name = string
        location = string
        resource_group_name = string
        tags = optional(map(string), null)
    }))
}

variable "nsg_rule" {
    description = "NSG Rules"
    type = map(object({
  name                        = string
  resource_group_name         = string
  network_security_group_name = string
  description                 = optional(string, null)
  protocol                    = optional(string, "*") 
  source_port_ranges          = optional(list(string), null)
  destination_port_ranges     = optional(list(string), null)
  source_address_prefixes     = optional(list(string), null)
  source_application_security_group_ids = optional(list(string), null)
  destination_address_prefixes = optional(list(string), null)
  destination_application_security_group_ids = optional(list(string), null)
  access                      = string
  priority                    = number
  direction                   = string
    }))
  
}
