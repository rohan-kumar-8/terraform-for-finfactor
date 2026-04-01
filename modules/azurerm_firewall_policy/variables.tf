variable "name" {
  description = "The name of the Firewall Policy."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "location" {
  description = "The Azure Region where the Firewall Policy should exist."
  type        = string
}

variable "sku" {
  description = "The SKU Tier of the Firewall Policy. Possible values are Standard, Premium."
  type        = string
  default     = "Standard"
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}

variable "auto_learn_private_ranges_enabled" {
  description = "Whether to listen to private ranges."
  type        = bool
  default     = false
}

variable "base_policy_id" {
  description = "The ID of the base Firewall Policy."
  type        = string
  default     = null
}

variable "private_ip_ranges" {
  description = "A list of private IP ranges."
  type        = list(string)
  default     = []
}

variable "threat_intelligence_mode" {
  description = "The operation mode for Threat Intelligence. Possible values are Alert, Deny, Off."
  type        = string
  default     = "Alert"
}

variable "intrusion_detection" {
  description = "Intrusion detection configuration."
  type = object({
    mode           = string
    private_ranges = optional(list(string))
  })
  default = null
}

variable "dns" {
  description = "DNS configuration."
  type = object({
    proxy_enabled = optional(bool, false)
    servers       = optional(list(string))
  })
  default = null
}

variable "rule_collection_groups" {
  description = "List of rule collection groups."
  type = list(object({
    name     = string
    priority = number
    application_rule_collections = optional(list(object({
      name     = string
      priority = number
      action   = string
      rules = list(object({
        name              = string
        description       = optional(string)
        source_addresses  = optional(list(string))
        source_ip_groups  = optional(list(string))
        destination_fqdns = optional(list(string)) # For Application Rules
        destination_urls  = optional(list(string))
        protocols = list(object({
          type = string
          port = number
        }))
        terminate_tls  = optional(bool)
        web_categories = optional(list(string))
      }))
    })), [])
    network_rule_collections = optional(list(object({
      name     = string
      priority = number
      action   = string
      rules = list(object({
        name                  = string
        description           = optional(string)
        protocols             = list(string)
        destination_ports     = list(string)
        source_addresses      = optional(list(string))
        source_ip_groups      = optional(list(string))
        destination_addresses = optional(list(string))
        destination_ip_groups = optional(list(string))
        destination_fqdns     = optional(list(string))
      }))
    })), [])
    nat_rule_collections = optional(list(object({
      name     = string
      priority = number
      action   = string
      rules = list(object({
        name                = string
        description         = optional(string)
        protocols           = list(string)
        source_addresses    = optional(list(string))
        source_ip_groups    = optional(list(string))
        destination_address = optional(string)
        destination_ports   = optional(list(string))
        translated_address  = optional(string)
        translated_port     = number
      }))
    })), [])
  }))
  default = []
}
