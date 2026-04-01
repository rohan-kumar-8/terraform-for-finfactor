variable "name" {
  type        = string
  description = "The name of the Log Analytics Workspace."
}

variable "location" {
  type        = string
  description = "The location/region where the Log Analytics Workspace is created."
}

variable "resource_group_name" {
  type        = string
  description = "The name of the resource group in which to create the Log Analytics Workspace."
}

variable "sku" {
  type        = string
  description = "The SKU (pricing tier) of the Log Analytics Workspace. Possible values are PerGB2018, Free, Standalone, PerNode, Standard, Premium."
  default     = "PerGB2018"
}

variable "retention_in_days" {
  type        = number
  description = "The workspace data retention in days. Possible values are roughly between 30 and 730."
  default     = 30
}

variable "tags" {
  type        = map(string)
  description = "A mapping of tags to assign to the resource."
  default     = {}
}
