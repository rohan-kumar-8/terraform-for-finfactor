application_insights = {
  "res-0" = {
    name                                  = "application-insight-ff-prod"
    resource_group_name                   = "finfactor-prod-common-rg"
    location                              = "centralindia"
    application_type                      = "web"
    daily_data_cap_in_gb                  = 100
    daily_data_cap_notifications_disabled = false
    retention_in_days                     = 90
    sampling_percentage                   = 0
    disable_ip_masking                    = false
    workspace_key                         = "law-common"
    local_authentication_disabled         = false
    internet_ingestion_enabled            = true
    internet_query_enabled                = true
    force_customer_storage_for_profiler   = false
    tags = {
      Environment = "Production, DR"
      product     = "Common"
    }
  }
}
