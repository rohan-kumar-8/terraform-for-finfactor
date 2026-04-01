variable "monitor_activity_log_alerts" {
  description = "Map of Activity Log Alert configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    scopes              = list(string)
    description         = optional(string)
    enabled             = optional(bool, true)
    tags                = optional(map(string), {})
    criteria = object({
      category                = string
      operation_name          = optional(string)
      resource_provider       = optional(string)
      resource_type           = optional(string)
      resource_group          = optional(string)
      resource_id             = optional(string)
      caller                  = optional(string)
      level                   = optional(string)
      levels                  = optional(list(string))
      status                  = optional(string)
      statuses                = optional(list(string))
      sub_status              = optional(string)
      sub_statuses            = optional(list(string))
      recommendation_type     = optional(string)
      recommendation_category = optional(string)
      recommendation_impact   = optional(string)
      resource_health = optional(object({
        current  = optional(list(string))
        previous = optional(list(string))
        reason   = optional(list(string))
      }))
      service_health = optional(object({
        events    = optional(list(string))
        locations = optional(list(string))
        services  = optional(list(string))
      }))
    })


    action = optional(list(object({
      action_group_key   = string
      webhook_properties = optional(map(string), {})
    })), [])
  }))
}

variable "action_group_ids_map" {
  description = "Map of Action Group Keys to Resource IDs"
  type        = map(string)
}
