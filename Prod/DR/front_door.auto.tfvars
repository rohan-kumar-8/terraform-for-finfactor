front_door_profiles = {
  "fd1" = {
    name                = "fd-finfactor-prod-dr-001"
    resource_group_name = "rg-si-prod-hub-dr-01"
    sku_name            = "Standard_AzureFrontDoor"
    tags = {
      product = "Common"
    }
  }
}
