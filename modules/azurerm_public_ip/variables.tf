variable "name" {
  description = "Name of the Public IP"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group Name"
  type        = string
}

variable "location" {
  description = "Location"
  type        = string
}

variable "allocation_method" {
  description = "Allocation method (Static/Dynamic)"
  type        = string
  default     = "Static"
}

variable "sku" {
  description = "SKU (Basic/Standard)"
  type        = string
  default     = "Standard"
}

variable "domain_name_label" {
  description = "Label for the Domain Name. Will be used to make up the FQDN. If a domain name label is specified, an A DNS record is created for the public IP in the Microsoft Azure DNS system."
  type        = string
  default     = null
}

variable "tags" {
  type    = map(string)
  default = {}
}
