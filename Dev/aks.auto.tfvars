aks_clusters = {
  "aks1" = {
    name                        = "aks-ci-dev-01"
    location                    = "centralindia"
    resource_group_name         = "rg-ci-test-01"
    dns_prefix                  = "aks-ci-dev-01"
    kubernetes_version          = "1.33.3"
    vnet_name                   = "vnet-ci-test-01"
    aks_subnet_name             = "snet-ci-dev-aks-01"
    user_assigned_identity_name = "cross-subscription-acr-pull-01"
    node_vm_size                = "Standard_B2s"
    node_count                  = 1
    service_cidr                = "10.100.0.0/16"
    dns_service_ip              = "10.100.0.10"
    pod_cidr                    = "100.112.0.0/12"
    zones                       = ["2"]
    tags = {
      product  = "Common"
      resource = "creation"
    }
  }
}
