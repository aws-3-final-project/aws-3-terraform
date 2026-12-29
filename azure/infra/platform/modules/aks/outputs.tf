output "cluster_id" {
  description = "AKS 클러스터 ID"
  value       = azurerm_kubernetes_cluster.this.id
}

output "cluster_name" {
  description = "AKS 클러스터 이름"
  value       = azurerm_kubernetes_cluster.this.name
}

output "node_resource_group_name" {
  description = "AKS가 노드와 로드 밸런서를 만드는 리소스 그룹 이름"
  value       = azurerm_kubernetes_cluster.this.node_resource_group
}

output "oidc_issuer_url" {
  description = "Pod에 Managed Identity를 연결할 때 쓰는 OIDC 발급자 주소"
  value       = azurerm_kubernetes_cluster.this.oidc_issuer_url
}
