# ==============================================================================
# Monitor Log Alerts
# Defines Scheduled Query Rules (Log Alerts) based on KQL queries.
# ==============================================================================
monitor_log_alerts = {
  "bajaj-4xx-error-high-dr" = {
    name                    = "Bajaj 4xx Error High DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_MT | Bajaj 4xx Error High DR | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and host_s contains \"bajajfinserv.fiulive.finfactor.co.in\" and httpStatus_d >= 400 and httpStatus_d < 500\n\n"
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
        "cliq-ag",
        "finsense-alert-ag",
        "alert-infra-ag",
      ]
    }
  }
  "bajaj-5xx-error-high-dr" = {
    name                    = "Bajaj 5xx Error High DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_MT | Bajaj 5xx Error High DR | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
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
  "connecthub-canarabank-http-4xx-high-alert-dr" = {
    name                    = "ConnectHub Canarabank HTTP 4xx High Alert -DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "CH_CAN | ConnectHub Canarabank HTTP 4xx High Alert -DR | https://learn.zoho.in/support-doc"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 400 and httpStatus_d < 500 and httpStatus_d != 404 and host_s contains \"canarabank.fiplive.finfactor.co.in\"\n| summarize Count = count() by Tenant = host_s, API = requestUri_s\n| order by Count desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 1000
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
  "connecthub-canarabank-http-5xx-high-alert--dr" = {
    name                    = "ConnectHub Canarabank HTTP 5xx High Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "CH_CAN | ConnectHub Canarabank HTTP 5xx High Alert - DR | https://learn.zoho.in/ConnectHubCanarabankHTTP5xxHighAlert-DR"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d > 499 and host_s contains \"canarabank.fiplive.finfactor.co.in\"\n| summarize Count = count() by Tenant = host_s, API = requestUri_s\n| order by Count desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 4000
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
  "connecthub-fincarebank-http-4xx-high-alert--dr" = {
    name                    = "ConnectHub Fincarebank HTTP 4xx High Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "CH_FINCARE | ConnectHub Fincarebank HTTP 4xx High Alert - DR | https://learn.zoho.in/ConnectHubFincarebankHTTP4xxHighAlert-DR"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 400 and httpStatus_d < 500 and httpStatus_d != 404 and host_s contains \"fincarebank.fiplive.finfactor.co.in\"\n| summarize Count = count() by Tenant = host_s, API = requestUri_s\n| order by Count desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 500
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
  "connecthub-fincarebank-http-5xx-high-alert--dr" = {
    name                    = "ConnectHub Fincarebank HTTP 5xx High Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "CH_FINCARE | ConnectHub Fincarebank HTTP 5xx High Alert - DR | https://learn.zoho.in/ConnectHubFincarebankHTTP5xxHighAlert-DR"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d > 499 and host_s contains \"fincarebank.fiplive.finfactor.co.in\"\n| summarize Count = count() by Tenant = host_s, API = requestUri_s\n| order by Count desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 1500
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
  "connecthub-high-letancy-dr" = {
    name                    = "Connecthub High Letancy DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "CH_MT | Connecthub High Letancy DR | https://learn.zoho.in/ConnecthubHighLetancy"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT1M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\"\n    and ResourceType == \"APPLICATIONGATEWAYS\"\n    and OperationName == \"ApplicationGatewayAccess\"\n| where httpStatus_d != \"\"  // Filter out empty status codes\n| summarize ProcessingTime = avg(timeTaken_d), count() by bin(TimeGenerated, 5m)\n| order by TimeGenerated desc "
      time_aggregation_method = "Average"
      threshold               = 2
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "ProcessingTime"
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
  "connecthub-http-5xx-high-alert-dr" = {
    name                    = "ConnectHub HTTP 5xx High Alert DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "CH_MT | ConnectHub HTTP 5xx High Alert DR | https://learn.zoho.in/ConnectHubHTTP5xxHighAlert"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT30M"
    window_duration         = "PT30M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "Connecthub"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500\n| summarize Count = count() by requestUri_s\n| order by Count desc "
      time_aggregation_method = "Total"
      threshold               = 30000
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "Count"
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
  "cred-high-4xx-alert--dr" = {
    name                    = "CRED High 4xx Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_CRED | CRED High 4xx Alert - DR | https://learn.zoho.in/CREDHigh4xxAlert-DR"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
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
        "finsense-alert-ag",
      ]
    }
  }
  "cred-high-5xx-alert--dr" = {
    name                    = "CRED High 5xx Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_CRED | CRED High 5xx Alert - DR | https://desk.zoho.in/agent/finfactor/support/knowledge-base/page?articlestatus=latest#Solutions/dv/89937000017741352/en"
    enabled                 = true
    severity                = 0
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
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
        "cliq-ag",
        "alert-infra-ag",
        "finsense-alert-ag",
      ]
    }
  }
  "finsense-high-letancy--dr-env" = {
    name                    = "Finsense High Letancy - DR Env"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_MT | Finsense High Letancy - DR Env | https://learn.zoho.in/FinsenseHighLetancy-DREnv"
    enabled                 = true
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
        "cliq-ag",
      ]
    }
  }
  "finsense-http-5xx-high-alert--dr" = {
    name                    = "Finsense HTTP 5xx High Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_COMMON | Finsense HTTP 5xx High Alert - DR | https://learn.zoho.in/FinsenseHTTP5xxHighAlert-DR"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      aks-managed-agentpool-type = "Finsense"
      product                    = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500\n| summarize Count = count() by requestUri_s\n| order by Count desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 500
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
  "finsense-http-5xx-high-alert--dr-env" = {
    name                    = "Finsense HTTP 5xx High Alert - DR Env"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_COMMON | Finsense HTTP 5xx High Alert - DR Env | https://learn.zoho.in/FinsenseHTTP5xxHighAlert-DREnv"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500\n| summarize Count = count() by requestUri_s\n| order by Count desc \n"
      time_aggregation_method = "Total"
      threshold               = 500
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
  "finsense-service-unavailability--high-http503--dr" = {
    name                    = "Finsense Service Unavailability - High HTTP503 - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_COMMON | Finsense Service Unavailability - High HTTP503 - DR | https://learn.zoho.in/FinsenseServiceUnavailability-HighHTTP503-DR"
    enabled                 = true
    severity                = 0
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "Finsense"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and httpStatus_d == 503\n\n"
      time_aggregation_method = "Count"
      threshold               = 10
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
  "fold-4xx-error-high-dc--dr" = {
    name                    = "Fold 4xx Error High DC - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_MT | Fold 4xx Error High DC - DR | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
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
        "finsense-alert-ag",
        "cliq-ag",
        "alert-infra-ag",
      ]
    }
  }
  "fold-5xx-error-high-dc--dr" = {
    name                    = "Fold 5xx Error High DC - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_MT | Fold 5xx Error High DC - DR | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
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
        "finsense-alert-ag",
        "cliq-ag",
        "alert-infra-ag",
      ]
    }
  }
  "fundsindia-pfm-http-4xx-high-axis-alert--dr" = {
    name                    = "FundsIndia PFM HTTP 4xx High Axis Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "WS_FUNDSINDIA | FundsIndia PFM HTTP 4xx High Axis Alert - DR | https://learn.zoho.in/support-doc"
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
  "fundsindia-pfm-http-5xx-high-axis-alert--dr" = {
    name                    = "FundsIndia PFM HTTP 5xx High Axis Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "WS_FUNDSINDIA | FundsIndia PFM HTTP 5xx High Axis Alert - DR | https://learn.zoho.in/support-doc"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500  and host_s contains \"wealthscape-fundsindia\"\n| summarize Count = count() by requestUri_s\n| order by Count desc\n"
      time_aggregation_method = "Total"
      threshold               = 1000
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
  "hdfc-sme-finsense-http-4xx-high-axis-alert--dr" = {
    name                    = "HDFC SME Finsense HTTP 4xx High Axis Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_HDFC | HDFC SME Finsense HTTP 4xx High Axis Alert - DR | https://learn.zoho.in/support-doc"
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
        "cliq-ag",
        "alert-infra-ag",
      ]
    }
  }
  "hdfc-sme-finsense-http-5xx-high-axis-alert-dr" = {
    name                    = "HDFC SME Finsense HTTP 5xx High Axis Alert -DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS _HDFC | HDFC SME Finsense HTTP 5xx High Axis Alert - DR | https://learn.zoho.in/support-doc"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"finsense\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500  and host_s contains \"hdfcsme\"\n| summarize Count = count() by requestUri_s\n| order by Count desc\n"
      time_aggregation_method = "Total"
      threshold               = 1000
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
  "indmoney-4xx-error-high-dc--dr" = {
    name                    = "IndMoney 4xx Error High DC - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_MT | IndMoney 4xx Error High DC - DR | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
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
  "indmoney-5xx-error-high-dc--dr" = {
    name                    = "IndMoney 5xx Error High DC - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_MT | IndMoney 5xx Error High DC - DR | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT30M"
    window_duration         = "PT30M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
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
  "jupiter-4xx-error-high-dc--dr" = {
    name                    = "Jupiter 4xx Error High DC - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_MT | Jupiter 4xx Error High DC - DR | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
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
  "jupiter-5xx-error-high-dr" = {
    name                    = "Jupiter 5xx Error High DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "FS_MT | Jupiter 5xx Error High DR | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 1
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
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
        "cliq-ag",
        "finsense-alert-ag",
      ]
    }
  }
  "log-workspace-threashold-reached--dr" = {
    name                    = "Log Workspace Threashold Reached - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "DEVOPS | Log Workspace Threashold Reached - DR | https://learn.zoho.in/support-doc"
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
        "cliq-ag",
        "devops",
      ]
    }
  }
  "pfm-http-4xx-high-axis-alert--dr" = {
    name                    = "PFM HTTP 4xx High Axis Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "WS_AXIS | PFM HTTP 4xx High Axis Alert - DR | https://learn.zoho.in/support-doc"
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
  "pfm-http-4xx-high-canara-alert--dr" = {
    name                    = "PFM HTTP 4xx High Canara Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "WS_CAN | PFM HTTP 4xx High Canara Alert -DR | https://learn.zoho.in/support-doc"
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
        "ws-ag-dc",
        "cliq-ag",
      ]
    }
  }
  "pfm-http-5xx-high-axis-alert--dr" = {
    name                    = "PFM HTTP 5xx High Axis Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "WS_AXIS | PFM HTTP 5xx High Axis Alert -DR | https://learn.zoho.in/support-doc"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500  and host_s contains \"axisbank\"\n| summarize Count = count() by requestUri_s\n| order by Count desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 1000
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
  "pfm-http-5xx-high-canara-alert--dr" = {
    name                    = "PFM HTTP 5xx High Canara Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "WS_CAN | PFM HTTP 5xx High Canara Alert - DR | https://learn.zoho.in/support-doc"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500  and host_s contains \"canarabank\"\n| summarize Count = count() by requestUri_s\n| order by Count desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 1000
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
  "pfm-service-unavailability--high-http503--dr" = {
    name                    = "PFM Service Unavailability - High HTTP503 - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "WS | PFM Service Unavailability - High HTTP503 -DR | https://learn.zoho.in/support-doc"
    enabled                 = true
    severity                = 0
    evaluation_frequency    = "PT5M"
    window_duration         = "PT5M"
    auto_mitigation_enabled = false
    skip_query_validation   = false
    target_resource_types   = ["Microsoft.OperationalInsights/workspaces"]
    tags = {
      product = "PFM"
    }
    criteria = {
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s,\"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\" and httpStatus_d == 503\n\n"
      time_aggregation_method = "Count"
      threshold               = 10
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
  "shreem(mojeik-money)-pfm-http-5xx-high-axis-alert--dr" = {
    name                    = "Shreem(Mojeik Money) PFM HTTP 5xx High Axis Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "WS_SHREEM | Shreem(Mojeik Money) PFM HTTP 5xx High Axis Alert - DR | https://learn.zoho.in/support-doc"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"pfm\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500  and host_s contains \"shreem\"\n| summarize Count = count() by requestUri_s\n| order by Count desc\n"
      time_aggregation_method = "Total"
      threshold               = 1000
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
  "v2-connecthub-http-5xx-high-alert--dr" = {
    name                    = "V2 ConnectHub HTTP 5xx High Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "CH_COMMON | V2 ConnectHub HTTP 5xx High Alert - DR | https://learn.zoho.in/support-doc"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500\n| summarize Count = count() by requestUri_s\n| order by Count desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 10000
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "Count"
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
  "v2-connecthub-http-401-high-alert--dr" = {
    name                    = "V2-ConnectHub HTTP 401 High Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "CH_COMMON | V2 ConnectHub HTTP 401 High Alert - DR | https://learn.zoho.in/support-doc"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d == 401\n| summarize Count = count() by Tenant = host_s, API = requestUri_s\n| order by Count desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 25000
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "Count"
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
  "v2-connecthub-http-4xx-high-alert--dr" = {
    name                    = "V2-ConnectHub HTTP 4xx High Alert - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "CH_COMMON | V2 ConnectHub HTTP 4xx High Alert -DR | https://learn.zoho.in/support-doc"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" and ResourceType == \"APPLICATIONGATEWAYS\" and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 400 and httpStatus_d < 500 and httpStatus_d != 404 and httpStatus_d != 401\n| summarize Count = count() by Tenant = host_s, API = requestUri_s\n| order by Count desc \n\n"
      time_aggregation_method = "Total"
      threshold               = 3000
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "Count"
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
  "v2-connecthub-http-4xx-high-alert--fips-having-insurance--dr" = {
    name                    = "V2-ConnectHub HTTP 4xx High Alert - Fip's having insurance - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "CH_COMMON | V2-ConnectHub HTTP 4xx High Alert - Fip's having insurance - DR | https://learn.zoho.in/support-doc"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" \n    and ResourceType == \"APPLICATIONGATEWAYS\" \n    and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 400 \n    and httpStatus_d < 500 \n    and httpStatus_d != 404 \n    and host_s contains \"life\"\n| summarize Count = count() by Tenant = host_s, API = requestUri_s\n| order by Count desc \n"
      time_aggregation_method = "Total"
      threshold               = 200
      operator                = "GreaterThanOrEqual"
      metric_measure_column   = "Count"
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
  "v2-connecthub-http-5xx-high-alert--fips-having-insurance--dr" = {
    name                    = "V2-ConnectHub HTTP 5xx High Alert - Fip's having insurance - DR"
    resource_group_name     = "rg-si-prod-hub-dr-01"
    locations               = "southindia"
    scopes                  = []
    description             = "CH_COMMON | V2-ConnectHub HTTP 5xx High Alert - Fip's having insurance - DR | https://learn.zoho.in/support-doc"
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
      query                   = "AzureDiagnostics\n| extend abc = split(requestUri_s, \"/\")\n| extend system = tostring(abc[1])\n| where system == \"ConnectHub\" \n    and ResourceType == \"APPLICATIONGATEWAYS\" \n    and OperationName == \"ApplicationGatewayAccess\"\n    and httpStatus_d >= 500 \n    and httpStatus_d < 600 \n    and host_s contains \"life\"\n| summarize Count = count() by Tenant = host_s, API = requestUri_s\n| order by Count desc"
      time_aggregation_method = "Total"
      threshold               = 200
      operator                = "GreaterThan"
      metric_measure_column   = "Count"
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
}
