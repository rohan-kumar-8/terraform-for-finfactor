resource "azurerm_automation_account" "this" {
  name                = var.automation_account_name
  location            = var.location
  resource_group_name = var.resource_group_name

  sku_name = var.sku_name

  public_network_access_enabled = var.public_network_access_enabled

  identity {
    type = var.identity_type
  }

  tags = var.tags
}

