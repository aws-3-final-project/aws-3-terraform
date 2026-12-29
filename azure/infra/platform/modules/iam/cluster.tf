# AKS 클러스터용 Managed Identity 조회
#   CI 에 역할 부여 권한이 없어 Identity 와 역할은 azure-bootstrap/aks-identity.tf 에서 만듦
#   리소스 그룹: Network Contributor / 노드용 Identity: Managed Identity Operator
data "azurerm_user_assigned_identity" "aks_cluster" {
  name                = local.aks_cluster_identity_name
  resource_group_name = var.resource_group_name
}
