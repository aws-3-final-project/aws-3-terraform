output "ecr_repository_urls" {
  description = "앱 이미지 주소 (aws-3-deploy 의 image.repository)"
  value       = module.ecr.repository_urls
}
