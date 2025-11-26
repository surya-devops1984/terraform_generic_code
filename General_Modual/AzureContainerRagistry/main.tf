variable "acr" {
    
}


resource "azurerm_container_registry" "acr" {
for_each = var.acr

  name =
  resource_group_name =
  location =
  sku =

  admin_enabled =
  tags =
dynamic "georeplications" {
  for_each =
  content {
    location =
    regional_endpoint_enabled =
    zone_redundancy_enabled =
    tags =  
  }
}
dynamic "network_rule_set" {
    for_each =
    content {
      default_action = 
      dynamic "ip_rule" {
        for_each =
        content {
            action =
            ip_range =  
      }
    }
}
  
}
  network_rule_set {
    default_action = 
    ip_rule {
        action =
        ip_range =
    }
  }

  public_network_access_enabled =
  quarantine_policy_enabled =
  retention_policy_in_days =
  trust_policy_enabled =
  zone_redundancy_enabled =
  export_policy_enabled =

  dynamic "identity" {
    for_each = 
    content {
      type = 
      identity_ids =
    }   
  }
dynamic "encryption" {
    for_each =
    content {
         key_vault_key_id =
         identity_client_id = 
  }  
}

 
  anonymous_pull_enabled =
  data_endpoint_enabled = 
  network_rule_bypass_option =
  
}