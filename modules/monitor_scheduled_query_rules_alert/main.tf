data "azurerm_subscription" "current" {}

resource "azurerm_monitor_scheduled_query_rules_alert_v2" "this" {
  for_each = var.monitor_log_alerts

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.locations
  scopes              = length(each.value.scopes) > 0 ? each.value.scopes : [format("/subscriptions/%s/resourceGroups/%s", data.azurerm_subscription.current.subscription_id, each.value.resource_group_name)]
  description         = each.value.description
  enabled             = each.value.enabled
  severity            = each.value.severity

  evaluation_frequency = each.value.evaluation_frequency
  window_duration      = each.value.window_duration

  auto_mitigation_enabled          = each.value.auto_mitigation_enabled
  workspace_alerts_storage_enabled = each.value.workspace_alerts_storage_enabled
  skip_query_validation            = each.value.skip_query_validation
  target_resource_types            = each.value.target_resource_types

  tags = each.value.tags

  criteria {
    query                   = each.value.criteria.query
    time_aggregation_method = each.value.criteria.time_aggregation_method
    threshold               = each.value.criteria.threshold
    operator                = each.value.criteria.operator
    metric_measure_column   = each.value.criteria.metric_measure_column
    resource_id_column      = each.value.criteria.resource_id_column

    dynamic "failing_periods" {
      for_each = each.value.criteria.failing_periods != null ? [each.value.criteria.failing_periods] : []
      content {
        minimum_failing_periods_to_trigger_alert = failing_periods.value.minimum_failing_periods_to_trigger_alert
        number_of_evaluation_periods             = failing_periods.value.number_of_evaluation_periods
      }
    }
  }

  dynamic "action" {
    for_each = each.value.action != null ? [each.value.action] : []
    content {
      action_groups = [
        for key in action.value.action_group_keys : lookup(var.action_group_ids_map, key, null)
      ]
      custom_properties = action.value.custom_properties
    }
  }
}
