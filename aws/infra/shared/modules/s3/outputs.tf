output "loki_bucket_name" {
  description = "Loki 로그 저장 버킷 이름"
  value       = aws_s3_bucket.loki.bucket
}
