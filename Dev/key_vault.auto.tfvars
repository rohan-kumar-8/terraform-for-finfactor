key_vaults = {
  "kv1" = {
    name                       = "kvfinfactor001" #Globally unique name
    resource_group_name        = "rg-ci-test-01"
    location                   = "centralindia"
    tenant_id                  = "cfd82fcf-50e2-4a91-a35d-e6e29a136416"
    rbac_authorization_enabled = true
    sku_name                   = "standard"
    tags = {
      product = "Common"
    }
  }
}
