# WAS Pod의 MySQL 접속용 Managed Identity 생성
#   역할은 없음. MySQL 에 이 Identity 를 사용자로 등록해서 접속함
resource "azurerm_user_assigned_identity" "was" {
  name                = local.was_identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

# Grafana Pod의 Azure Monitor 조회용 Managed Identity 생성
resource "azurerm_user_assigned_identity" "grafana" {
  name                = local.grafana_identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

# Grafana가 리소스 그룹의 지표를 조회할 수 있게 허용
resource "azurerm_role_assignment" "grafana" {
  scope                = var.resource_group_id
  role_definition_name = "Monitoring Reader"
  principal_id         = azurerm_user_assigned_identity.grafana.principal_id
  principal_type       = "ServicePrincipal"
}

# External Secrets Operator Pod의 Key Vault 읽기용 Managed Identity 생성
resource "azurerm_user_assigned_identity" "external_secrets" {
  name                = local.external_secrets_identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

# External Secrets Operator가 Key Vault의 Secret을 읽을 수 있게 허용
resource "azurerm_role_assignment" "external_secrets" {
  scope                = var.key_vault_id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.external_secrets.principal_id
  principal_type       = "ServicePrincipal"
}

# Loki Pod의 로그 저장용 Managed Identity 생성
#   역할은 로그용 Storage 를 만들 때 부여
resource "azurerm_user_assigned_identity" "loki" {
  name                = local.loki_identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

# cert-manager Pod의 DNS 인증용 Managed Identity 생성
#   역할은 acme DNS Zone 을 만든 뒤 부여
resource "azurerm_user_assigned_identity" "cert_manager" {
  name                = local.cert_manager_identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

# DB 복원 Job의 덤프 읽기용 Managed Identity 생성
#   역할은 덤프용 Storage 를 만들 때 부여
resource "azurerm_user_assigned_identity" "db_restore" {
  name                = local.db_restore_identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}
