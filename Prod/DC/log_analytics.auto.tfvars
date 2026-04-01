log_analytics_workspaces = {
  "law-common" = {
    name                = "logs-workspace-dc"
    location            = "centralindia"
    resource_group_name = "rg-ci-prod-monitoring-common-01"
    sku                 = "PerGB2018"
    retention_in_days   = 30
    tags = {
      product = "Common"
    }
  }
}
