variable "name" {
  description = "The name of the Web Application Firewall Policy."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Web Application Firewall Policy."
  type        = string
}

variable "location" {
  description = "The location of the Web Application Firewall Policy."
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}

variable "custom_rules" {
  description = "List of custom rules."
  type = list(object({
    name      = string
    priority  = number
    rule_type = string
    action    = string
    enabled   = optional(bool, true)
    match_conditions = list(object({
      match_variables = object({
        variable_name = string
        selector      = optional(string)
      })
      operator           = string
      negation_condition = optional(bool)
      match_values       = list(string)
      transforms         = optional(list(string))
    }))
  }))
  default = []
}

variable "managed_rules" {
  description = "The managed rules definition."
  type = object({
    managed_rule_sets = list(object({
      type    = string
      version = string
      rule_group_overrides = optional(list(object({
        rule_group_name = string
        rules = optional(list(object({
          id      = string
          action  = optional(string)
          enabled = optional(bool)
        })), [])
      })), [])
    }))
    exclusions = optional(list(object({
      match_variable          = string
      selector                = string
      selector_match_operator = string
    })), [])
  })
}

variable "policy_settings" {
  description = "The policy settings."
  type = object({
    enabled                                   = optional(bool, true)
    mode                                      = optional(string, "Prevention")
    request_body_check                        = optional(bool, true)
    file_upload_limit_in_mb                   = optional(number, 100)
    max_request_body_size_in_kb               = optional(number, 128)
    request_body_inspect_limit_in_kb          = optional(number, 128)
    file_upload_enforcement                   = optional(bool, true)
    request_body_enforcement                  = optional(bool, true)
    js_challenge_cookie_expiration_in_minutes = optional(number)
  })
  default = null
}
