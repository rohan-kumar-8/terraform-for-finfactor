variable "name" {
  description = "The name of the Metric Alert."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Metric Alert instance."
  type        = string
}

variable "scopes" {
  description = "A set of strings of resource IDs at which the metric alert should be scoped."
  type        = list(string)
  default     = []
}

variable "target_resource_key" {
  description = "The key of the target resource (e.g. 'server1') to look up in the resource modules."
  type        = string
  default     = null
}

variable "description" {
  description = "The description of this Metric Alert."
  type        = string
  default     = null
}

variable "enabled" {
  description = "Should this Metric Alert be enabled?"
  type        = bool
  default     = true
}

variable "auto_mitigate" {
  description = "Should the alert be auto mitigated or not?"
  type        = bool
  default     = true
}

variable "frequency" {
  description = "The evaluation frequency of this Metric Alert, represented in ISO 8601 duration format (e.g. PT1M, PT5M, PT15M, PT30M, PT1H)."
  type        = string
  default     = "PT1M"
}

variable "window_size" {
  description = "The period of time that is used to monitor alert activity, represented in ISO 8601 duration format."
  type        = string
  default     = "PT5M"
}

variable "severity" {
  description = "The severity of this Metric Alert. Possible values are 0, 1, 2, 3, 4."
  type        = number
  default     = 3
}

variable "target_resource_type" {
  description = "The resource type (e.g. Microsoft.Compute/virtualMachines) of the target resource."
  type        = string
  default     = null
}

variable "target_resource_location" {
  description = "The location of the target resource."
  type        = string
  default     = null
}

variable "criteria" {
  description = "List of criteria blocks."
  type = list(object({
    metric_namespace       = string
    metric_name            = string
    aggregation            = string
    operator               = string
    threshold              = number
    skip_metric_validation = optional(bool, false)
    dimensions = optional(list(object({
      name     = string
      operator = string
      values   = list(string)
    })), [])
  }))
  default = []
}

variable "application_insights_web_test_location_availability_criteria" {
  description = "List of Application Insights Web Test Location Availability Criteria blocks."
  type = list(object({
    web_test_id           = string
    component_id          = string
    failed_location_count = number
  }))
  default = []
}

variable "actions" {
  description = "List of action blocks."
  type = list(object({
    action_group_key   = string
    webhook_properties = optional(map(string), {})
  }))
  default = []
}

variable "action_group_ids_map" {
  description = "Map of Action Group names to their IDs."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}
