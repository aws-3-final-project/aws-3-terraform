output "repository_urls" {
  description = "저장소 이름 = 이미지 주소 (<계정ID>.dkr.ecr.<리전>.amazonaws.com/<이름>)"
  value       = { for name, repo in aws_ecr_repository.this : name => repo.repository_url }
}
