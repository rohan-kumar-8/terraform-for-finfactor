# ==============================================================================
# Log Analytics Workspace Configuration
# Defines the Log Analytics Workspaces for log collection.
# ==============================================================================
log_analytics_workspaces = {
  "law-dr" = {
    name                = "logs-workspace-dr"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    sku                 = "PerGB2018"
    retention_in_days   = 30
    tags = {
      product = "Common"
    }
  }
}
