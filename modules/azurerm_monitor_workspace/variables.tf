variable "name" {
  type        = string
  description = "The name of the Monitor Workspace."
}

variable "resource_group_name" {
  type        = string
  description = "The name of the resource group in which to create the Monitor Workspace."
}

variable "location" {
  type        = string
  description = "The location/region where the Monitor Workspace is created."
}

variable "tags" {
  type        = map(string)
  description = "A mapping of tags to assign to the resource."
  default     = {}
}
