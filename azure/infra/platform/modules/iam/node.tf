# AKS 노드용 Managed Identity 조회
#   azure-bootstrap/aks-identity.tf 에서 만듦. 리소스 그룹: AcrPull
data "azurerm_user_assigned_identity" "aks_node" {
  name                = local.aks_node_identity_name
  resource_group_name = var.resource_group_name
}
