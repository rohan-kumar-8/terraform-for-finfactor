output "aks_id" {
  description = "The ID of the Kubernetes Cluster."
  value       = azurerm_kubernetes_cluster.this.id
}

output "aks_name" {
  description = "The name of the Kubernetes Cluster."
  value       = azurerm_kubernetes_cluster.this.name
}
