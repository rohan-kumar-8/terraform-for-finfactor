# ==============================================================================
# Monitor Service Health Alerts
# Defines alerts for Azure Service Health events (Maintenance, Incidents).
# ==============================================================================
monitor_service_health_alerts = {
  "ff-alrt-live" = {
    name                = "ff-alrt-live"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d"]
    description         = "DEVOPS | ff-alrt-live | https://learn.zoho.in/ff-alrt-live\nFinfactor Service Health Alert for Live Environment"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category     = "ServiceHealth"
      levels       = []
      statuses     = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "alert-infra-ag"
      },
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
    ]
  }
}
