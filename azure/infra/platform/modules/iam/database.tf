# MySQL의 Entra ID 사용자 확인용 Managed Identity 생성
#   Entra ID 조회 권한은 Entra 관리자가 따로 승인해야 함 (여기서 부여하지 않음)
resource "azurerm_user_assigned_identity" "mysql" {
  name                = local.mysql_identity_name
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}
