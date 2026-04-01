resource "azurerm_monitor_activity_log_alert" "this" {
  for_each = var.monitor_activity_log_alerts

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  scopes              = each.value.scopes
  description         = each.value.description
  location            = "global"
  enabled             = each.value.enabled
  tags                = each.value.tags

  criteria {
    category                = each.value.criteria.category
    operation_name          = each.value.criteria.operation_name
    resource_provider       = each.value.criteria.resource_provider
    resource_type           = each.value.criteria.resource_type
    resource_group          = each.value.criteria.resource_group
    resource_id             = each.value.criteria.resource_id
    caller                  = each.value.criteria.caller
    level                   = each.value.criteria.level
    levels                  = each.value.criteria.levels
    status                  = each.value.criteria.status
    statuses                = each.value.criteria.statuses
    sub_status              = each.value.criteria.sub_status
    sub_statuses            = each.value.criteria.sub_statuses
    recommendation_type     = each.value.criteria.recommendation_type
    recommendation_category = each.value.criteria.recommendation_category
    recommendation_impact   = each.value.criteria.recommendation_impact

    dynamic "resource_health" {
      for_each = each.value.criteria.resource_health != null ? [each.value.criteria.resource_health] : []
      content {
        current  = resource_health.value.current
        previous = resource_health.value.previous
        reason   = resource_health.value.reason
      }
    }

    dynamic "service_health" {
      for_each = each.value.criteria.service_health != null ? [each.value.criteria.service_health] : []
      content {
        events    = service_health.value.events
        locations = service_health.value.locations
        services  = service_health.value.services
      }
    }
  }



  dynamic "action" {
    for_each = each.value.action
    content {
      action_group_id    = lookup(var.action_group_ids_map, action.value.action_group_key, null)
      webhook_properties = action.value.webhook_properties
    }
  }
}
