# 프라이빗 서브넷의 아웃바운드 통신을 위한 NAT Gateway 생성
#   StandardV2 는 모든 가용 영역에 걸쳐 만들어지므로 zones 를 적지 않음
resource "azurerm_nat_gateway" "this" {
  name                = "${var.namespace}-nat"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku_name            = "StandardV2"

  tags = var.tags
}

# NAT Gateway에 Public IP 연결
resource "azurerm_nat_gateway_public_ip_association" "this" {
  nat_gateway_id       = azurerm_nat_gateway.this.id
  public_ip_address_id = azurerm_public_ip.nat.id
}

# 애플리케이션 서브넷에 NAT Gateway 연결
resource "azurerm_subnet_nat_gateway_association" "private_app" {
  subnet_id      = azurerm_subnet.private_app.id
  nat_gateway_id = azurerm_nat_gateway.this.id
}

# 관리 서브넷에 NAT Gateway 연결
resource "azurerm_subnet_nat_gateway_association" "private_mgmt" {
  subnet_id      = azurerm_subnet.private_mgmt.id
  nat_gateway_id = azurerm_nat_gateway.this.id
}
