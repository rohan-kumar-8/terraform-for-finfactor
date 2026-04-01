automation_accounts = {
  "aa1" = {
    name                          = "cliq-notification-prod"
    location                      = "southindia"
    resource_group_name           = "rg-si-automation-01"
    sku_name                      = "Basic"
    identity_type                 = "SystemAssigned"
    public_network_access_enabled = true
    tags = {
      product = "Common"
    }
  }
  "aa2" = {
    name                          = "Firewall-start-stop-AA"
    location                      = "southindia"
    resource_group_name           = "rg-si-automation-01"
    sku_name                      = "Basic"
    identity_type                 = "SystemAssigned"
    public_network_access_enabled = true
    tags = {
      product = "Common"
    }
  }
  /*
  "aa3" = {
    name                          = "VM-Start-AA"
    location                      = "southindia"
    resource_group_name           = "rg-si-automationvm-01"
    sku_name                      = "Basic"
    identity_type                 = "SystemAssigned"
    public_network_access_enabled = true
    tags = {
      product = "Common"
    }
  }
  "aa4" = {
    name                          = "vm-stop-start-AA-DR"
    location                      = "southindia"
    resource_group_name           = "rg-si-automationvm-01"
    sku_name                      = "Basic"
    identity_type                 = "SystemAssigned"
    public_network_access_enabled = true
    tags = {
      product = "Common"
    }
  }
  */
}
