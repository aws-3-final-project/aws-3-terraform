# azure-bootstrap 에서 만든 Identity 의 Principal ID
output "aks_cluster_identity_principal_id" {
  description = "AKS Cluster Managed Identity Principal ID"
  value       = module.iam.aks_cluster_identity_principal_id
}

output "aks_node_identity_principal_id" {
  description = "AKS Node Managed Identity Principal ID"
  value       = module.iam.aks_node_identity_principal_id
}
