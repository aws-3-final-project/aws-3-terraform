output "repository_urls" {
  description = "저장소 이름 = 이미지 주소 (<레지스트리>.azurecr.io/<이름>)"
  value       = { for name in var.repository_names : name => "${azurerm_container_registry.this.login_server}/${name}" }
}

output "id" {
  description = "레지스트리 ID (AKS 에 AcrPull 역할을 줄 때 사용)"
  value       = azurerm_container_registry.this.id
}

output "login_server" {
  description = "레지스트리 주소 (<레지스트리>.azurecr.io)"
  value       = azurerm_container_registry.this.login_server
}
