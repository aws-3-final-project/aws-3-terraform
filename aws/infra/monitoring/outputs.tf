output "log_bucket_name" {
  description = "로그 저장 버킷 이름 (aws-3-deploy 의 Loki 설정)"
  value       = module.s3.log_bucket_name
}
