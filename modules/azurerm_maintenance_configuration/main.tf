resource "azurerm_maintenance_configuration" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  scope               = var.scope

  dynamic "window" {
    for_each = var.window != null ? [var.window] : []
    content {
      start_date_time      = window.value.start_date_time
      expiration_date_time = window.value.expiration_date_time
      duration             = window.value.duration
      time_zone            = window.value.time_zone
      recur_every          = window.value.recur_every
    }
  }

  tags = var.tags
}
