# network 스택에서 MySQL 전용 위임 서브넷과 NSG를 준비한다.
# platform state와 독립적으로 DB를 먼저 복원할 수 있다.
locals {
  network = var.dr_enabled ? data.terraform_remote_state.network[0].outputs : null
}

module "mysql" {
  count  = var.dr_enabled ? 1 : 0
  source = "./modules/mysql"

  name                = "${local.namespace}-mysql"
  resource_group_name = data.azurerm_resource_group.this[0].name
  location            = "koreacentral" # VNet과 동일한 리전
  private_dns_zone_id = local.network.mysql_private_dns_zone_id
  delegated_subnet_id = local.network.private_db_subnet_id
  admin_password      = jsondecode(ephemeral.azurerm_key_vault_secret.mysql[0].value).password
  password_version    = var.mysql_password_version
  ha_enabled          = var.mysql_ha_enabled
  restore_mode        = var.mysql_restore_mode

  # Entra ID 인증
  identity_id           = data.azurerm_user_assigned_identity.mysql[0].id
  entra_admin_login     = var.mysql_entra_admin.login
  entra_admin_object_id = var.mysql_entra_admin.object_id
  tenant_id             = data.azurerm_client_config.current.tenant_id

  tags = local.tags
}
