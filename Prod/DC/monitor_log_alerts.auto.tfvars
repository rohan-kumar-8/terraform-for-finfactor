monitor_log_alerts = {
  /*
  "connecthub-slow-query-alert--dr" = {
    name                    = "connecthub-slow-query-alert - DR"
    resource_group_name     = "rg-ci-prod-monitoring-storage-01"
    locations               = "southindia"
//     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-hub-dr-rg/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-mtenant-connecthub-25"]
    description             = "CH_MT | connecthub-slow-query-alert - DR | https://learn.zoho.in/connecthub-slow-query-alert"
    enabled                 = true
    severity                = 2
    evaluation_frequency    = "PT1H"
    window_duration         = "PT1H"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.DBforMySQL/flexibleServers"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| where Category == 'MySqlSlowLogs' and Resource == 'finfactor-dr-si-mtenant-connecthub-25'"
      time_aggregation_method = "Count"
      threshold               = 5
      operator                = "GreaterThan"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ch-voice-ag",
        "cliq-ag",
        "connecthub",
        "alert-infra-ag",
      ]
    }
  }
  "cred-finsense-slowquery-alert--copy" = {
    name                    = "CRED-Finsense-Slowquery-Alert - Copy"
    resource_group_name     = "rg-ci-prod-monitoring-storage-01"
    locations               = "centralindia"
//     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.DBforMySQL/flexibleServers/finsense-cred-dc-11-25"]
    description             = "FS_CRED | CRED-Finsense-Slowquery-Alert | https://learn.zoho.in/CRED-Finsense-Slowquery-Alert"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT15M"
    window_duration         = "PT15M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.DBforMySQL/flexibleServers"]
    tags = {
      product        = "Finsense"
      product_client = "Cred"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| where Category == 'MySqlSlowLogs' and Resource == 'finsense-cred-dc-11-25'\n\n"
      time_aggregation_method = "Count"
      threshold               = 3
      operator                = "GreaterThanOrEqual"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "cliq-ag",
        "alert-infra-ag",
      ]
    }
  }
  "finsense-slow-query-alert" = {
    name                    = "finsense-slow-query-alert"
    resource_group_name     = "rg-ci-prod-monitoring-storage-01"
    locations               = "centralindia"
//     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dc-ci-finsense-multitenant-25"]
    description             = "FS_MT | finsense-slow-query-alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT15M"
    window_duration         = "PT15M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.DBforMySQL/flexibleServers"]
    tags = {
      product = "Common"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| where Category == 'MySqlSlowLogs' and Resource == 'finfactor-dc-ci-finsense-multitenant-11-25'"
      time_aggregation_method = "Count"
      threshold               = 3
      operator                = "GreaterThan"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "cliq-ag",
        "alert-infra-ag",
      ]
    }
  }
  "finsense-slow-query-alert--dr--copy" = {
    name                    = "finsense-slow-query-alert - DR - Copy"
    resource_group_name     = "rg-ci-prod-monitoring-storage-01"
    locations               = "southindia"
//     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-hub-dr-rg/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-finsense-multitenant-25"]
    description             = "FS_MT | finsense-slow-query-alert - DR | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT15M"
    window_duration         = "PT15M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.DBforMySQL/flexibleServers"]
    tags = {
      product = "Common"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| where Category == 'MySqlSlowLogs' and Resource == 'finfactor-dr-si-finsense-multitenant-25'\n"
      time_aggregation_method = "Count"
      threshold               = 3
      operator                = "GreaterThan"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "alert-infra-ag",
        "cliq-ag",
      ]
    }
  }
  "fs-axis-slow-query-alert--copy" = {
    name                    = "fs-axis-slow-query-alert - Copy"
    resource_group_name     = "rg-ci-prod-monitoring-storage-01"
    locations               = "centralindia"
//     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dc-ci-finsense-axis-11-25"]
    description             = "FS_AXIS | pfm-axis-slow-query-alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 2
    evaluation_frequency    = "PT15M"
    window_duration         = "PT15M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.DBforMySQL/flexibleServers"]
    tags = {
      product        = "PFM"
      product_client = "Axis"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| where Category == 'MySqlSlowLogs' and Resource == 'finfactor-dc-ci-finsense-axis-11-25'\n"
      time_aggregation_method = "Count"
      threshold               = 3
      operator                = "GreaterThanOrEqual"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "finsense-alert-ag",
        "cliq-ag",
      ]
    }
  }
  "fs-axis-slow-query-alert--dr" = {
    name                    = "fs-axis-slow-query-alert - DR"
    resource_group_name     = "rg-ci-prod-monitoring-storage-01"
    locations               = "southindia"
//     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-hub-dr-rg/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dr-si-finsense-axis-11-25"]
    description             = "FS_AXIS | pfm-axis-slow-query-alert - DR | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 2
    evaluation_frequency    = "PT1H"
    window_duration         = "PT1H"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.DBforMySQL/flexibleServers"]
    tags = {
      product        = "PFM"
      product_client = "Axis"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| where Category == 'MySqlSlowLogs' and Resource == 'finfactor-dr-si-finsense-axis-11-25'\n"
      time_aggregation_method = "Count"
      threshold               = 5
      operator                = "GreaterThan"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "finsense-alert-ag",
        "cliq-ag",
      ]
    }
  }
  */
  "shreem(mojeik-money)pfm-http-4xx-high-axis-alert--copy--copy" = {
    name                = "Shreem(Mojeik Money)PFM HTTP 4xx High Axis Alert - Copy - Copy"
    resource_group_name = "rg-ci-prod-monitoring-storage-01"
    locations           = "southindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/finfactor-prod-hub-dr-rg/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dr"]
    description             = "WS_SHREEM | Shreem(Mojeik Money)PFM HTTP 4xx High Axis Alert - Copy | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product        = "PFM"
      product_client = "Axis"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| where TimeGenerated >= ago(5h)\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\"\n    and ResourceType == \"APPLICATIONGATEWAYS\"\n    and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 300 and httpStatus_d < 500\n    and host_s contains \"shreem\"\n| summarize AggCount = count() \n    by bin(TimeGenerated, 5m), requestUri_s , httpStatus_d\n| order by TimeGenerated desc"
      time_aggregation_method = "Total"
      threshold               = 400
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ws-ag-dc",
        "cliq-ag",
      ]
    }
  }
  "bajaj-5xx-error-high-dc" = {
    name                = "Bajaj 5xx Error High DC"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS_MT | Bajaj 5xx Error High DC | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and host_s contains \"bajajfinserv.fiulive.finfactor.co.in\" and httpStatus_d >= 500 and httpStatus_d < 600\n\n"
      time_aggregation_method = "Count"
      threshold               = 30
      operator                = "GreaterThan"
      resource_id_column      = "_ResourceId"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "cliq-ag",
        "finsense-alert-ag",
        "alert-infra-ag",
      ]
    }
  }
  "connecthub-canara-high-letancy" = {
    name                = "Connecthub Canara High Letancy"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_CAN | Connecthub High Letancy | https://learn.zoho.in/ConnecthubHighLetancy"
    enabled                 = false
    severity                = 1
    evaluation_frequency    = "PT1M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product        = "Connecthub"
      product_client = "Canara"
    }
    criteria = {
      query                   = "AzureDiagnostics \n| extend abc = split(requestUri_s, \"/\") \n| extend system = tostring(abc[1]) \n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" \n| where host_s has \"canarabank\" \n| where httpStatus_d != \"\" // Filter out empty status codes \n| summarize ProcessingTime = avg(timeTaken_d), count() by bin(TimeGenerated, 5m) | order by TimeGenerated desc\n"
      time_aggregation_method = "Total"
      threshold               = 5
      operator                = "GreaterThan"
      metric_measure_column   = "ProcessingTime"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "cliq-ag",
        "connecthub",
      ]
    }
  }
  "connecthub-canarabank-http-4xx-high-alert" = {
    name                = "ConnectHub Canarabank HTTP 4xx High Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_CAN | ConnectHub Canarabank HTTP 4xx High Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product             = "Connecthub"
      product_client      = "Canara"
      product_client_type = "Fip"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 400 and httpStatus_d < 500 and httpStatus_d != 404 and host_s contains \"canarabank.fiplive.finfactor.co.in\" and httpStatus_d != 401\n| summarize AggCount = count() by Tenant = host_s, API = requestUri_s\n| order by AggCount desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 1500
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ch-voice-ag",
        "cliq-ag",
        "connecthub",
      ]
    }
  }
  "connecthub-canarabank-http-5xx-high-alert" = {
    name                = "ConnectHub Canarabank HTTP 5xx High Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_CAN | ConnectHub Canarabank HTTP 5xx High Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product             = "Connecthub"
      product_client      = "Canara"
      product_client_type = "Fip"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d > 499 and host_s contains \"canarabank.fiplive.finfactor.co.in\"\n| summarize AggCount = count() by Tenant = host_s, API = requestUri_s\n| order by AggCount desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 4000
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ch-voice-ag",
        "cliq-ag",
        "connecthub",
      ]
    }
  }
  "connecthub-fincarebank-http-4xx-high-alert" = {
    name                = "ConnectHub Fincarebank HTTP 4xx High Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_FINCARE | ConnectHub Fincarebank HTTP 4xx High Alert | https://learn.zoho.in/ConnectHubFincarebankHTTP4xxHighAlert"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 400 and httpStatus_d < 500 and httpStatus_d != 404 and host_s contains \"fincarebank.fiplive.finfactor.co.in\"\n| summarize AggCount = count() by Tenant = host_s, API = requestUri_s\n| order by AggCount desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 500
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ch-voice-ag",
        "connecthub",
        "cliq-ag",
      ]
    }
  }
  "connecthub-fincarebank-http-5xx-high-alert" = {
    name                = "ConnectHub Fincarebank HTTP 5xx High Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_FINCARE | ConnectHub Fincarebank HTTP 5xx High Alert | https://learn.zoho.in/ConnectHubFincarebankHTTP5xxHighAlert"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d > 499 and host_s contains \"fincarebank.fiplive.finfactor.co.in\"\n| summarize AggCount = count() by Tenant = host_s, API = requestUri_s\n| order by AggCount desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 1500
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ch-voice-ag",
        "connecthub",
        "cliq-ag",
      ]
    }
  }
  "connecthub-high-letancy" = {
    name                = "Connecthub High Letancy"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_MT | Connecthub High Letancy | https://learn.zoho.in/ConnecthubHighLetancy"
    enabled                 = false
    severity                = 1
    evaluation_frequency    = "PT1M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\"\n    and ResourceType == \"APPLICATIONGATEWAYS\"\n    and OperationName == \"ApplicationGatewayAccess\"\n| where host_s  !has \"canarabank\"\n| where httpStatus_d != \"\"  // Filter out empty status codes\n| summarize ProcessingTime = avg(timeTaken_d), count() by bin(TimeGenerated, 5m)\n| order by TimeGenerated desc "
      time_aggregation_method = "Average"
      threshold               = 2
      operator                = "GreaterThan"
      metric_measure_column   = "ProcessingTime"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ch-voice-ag",
        "cliq-ag",
        "connecthub",
      ]
    }
  }
  "connecthub-http-5xx-high-alert" = {
    name                = "ConnectHub HTTP 5xx High Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_MT | ConnectHub HTTP 5xx High Alert | https://learn.zoho.in/ConnectHubHTTP5xxHighAlert"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT30M"
    window_duration         = "PT30M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500\n| summarize AggCount = count() by requestUri_s\n| order by AggCount desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 30000
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "cliq-ag",
        "connecthub",
      ]
    }
  }
  /*
  "connecthub-slow-query-alert" = {
    name                    = "connecthub-slow-query-alert"
    resource_group_name     = "rg-ci-prod-hub-dc-01"
    locations               = "centralindia"
//     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.DBforMySQL/flexibleServers/finfactor-dc-ci-mtenant-connecthub-25"]
    description             = "CH_MT | connecthub-slow-query-alert | https://learn.zoho.in/connecthub-slow-query-alert"
    enabled                 = true
    severity                = 2
    evaluation_frequency    = "PT1H"
    window_duration         = "PT1H"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.DBforMySQL/flexibleServers"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| where Category == 'MySqlSlowLogs' and Resource == 'finfactor-dc-ci-mtenant-connecthub-25'\n\n"
      time_aggregation_method = "Count"
      threshold               = 5
      operator                = "GreaterThanOrEqual"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "alert-infra-ag",
        "connecthub",
        "cliq-ag",
        "ch-voice-ag",
      ]
    }
  }
  */
  "cred-high-4xx-alert" = {
    name                = "CRED High 4xx Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS_CRED | CRED High 4xx Alert | https://learn.zoho.in/CREDHigh4xxAlert"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product        = "Finsense"
      product_client = "Cred"
    }
    criteria = {
      query                   = " AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| extend api = abc[4]\n| where system == \"finsense\"\n  and ResourceType == \"APPLICATIONGATEWAYS\"\n  and OperationName == \"ApplicationGatewayAccess\"\n  and host_s contains \"dreamplug.fiulive.finfactor.co.in\"\n| extend httpStatus_d_category = floor((httpStatus_d/100),1)\n| extend http_4x = (httpStatus_d_category == 4)\n| where http_4x == true                   // FIX: Only 4xx rows\n| extend ts = todatetime(TimeGenerated)\n| summarize count_http_4x = count() \n    by FIU = host_s, httpStatus_d_category, bin(ts, 5m)         // FIX: Include only last 5m\n| project TimeGenerated = bin(ts, 5m), count_http_4x, FIU\n| order by TimeGenerated desc"
      time_aggregation_method = "Total"
      threshold               = 200
      operator                = "GreaterThan"
      metric_measure_column   = "count_http_4x"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "cliq-ag",
        "alert-infra-ag",
      ]
    }
  }
  "cred-high-5xx-alert" = {
    name                = "CRED High 5xx Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS_CRED | CRED High 5xx Alert | https://desk.zoho.in/agent/finfactor/support/knowledge-base/page?articlestatus=latest#Solutions/dv/89937000017741352/en"
    enabled                 = true
    severity                = 0
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product        = "Finsense"
      product_client = "Cred"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| extend api = abc[4]\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and host_s contains \"dreamplug.fiulive.finfactor.co.in\"\n| extend httpStatus_d_category = floor((httpStatus_d/100),1)\n| extend http_5x = (httpStatus_d_category == 5)\n| summarize HTTP5xx = count(http_5x) by FIU = host_s, httpStatus_d_category, bin(TimeGenerated, 5m) \n| project TimeGenerated, HTTP5xx, FIU\n| render timechart by FIU\n\n"
      time_aggregation_method = "Total"
      threshold               = 5
      operator                = "GreaterThan"
      metric_measure_column   = "HTTP5xx"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "alert-infra-ag",
        "cliq-ag",
        "finsense-alert-ag",
      ]
    }
  }
  "finsense-high-letancy" = {
    name                = "Finsense High Letancy"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS_MT | Finsense High Letancy | https://learn.zoho.in/FinsenseHighLetancy\nFinsense High Letancy "
    enabled                 = false
    severity                = 1
    evaluation_frequency    = "PT1M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      aks-managed-agentpool-type = "Finsense"
      product                    = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\"\n    and ResourceType == \"APPLICATIONGATEWAYS\"\n    and OperationName == \"ApplicationGatewayAccess\"\n| where httpStatus_d != \"\"  // Filter out empty status codes\n| summarize ProcessingTime = avg(timeTaken_d), count() by bin(TimeGenerated, 5m)\n| order by TimeGenerated desc "
      time_aggregation_method = "Average"
      threshold               = 1
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "ProcessingTime"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "alert-infra-ag",
        "finsense-alert-ag",
        "cliq-ag",
      ]
    }
  }
  "finsense-http-5xx-high-alert" = {
    name                = "Finsense HTTP 5xx High Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS_COMMON | Finsense HTTP 5xx High Alert | https://learn.zoho.in/FinsenseHTTP5xxHighAlert"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      aks-managed-agentpool-type = "Finsense"
      product                    = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500\n| summarize AggCount = count() by requestUri_s\n| order by AggCount desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 500
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "alert-infra-ag",
        "cliq-ag",
      ]
    }
  }
  "finswitch-4xx-error-high-dc" = {
    name                = "Finswitch 4xx Error High DC"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "Finswitch | 4xx Error High DC"
    enabled                 = false
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product     = "Finsense"
      product_sub = "Finswitch"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| where ResourceProvider == \"MICROSOFT.CDN\"\n| where Category == \"FrontDoorAccessLog\"\n| where host_s == \"fip.fswlive.finfactor.co.in\"\n| where httpStatus_d between (400 .. 499)\n| project TimeGenerated, host_s, requestUri_s, httpStatus_d\n| order by TimeGenerated desc\n\n"
      time_aggregation_method = "Count"
      threshold               = 0
      operator                = "GreaterThan"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "finswitch-ag",
      ]
    }
  }
  "finswitch-5xx-error-high-dc" = {
    name                = "Finswitch 5xx Error High DC"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "Finswitch | 5xx Error High DC"
    enabled                 = false
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product     = "Finsense"
      product_sub = "Finswitch"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend uriParts = split(requestUri_s, \"/\")\n| extend system = tostring(uriParts[1])\n| where ResourceType == \"APPLICATIONGATEWAYS\"\n| where OperationName == \"ApplicationGatewayAccess\"\n| where host_s contains \"finswitch.fswlive.finfactor.co.in\"\n| where system == \"finswitch\"\n| where httpStatus_d between (500 .. 599)\n| order by TimeGenerated desc"
      time_aggregation_method = "Count"
      threshold               = 0
      operator                = "GreaterThan"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "finswitch-ag",
      ]
    }
  }
  "firewall-idps-alert" = {
    name                = "firewall-idps-alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Network/azureFirewalls/finfactor-prod-fw"]
    description             = "DEVOPS | firewall-idps-alert | https://learn.zoho.in/support-doc"
    enabled                 = false
    severity                = 2
    evaluation_frequency    = "PT10M"
    window_duration         = "PT1H"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.Network/azureFirewalls"]
    tags = {
      product = "Common"
    }
    criteria = {
      query                   = "AZFWIdpsSignature\n"
      time_aggregation_method = "Count"
      threshold               = 10
      operator                = "GreaterThanOrEqual"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "devops",
        "cliq-ag",
      ]
    }
  }
  "firewall-threat-intelligence" = {
    name                = "firewall-threat-intelligence"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d"]
    description             = "DEVOPS | firewall-threat-intelligence | https://learn.zoho.in/support-doc"
    enabled                 = false
    severity                = 2
    evaluation_frequency    = "PT10M"
    window_duration         = "PT1H"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.network/azurefirewalls"]
    tags = {
      product = "Common"
    }
    criteria = {
      query                   = "AZFWThreatIntel"
      time_aggregation_method = "Count"
      threshold               = 10
      operator                = "GreaterThanOrEqual"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "devops",
        "cliq-ag",
      ]
    }
  }
  "fold-4xx-error-high-dc" = {
    name                = "Fold 4xx Error High DC"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS_MT | Fold 4xx Error High DC | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and host_s contains \"foldmoney.fiulive.finfactor.co.in\" and httpStatus_d >= 400 and httpStatus_d < 500\n\n"
      time_aggregation_method = "Count"
      threshold               = 100
      operator                = "GreaterThan"
      resource_id_column      = "_ResourceId"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "alert-infra-ag",
        "cliq-ag",
      ]
    }
  }
  "fold-5xx-error-high-dc" = {
    name                = "Fold 5xx Error High DC"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS | Fold 5xx Error High DC | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and host_s contains \"foldmoney.fiulive.finfactor.co.in\" and httpStatus_d >= 500 and httpStatus_d < 600\n\n"
      time_aggregation_method = "Count"
      threshold               = 30
      operator                = "GreaterThan"
      resource_id_column      = "_ResourceId"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "cliq-ag",
        "finsense-alert-ag",
        "alert-infra-ag",
      ]
    }
  }
  "fundsindia-pfm-http-4xx-high-axis-alert" = {
    name                = "FundsIndia PFM HTTP 4xx High Axis Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "WS_FUNDSINDIA | FundsIndia PFM HTTP 4xx High Axis Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product        = "PFM"
      product_client = "Axis"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 300 and httpStatus_d < 500 and host_s contains \"wealthscape-fundsindia\"\n"
      time_aggregation_method = "Count"
      threshold               = 200
      operator                = "GreaterThan"
      resource_id_column      = "_ResourceId"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ws-ag-dc",
        "cliq-ag",
      ]
    }
  }
  "fundsindia-pfm-http-5xx-high-axis-alert" = {
    name                = "FundsIndia PFM HTTP 5xx High Axis Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "WS_FUNDSINDIA | FundsIndia PFM HTTP 5xx High Axis Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product        = "PFM"
      product_client = "Axis"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500  and host_s contains \"wealthscape-fundsindia\"\n| summarize AggCount = count() by requestUri_s\n| order by AggCount desc\n"
      time_aggregation_method = "Total"
      threshold               = 1000
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "cliq-ag",
        "ws-ag-dc",
      ]
    }
  }
  "hdfc-sme-finsense-http-4xx-high-axis-alert" = {
    name                = "HDFC SME Finsense HTTP 4xx High Axis Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS_HDFC | HDFC SME Finsense HTTP 4xx High Axis Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product        = "Finsense"
      product_client = "Hdfc"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 300 and httpStatus_d < 500 and host_s contains \"hdfcsme\"\n"
      time_aggregation_method = "Count"
      threshold               = 200
      operator                = "GreaterThan"
      resource_id_column      = "_ResourceId"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "alert-infra-ag",
        "cliq-ag",
      ]
    }
  }
  "hdfc-sme-finsense-http-5xx-high-axis-alert" = {
    name                = "HDFC SME Finsense HTTP 5xx High Axis Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS _HDFC | HDFC SME Finsense HTTP 5xx High Axis Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product        = "Finsense"
      product_client = "Hdfc"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500  and host_s contains \"hdfcsme\"\n| summarize AggCount = count() by requestUri_s\n| order by AggCount desc\n"
      time_aggregation_method = "Total"
      threshold               = 1000
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "alert-infra-ag",
        "cliq-ag",
      ]
    }
  }
  "indmoney-4xx-error-high-dc" = {
    name                = "IndMoney 4xx Error High DC"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS_MT | IndMoney 4xx Error High DC | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and host_s contains \"indmoneysb.fiulive.finfactor.co.in\" and httpStatus_d >= 400 and httpStatus_d < 500\n\n"
      time_aggregation_method = "Count"
      threshold               = 50
      operator                = "GreaterThan"
      resource_id_column      = "_ResourceId"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "finsense-alert-ag",
        "cliq-ag",
        "alert-infra-ag",
      ]
    }
  }
  "indmoney-5xx-error-high-dc" = {
    name                = "IndMoney 5xx Error High DC"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS_MT | IndMoney 5xx Error High DC | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT30M"
    window_duration         = "PT30M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and host_s contains \"indmoneysb.fiulive.finfactor.co.in\" and httpStatus_d >= 500 and httpStatus_d < 600\n\n"
      time_aggregation_method = "Count"
      threshold               = 50
      operator                = "GreaterThan"
      resource_id_column      = "_ResourceId"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "finsense-alert-ag",
        "cliq-ag",
        "alert-infra-ag",
      ]
    }
  }
  "jupiter-4xx-error-high-dc" = {
    name                = "Jupiter 4xx Error High DC"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS_MT | Jupiter 4xx Error High DC | https://desk.zoho.in/agent/finfactor/support/knowledge-base/page?articlestatus=latest#Solutions/dv/89937000017741274/en"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and host_s contains \"jupiter.fiulive.finfactor.co.in\" and httpStatus_d >= 400 and httpStatus_d < 500\n\n"
      time_aggregation_method = "Count"
      threshold               = 600
      operator                = "GreaterThan"
      resource_id_column      = "_ResourceId"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "cliq-ag",
        "alert-infra-ag",
      ]
    }
  }
  "jupiter-5xx-error-high-dc" = {
    name                = "Jupiter 5xx Error High DC"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "FS_MT | Jupiter 5xx Error High DC | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and host_s contains \"jupiter.fiulive.finfactor.co.in\" and httpStatus_d >= 500 and httpStatus_d < 600\n\n"
      time_aggregation_method = "Count"
      threshold               = 1000
      operator                = "GreaterThan"
      resource_id_column      = "_ResourceId"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "finsense-alert-ag",
        "cliq-ag",
      ]
    }
  }
  "log-workspace-threashold-reached" = {
    name                = "Log Workspace Threashold Reached"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "DEVOPS | Log Workspace Threashold Reached | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 2
    evaluation_frequency    = "PT1H"
    window_duration         = "PT1H"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "Common"
    }
    criteria = {
      query                   = "Usage\n| where DataType in ('AzureDiagnostics', 'AZFWThreatIntel', 'Alert') and IsBillable == true\n| where TimeGenerated >= startofday(now()) + 3h\n| summarize sum(Quantity) / 1024\n\n"
      time_aggregation_method = "Total"
      threshold               = 45
      operator                = "GreaterThan"
      metric_measure_column   = "Column1"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "devops",
        "cliq-ag",
      ]
    }
  }
  "pfm-http-4xx-high-axis-alert" = {
    name                = "PFM HTTP 4xx High Axis Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "WS_AXIS | PFM HTTP 4xx High Axis Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product        = "PFM"
      product_client = "Axis"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 300 and httpStatus_d < 500 and httpStatus_d != 406 and host_s contains \"axisbank\"\n\n"
      time_aggregation_method = "Count"
      threshold               = 1000
      operator                = "GreaterThan"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ws-ag-dc",
        "cliq-ag",
      ]
    }
  }
  "pfm-http-4xx-high-canara-alert" = {
    name                = "PFM HTTP 4xx High Canara Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "WS_CAN | PFM HTTP 4xx High Canara Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product        = "PFM"
      product_client = "Canara"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 300 and httpStatus_d < 500 and host_s contains \"canarabank\"\n"
      time_aggregation_method = "Count"
      threshold               = 200
      operator                = "GreaterThan"
      resource_id_column      = "_ResourceId"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ws-ag-dc",
        "cliq-ag",
      ]
    }
  }
  "pfm-http-5xx-high-axis-alert" = {
    name                = "PFM HTTP 5xx High Axis Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "WS_AXIS | PFM HTTP 5xx High Axis Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product        = "PFM"
      product_client = "Axis"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500  and host_s contains \"axisbank\"\n| summarize AggCount = count() by requestUri_s\n| order by AggCount desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 1000
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ws-ag-dc",
        "cliq-ag",
      ]
    }
  }
  "pfm-http-5xx-high-canara-alert" = {
    name                = "PFM HTTP 5xx High Canara Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "WS_CAN | PFM HTTP 5xx High Canara Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product        = "PFM"
      product_client = "Canara"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500  and host_s contains \"canarabank\"\n| summarize AggCount = count() by requestUri_s\n| order by AggCount desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 1000
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ws-ag-dc",
        "cliq-ag",
      ]
    }
  }
  "pfm-service-unavailability--high-http503" = {
    name                = "PFM Service Unavailability - High HTTP503"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "WS | PFM Service Unavailability - High HTTP503 | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 0
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product = "PFM"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and httpStatus_d == 503\n| summarize\n    error_count = count(),\n    sample_uri = any(requestUri_s)\n  by host_s\n  \n"
      time_aggregation_method = "Total"
      threshold               = 10
      operator                = "GreaterThan"
      metric_measure_column   = "error_count"
    }
    action = {
      action_group_keys = [
        "ws-ag-dc",
        "alert-action",
      ]
    }
  }
  "shreem(mojeik-money)-pfm-http-5xx-high-axis-alert" = {
    name                = "Shreem(Mojeik Money) PFM HTTP 5xx High Axis Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "WS_SHREEM | Shreem(Mojeik Money) PFM HTTP 5xx High Axis Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product        = "PFM"
      product_client = "Axis"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500  and host_s contains \"shreem\"\n| summarize AggCount = count() by requestUri_s\n| order by AggCount desc\n"
      time_aggregation_method = "Total"
      threshold               = 1000
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ws-ag-dc",
        "cliq-ag",
      ]
    }
  }
  "shreem(mojeik-money)pfm-http-4xx-high-axis-alert--copy" = {
    name                = "Shreem(Mojeik Money)PFM HTTP 4xx High Axis Alert - Copy"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "WS_SHREEM | Shreem(Mojeik Money)PFM HTTP 4xx High Axis Alert - Copy | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product        = "PFM"
      product_client = "Axis"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| where TimeGenerated >= ago(5h)\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\"\n    and ResourceType == \"APPLICATIONGATEWAYS\"\n    and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 300 and httpStatus_d < 500\n    and host_s contains \"shreem\"\n| summarize AggCount = count() \n    by bin(TimeGenerated, 5m), requestUri_s , httpStatus_d\n| order by TimeGenerated desc"
      time_aggregation_method = "Total"
      threshold               = 400
      operator                = "GreaterThan"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ws-ag-dc",
        "cliq-ag",
      ]
    }
  }
  "v2-connecthub-http-5xx-high-alert" = {
    name                = "V2 ConnectHub HTTP 5xx High Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_COMMON | V2 ConnectHub HTTP 5xx High Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT15M"
    window_duration         = "PT15M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["microsoft.operationalinsights/workspaces"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500\n| summarize AggCount = count() by requestUri_s\n| order by AggCount desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 10000
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ch-voice-ag",
        "connecthub",
        "cliq-ag",
      ]
    }
  }
  "v2-connecthub-http-401-high-alert" = {
    name                = "V2-ConnectHub HTTP 401 High Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_COMMON | V2 ConnectHub HTTP 401 High Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT15M"
    window_duration         = "PT15M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d == 401\n| summarize AggCount = count() by Tenant = host_s, API = requestUri_s\n| order by AggCount desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 25000
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ch-voice-ag",
        "connecthub",
        "cliq-ag",
      ]
    }
  }
  "v2-connecthub-http-4xx-high-alert" = {
    name                = "V2-ConnectHub HTTP 4xx High Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_COMMON | V2 ConnectHub HTTP 4xx High Alert | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT15M"
    window_duration         = "PT15M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 400 and httpStatus_d < 500 and httpStatus_d != 404 and httpStatus_d != 401\n| summarize AggCount = count() by Tenant = host_s, API = requestUri_s\n| order by AggCount desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 3000
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ch-voice-ag",
        "connecthub",
        "cliq-ag",
      ]
    }
  }
  "v2-connecthub-http-4xx-high-alert--fips-having-insurance" = {
    name                = "V2-ConnectHub HTTP 4xx High Alert - Fip's having insurance"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_COMMON | V2-ConnectHub HTTP 4xx High Alert - Fip's having insurance | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT15M"
    window_duration         = "PT15M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" \n    and ResourceType == \"APPLICATIONGATEWAYS\" \n    and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 400 \n    and httpStatus_d < 500 \n    and httpStatus_d != 404 \n    and host_s contains \"life\"\n| summarize AggCount = count() by Tenant = host_s, API = requestUri_s\n| order by AggCount desc \n"
      time_aggregation_method = "Total"
      threshold               = 200
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "ch-voice-ag",
        "connecthub",
        "cliq-ag",
      ]
    }
  }
  "v2-connecthub-http-5xx-high-alert--fips-having-insurance" = {
    name                = "V2-ConnectHub HTTP 5xx High Alert - Fip's having insurance"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    locations           = "centralindia"
    //     scopes                  = ["/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-monitoring-common-01/providers/Microsoft.OperationalInsights/workspaces/logs-workspace-dc"]
    description             = "CH_COMMON | V2-ConnectHub HTTP 5xx High Alert - Fip's having insurance | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT10M"
    window_duration         = "PT10M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" \n    and ResourceType == \"APPLICATIONGATEWAYS\" \n    and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500 \n    and httpStatus_d < 600 \n    and host_s contains \"life\"\n| summarize AggCount = count() by Tenant = host_s, API = requestUri_s\n| order by AggCount desc"
      time_aggregation_method = "Total"
      threshold               = 200
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "AggCount"
      failing_periods = {
        minimum_failing_periods_to_trigger_alert = 1
        number_of_evaluation_periods             = 1
      }
    }
    action = {
      action_group_keys = [
        "connecthub",
        "cliq-ag",
      ]
    }
  }
}
