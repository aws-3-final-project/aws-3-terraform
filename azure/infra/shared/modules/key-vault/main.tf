# 현재 Terraform이 인증한 Azure 클라이언트 정보 조회
data "azurerm_client_config" "current" {}

# Key Vault 생성
resource "azurerm_key_vault" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = var.sku

  # Key Vault 접근 정책 설정
  rbac_authorization_enabled = true

  # 삭제된 Key Vault 및 Secret 복구 기간
  soft_delete_retention_days = 7

  # 보존 기간 내 영구 삭제
  purge_protection_enabled = false

  tags = var.tags

  lifecycle {
    prevent_destroy = false
  }
}