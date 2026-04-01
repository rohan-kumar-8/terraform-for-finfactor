resource "azurerm_monitor_scheduled_query_rules_alert_v2" "this" {
  name                              = var.name
  resource_group_name               = var.resource_group_name
  location                          = var.location
  scopes                            = var.scopes
  description                       = var.description
  enabled                           = var.enabled
  evaluation_frequency              = var.evaluation_frequency
  window_duration                   = var.window_duration
  severity                          = var.severity
  auto_mitigation_enabled           = var.auto_mitigation_enabled
  mute_actions_after_alert_duration = var.mute_actions_after_alert_duration
  query_time_range_override         = var.query_time_range_override
  skip_query_validation             = var.skip_query_validation
  workspace_alerts_storage_enabled  = var.workspace_alerts_storage_enabled
  target_resource_types             = var.target_resource_types
  tags                              = var.tags

  criteria {
    query                   = var.criteria.query
    time_aggregation_method = var.criteria.time_aggregation_method
    threshold               = var.criteria.threshold
    operator                = var.criteria.operator
    resource_id_column      = var.criteria.resource_id_column
    metric_measure_column   = var.criteria.metric_measure_column

    dynamic "dimension" {
      for_each = var.criteria.dimension
      content {
        name     = dimension.value.name
        operator = dimension.value.operator
        values   = dimension.value.values
      }
    }

    dynamic "failing_periods" {
      for_each = var.criteria.failing_periods != null ? [var.criteria.failing_periods] : []
      content {
        minimum_failing_periods_to_trigger_alert = failing_periods.value.minimum_failing_periods_to_trigger_alert
        number_of_evaluation_periods             = failing_periods.value.number_of_evaluation_periods
      }
    }
  }

  dynamic "action" {
    for_each = var.action != null ? [var.action] : []
    content {
      action_groups     = action.value.action_groups
      custom_properties = action.value.custom_properties
    }
  }
}
