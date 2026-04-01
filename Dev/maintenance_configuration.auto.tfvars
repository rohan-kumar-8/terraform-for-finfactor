maintenance_configurations = {
  "mc1" = {
    name                = "sit-jumpbox-patch-management"
    resource_group_name = "rg-ci-test-01"
    location            = "centralindia"
    scope               = "OSImage"
    tags = {
      product = "Common"
    }
  }
}
