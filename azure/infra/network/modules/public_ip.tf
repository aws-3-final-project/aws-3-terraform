# 사용자 요청을 받는 로드 밸런서용 Public IP 생성
#   AKS 가 만드는 로드 밸런서는 Standard 라서 StandardV2 를 쓸 수 없음
resource "azurerm_public_ip" "lb" {
  name                = "${var.namespace}-pip-lb"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "Standard"
  allocation_method   = "Static"
  zones               = ["1", "2", "3"] # 적지 않으면 영역 중복이 보장되지 않음

  tags = var.tags
}

# 아웃바운드 통신용 Public IP 생성
#   StandardV2 NAT Gateway 에는 StandardV2 Public IP 만 붙일 수 있음
resource "azurerm_public_ip" "nat" {
  name                = "${var.namespace}-pip-nat"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "StandardV2"
  allocation_method   = "Static"

  tags = var.tags
}
