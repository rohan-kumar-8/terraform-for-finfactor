front_door_profiles = {
  "fd1" = {
    name                = "fd-finfactor-prod-dc-001"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    sku_name            = "Standard_AzureFrontDoor"
    tags = {
      product = "Common"
    }
  }
}
