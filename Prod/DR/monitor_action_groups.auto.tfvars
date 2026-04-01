# ==============================================================================
# Monitor Action Groups
# Defines notification groups (Email, SMS, Webhook) for alerts.
# ==============================================================================
action_groups = {
  "activity-log-alert" = {
    name                = "Activity-Log-Alert"
    resource_group_name = "rg-si-prod-hub-dr-01"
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

  "admin-log-alert" = {
    name                = "Admin-Log-Alert"
    resource_group_name = "rg-si-prod-hub-dr-01"
    short_name          = "Admin-Log"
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
  }

  "alert-action-group" = {
    name                = "Alert-action-group"
    resource_group_name = "rg-si-prod-hub-dr-01"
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

  "finfactor-mtenant-alertrule" = {
    name                = "finfactor-mtenant-alertrule"
    resource_group_name = "rg-si-prod-hub-dr-01"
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

  "rec-alert-rules-ag-6f92a7" = {
    name                = "RecommendedAlertRules-AG-6f92a7"
    resource_group_name = "rg-si-prod-hub-dr-01"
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

  "security" = {
    name                = "Security"
    resource_group_name = "rg-si-prod-hub-dr-01"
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
  "cliq-ag" = {
    name                = "Cliq-Ag-DR"
    resource_group_name = "rg-si-prod-hub-dr-01"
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

  "finsense-alert-ag" = {
    name                = "finsense-alert-action-group-DR"
    resource_group_name = "rg-si-prod-hub-dr-01"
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

  "alert-infra-ag" = {
    name                = "alert-infra-ag-DR"
    resource_group_name = "rg-si-prod-hub-dr-01"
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
  "ch-voice-ag" = {
    name                = "CH-voice-ag-DR"
    resource_group_name = "rg-si-prod-hub-dr-01"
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

  "connecthub" = {
    name                = "connecthub-DR"
    resource_group_name = "rg-si-prod-hub-dr-01"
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

  "ws-ag-dc" = {
    name                = "ws-ag-DR"
    resource_group_name = "rg-si-prod-hub-dr-01"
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
  "devops" = {
    name                = "Devops-DR"
    resource_group_name = "rg-si-prod-hub-dr-01"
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
  "support-dc" = {
    name                = "support"
    resource_group_name = "rg-si-prod-hub-dr-01"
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
}
