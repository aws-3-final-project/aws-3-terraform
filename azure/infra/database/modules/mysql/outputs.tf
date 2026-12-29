output "fqdn" {
  value      = azurerm_mysql_flexible_server.this.fqdn
  depends_on = [azurerm_mysql_flexible_server_configuration.mysql]
}

output "id" {
  value = azurerm_mysql_flexible_server.this.id
}
