# AKS 클러스터용 Managed Identity 생성
resource "azurerm_user_assigned_identity" "aks_cluster" {
  name                = local.aks_cluster_identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

# 애플리케이션 서브넷에 노드와 로드 밸런서를 연결할 수 있게 허용
resource "azurerm_role_assignment" "aks_cluster_subnet" {
  scope                = var.private_app_subnet_id
  role_definition_name = "Network Contributor"
  principal_id         = azurerm_user_assigned_identity.aks_cluster.principal_id
  principal_type       = "ServicePrincipal" # Managed Identity 도 ServicePrincipal 로 적음
}

# 로드 밸런서에 고정 Public IP를 붙일 수 있게 허용
resource "azurerm_role_assignment" "aks_cluster_lb_public_ip" {
  scope                = var.lb_public_ip_id
  role_definition_name = "Network Contributor"
  principal_id         = azurerm_user_assigned_identity.aks_cluster.principal_id
  principal_type       = "ServicePrincipal"
}

# 노드에 노드용 Managed Identity를 연결할 수 있게 허용
resource "azurerm_role_assignment" "aks_cluster_node_identity" {
  scope                = azurerm_user_assigned_identity.aks_node.id
  role_definition_name = "Managed Identity Operator"
  principal_id         = azurerm_user_assigned_identity.aks_cluster.principal_id
  principal_type       = "ServicePrincipal"
}
