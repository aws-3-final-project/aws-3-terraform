# AWS 와 달리 서브넷이 가용 영역에 묶이지 않아 용도별로 1개씩 만듦
#   default_outbound_access_enabled = false: NAT Gateway 없이 인터넷으로 나가는 Azure 기본 경로를 끔

# AKS용 프라이빗 애플리케이션 서브넷 생성
resource "azurerm_subnet" "private_app" {
  name                 = "${var.namespace}-subnet-private-app"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [local.private_app_subnet_cidr]

  default_outbound_access_enabled = false
}

# MySQL Flexible Server용 프라이빗 데이터베이스 서브넷 생성
resource "azurerm_subnet" "private_db" {
  name                 = "${var.namespace}-subnet-private-db"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [local.private_db_subnet_cidr]

  # azurerm 의 MySQL Flexible Server 예제와 같은 설정
  service_endpoint {
    service = "Microsoft.Storage"
  }

  # 위임하면 이 서브넷에는 MySQL Flexible Server 만 만들 수 있음
  delegation {
    name = "mysql"

    service_delegation {
      name    = "Microsoft.DBforMySQL/flexibleServers"
      actions = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
    }
  }
}

# ACR, Blob, Key Vault의 Private Endpoint용 서브넷 생성
resource "azurerm_subnet" "private_endpoint" {
  name                 = "${var.namespace}-subnet-private-endpoint"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [local.private_endpoint_subnet_cidr]

  default_outbound_access_enabled   = false
  private_endpoint_network_policies = "NetworkSecurityGroupEnabled" # 기본값(Disabled)이면 NSG 가 Private Endpoint 에 적용되지 않음
}

# 관리 VM용 프라이빗 서브넷 생성
resource "azurerm_subnet" "private_mgmt" {
  name                 = "${var.namespace}-subnet-private-mgmt"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [local.private_mgmt_subnet_cidr]

  default_outbound_access_enabled = false
}

# Azure Bastion용 서브넷 생성
resource "azurerm_subnet" "bastion" {
  name                 = "AzureBastionSubnet" # Azure 가 정한 이름이라 바꿀 수 없음
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [local.bastion_subnet_cidr]
}
