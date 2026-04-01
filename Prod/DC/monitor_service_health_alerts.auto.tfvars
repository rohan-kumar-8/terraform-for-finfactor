monitor_service_health_alerts = {
  "service-health-issue-in-finfactor-csp" = {
    name                = "Service Health issue in 'Finfactor-CSP'"
    resource_group_name = "rg-ci-prod-monitoring-common-01"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d"]
    description         = "DEVOPS | Service Health issue in 'Finfactor-CSP' | https://learn.zoho.in/support-doc\nService Health issue alert for Vikramrajawat@finfactortech.onmicrosoft.com\n[AzureApp]-[104052]"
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
        action_group_key = "devops"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  }
}
