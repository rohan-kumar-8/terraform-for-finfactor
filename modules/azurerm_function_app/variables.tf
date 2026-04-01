variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "storage_account_name" {
  type = string
}

variable "storage_account_access_key" {
  type      = string
  sensitive = true
}

# Linux
variable "linux_function_name" {
  type    = string
  default = null
}

variable "linux_service_plan_name" {
  type    = string
  default = null
}

# Windows
variable "windows_function_name" {
  type    = string
  default = null
}

variable "windows_service_plan_name" {
  type    = string
  default = null
}

variable "dotnet_version" {
  type    = string
  default = "v6.0"
}

variable "tags" {
  type    = map(string)
  default = {}
}
