output "aks_cluster_identity_id" {
  description = "AKS Cluster Managed Identity ID"
  value       = data.azurerm_user_assigned_identity.aks_cluster.id
}

output "aks_cluster_identity_principal_id" {
  description = "AKS Cluster Managed Identity Principal ID"
  value       = data.azurerm_user_assigned_identity.aks_cluster.principal_id
}

# AKS 의 kubelet_identity 에 아래 3개가 모두 필요함
output "aks_node_identity_id" {
  description = "AKS Node Managed Identity ID"
  value       = data.azurerm_user_assigned_identity.aks_node.id
}

output "aks_node_identity_client_id" {
  description = "AKS Node Managed Identity Client ID"
  value       = data.azurerm_user_assigned_identity.aks_node.client_id
}

output "aks_node_identity_principal_id" {
  description = "AKS Node Managed Identity Principal ID"
  value       = data.azurerm_user_assigned_identity.aks_node.principal_id
}
