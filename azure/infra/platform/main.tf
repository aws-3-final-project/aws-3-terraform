# platform: AKS, Managed Identity
#   modules/<이름> 에 모듈로 만들고 여기서 불러씀
#   네트워크 값은 datasources.tf 로 읽음. database state 는 참조하지 않음

module "iam" {
  source = "./modules/iam"

  namespace           = local.namespace
  resource_group_name = data.azurerm_resource_group.this.name
  resource_group_id   = data.azurerm_resource_group.this.id
  location            = "koreacentral" # 리소스 그룹의 Region 과 달라도 됨

  # Network
  private_app_subnet_id = data.terraform_remote_state.network.outputs.private_app_subnet_id
  lb_public_ip_id       = data.terraform_remote_state.network.outputs.lb_public_ip_id

  # Shared
  acr_id       = data.terraform_remote_state.shared.outputs.acr_id
  key_vault_id = data.terraform_remote_state.shared.outputs.key_vault_id

  tags = local.tags
}
