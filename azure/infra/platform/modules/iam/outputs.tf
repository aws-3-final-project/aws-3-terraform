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

# Pod 용 Identity
output "external_secrets_identity_id" {
  description = "External Secrets Managed Identity ID"
  value       = data.azurerm_user_assigned_identity.external_secrets.id
}

output "external_secrets_identity_client_id" {
  description = "External Secrets Managed Identity Client ID"
  value       = data.azurerm_user_assigned_identity.external_secrets.client_id
}

output "grafana_identity_id" {
  description = "Grafana Managed Identity ID"
  value       = data.azurerm_user_assigned_identity.grafana.id
}

output "grafana_identity_client_id" {
  description = "Grafana Managed Identity Client ID"
  value       = data.azurerm_user_assigned_identity.grafana.client_id
}

output "was_identity_id" {
  description = "WAS Managed Identity ID"
  value       = data.azurerm_user_assigned_identity.was.id
}

output "was_identity_client_id" {
  description = "WAS Managed Identity Client ID"
  value       = data.azurerm_user_assigned_identity.was.client_id
}
