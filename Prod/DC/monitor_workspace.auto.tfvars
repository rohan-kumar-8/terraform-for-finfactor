monitor_workspaces = {
  "mw-common" = {
    name                = "azure-monitor-workspace-dc"
    location            = "centralindia"
    resource_group_name = "rg-ci-prod-monitoring-common-01"
    tags = {
      product = "Common"
    }
  }
}
