# 리소스 그룹은 수동으로 만들어 둔 것을 읽기만 함
data "azurerm_resource_group" "this" {
  name = "${local.org}-${local.project}-rg"
}
