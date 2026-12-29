# azure-bootstrap 에서 만든 Identity 의 Principal ID
output "aks_cluster_identity_principal_id" {
  description = "AKS Cluster Managed Identity Principal ID"
  value       = module.iam.aks_cluster_identity_principal_id
}

output "aks_node_identity_principal_id" {
  description = "AKS Node Managed Identity Principal ID"
  value       = module.iam.aks_node_identity_principal_id
}

#AKS 클러스터
output "aks_cluster_id" {
  description = "AKS 클러스터 ID"
  value       = module.aks.cluster_id
}

output "aks_cluster_name" {
  description = "AKS 클러스터 이름"
  value       = module.aks.cluster_name
}

output "aks_node_resource_group_name" {
  description = "AKS가 노드와 로드 밸런서를 만드는 리소스 그룹 이름"
  value       = module.aks.node_resource_group_name
}

output "aks_oidc_issuer_url" {
  description = "Pod에 Managed Identity를 연결할 때 쓰는 OIDC 발급자 주소"
  value       = module.aks.oidc_issuer_url
}

# Bastion, 관리 VM
output "bastion_name" {
  description = "Azure Bastion 이름"
  value       = module.management.bastion_name
}

output "mgmt_vm_name" {
  description = "관리 VM 이름"
  value       = module.management.vm_name
}

# Pod 용 Identity. aws-3-deploy 의 ServiceAccount 에 넣을 값
output "external_secrets_identity_client_id" {
  description = "External Secrets Managed Identity Client ID"
  value       = module.iam.external_secrets_identity_client_id
}

output "grafana_identity_client_id" {
  description = "Grafana Managed Identity Client ID"
  value       = module.iam.grafana_identity_client_id
}

output "was_identity_client_id" {
  description = "WAS Managed Identity Client ID"
  value       = module.iam.was_identity_client_id
}
