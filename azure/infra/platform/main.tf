# platform: AKS, Managed Identity
#   modules/<이름> 에 모듈로 만들고 여기서 불러씀 (AKS 는 aks.tf)
#   네트워크 값은 datasources.tf 로 읽음. database state 는 참조하지 않음

module "iam" {
  source = "./modules/iam"

  namespace           = local.namespace
  resource_group_name = data.azurerm_resource_group.this.name
  location            = "koreacentral" # 리소스 그룹의 Region 과 달라도 됨

  tags = local.tags
}
