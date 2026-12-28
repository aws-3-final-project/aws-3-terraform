# 네트워크 리소스를 배치할 VNet 생성
resource "azurerm_virtual_network" "this" {
  name                = "${var.namespace}-vnet"
  resource_group_name = var.resource_group_name
  location            = var.location
  address_space       = [local.vnet_cidr]

  tags = var.tags
}
