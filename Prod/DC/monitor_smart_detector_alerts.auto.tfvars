monitor_smart_detector_alerts = {
  "failure-anomalies-ff-prod" = {
    name                = "Failure Anomalies - application-insight-ff-prod-01"
    resource_group_name = "rg-ci-prod-monitoring-common-01"
    target_resource_key = "res-0"
    scope_resource_ids  = []
    severity            = "Sev3"
    detector_type       = "FailureAnomaliesDetector"
    frequency           = "PT1M"
    description         = "DEVOPS | Failure Anomalies - application-insight-ff-prod | https://learn.zoho.in/Failure Anomalies-application-insight-ff-prod\n\nFailure Anomalies notifies you of an unusual rise in the rate of failed HTTP requests or dependency calls."
    enabled             = true
    throttling_duration = "PT1M"
    tags = {
      product = "Common"
    }

    action_group = {
      email_subject   = null
      webhook_payload = null
      ids = [
        "app-insights-smart-detect-common",
        "cliq-ag", # Mapped from cliq-ag-prod
        "devops"
      ]
    }
  }
}
