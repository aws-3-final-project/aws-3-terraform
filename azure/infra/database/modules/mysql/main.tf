resource "azurerm_mysql_flexible_server" "this" {
  name                  = var.name
  location              = var.location
  resource_group_name   = var.resource_group_name
  version               = "8.4"
  sku_name              = var.ha_enabled ? "GP_Standard_D2ds_v4" : "B_Standard_B2s"
  backup_retention_days = 7
  delegated_subnet_id   = var.delegated_subnet_id
  private_dns_zone_id   = var.private_dns_zone_id
  public_network_access = "Disabled"
  tags                  = var.tags

  # 덤프 및 binlog 복원 전용 관리자. 암호를 state에 저장하지 않는다.
  administrator_login               = "dradmin"
  administrator_password_wo         = var.admin_password
  administrator_password_wo_version = var.password_version

  storage {
    size_gb           = 32
    auto_grow_enabled = true
  }

  dynamic "high_availability" {
    for_each = var.ha_enabled ? [1] : []
    content {
      mode = "ZoneRedundant"
    }
  }

}

# 스키마와 테이블은 원본 덤프에서 복원한다.
resource "azurerm_mysql_flexible_server_configuration" "mysql" {
  for_each = {
    character_set_server     = "utf8mb4"
    collation_server         = "utf8mb4_0900_ai_ci"
    time_zone                = "+00:00"
    require_secure_transport = "ON"
    local_infile             = var.restore_mode ? "ON" : "OFF"
  }

  name                = each.key
  value               = each.value
  resource_group_name = var.resource_group_name
  server_name         = azurerm_mysql_flexible_server.this.name
}
