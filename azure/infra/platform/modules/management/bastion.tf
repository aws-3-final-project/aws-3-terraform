# Bastion용 Public IP 생성
resource "azurerm_public_ip" "bastion" {
  name                = local.bastion_public_ip_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "Standard" # Bastion 은 Standard, Static 만 사용할 수 있음
  allocation_method   = "Static"
  zones               = ["1", "2", "3"] # 적지 않으면 영역 중복이 보장되지 않음

  tags = var.tags
}

# 내 PC 에서 관리 VM 으로 접속할 때 거치는 Bastion 생성
resource "azurerm_bastion_host" "this" {
  name                = local.bastion_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "Standard" # 터널링은 Standard 부터 사용할 수 있음
  tunneling_enabled   = true       # 내 PC 의 Azure CLI 로 SSH 접속

  ip_configuration {
    name                 = "bastion"
    subnet_id            = var.bastion_subnet_id
    public_ip_address_id = azurerm_public_ip.bastion.id
  }

  tags = var.tags
}
