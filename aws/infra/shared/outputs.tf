output "ecr_repository_urls" {
  description = "앱 이미지 주소 (aws-3-deploy 의 image.repository)"
  value       = module.ecr.repository_urls
}

output "route53_zone_id" {
  description = "Hosted Zone ID"
  value       = module.route53.zone_id
}

output "route53_name_servers" {
  description = "가비아 네임서버에 등록할 NS 4개"
  value       = module.route53.name_servers
}

output "acm_certificate_arn" {
  description = "NLB TLS 리스너에 쓸 ACM 인증서 ARN (aws-3-deploy 의 Gateway 설정)"
  value       = module.acm.certificate_arn
}

output "secret_names" {
  description = "앱 Secret 이름 (값은 CLI 로 넣는다: aws-3-deploy README)"
  value       = module.secrets.secret_names
}

output "loki_bucket_name" {
  description = "Loki 로그 저장 버킷 이름 (aws-3-deploy 의 Loki 설정)"
  value       = module.s3.loki_bucket_name
}
