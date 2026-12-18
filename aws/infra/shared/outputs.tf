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
