monitor_resource_health_alerts = {
  "k8-dc-resource-health-alert" = {
    name                = "K8 DC RESOURCE HEALTH ALERT"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d"]
    description         = "This Alert would trigger if K8 cluster health detoriates"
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
        action_group_key = "admin-alert"
      },
    ]
  }
  "mtenant-connecthub-health-alert" = {
    name                = "mtenant-connecthub-health-alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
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
  "mtenant-managed-001-health-alert" = {
    name                = "mtenant-managed-001-health-alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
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
  "mtenant-multitenant-dr-health-alert" = {
    name                = "mtenant-multitenant-dr-health-alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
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
  "mtenant-multitenant-prod-health-alert" = {
    name                = "mtenant-multitenant-prod-health-alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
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
}
