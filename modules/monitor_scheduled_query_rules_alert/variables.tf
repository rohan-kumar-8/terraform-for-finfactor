variable "monitor_log_alerts" {
  description = "Map of Log Search Alert configurations"
  type = map(object({
    name                             = string
    resource_group_name              = string
    locations                        = string
    scopes                           = optional(list(string), [])
    description                      = optional(string)
    enabled                          = optional(bool, true)
    severity                         = optional(number, 3)
    evaluation_frequency             = optional(string, "PT5M")
    window_duration                  = optional(string, "PT5M")
    auto_mitigation_enabled          = optional(bool, false)
    workspace_alerts_storage_enabled = optional(bool, false)
    skip_query_validation            = optional(bool, false)
    target_resource_types            = optional(list(string))
    tags                             = optional(map(string), {})

    criteria = object({
      query                   = string
      time_aggregation_method = string
      threshold               = number
      operator                = string
      metric_measure_column   = optional(string)
      resource_id_column      = optional(string)

      failing_periods = optional(object({
        minimum_failing_periods_to_trigger_alert = number
        number_of_evaluation_periods             = number
      }))
    })

    action = optional(object({
      action_group_keys = optional(list(string), [])
      custom_properties = optional(map(string), {})
    }))
  }))
}

variable "action_group_ids_map" {
  description = "Map of Action Group Keys to Resource IDs"
  type        = map(string)
  default     = {}
}
