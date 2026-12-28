# AKS 노드용 Managed Identity 생성
resource "azurerm_user_assigned_identity" "aks_node" {
  name                = local.aks_node_identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

# 노드가 ACR에서 이미지를 받을 수 있게 허용
resource "azurerm_role_assignment" "aks_node_acr" {
  scope                = var.acr_id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_user_assigned_identity.aks_node.principal_id
  principal_type       = "ServicePrincipal"
}
