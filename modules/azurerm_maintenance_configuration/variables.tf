variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "scope" {
  type = string
}

variable "window" {
  type = object({
    start_date_time      = string
    expiration_date_time = optional(string)
    duration             = string
    time_zone            = string
    recur_every          = string
  })
  default = null
}

variable "tags" {
  type    = map(string)
  default = {}
}
