# 평시에는 network state가 없어도 된다.
data "terraform_remote_state" "network" {
  count   = var.dr_enabled ? 1 : 0
  backend = "azurerm"

  config = {
    storage_account_name = var.state_storage_account_name
    container_name       = "tfstate"
    key                  = "aws-3-terraform/prod/network/terraform.tfstate"
    use_azuread_auth     = true
  }
}

# network와 같은 기존 리소스 그룹을 DR 활성화 시에만 조회한다.
data "azurerm_resource_group" "this" {
  count = var.dr_enabled ? 1 : 0
  name  = "${local.org}-${local.project}-rg"
}

# shared 스택의 기존 금고. 평상시에는 금고와 시크릿을 조회하지 않는다.
data "azurerm_key_vault" "dr" {
  count               = var.dr_enabled ? 1 : 0
  name                = "${replace(local.namespace, "-", "")}kv"
  resource_group_name = data.azurerm_resource_group.this[0].name
}

# AWS Secrets Manager의 JSON 백업을 plan 파일과 state에 저장하지 않는다.
ephemeral "azurerm_key_vault_secret" "mysql" {
  count        = var.dr_enabled ? 1 : 0
  name         = var.mysql_admin_secret_name
  key_vault_id = data.azurerm_key_vault.dr[0].id
}

# MySQL 서버가 Entra ID 로그인을 처리할 때 쓰는 Managed Identity. Graph 권한과 함께 azure-bootstrap 에서 만든다.
data "azurerm_user_assigned_identity" "mysql" {
  count               = var.dr_enabled ? 1 : 0
  name                = "${local.namespace}-mysql"
  resource_group_name = data.azurerm_resource_group.this[0].name
}

# Entra ID 관리자를 등록할 테넌트
data "azurerm_client_config" "current" {}
