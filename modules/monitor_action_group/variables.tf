variable "name" {
  description = "The name of the Action Group."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Action Group."
  type        = string
}

variable "short_name" {
  description = "The short name of the action group."
  type        = string
}

variable "enabled" {
  description = "Whether this action group is enabled. If an action group is not enabled, then none of its receivers will receive communications."
  type        = bool
  default     = true
}

variable "location" {
  description = "The Azure Region where the Action Group should exist."
  type        = string
  default     = "global"
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}

variable "email_receivers" {
  description = "List of email receivers."
  type = list(object({
    name                    = string
    email_address           = string
    use_common_alert_schema = optional(bool, false)
  }))
  default = []
}

variable "sms_receivers" {
  description = "List of SMS receivers."
  type = list(object({
    name         = string
    country_code = string
    phone_number = string
  }))
  default = []
}

variable "voice_receivers" {
  description = "List of Voice receivers."
  type = list(object({
    name         = string
    country_code = string
    phone_number = string
  }))
  default = []
}

variable "webhook_receivers" {
  description = "List of Webhook receivers."
  type = list(object({
    name                    = string
    service_uri             = string
    use_common_alert_schema = optional(bool, false)
    # aad_auth is optional according to docs, skipping complex object for now unless needed or requested strictly
  }))
  default = []
}

variable "arm_role_receivers" {
  description = "List of ARM Role receivers."
  type = list(object({
    name                    = string
    role_id                 = string
    use_common_alert_schema = optional(bool, false)
  }))
  default = []
}

variable "azure_app_push_receivers" {
  description = "List of Azure App Push receivers."
  type = list(object({
    name          = string
    email_address = string
  }))
  default = []
}

variable "automation_runbook_receivers" {
  description = "List of Automation Runbook receivers."
  type = list(object({
    name                    = string
    automation_account_id   = string
    runbook_name            = string
    webhook_resource_id     = string
    is_global_runbook       = bool
    service_uri             = string
    use_common_alert_schema = optional(bool, false)
  }))
  default = []
}
