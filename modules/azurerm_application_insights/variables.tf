variable "name" {
  description = "Name of the Application Insights resource."
  type        = string
}

variable "location" {
  description = "Azure location."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
}

variable "application_type" {
  description = "Type of application."
  type        = string
  default     = "web"
}

variable "daily_data_cap_in_gb" {
  description = "Daily data cap in GB."
  type        = number
  default     = 100
}

variable "daily_data_cap_notifications_disabled" {
  description = "Disable daily data cap notifications."
  type        = bool
  default     = false
}

variable "retention_in_days" {
  description = "Retention period in days."
  type        = number
  default     = 90
}

variable "sampling_percentage" {
  description = "Percentage of data produced by the application being monitored that is being sampled for Application Insights telemetry."
  type        = number
  default     = 0
}

variable "disable_ip_masking" {
  description = "Disable IP masking."
  type        = bool
  default     = false
}

variable "workspace_id" {
  description = "ID of the Log Analytics Workspace."
  type        = string
}

variable "local_authentication_disabled" {
  description = "Disable local authentication."
  type        = bool
  default     = false
}

variable "internet_ingestion_enabled" {
  description = "Enable internet ingestion."
  type        = bool
  default     = true
}

variable "internet_query_enabled" {
  description = "Enable internet query."
  type        = bool
  default     = true
}

variable "force_customer_storage_for_profiler" {
  description = "Force customer storage for profiler."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags to apply to the resource."
  type        = map(string)
  default     = {}
}
