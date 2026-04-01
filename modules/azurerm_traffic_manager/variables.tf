variable "name" {
  description = "The name of the Traffic Manager profile."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "traffic_routing_method" {
  description = "The traffic routing method of the Traffic Manager profile."
  type        = string
  default     = "Performance"
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}

variable "dns_config" {
  description = "Configuration for DNS."
  type = object({
    relative_name = string
    ttl           = number
  })
}

variable "monitor_config" {
  description = "Configuration for Endpoint Monitoring."
  type = object({
    protocol                     = string
    port                         = number
    path                         = optional(string)
    interval_in_seconds          = optional(number)
    timeout_in_seconds           = optional(number)
    tolerated_number_of_failures = optional(number)
  })
}

variable "endpoints" {
  description = "List of Traffic Manager Endpoints."
  type = list(object({
    name               = string
    type               = string
    target             = optional(string) # Public IP Name for AzureEndpoints
    target_resource_id = optional(string)
    endpoint_status    = optional(string, "Enabled")
    priority           = optional(number)
    weight             = optional(number)
    endpoint_location  = optional(string)
    custom_headers = optional(list(object({
      name  = string
      value = string
    })))
    subnets = optional(list(object({
      first = string
      last  = optional(string)
      scope = optional(number)
    })))
  }))
  default = []
}
