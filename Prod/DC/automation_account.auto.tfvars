automation_accounts = {
  "aa1" = {
    name                          = "finswitch-notification"
    location                      = "centralindia"
    resource_group_name           = "rg-ci-prod-hub-dc-01"
    sku_name                      = "Basic"
    identity_type                 = "SystemAssigned"
    public_network_access_enabled = true
    tags = {
      product = "Common"
    }
  }
  "aa2" = {
    name                          = "vm-stop-start-AA"
    location                      = "centralindia"
    resource_group_name           = "rg-ci-testautomation-01"
    sku_name                      = "Basic"
    identity_type                 = "SystemAssigned"
    public_network_access_enabled = true
    tags = {
      product = "Common"
    }
  }
}
