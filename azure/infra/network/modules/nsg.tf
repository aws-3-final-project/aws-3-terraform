# Azure 는 규칙이 없어도 VNet 안의 통신을 모두 허용함 (기본 규칙 AllowVnetInBound)
#   app 을 뺀 NSG 는 필요한 것만 허용하고 마지막에 deny-vnet 으로 막음

# 애플리케이션 서브넷용 NSG 생성
resource "azurerm_network_security_group" "private_app" {
  name                = "${var.namespace}-nsg-private-app"
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

# 인터넷에서 로드 밸런서를 거쳐 들어오는 HTTPS 허용
resource "azurerm_network_security_rule" "app_https" {
  name                        = "allow-https"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.private_app.name
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_address_prefix       = "Internet"
  source_port_range           = "*"
  destination_address_prefix  = "*"
  destination_port_range      = "443"
}

# Let's Encrypt HTTP-01 확인용 HTTP 허용
resource "azurerm_network_security_rule" "app_http" {
  name                        = "allow-http"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.private_app.name
  priority                    = 110
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_address_prefix       = "Internet"
  source_port_range           = "*"
  destination_address_prefix  = "*"
  destination_port_range      = "80"
}

# 데이터베이스 서브넷용 NSG 생성
resource "azurerm_network_security_group" "private_db" {
  name                = "${var.namespace}-nsg-private-db"
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

# 애플리케이션 서브넷에서 MySQL 접근 허용
resource "azurerm_network_security_rule" "db_mysql" {
  name                        = "allow-mysql-app"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.private_db.name
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_address_prefix       = local.private_app_subnet_cidr
  source_port_range           = "*"
  destination_address_prefix  = "*"
  destination_port_range      = "3306"
}

# 데이터베이스 서브넷 안의 통신 허용 (MySQL 고가용성 구성)
resource "azurerm_network_security_rule" "db_internal" {
  name                        = "allow-db-internal"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.private_db.name
  priority                    = 110
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_address_prefix       = local.private_db_subnet_cidr
  source_port_range           = "*"
  destination_address_prefix  = "*"
  destination_port_range      = "*"
}

# 위에서 허용하지 않은 VNet 내부 접근 차단
resource "azurerm_network_security_rule" "private_db_deny_vnet" {
  name                        = "deny-vnet"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.private_db.name
  priority                    = 4096
  direction                   = "Inbound"
  access                      = "Deny"
  protocol                    = "*"
  source_address_prefix       = "VirtualNetwork"
  source_port_range           = "*"
  destination_address_prefix  = "*"
  destination_port_range      = "*"
}

# Private Endpoint 서브넷용 NSG 생성
resource "azurerm_network_security_group" "private_endpoint" {
  name                = "${var.namespace}-nsg-private-endpoint"
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

# 애플리케이션 서브넷에서 엔드포인트로의 HTTPS 접근 허용
resource "azurerm_network_security_rule" "endpoint_https" {
  name                        = "allow-https-app"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.private_endpoint.name
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_address_prefix       = local.private_app_subnet_cidr
  source_port_range           = "*"
  destination_address_prefix  = "*"
  destination_port_range      = "443"
}

# 위에서 허용하지 않은 VNet 내부 접근 차단
resource "azurerm_network_security_rule" "private_endpoint_deny_vnet" {
  name                        = "deny-vnet"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.private_endpoint.name
  priority                    = 4096
  direction                   = "Inbound"
  access                      = "Deny"
  protocol                    = "*"
  source_address_prefix       = "VirtualNetwork"
  source_port_range           = "*"
  destination_address_prefix  = "*"
  destination_port_range      = "*"
}

# 관리 서브넷용 NSG 생성
resource "azurerm_network_security_group" "private_mgmt" {
  name                = "${var.namespace}-nsg-private-mgmt"
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

# Bastion에서 관리 VM으로의 SSH 접근 허용
resource "azurerm_network_security_rule" "mgmt_ssh" {
  name                        = "allow-ssh-bastion"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.private_mgmt.name
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_address_prefix       = local.bastion_subnet_cidr
  source_port_range           = "*"
  destination_address_prefix  = "*"
  destination_port_range      = "22"
}

# 위에서 허용하지 않은 VNet 내부 접근 차단
resource "azurerm_network_security_rule" "private_mgmt_deny_vnet" {
  name                        = "deny-vnet"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.private_mgmt.name
  priority                    = 4096
  direction                   = "Inbound"
  access                      = "Deny"
  protocol                    = "*"
  source_address_prefix       = "VirtualNetwork"
  source_port_range           = "*"
  destination_address_prefix  = "*"
  destination_port_range      = "*"
}

# 애플리케이션 서브넷에 NSG 연결
resource "azurerm_subnet_network_security_group_association" "private_app" {
  subnet_id                 = azurerm_subnet.private_app.id
  network_security_group_id = azurerm_network_security_group.private_app.id
}

# 데이터베이스 서브넷에 NSG 연결
resource "azurerm_subnet_network_security_group_association" "private_db" {
  subnet_id                 = azurerm_subnet.private_db.id
  network_security_group_id = azurerm_network_security_group.private_db.id
}

# Private Endpoint 서브넷에 NSG 연결
resource "azurerm_subnet_network_security_group_association" "private_endpoint" {
  subnet_id                 = azurerm_subnet.private_endpoint.id
  network_security_group_id = azurerm_network_security_group.private_endpoint.id
}

# 관리 서브넷에 NSG 연결
resource "azurerm_subnet_network_security_group_association" "private_mgmt" {
  subnet_id                 = azurerm_subnet.private_mgmt.id
  network_security_group_id = azurerm_network_security_group.private_mgmt.id
}
