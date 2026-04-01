resource "azurerm_monitor_metric_alert" "this" {
  name                     = var.name
  resource_group_name      = var.resource_group_name
  scopes                   = var.scopes
  description              = var.description
  enabled                  = var.enabled
  auto_mitigate            = var.auto_mitigate
  frequency                = var.frequency
  window_size              = var.window_size
  severity                 = var.severity
  target_resource_type     = var.target_resource_type
  target_resource_location = var.target_resource_location
  tags                     = var.tags

  dynamic "criteria" {
    for_each = var.criteria
    content {
      metric_namespace       = criteria.value.metric_namespace
      metric_name            = criteria.value.metric_name
      aggregation            = criteria.value.aggregation
      operator               = criteria.value.operator
      threshold              = criteria.value.threshold
      skip_metric_validation = criteria.value.skip_metric_validation

      dynamic "dimension" {
        for_each = criteria.value.dimensions
        content {
          name     = dimension.value.name
          operator = dimension.value.operator
          values   = dimension.value.values
        }
      }
    }
  }

  dynamic "application_insights_web_test_location_availability_criteria" {
    for_each = var.application_insights_web_test_location_availability_criteria
    content {
      web_test_id           = application_insights_web_test_location_availability_criteria.value.web_test_id
      component_id          = application_insights_web_test_location_availability_criteria.value.component_id
      failed_location_count = application_insights_web_test_location_availability_criteria.value.failed_location_count
    }
  }

  dynamic "action" {
    for_each = var.actions
    content {
      action_group_id    = lookup(var.action_group_ids_map, action.value.action_group_key, null)
      webhook_properties = action.value.webhook_properties
    }
  }
}
