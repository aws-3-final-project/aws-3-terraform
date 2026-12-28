# VNet 안에서 MySQL, ACR, Blob, Key Vault 주소를 프라이빗 IP로 찾기 위한 Private DNS Zone 생성
resource "azurerm_private_dns_zone" "this" {
  for_each = local.private_dns_zones

  name                = each.value
  resource_group_name = var.resource_group_name

  tags = var.tags
}

# Private DNS Zone을 VNet에 연결 (연결해야 VNet 안에서 조회됨)
resource "azurerm_private_dns_zone_virtual_network_link" "this" {
  for_each = local.private_dns_zones

  name                = "${var.namespace}-dns-link-${each.key}"
  private_dns_zone_id = azurerm_private_dns_zone.this[each.key].id
  virtual_network_id  = azurerm_virtual_network.this.id

  tags = var.tags
}
