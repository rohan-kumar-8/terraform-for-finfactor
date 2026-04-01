# ==============================================================================
# AKS Cluster Configuration
# Defines the Kubernetes clusters for the DR environment.
# ==============================================================================
aks_clusters = {
  "aks1" = {
    name                        = "aks-si-clickhouse-dr-01"
    location                    = "southindia"
    resource_group_name         = "rg-si-prod-hub-dr-01"
    zones                       = []
    dns_prefix                  = "aks-si-clickhouse-dr-01"
    kubernetes_version          = "1.33.3"
    vnet_name                   = "vnet-si-finfactor-dr-01"
    aks_subnet_name             = "snet-si-clickhouse-dr-02"
    user_assigned_identity_name = "clickhouse-dr-agentpool"
    node_vm_size                = "Standard_D2as_v5"
    service_cidr                = "10.1.0.0/16"
    dns_service_ip              = "10.1.0.10"
    pod_cidr                    = "100.112.0.0/12"


    default_node_pool_name     = "agentpool"
    enable_auto_scaling        = true
    min_count                  = 1
    max_count                  = 1
    default_node_pool_max_pods = 30

    additional_node_pools = [
      {
        name                = "userpool"
        vm_size             = "Standard_D2as_v5" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 3
        max_pods            = 30
        mode                = "User"

      }
    ]

    tags = {
      product = "Common"
    }
  },
  "aks2" = {
    name                        = "aks-si-finfactor-dr-01"
    location                    = "southindia"
    resource_group_name         = "rg-si-prod-hub-dr-01"
    zones                       = []
    dns_prefix                  = "aks-si-finfactor-dr-01"
    kubernetes_version          = "1.33.3"
    vnet_name                   = "vnet-si-finfactor-dr-01"
    aks_subnet_name             = "snet-si-aks-01"
    user_assigned_identity_name = "finfactor-dr-aks-agentpool"
    node_vm_size                = "Standard_D2as_v5"
    service_cidr                = "10.3.0.0/16"
    dns_service_ip              = "10.3.0.10"
    pod_cidr                    = "100.112.0.0/12"


    default_node_pool_name     = "finfactor01"
    enable_auto_scaling        = true
    min_count                  = 1
    max_count                  = 1
    default_node_pool_max_pods = 30

    additional_node_pools = [
      {
        name                = "proddrpool"
        vm_size             = "Standard_D2as_v5" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 5
        max_pods            = 30
        mode                = "User"

      },
      {
        name                = "opensearch"
        vm_size             = "Standard_D2as_v5" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 5
        max_pods            = 30
        mode                = "User"

      }
    ]

    tags = {
      product = "Common"
    }
  }
}
