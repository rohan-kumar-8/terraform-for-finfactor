traffic_managers = {
  tm1 = {
    name                   = "finfactor-prod-01"
    resource_group_name    = "rg-ci-prod-hub-dc-01"
    traffic_routing_method = "Priority"
    tags = {
      product = "Common"
    }
    dns_config = {
      relative_name = "finfactor-prod-01"
      ttl           = 60
    }
    monitor_config = {
      protocol                     = "HTTP"
      port                         = 80
      path                         = "/"
      interval_in_seconds          = 30
      timeout_in_seconds           = 10
      tolerated_number_of_failures = 3
    }
    endpoints = [
      {
        name            = "primary-endpoint"
        type            = "AzureEndpoints"
        target          = "pip-fw-ci-finfactor-dc-01" # Example Public IP Name
        endpoint_status = "Enabled"
        priority        = 1
      }
    ]
  }
}
