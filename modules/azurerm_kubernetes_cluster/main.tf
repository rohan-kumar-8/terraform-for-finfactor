data "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  resource_group_name = var.resource_group_name
}
data "azurerm_subnet" "aks" {
  name                 = var.aks_subnet_name
  virtual_network_name = data.azurerm_virtual_network.vnet.name
  resource_group_name  = var.resource_group_name
}
resource "azurerm_user_assigned_identity" "aks" {
  name                = var.user_assigned_identity_name
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}
resource "azurerm_kubernetes_cluster" "this" {
  name                = var.aks_name
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = var.dns_prefix

  kubernetes_version = var.kubernetes_version
  sku_tier           = "Free"

  private_cluster_enabled             = true
  private_cluster_public_fqdn_enabled = true

  role_based_access_control_enabled = true
  run_command_enabled               = true
  support_plan                      = "KubernetesOfficial"

  default_node_pool {
    name                   = var.default_node_pool_name
    vm_size                = var.node_vm_size
    node_count             = var.enable_auto_scaling ? null : var.node_count
    min_count              = var.enable_auto_scaling ? var.min_count : null
    max_count              = var.enable_auto_scaling ? var.max_count : null
    auto_scaling_enabled   = var.enable_auto_scaling
    os_disk_size_gb        = var.node_os_disk_size_gb
    vnet_subnet_id         = data.azurerm_subnet.aks.id
    max_pods               = var.default_node_pool_max_pods
    zones                  = var.zones
    type                   = "VirtualMachineScaleSets"
    node_public_ip_enabled = false
    upgrade_settings {
      max_surge = "10%"
    }
    temporary_name_for_rotation = var.temporary_name_for_rotation
  }

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.aks.id]
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    load_balancer_sku   = "standard"
    outbound_type       = "loadBalancer"

    service_cidr   = var.service_cidr
    dns_service_ip = var.dns_service_ip
    pod_cidr       = var.pod_cidr
  }

  tags = var.tags
}

resource "azurerm_kubernetes_cluster_node_pool" "user" {
  for_each = { for pool in var.additional_node_pools : pool.name => pool }

  name                  = each.value.name
  kubernetes_cluster_id = azurerm_kubernetes_cluster.this.id
  vm_size               = each.value.vm_size
  node_count            = each.value.enable_auto_scaling ? null : each.value.node_count
  min_count             = each.value.enable_auto_scaling ? each.value.min_count : null
  max_count             = each.value.enable_auto_scaling ? each.value.max_count : null
  auto_scaling_enabled  = each.value.enable_auto_scaling
  os_disk_size_gb       = each.value.os_disk_size_gb
  vnet_subnet_id        = data.azurerm_subnet.aks.id
  max_pods              = each.value.max_pods
  zones                 = each.value.zones
  mode                  = each.value.mode
  os_type               = each.value.os_type
  node_taints           = each.value.taints
  node_labels           = each.value.labels

  upgrade_settings {
    max_surge = "10%"
  }
}
