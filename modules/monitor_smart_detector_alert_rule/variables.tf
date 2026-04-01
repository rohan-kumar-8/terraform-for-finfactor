variable "monitor_smart_detector_alerts" {
  description = "Map of Smart Detector Alert Rule configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    scope_resource_ids  = list(string)
    severity            = string
    detector_type       = string
    frequency           = string
    description         = optional(string)
    enabled             = optional(bool, true)
    throttling_duration = optional(string)
    tags                = optional(map(string), {})
    action_group = object({
      ids             = list(string) # List of Action Group Keys
      email_subject   = optional(string)
      webhook_payload = optional(string)
    })
  }))
}

variable "action_group_ids_map" {
  description = "Map of Action Group Keys to Resource IDs"
  type        = map(string)
}
