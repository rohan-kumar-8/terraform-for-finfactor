variable "name" {
  description = "The name of the Scheduled Query Rule."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Scheduled Query Rule."
  type        = string
}

variable "location" {
  description = "The Azure Region where the Scheduled Query Rule should exist."
  type        = string
}

variable "scopes" {
  description = "A list of resource IDs that this Scheduled Query Rule is scoped to."
  type        = list(string)
}

variable "description" {
  description = "The description of the Scheduled Query Rule."
  type        = string
  default     = null
}

variable "enabled" {
  description = "Whether this Scheduled Query Rule is enabled."
  type        = bool
  default     = true
}

variable "evaluation_frequency" {
  description = "Frequency at which the rule condition should be evaluated."
  type        = string
  default     = "PT5M"
}

variable "window_duration" {
  description = "Pass time window for which data needs to be fetched for query."
  type        = string
  default     = "PT5M"
}

variable "severity" {
  description = "Severity of the alert. Possible values: 0, 1, 2, 3, 4."
  type        = number
  default     = 3
}

variable "auto_mitigation_enabled" {
  description = "Flag to enable/disable auto mitigation."
  type        = bool
  default     = false
}

variable "mute_actions_after_alert_duration" {
  description = "Mute actions for the chosen period of time after the alert is fired."
  type        = string
  default     = null
}

variable "query_time_range_override" {
  description = "Set this if you want to override the time range of the query."
  type        = string
  default     = null
}

variable "skip_query_validation" {
  description = "Flag to enable/disable query validation."
  type        = bool
  default     = false
}

variable "workspace_alerts_storage_enabled" {
  description = "Flag to enable/disable workspace alerts storage."
  type        = bool
  default     = false
}

variable "target_resource_types" {
  description = "List of target resource types."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}

variable "criteria" {
  description = "Criteria configuration for the alert rule."
  type = object({
    query                   = string
    time_aggregation_method = string
    threshold               = number
    operator                = string
    resource_id_column      = optional(string)
    metric_measure_column   = optional(string)
    dimension = optional(list(object({
      name     = string
      operator = string
      values   = list(string)
    })), [])
    failing_periods = optional(object({
      minimum_failing_periods_to_trigger_alert = number
      number_of_evaluation_periods             = number
    }))
  })
}

variable "action" {
  description = "Action configuration for the alert rule."
  type = object({
    action_groups     = list(string)
    custom_properties = optional(map(string), {})
  })
  default = null
}
