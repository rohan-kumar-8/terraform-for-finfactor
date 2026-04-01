# ==============================================================================
# Monitor Metric Alerts
# Defines Metric Alerts for resources like AKS, App Gateway, and VMs.
# ==============================================================================
monitor_metric_alerts = {
  /*
  "fs-mt-db-dr-replication-lag" = {
    name                     = "fs-mt-db-dr-replication-lag"
    resource_group_name      = "rg-ci-prod-monitoring-storage-01"
    scopes                   = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-finsense-multitenant-12-25"]
    description              = "DEVOPS | fs-mt-db-replication-lag | https://learn.zoho.in/support-doc"
    severity                 = 1
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT5M"
    window_size              = "PT5M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "Finsense"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "replication_lag"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 20
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
    ]
  }
  */
  /*   "fip-dashboard-application-insights" = {
    name                = "fip dashboard-application-insights"
    resource_group_name = "finfactor-prod-common-rg"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/components/application-insight-ff-prod", "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/webtests/fip dashboard-application-insights"]
    description         = "Automatically created alert rule for availability test \"fip dashboard-application-insights\""
    severity            = 1
    enabled             = true
    auto_mitigate       = false
    frequency           = "PT5M"
    window_size         = "PT5M"
    tags = {
      product = "Common"
    }
    application_insights_web_test_location_availability_criteria = [
      {
        web_test_id           = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/webTests/fip dashboard-application-insights"
        component_id          = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/components/application-insight-ff-prod"
        failed_location_count = 3
      },
    ]
    actions = [
      {
        action_group_key = "uat-ag"
      },
    ]
  } */
  /*   "axis-pfm-application-insight-ff-prod" = {
    name                = "axis pfm-application-insight-ff-prod"
    resource_group_name = "finfactor-prod-common-rg"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/components/application-insight-ff-prod", "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/webtests/axis pfm-application-insight-ff-prod"]
    description         = "WS_AXIS | axispfm-application-insight-ff-prod | https://learn.zoho.in/support-doc\nAutomated alert rule for availability test \"axis pfm-application-insight-ff-prod\""
    severity            = 1
    enabled             = true
    auto_mitigate       = false
    frequency           = "PT5M"
    window_size         = "PT5M"
    tags = {
      product        = "PFM"
      product_client = "Axis"
    }
    application_insights_web_test_location_availability_criteria = [
      {
        web_test_id           = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/webTests/axis pfm-application-insight-ff-prod"
        component_id          = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/components/application-insight-ff-prod"
        failed_location_count = 1
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "ws-ag-dc"
      },
    ]
  } */
  /*   "canara-pfm-application-insight-ff-prod" = {
    name                = "canara pfm-application-insight-ff-prod"
    resource_group_name = "finfactor-prod-common-rg"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/components/application-insight-ff-prod", "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/webtests/canara pfm-application-insight-ff-prod"]
    description         = "WS_CAN | canaraPfm-application-insight-ff-prod | https://learn.zoho.in/support-doc\nAutomatically created alert rule for availability test \"canara pfm-application-insight-ff-prod\""
    severity            = 1
    enabled             = true
    auto_mitigate       = false
    frequency           = "PT5M"
    window_size         = "PT5M"
    tags = {
      product        = "PFM"
      product_client = "Canara"
    }
    application_insights_web_test_location_availability_criteria = [
      {
        web_test_id           = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/webTests/canara pfm-application-insight-ff-prod"
        component_id          = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/components/application-insight-ff-prod"
        failed_location_count = 1
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "ws-ag-dc"
      },
    ]
  } */
  /*   "ch--dashboard-application-insight-ff-prod" = {
    name                = "ch - dashboard-application-insight-ff-prod"
    resource_group_name = "finfactor-prod-common-rg"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/components/application-insight-ff-prod", "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/webtests/ch - dashboard-application-insight-ff-prod"]
    description         = "CH_MT | ch - dashboard-application-insight-ff-prod | https://learn.zoho.in/support-doc\nAutomatically created alert rule for availability test \"ch - dashboard-application-insight-ff-prod\""
    severity            = 1
    enabled             = true
    auto_mitigate       = false
    frequency           = "PT5M"
    window_size         = "PT5M"
    tags = {
      product = "Connecthub"
    }
    application_insights_web_test_location_availability_criteria = [
      {
        web_test_id           = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/webTests/ch - dashboard-application-insight-ff-prod"
        component_id          = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/components/application-insight-ff-prod"
        failed_location_count = 1
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "connecthub"
      },
    ]
  } */
  /*   "connecthub-application-application-insight-ff-prod" = {
    name                = "connecthub application-application-insight-ff-prod"
    resource_group_name = "finfactor-prod-common-rg"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/components/application-insight-ff-prod", "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/webtests/connecthub application-application-insight-ff-prod"]
    description         = "CH_MT | connecthubApplication-application-insight-ff-prod | https://learn.zoho.in/support-doc\nAutomatically created alert rule for availability test \"connecthub application-application-insight-ff-prod\""
    severity            = 1
    enabled             = true
    auto_mitigate       = false
    frequency           = "PT1M"
    window_size         = "PT5M"
    tags = {
      product = "Connecthub"
    }
    application_insights_web_test_location_availability_criteria = [
      {
        web_test_id           = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/webTests/connecthub application-application-insight-ff-prod"
        component_id          = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/components/application-insight-ff-prod"
        failed_location_count = 1
      },
    ]
    actions = [
      {
        action_group_key = "ch-voice-ag"
      },
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "connecthub"
      },
    ]
  } */
  /*   "finvu-login-portal-application-insight-ff-prod" = {
    name                = "finvu login portal-application-insight-ff-prod"
    resource_group_name = "finfactor-prod-common-rg"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/components/application-insight-ff-prod", "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/webtests/finvu login portal-application-insight-ff-prod"]
    description         = "Automatically created alert rule for availability test \"finvu login portal-application-insight-ff-prod\""
    severity            = 1
    enabled             = true
    auto_mitigate       = false
    frequency           = "PT1M"
    window_size         = "PT5M"
    tags = {
      product = "Common"
    }
    application_insights_web_test_location_availability_criteria = [
      {
        web_test_id           = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/webTests/finvu login portal-application-insight-ff-prod"
        component_id          = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/components/application-insight-ff-prod"
        failed_location_count = 2
      },
    ]
    actions = [
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "support-dc"
      },
    ]
  } */
  /*   "fip-cert-status-revoke-test-application-insight-ff-prod" = {
    name                = "fip cert status revoke test-application-insight-ff-prod"
    resource_group_name = "finfactor-prod-common-rg"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/components/application-insight-ff-prod", "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/webtests/fip cert status revoke test-application-insight-ff-prod"]
    description         = "FS_MT | fip cert status revoke test-application-insight-ff-prod | https://learn.zoho.in/support-doc\nAutomatically created alert rule for availability test \"fip cert status revoke test-application-insight-ff-prod\""
    severity            = 1
    enabled             = true
    auto_mitigate       = false
    frequency           = "PT1M"
    window_size         = "PT5M"
    tags = {
      product = "Common"
    }
    application_insights_web_test_location_availability_criteria = [
      {
        web_test_id           = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/webTests/fip cert status revoke test-application-insight-ff-prod"
        component_id          = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/components/application-insight-ff-prod"
        failed_location_count = 2
      },
    ]
    actions = [
      {
        action_group_key = "alert-infra-ag"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  } */
  /*   "fiu-cert-status-revoke-test-application-insight-ff-prod" = {
    name                = "fiu cert status revoke test-application-insight-ff-prod"
    resource_group_name = "finfactor-prod-common-rg"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/components/application-insight-ff-prod", "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/webtests/fiu cert status revoke test-application-insight-ff-prod"]
    description         = "FS_MT | fiu cert status revoke test-application-insight-ff-prod | https://learn.zoho.in/support-doc\nAutomatically created alert rule for availability test \"fiu cert status revoke test-application-insight-ff-prod\""
    severity            = 1
    enabled             = true
    auto_mitigate       = false
    frequency           = "PT1M"
    window_size         = "PT5M"
    tags = {
      product = "Common"
    }
    application_insights_web_test_location_availability_criteria = [
      {
        web_test_id           = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/webTests/fiu cert status revoke test-application-insight-ff-prod"
        component_id          = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/components/application-insight-ff-prod"
        failed_location_count = 2
      },
    ]
    actions = [
      {
        action_group_key = "alert-infra-ag"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  } */
  /*   "fs--fiu-dashboard-application-insight-ff-prod" = {
    name                = "fs - fiu dashboard-application-insight-ff-prod"
    resource_group_name = "finfactor-prod-common-rg"
    scopes              = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/components/application-insight-ff-prod", "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourcegroups/finfactor-prod-common-rg/providers/microsoft.insights/webtests/fs - fiu dashboard-application-insight-ff-prod"]
    description         = "FS_MT | fs - fiu dashboard-application-insight-ff-prod | https://learn.zoho.in/support-doc\nAutomatically created alert rule for availability test \"fs - fiu dashboard-application-insight-ff-prod\""
    severity            = 1
    enabled             = true
    auto_mitigate       = false
    frequency           = "PT5M"
    window_size         = "PT5M"
    tags = {
      product = "Finsense"
    }
    application_insights_web_test_location_availability_criteria = [
      {
        web_test_id           = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/webTests/fs - fiu dashboard-application-insight-ff-prod"
        component_id          = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-common-rg/providers/Microsoft.Insights/components/application-insight-ff-prod"
        failed_location_count = 1
      },
    ]
    actions = [
      {
        action_group_key = "alert-infra-ag"
      },
      {
        action_group_key = "cliq-ag"
      },
    ]
  } */
  "cpu-usage-percentage--clickhouse-dc" = {
    name                 = "CPU Usage Percentage - clickhouse-dc"
    resource_group_name  = "rg-ci-prod-hub-dc-01"
    target_resource_key  = "aks1"
    description          = "DEVOPS |  CPU Usage Percentage - clickhouse-dc | https://learn.zoho.in/CPUUsagePercentage-Clickhouse-dc"
    severity             = 3
    enabled              = true
    auto_mitigate        = true
    frequency            = "PT5M"
    window_size          = "PT5M"
    target_resource_type = "Microsoft.ContainerService/managedClusters"
    tags = {
      product = "Common"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.ContainerService/managedClusters"
        metric_name            = "node_cpu_usage_percentage"
        aggregation            = "Average"
        operator               = "GreaterThan"
        threshold              = 60
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "finsense-alert-ag"
      },
    ]
  }
  "dc-k8-cpu-utilization-alert" = {
    name                     = "DC K8 CPU UTILIZATION ALERT"
    resource_group_name      = "rg-ci-prod-hub-dc-01"
    target_resource_key      = "aks2"
    description              = "DEVOPS | DC K8 CPU UTILIZATION ALERT | https://learn.zoho.in/DCK8CPUUTILIZATIONALERT"
    severity                 = 0
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT5M"
    window_size              = "PT5M"
    target_resource_location = "centralindia"
    target_resource_type     = "Microsoft.ContainerService/managedClusters"
    tags = {
      product = "Common"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.ContainerService/managedClusters"
        metric_name            = "node_cpu_usage_percentage"
        aggregation            = "Average"
        operator               = "GreaterThan"
        threshold              = 60
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
    ]
  }
  /*
  "ff-common-db-high-memory-use--critical" = {
    name                     = "FF common DB High Memory Use - Critical"
    resource_group_name      = "rg-ci-prod-hub-dc-01"
    scopes                   = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dc-si-finfactor-common-11-25"]
    description              = "WS_MT | FF common DB High Memory Use - Critical | https://learn.zoho.in/FFcommonDBHighMemoryUse- Critical"
    severity                 = 1
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT15M"
    window_size              = "PT15M"
    target_resource_location = "centralindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "Common"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "memory_percent"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 80
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "ws-ag-dc"
      },
    ]
  }
  */
  /*
  "ff-common-dr-db-high-memory-use--critical" = {
    name                     = "FF Common DR DB High Memory Use - Critical"
    resource_group_name      = "rg-ci-prod-hub-dc-01"
    scopes                   = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-hub-dr-rg/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-finfactor-common-11-25"]
    description              = "WS_MT | FF Common DR DB High Memory Use - Critical | https://learn.zoho.in/FFCommonDRDBHighMemoryUse-Critical"
    severity                 = 1
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT15M"
    window_size              = "PT15M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "Common"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "memory_percent"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 90
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "ws-ag-dc"
      },
    ]
  }
  */
  /*
  "ff-common-replication-lag" = {
    name                     = "ff-common-replication-lag"
    resource_group_name      = "rg-ci-prod-hub-dc-01"
    scopes                   = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-hub-dr-rg/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-finfactor-common-11-25"]
    description              = "WS_MT | ff-common-replication-lag | https://learn.zoho.in/ff-common-replication-lag"
    severity                 = 2
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT15M"
    window_size              = "PT15M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "Common"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "replication_lag"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 10
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "ws-ag-dc"
      },
    ]
  }
  */
  /*
  "hdfc-finsensedb-high-memory-use--critical" = {
    name                     = "HDFC FinsenseDB High Memory Use - Critical"
    resource_group_name      = "rg-ci-prod-hub-dc-01"
    scopes                   = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dc-ci-finsense-hdfc-11-25"]
    description              = "FS_HDFC | HDFC FinsenseDB High Memory Use - Critical | https://learn.zoho.in/support-doc"
    severity                 = 1
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT1M"
    window_size              = "PT5M"
    target_resource_location = "centralindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product        = "Finsense"
      product_client = "Hdfc"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "memory_percent"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 60
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "alert-infra-ag"
      },
    ]
  }
  */
  /*
  "hdfc-finsensedb-high-memory-use-dr-critical" = {
    name                     = "HDFC FinsenseDB High Memory Use DR- Critical"
    resource_group_name      = "rg-ci-prod-hub-dc-01"
    scopes                   = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-hub-dr-rg/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-finsense-hdfc-11-25"]
    description              = "FS_HDFC | HDFC FinsenseDB High Memory Use - DR - Critical | https://learn.zoho.in/support-doc"
    severity                 = 0
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT15M"
    window_size              = "PT15M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product        = "Finsense"
      product_client = "Hdfc"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "memory_percent"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 80
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "alert-infra-ag"
      },
    ]
  }
  */
  "memory-working-set-percentage--clickhouse-dc" = {
    name                 = "Memory Working Set Percentage - clickhouse-dc"
    resource_group_name  = "rg-ci-prod-hub-dc-01"
    target_resource_key  = "aks1"
    description          = "DEVOPS | Memory Working Set Percentage - clickhouse-dc | https://learn.zoho.in/support-doc"
    severity             = 3
    enabled              = true
    auto_mitigate        = true
    frequency            = "PT5M"
    window_size          = "PT5M"
    target_resource_type = "Microsoft.ContainerService/managedClusters"
    tags = {
      product = "Common"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.ContainerService/managedClusters"
        metric_name            = "node_memory_working_set_percentage"
        aggregation            = "Average"
        operator               = "GreaterThan"
        threshold              = 100
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "devops"
      },
      {
        action_group_key = "finsense-alert-ag"
      },
    ]
  }
  /*
  "multitenant-db-high-memory-use--critical" = {
    name                     = "Multitenant DB High Memory Use - Critical"
    resource_group_name      = "rg-ci-prod-hub-dc-01"
    scopes                   = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dc-ci-finsense-multitenant-25"]
    description              = "FS_MT | Multitenant DB High Memory Use - Critical | https://learn.zoho.in/support-doc"
    severity                 = 1
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT1M"
    window_size              = "PT5M"
    target_resource_location = "centralindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "Common"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "memory_percent"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 60
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "alert-infra-ag"
      },
    ]
  }
  */
  /*
  "multitenant-db-high-use--critical" = {
    name                     = "Multitenant DB High Use - Critical"
    resource_group_name      = "rg-ci-prod-hub-dc-01"
    scopes                   = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dc-ci-finsense-multitenant-25"]
    description              = "FS_MT | Multitenant DB High Use - Critical | https://learn.zoho.in/support-doc"
    severity                 = 1
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT1M"
    window_size              = "PT5M"
    target_resource_location = "centralindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "Common"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "cpu_percent"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 60
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "alert-infra-ag"
      },
    ]
  }
  */
  /*
  "pfm-mt-dr-db-high-memory-use--critical" = {
    name                     = "PFM MT DR DB High Memory Use - Critical"
    resource_group_name      = "rg-ci-prod-hub-dc-01"
    scopes                   = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-hub-dr-rg/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-pfm-multitenant-11-25"]
    description              = "WS | PFM MT DR DB High Memory Use - Critical | https://learn.zoho.in/support-doc"
    severity                 = 1
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT15M"
    window_size              = "PT15M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "PFM"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "memory_percent"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 90
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "ws-ag-dc"
      },
    ]
  }
  */
  /*
  "pfm-multitenant-db-high-memory-use--critical" = {
    name                     = "PFM Multitenant DB High Memory Use - Critical"
    resource_group_name      = "rg-ci-prod-hub-dc-01"
    scopes                   = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dc-ci-pfm-multitenant-11-25"]
    description              = "WS_MT | PFM MT DB High Memory Use - Critical | https://learn.zoho.in/support-doc"
    severity                 = 1
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT1M"
    window_size              = "PT5M"
    target_resource_location = "centralindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "PFM"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "memory_percent"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 80
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "ws-ag-dc"
      },
    ]
  }
  */
}
