# AKS 노드용 Managed Identity 생성
#   ACR 의 AcrPull 역할은 로컬에서 따로 부여함
resource "azurerm_user_assigned_identity" "aks_node" {
  name                = local.aks_node_identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}
