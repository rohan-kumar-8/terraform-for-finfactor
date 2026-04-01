# ==============================================================================
# AKS Cluster Configuration
# Defines the Kubernetes clusters for the DC environment.
# ==============================================================================
aks_clusters = {
  "aks1" = {
    name                        = "aks-ci-clickhouse-dc-01"
    location                    = "centralindia"
    resource_group_name         = "rg-ci-prod-hub-dc-01"
    dns_prefix                  = "aks-ci-clickhouse-dc-01"
    kubernetes_version          = "1.33.3"
    vnet_name                   = "vnet-ci-finfactor-prod-01"
    aks_subnet_name             = "snet-ci-clickhouse-02"
    user_assigned_identity_name = "clickhouse-dc-agentpool"
    node_vm_size                = "Standard_B2s"
    service_cidr                = "10.100.0.0/16"
    dns_service_ip              = "10.100.0.10"
    pod_cidr                    = "100.112.0.0/12"
    zones                       = ["2"]
    default_node_pool_name      = "agentpool"
    enable_auto_scaling         = true
    min_count                   = 1
    max_count                   = 1
    default_node_pool_max_pods  = 30

    additional_node_pools = [
      {
        name                = "userpool"
        vm_size             = "Standard_B2ms" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 3
        max_pods            = 30
        mode                = "User"
        zones               = ["2"]
      },
      {
        name                = "clickhouse"
        vm_size             = "Standard_B2ms" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 4
        max_pods            = 30
        mode                = "User"
        zones               = ["2"]
      },
      {
        name                = "posthog"
        vm_size             = "Standard_B2ms" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 1
        max_pods            = 30
        mode                = "User"
        zones               = ["2"]
      },
      {
        name                = "zookeeper"
        vm_size             = "Standard_B2ms" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 1
        max_pods            = 30
        mode                = "User"
        zones               = ["2"]
      }
    ]

    tags = {
      product = "Common"
    }
  },
  "aks2" = {
    name                        = "aks-ci-finfactor-dc-01"
    location                    = "centralindia"
    resource_group_name         = "rg-ci-prod-hub-dc-01"
    dns_prefix                  = "aks-ci-finfactor-dc-01"
    kubernetes_version          = "1.33.3"
    vnet_name                   = "vnet-ci-finfactor-prod-01"
    aks_subnet_name             = "snet-ci-aks-02"
    user_assigned_identity_name = "finfactor-dc-aks-agentpool"
    node_vm_size                = "Standard_B2s"
    service_cidr                = "10.100.0.0/16"
    dns_service_ip              = "10.100.0.10"
    pod_cidr                    = "100.112.0.0/12"
    zones                       = ["2"]
    default_node_pool_name      = "finfactordc"
    enable_auto_scaling         = true
    min_count                   = 1
    max_count                   = 1
    default_node_pool_max_pods  = 30

    additional_node_pools = [
      {
        name                = "devopstools"
        vm_size             = "Standard_B2ms" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 3
        max_pods            = 30
        mode                = "User"
        zones               = ["2"]
      },
      {
        name                = "appnpe4as"
        vm_size             = "Standard_B2ms" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 4
        max_pods            = 30
        mode                = "User"
        zones               = ["2"]
      },
      {
        name                = "appe4as"
        vm_size             = "Standard_B2ms" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 1
        max_pods            = 30
        mode                = "User"
        zones               = ["2"]
      },
      {
        name                = "finfactorapp"
        vm_size             = "Standard_B2ms" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 1
        max_pods            = 30
        mode                = "User"
        zones               = ["2"]
      },
      {
        name                = "opensearch"
        vm_size             = "Standard_B2ms" # Slightly larger for app workloads
        enable_auto_scaling = true
        min_count           = 1
        max_count           = 1
        max_pods            = 30
        mode                = "User"
        zones               = ["2"]
      }
    ]

    tags = {
      product = "Common"
    }
  }
}
