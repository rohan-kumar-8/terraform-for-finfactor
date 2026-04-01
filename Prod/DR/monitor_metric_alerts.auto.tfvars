# ==============================================================================
# Monitor Metric Alerts
# Defines Metric Alerts for resources like AKS, App Gateway, and VMs.
# ==============================================================================
monitor_metric_alerts = {
  /*
  "asix-bank-dr-db-high-memory-use--critical" = {
    name                     = "Asix Bank DR DB High Memory Use - Critical"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-finsense-axis-11-25"]
    description              = "WS_AXIS | Asix Bank DR DB High Memory Use - Critical | https://learn.zoho.in/support-doc"
    severity                 = 0
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT15M"
    window_size              = "PT15M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "Finsense, PFM"
    }
    criteria = [
      {
        metric_namespace       = "microsoft.dbformysql/flexibleservers"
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
  "connecthub-dr-db-high-memory-use--critical" = {
    name                     = "Connecthub DR DB High Memory Use - Critical"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-mtenant-connecthub-25"]
    description              = "CH_MT | Connecthub DR DB High Memory Use - Critical | https://learn.zoho.in/ConnecthubDRDBHighMemoryUse-Critical"
    severity                 = 0
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT15M"
    window_size              = "PT15M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "Connecthub"
    }
    criteria = [
      {
        metric_namespace       = "microsoft.dbformysql/flexibleservers"
        metric_name            = "memory_percent"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 90
        skip_metric_validation = false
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
  }
  */
  /*
  "connecthub-db-replication-lag" = {
    name                     = "connecthub-db-replication-lag"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-mtenant-connecthub-25"]
    description              = "CH_MT | connecthub-db-replication-lag | https://learn.zoho.in/connecthub-db-replication-lag"
    severity                 = 2
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT5M"
    window_size              = "PT5M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "Connecthub"
    }
    criteria = [
      {
        metric_namespace       = "microsoft.dbformysql/flexibleservers"
        metric_name            = "replication_lag"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 12
        skip_metric_validation = false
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
        action_group_key = "devops"
      },
      {
        action_group_key = "connecthub"
      },
    ]
  }
  */
  "cpu-usage-percentage--clickhouse-si-dr" = {
    name                 = "CPU Usage Percentage - clickhouse-si-dr"
    resource_group_name  = "rg-si-prod-hub-dr-01"
    scopes               = []
    target_resource_key  = "aks1"
    description          = "DEVOPS |  CPU Usage Percentage - clickhouse-si-dr | https://learn.zoho.in/CPUUsagePercentage-Clickhouse-si-dr"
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
  /*
  "cred-finsense-high-cpu-use" = {
    name                     = "CRED-Finsense-High-CPU-Use"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/finfactor-prod-hub-dc-rg/providers/Microsoft.DBforMySQL/flexibleServers/finsense-cred-dc-11-25"]
    description              = "FS_CRED | CRED-Finsense-High-CPU-Use | https://learn.zoho.in/CRED-Finsense-High-CPU-Use"
    severity                 = 2
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT1M"
    window_size              = "PT5M"
    target_resource_location = "centralindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product        = "Finsense"
      product_client = "Cred"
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
  "cred-finsense-high-cpu-use--dr" = {
    name                     = "CRED-Finsense-High-CPU-Use - DR"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.DBforMySQL/flexibleServers/finsense-cred-dr-si-11-25"]
    description              = "FS_CRED | CRED-Finsense-High-CPU-Use - DR| https://learn.zoho.in/CRED-Finsense-High-CPU-Use"
    severity                 = 2
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT15M"
    window_size              = "PT15M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product        = "Finsense"
      product_client = "Cred"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "cpu_percent"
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
  /*
  "cred-finsense-high-memory-use--dr" = {
    name                     = "CRED-Finsense-High-Memory-Use - DR"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.DBforMySQL/flexibleServers/finsense-cred-dr-si-11-25"]
    description              = "FS_CRED | CRED-Finsense-High-Memory-Use - DR | https://learn.zoho.in/CRED-Finsense-High-Memory-Use"
    severity                 = 3
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT15M"
    window_size              = "PT15M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product        = "Finsense"
      product_client = "Cred"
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
  "dr-k8-cpu-utilization-alert" = {
    name                     = "DR K8 CPU UTILIZATION ALERT"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = []
    target_resource_key      = "aks2"
    description              = "DEVOPS | DR K8 CPU UTILIZATION ALERT | https://learn.zoho.in/DCK8CPUUTILIZATIONALERT"
    severity                 = 0
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT5M"
    window_size              = "PT5M"
    target_resource_location = "southindia"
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
  "finsense-axis-replication-failure-alert" = {
    name                     = "Finsense-Axis-Replication-Failure-Alert"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-finsense-axis-11-25"]
    description              = "WS_AXIS | Finsense-Axis-Replication-Failure-Alert | https://learn.zoho.in/Finsense-Axis-Replication-Failure-Alert\nAdd an alert for Replication failures for Finsense-Axis Database"
    severity                 = 3
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT1M"
    window_size              = "PT5M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "Common"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "Replica_IO_Running"
        aggregation            = "Maximum"
        operator               = "LessThan"
        threshold              = 1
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
        action_group_key = "ws-ag-dc"
      },
    ]
  }
  */
  /*
  "fs-axis-repkicationlag-3sec" = {
    name                     = "fs-axis-repkicationlag-3sec"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-finsense-axis-12-24"]
    description              = "DEVOPS | fs-axis-repkicationlag-3sec | https://learn.zoho.in/support-doc"
    severity                 = 2
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT5M"
    window_size              = "PT5M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product        = "PFM"
      product_client = "Axis"
    }
    criteria = [
      {
        metric_namespace       = "microsoft.dbformysql/flexibleservers"
        metric_name            = "replication_lag"
        aggregation            = "Maximum"
        operator               = "GreaterThan"
        threshold              = 3
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "devops"
      },
    ]
  }
  */
  "http-response-5xx-alert--dr-evn" = {
    name                     = "HTTP Response 5xx Alert - DR Evn"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = []
    target_resource_key      = "appgw-finfactor-dr-01"
    description              = "SUPPORT | HTTP Response 5xx Alert - DR Evn | https://learn.zoho.in/support-doc"
    severity                 = 1
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT5M"
    window_size              = "PT5M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.Network/applicationGateways"
    tags = {
      product = "Common"
    }
    criteria = [
      {
        metric_namespace       = "microsoft.network/applicationgateways"
        metric_name            = "ResponseStatus"
        aggregation            = "Total"
        operator               = "GreaterThan"
        threshold              = 5000
        skip_metric_validation = false
      },
    ]
    actions = [
      {
        action_group_key = "cliq-ag"
      },
      {
        action_group_key = "support-dc"
      },
    ]
  }
  "k8-dr-cpu-utilization-alert" = {
    name                     = "K8 DR CPU UTILIZATION ALERT"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = []
    target_resource_key      = "aks2"
    description              = "DEVOPS | K8 DR CPU UTILIZATION ALERT | https://learn.zoho.in/support-doc"
    severity                 = 2
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT5M"
    window_size              = "PT5M"
    target_resource_location = "southindia"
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
  "memory-working-set-percentage--clickhouse-dr" = {
    name                 = "Memory Working Set Percentage - clickhouse-dr"
    resource_group_name  = "rg-si-prod-hub-dr-01"
    scopes               = []
    target_resource_key  = "aks1"
    enabled              = true
    description          = "DEVOPS | Memory Working Set Percentage - clickhouse-dr | https://learn.zoho.in/support-doc"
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
  "memory-working-set-percentage--clickhouse-si-dr" = {
    name                 = "Memory Working Set Percentage - clickhouse-si-dr"
    resource_group_name  = "rg-si-prod-hub-dr-01"
    scopes               = []
    target_resource_key  = "aks1"
    description          = "DEVOPS | Memory Working Set Percentage - clickhouse-si-dr | https://learn.zoho.in/support-doc"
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
  "mtenant-connecthub-replication-failure-alert" = {
    name                     = "Mtenant-Connecthub-Replication-Failure-Alert"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-mtenant-connecthub-25"]
    description              = "CH_MT | Mtenant-Connecthub-Replication-Failure-Alert | https://learn.zoho.in/support-doc\nAdd an alert for Replication failures for Mtenant-Connecthub Database"
    severity                 = 3
    enabled                  = true
    auto_mitigate            = true
    frequency                = "PT1M"
    window_size              = "PT5M"
    target_resource_location = "southindia"
    target_resource_type     = "Microsoft.DBforMySQL/flexibleServers"
    tags = {
      product = "Connecthub"
    }
    criteria = [
      {
        metric_namespace       = "Microsoft.DBforMySQL/flexibleServers"
        metric_name            = "Replica_IO_Running"
        aggregation            = "Maximum"
        operator               = "LessThan"
        threshold              = 1
        skip_metric_validation = false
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
  }
  */
  /*
  "pfm-multitenant-db-high-memory-use--dr--critical" = {
    name                     = "PFM Multitenant DB High Memory Use - DR - Critical"
    resource_group_name      = "rg-si-prod-hub-dr-01"
    scopes                   = ["/subscriptions/3f3874d0-c07d-480c-b959-b9c89d2d51a0/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-pfm-multitenant-11-25"]
    description              = "WS_MT | PFM MT DB High Memory Use - DR - Critical | https://learn.zoho.in/support-doc"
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
