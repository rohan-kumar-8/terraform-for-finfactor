resource "azurerm_service_plan" "linux" {
  count = var.linux_service_plan_name != null ? 1 : 0

  name                = var.linux_service_plan_name
  resource_group_name = var.resource_group_name
  location            = var.location

  os_type  = "Linux"
  sku_name = "Y1" # Consumption

  tags = var.tags
}

resource "azurerm_service_plan" "windows" {
  count = var.windows_service_plan_name != null ? 1 : 0

  name                = var.windows_service_plan_name
  resource_group_name = var.resource_group_name
  location            = var.location

  os_type  = "Windows"
  sku_name = "Y1" # Consumption

  tags = var.tags
}

resource "azurerm_linux_function_app" "linux" {
  count = var.linux_function_name != null ? 1 : 0

  name                = var.linux_function_name
  location            = var.location
  resource_group_name = var.resource_group_name

  service_plan_id = azurerm_service_plan.linux[0].id

  storage_account_name       = var.storage_account_name
  storage_account_access_key = var.storage_account_access_key

  https_only                    = true
  public_network_access_enabled = true

  identity {
    type = "SystemAssigned"
  }

  site_config {
    ftps_state          = "FtpsOnly"
    minimum_tls_version = "1.2"

    application_stack {
      java_version = "17"
      # or python_version = "3.11"
      # or node_version   = "18"
    }
  }

  tags = var.tags
}

resource "azurerm_windows_function_app" "windows" {
  count = var.windows_function_name != null ? 1 : 0

  name                = var.windows_function_name
  location            = var.location
  resource_group_name = var.resource_group_name

  service_plan_id = azurerm_service_plan.windows[0].id

  storage_account_name       = var.storage_account_name
  storage_account_access_key = var.storage_account_access_key

  https_only                    = true
  public_network_access_enabled = true

  identity {
    type = "SystemAssigned"
  }

  site_config {
    use_32_bit_worker   = true
    minimum_tls_version = "1.2"

    application_stack {
      dotnet_version = var.dotnet_version
    }
  }

  tags = var.tags
}
