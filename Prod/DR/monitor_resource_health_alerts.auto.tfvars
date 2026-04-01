# ==============================================================================
# Monitor Resource Health Alerts
# Defines alerts that trigger when Azure resources have health issues.
# ==============================================================================
monitor_resource_health_alerts = {
  "k8-dr-cluster-health-alert" = {
    name                = "K8 DR CLUSTER HEALTH ALERT"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d"]
    description         = "DEVOPS | K8 DR CLUSTER HEALTH ALERT | https://learn.zoho.in/support-doc\nThis Alert would be triggered if K8 cluster health is detoriated."
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category     = "ResourceHealth"
      levels       = []
      statuses     = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
  "mtenant-connecthub-dr-health-alert" = {
    name                = "mtenant-connecthub-dr-health-alert"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d"]
    enabled             = true
    tags = {
      product = "Connecthub"
    }
    criteria = {
      category     = "ResourceHealth"
      levels       = []
      statuses     = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "alert-infra-ag"
      },
    ]
  }
  "mtenant-managed-001-dr-health-alert" = {
    name                = "mtenant-managed-001-dr-health-alert"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d"]
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category     = "ResourceHealth"
      levels       = []
      statuses     = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "alert-infra-ag"
      },
    ]
  }
  "vm-jumperbox-dc-dr-health-alert" = {
    name                = "VM JUMPERBOX DC-DR HEALTH ALERT"
    resource_group_name = "rg-si-prod-hub-dr-01"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d"]
    description         = "DEVOPS | VM JUMPERBOX DC-DR HEALTH ALERT | https://learn.zoho.in/support-doc"
    enabled             = true
    tags = {
      product = "Common"
    }
    criteria = {
      category     = "ResourceHealth"
      levels       = []
      statuses     = []
      sub_statuses = []
    }
    action = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
}
