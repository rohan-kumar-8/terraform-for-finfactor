action_groups = {
  "uat-ag" = {
    name                = "AA-UAT-ALERT-GROUP"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "UAT-AG"
    enabled             = true
    location            = "global"
    tags = {
      Name    = "Azure Monitor Workspace - AA UAT ALERT"
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "uat-ag_-EmailAction-"
        email_address           = "ftpldevops@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "activity-log-dc" = {
    name                = "Activity-Log-Alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "Activity-Log"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "ftpldevops@finfactor.in_-EmailAction-"
        email_address           = "ftpldevops@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "activity-log-dr" = {
    name                = "Activity-Log-Alert-DR" # Renamed to avoid name conflict if in same subscription/RG context, though technically different RGs allow same name.
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "Activity-Log"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "ftpldevops@finfactor.in_-EmailAction-"
        email_address           = "ftpldevops@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "admin-alert" = {
    name                = "admin-alert-tracking-group"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "admin-alert"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "Admin modification Alert - DEV_-EmailAction-"
        email_address           = "ftpldevops@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "alert-action" = {
    name                = "Alert-action-group"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "Alert-action"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "dl-wealthscape-alerts@finfactor.in_-EmailAction-"
        email_address           = "dl-wealthscape-alerts@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "alert-action-dr" = {
    name                = "Alert-action-group-DR" # Renamed to avoid name conflict with alert-action
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "Alert-action"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "support@finfactor.in_-EmailAction-"
        email_address           = "support@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "alert-ch-group" = {
    name                = "alert-ch-group"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "Alert-CH"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "dl-connecthub-alerts@finfactor.in_-EmailAction-"
        email_address           = "dl-connecthub-alerts@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "alert-infra-ag" = {
    name                = "alert-infra-ag"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "ffinfradcag"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "dl-finsense-alerts@finfactor.in_-EmailAction-"
        email_address           = "dl-finsense-alerts@finfactor.in"
        use_common_alert_schema = false
      }
    ]
    voice_receivers = [
      {
        name         = "Contact_-VoiceAction-"
        country_code = "91"
        phone_number = "7410003922"
      }
    ]
  }
  "alert-infra-cliq" = {
    name                = "alert-infra-cliq"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "CH-cliq"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    webhook_receivers = [
      {
        name                    = "Cliq Connecthub alerts"
        service_uri             = "https://cliq.zoho.in/company/60017821131/api/v2/channelsbyname/connecthubalerts/message"
        use_common_alert_schema = true
      }
    ]
  }
  "app-insights-smart-detect-common" = {
    name                = "Application Insights Smart Detection"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "SmartDetect"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    arm_role_receivers = [
      {
        name                    = "Monitoring Contributor"
        role_id                 = "749f88d5-cbae-40b8-bcfc-e573ddc772fa"
        use_common_alert_schema = true
      },
      {
        name                    = "Monitoring Reader"
        role_id                 = "43d0d8ad-25c7-4714-9337-8ba259a9fe05"
        use_common_alert_schema = true
      }
    ]
  }
  "app-insights-smart-detect-rg" = {
    name                = "Application Insights Smart Detection" # Note: Name collision possible if in same scope, but distinct RGs.
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "SmartDetect"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    arm_role_receivers = [
      {
        name                    = "Monitoring Contributor"
        role_id                 = "749f88d5-cbae-40b8-bcfc-e573ddc772fa"
        use_common_alert_schema = true
      },
      {
        name                    = "Monitoring Reader"
        role_id                 = "43d0d8ad-25c7-4714-9337-8ba259a9fe05"
        use_common_alert_schema = true
      }
    ]
  }
  "azureapp-auto" = {
    name                = "azureapp-auto"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "azureapp"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    azure_app_push_receivers = [
      {
        name          = "Service Health Issues for Azure application"
        email_address = "Vikramrajawat@finfactortech.onmicrosoft.com"
      }
    ]
  }
  "ch-voice-ag" = {
    name                = "CH-voice-ag"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "CH-voice"
    enabled             = true
    location            = "global"
    tags = {
      product = "Connecthub"
    }
    voice_receivers = [
      {
        name         = "Contact_-VoiceAction-"
        country_code = "91"
        phone_number = "7410003922"
      }
    ]
  }
  "cliq-ag" = {
    name                = "Cliq-Ag"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "Cliq AG"
    enabled             = true
    location            = "global"
    tags                = {}
    automation_runbook_receivers = [
      {
        name                    = "CLiq"
        automation_account_id   = "/subscriptions/9d28974a-051c-4b70-82dc-71dcef1212c5/resourceGroups/Finfactor-test/providers/Microsoft.Automation/automationAccounts/cliq-notification"
        runbook_name            = "AzureMonitorCLiqAlert"
        webhook_resource_id     = "/subscriptions/9d28974a-051c-4b70-82dc-71dcef1212c5/resourceGroups/Finfactor-test/providers/Microsoft.Automation/automationAccounts/cliq-notification/webhooks/Alert1760525301068"
        is_global_runbook       = false
        service_uri             = "https://99d68c77-5eae-4434-af28-d01a1922b3aa.webhook.ma.azure-automation.net/webhooks?token=tHOHgn7T61j48bUB4AkTy3Ywq5GbzKjdKALkxpcrL0E%3d"
        use_common_alert_schema = true
      },
      {
        name                    = "WSAG"
        automation_account_id   = "/subscriptions/9d28974a-051c-4b70-82dc-71dcef1212c5/resourceGroups/Finfactor-test/providers/Microsoft.Automation/automationAccounts/WealthscapeCliqAlert"
        runbook_name            = "WSRB"
        webhook_resource_id     = "/subscriptions/9d28974a-051c-4b70-82dc-71dcef1212c5/resourceGroups/Finfactor-test/providers/Microsoft.Automation/automationAccounts/WealthscapeCliqAlert/webhooks/Alert1768818478677"
        is_global_runbook       = false
        service_uri             = "https://03bc96ee-e6dc-4c90-9935-e47571fc9e15.webhook.cid.azure-automation.net/webhooks?token=bv5DyaSR2w6aoN78JA3%2bwxJy%2bhgz0KZxksRgyUtZ7Qs%3d"
        use_common_alert_schema = true
      }
    ]
  }
  "connecthub" = {
    name                = "connecthub"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "connecthub"
    enabled             = true
    location            = "global"
    tags = {
      product = "Connecthub"
    }
    email_receivers = [
      {
        name                    = "connecthub_-EmailAction-"
        email_address           = "dl-connecthub-alerts@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "devops" = {
    name                = "Devops"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "Devops"
    enabled             = true
    location            = "global"
    tags = {
      Product = "Common"
    }
    email_receivers = [
      {
        name                    = "ftpldevops@finfactor.in_-EmailAction-"
        email_address           = "ftpldevops@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "finfactor-billing-ag" = {
    name                = "finfactor-billing-ag"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "ff-billing"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "finfactor-billing-notification_-EmailAction-"
        email_address           = "venky@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "finfactor-mtenant-alertrule-dc" = {
    name                = "finfactor-mtenant-alertrule"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "finfactor-mt"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "finfactor_-EmailAction-"
        email_address           = "finfactorsupport@finfactor.in"
        use_common_alert_schema = false
      },
      {
        name                    = "support@finfactor.in_-EmailAction-"
        email_address           = "support@finfactor.in"
        use_common_alert_schema = false
      }
    ]
    sms_receivers = [
      {
        name         = "finfactor_-SMSAction-"
        country_code = "91"
        phone_number = "9960144301"
      }
    ]
  }
  "finfactor-mtenant-alertrule-dr" = {
    name                = "finfactor-mtenant-alertrule-DR" # Renamed to avoid name conflict
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "finfactor-mt"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "finfactor_-EmailAction-"
        email_address           = "finfactorsupport@finfactor.in"
        use_common_alert_schema = false
      },
      {
        name                    = "support@finfactor.in_-EmailAction-"
        email_address           = "support@finfactor.in"
        use_common_alert_schema = false
      }
    ]
    sms_receivers = [
      {
        name         = "finfactor_-SMSAction-"
        country_code = "91"
        phone_number = "9960144301"
      }
    ]
  }
  "finfactor-mtenant-common-ag" = {
    name                = "finfactor-mtenant-common-action-group"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "mtenant-ag"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "finfactorsupport@finfactor.in_-EmailAction-"
        email_address           = "finfactorsupport@finfactor.in"
        use_common_alert_schema = false
      },
      {
        name                    = "support@finfactor.in_-EmailAction-"
        email_address           = "support@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "finsense-alert-ag" = {
    name                = "finsense-alert-action-group"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "fs-alert-ag"
    enabled             = true
    location            = "global"
    tags = {
      product = "Finsense"
    }
    email_receivers = [
      {
        name                    = "dl-finsense-alerts@finfactor.in_-EmailAction-"
        email_address           = "dl-finsense-alerts@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "finsense-cliq-ag" = {
    name                = "Finsense-cliq-ag"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "fs-cliq-ag"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    webhook_receivers = [
      {
        name                    = "fs-cliq-group"
        service_uri             = "https://cliq.zoho.in/company/60017821131/api/v2/channelsbyname/finsense/message"
        use_common_alert_schema = true
      }
    ]
  }
  "finswitch-ag" = {
    name                = "finswitch-ag"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "finswitch-ag"
    enabled             = true
    location            = "centralindia"
    tags = {
      product     = "Finsense"
      product_sub = "Finswitch"
    }
    automation_runbook_receivers = [
      {
        name                    = "Finswitch-zoho-cliq-ag"
        automation_account_id   = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Automation/automationAccounts/finswitch-notification"
        runbook_name            = "finswitch-cliq-notification"
        webhook_resource_id     = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Automation/automationAccounts/finswitch-notification/webhooks/Alert1766586626133"
        is_global_runbook       = false
        service_uri             = "https://1cf2b07a-7526-47e1-af00-c0a54317e143.webhook.cid.azure-automation.net/webhooks?token=FU9%2fraE2wAwiDqDx7zdFQaKhQ8BibExIyOo0dyfM7c4%3d"
        use_common_alert_schema = false
      }
    ]
  }
  "rec-alert-rules-ag-1-dc" = {
    name                = "RecommendedAlertRules-AG-1"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "recalert1"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "Email_-EmailAction-"
        email_address           = "ftpldevops@finfactor.in"
        use_common_alert_schema = true
      },
      {
        name                    = "dl-finsense-alerts@finfactor.in_-EmailAction-"
        email_address           = "dl-finsense-alerts@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "rec-alert-rules-ag-1-test" = {
    name                = "RecommendedAlertRules-AG-1"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "recalert1"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "Email_-EmailAction-"
        email_address           = "ftpldevops@finfactor.in"
        use_common_alert_schema = true
      },
      {
        name                    = "dl-finsense-alerts@finfactor.in_-EmailAction-"
        email_address           = "dl-finsense-alerts@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "rec-alert-rules-ag-6f92a7-dr" = {
    name                = "RecommendedAlertRules-AG-6f92a7"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "alert6f92a7"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "Email_-EmailAction-"
        email_address           = "dl-finsense-alerts@finfactor.in"
        use_common_alert_schema = true
      },
      {
        name                    = " ftpldevops@finfactor.in_-EmailAction-"
        email_address           = "ftpldevops@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "rec-alert-rules-ag-undefined-dc" = {
    name                = "RecommendedAlertRules-AG-undefined"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "recalertNaN"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
  }
  "security-dc" = {
    name                = "Security"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "Security"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "ftpldevops@finfactor.in_-EmailAction-"
        email_address           = "ftpldevops@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "security-dr" = {
    name                = "Security-DR" # Renamed to avoid name conflict
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "Security"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "ftpldevops@finfactor.in_-EmailAction-"
        email_address           = "ftpldevops@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "support-dc" = {
    name                = "support"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "support"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "support@finfactor.in_-EmailAction-"
        email_address           = "support@finfactor.in"
        use_common_alert_schema = false
      }
    ]
  }
  "test-fw-alert-test" = {
    name                = "test-fw-alert"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "test-fw"
    enabled             = true
    location            = "centralindia"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "email group_-EmailAction-"
        email_address           = "finfactorsupport@finfactor.in"
        use_common_alert_schema = false
      },
      {
        name                    = "email_-EmailAction-"
        email_address           = "ftpldevops@finfactor.in"
        use_common_alert_schema = false
      }
    ]
    voice_receivers = [
      {
        name         = "phone_-VoiceAction-"
        country_code = "91"
        phone_number = "7410003922"
      }
    ]
  }
  "ws-ag-dc" = {
    name                = "ws-ag"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    short_name          = "WS AG"
    enabled             = true
    location            = "global"
    tags = {
      product = "Common"
    }
    email_receivers = [
      {
        name                    = "dl-wealthscape-alerts@finfactor.in_-EmailAction-"
        email_address           = "dl-wealthscape-alerts@finfactor.in"
        use_common_alert_schema = false
      }
    ]
    voice_receivers = [
      {
        name         = "Contact_-VoiceAction-"
        country_code = "91"
        phone_number = "7410003922"
      }
    ]
  }
}
