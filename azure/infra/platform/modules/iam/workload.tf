# Pod 용 Managed Identity 조회
#   Identity 와 역할은 azure-bootstrap 에서 만듦. Pod 연결은 modules/aks/pod_identity.tf

# External Secrets Operator: Key Vault 읽기
data "azurerm_user_assigned_identity" "external_secrets" {
  name                = local.external_secrets_identity_name
  resource_group_name = var.resource_group_name
}

# Grafana: Azure Monitor 조회
data "azurerm_user_assigned_identity" "grafana" {
  name                = local.grafana_identity_name
  resource_group_name = var.resource_group_name
}

# WAS: MySQL 에 Entra ID 토큰으로 접속 (Azure 역할 없음, 권한은 MySQL 안에서 부여)
data "azurerm_user_assigned_identity" "was" {
  name                = local.was_identity_name
  resource_group_name = var.resource_group_name
}
