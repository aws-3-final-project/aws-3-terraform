output "acr_repository_urls" {
  description = "앱 이미지 주소 (AKS 배포의 image.repository)"
  value       = module.acr.repository_urls
}

output "acr_id" {
  description = "ACR ID (platform 에서 AKS 에 AcrPull 역할을 줄 때 사용)"
  value       = module.acr.id
}

output "acr_login_server" {
  description = "ACR 주소 (앱 CI 의 docker login)"
  value       = module.acr.login_server
}

output "key_vault_id" {
  description = "Key Vault ID (platform 에서 External Secrets 에 읽기 역할을 줄 때 사용)"
  value       = module.key_vault.id
}
