resource "azurerm_traffic_manager_profile" "this" {
  name                   = var.name
  resource_group_name    = var.resource_group_name
  traffic_routing_method = var.traffic_routing_method
  tags                   = var.tags

  dns_config {
    relative_name = var.dns_config.relative_name
    ttl           = var.dns_config.ttl
  }

  monitor_config {
    protocol                     = var.monitor_config.protocol
    port                         = var.monitor_config.port
    path                         = var.monitor_config.path
    interval_in_seconds          = var.monitor_config.interval_in_seconds
    timeout_in_seconds           = var.monitor_config.timeout_in_seconds
    tolerated_number_of_failures = var.monitor_config.tolerated_number_of_failures
  }
}

data "azurerm_public_ip" "this" {
  for_each            = { for ep in var.endpoints : ep.name => ep if ep.type == "AzureEndpoints" && ep.target != null }
  name                = each.value.target
  resource_group_name = var.resource_group_name
}

resource "azurerm_traffic_manager_azure_endpoint" "this" {
  for_each           = { for ep in var.endpoints : ep.name => ep if ep.type == "AzureEndpoints" }
  name               = each.value.name
  profile_id         = azurerm_traffic_manager_profile.this.id
  target_resource_id = data.azurerm_public_ip.this[each.value.name].id
  priority           = each.value.priority
  weight             = each.value.weight
  enabled            = each.value.endpoint_status == "Enabled" ? true : false

  # Optional: Custom Headers
  dynamic "custom_header" {
    for_each = each.value.custom_headers != null ? each.value.custom_headers : []
    content {
      name  = custom_header.value.name
      value = custom_header.value.value
    }
  }

  dynamic "subnet" {
    for_each = each.value.subnets != null ? each.value.subnets : []
    content {
      first = subnet.value.first
      last  = subnet.value.last
      scope = subnet.value.scope
    }
  }
}

resource "azurerm_traffic_manager_external_endpoint" "this" {
  for_each          = { for ep in var.endpoints : ep.name => ep if ep.type == "ExternalEndpoints" }
  name              = each.value.name
  profile_id        = azurerm_traffic_manager_profile.this.id
  target            = each.value.target
  priority          = each.value.priority
  weight            = each.value.weight
  endpoint_location = each.value.endpoint_location
  enabled           = each.value.endpoint_status == "Enabled" ? true : false

  dynamic "custom_header" {
    for_each = each.value.custom_headers != null ? each.value.custom_headers : []
    content {
      name  = custom_header.value.name
      value = custom_header.value.value
    }
  }

  dynamic "subnet" {
    for_each = each.value.subnets != null ? each.value.subnets : []
    content {
      first = subnet.value.first
      last  = subnet.value.last
      scope = subnet.value.scope
    }
  }
}
