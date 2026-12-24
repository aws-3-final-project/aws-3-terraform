output "id" {
  description = "Key Vault 리소스 ID"
  value       = azurerm_key_vault.this.id
}

output "name" {
  description = "Key Vault 이름"
  value       = azurerm_key_vault.this.name
}

output "vault_uri" {
  description = "Key Vault 접근 URI"
  value       = azurerm_key_vault.this.vault_uri
}