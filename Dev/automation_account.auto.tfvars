automation_accounts = {
  "aa1" = {
    name                          = "cliq-notification"
    location                      = "centralindia"
    resource_group_name           = "rg-ci-test-01"
    sku_name                      = "Basic"
    identity_type                 = "SystemAssigned"
    public_network_access_enabled = true
    tags = {
      product = "Common"
    }
  }
  "aa2" = {
    name                          = "zoho-cost"
    location                      = "centralindia"
    resource_group_name           = "rg-test-01"
    sku_name                      = "Basic"
    identity_type                 = "SystemAssigned"
    public_network_access_enabled = true
    tags = {
      product = "Common"
    }
  }
}
