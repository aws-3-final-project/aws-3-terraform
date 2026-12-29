# AKS 클러스터용 Managed Identity 생성
#   CI 에 역할 부여 권한이 없어 역할은 로컬에서 따로 부여함 (AKS 를 만들기 전에 필요)
#   App 서브넷, LB Public IP: Network Contributor / 노드용 Identity: Managed Identity Operator
resource "azurerm_user_assigned_identity" "aks_cluster" {
  name                = local.aks_cluster_identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}
