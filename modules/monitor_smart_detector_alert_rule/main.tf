resource "azurerm_monitor_smart_detector_alert_rule" "this" {
  for_each = var.monitor_smart_detector_alerts

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  scope_resource_ids  = each.value.scope_resource_ids
  severity            = each.value.severity
  detector_type       = each.value.detector_type
  frequency           = each.value.frequency
  description         = each.value.description
  enabled             = each.value.enabled
  throttling_duration = each.value.throttling_duration
  tags                = each.value.tags

  action_group {
    ids             = [for k in each.value.action_group.ids : lookup(var.action_group_ids_map, k, k)]
    email_subject   = each.value.action_group.email_subject
    webhook_payload = each.value.action_group.webhook_payload
  }
}
