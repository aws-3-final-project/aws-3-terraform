# network: VNet, 서브넷, 라우팅, NAT Gateway
#   platform, database 가 읽을 값은 outputs.tf 로 내보냄

module "network" {
  source = "./modules"

  namespace           = local.namespace
  resource_group_name = data.azurerm_resource_group.this.name
  location            = "koreacentral" # 리소스 그룹의 Region 과 달라도 됨

  tags = local.tags
}
