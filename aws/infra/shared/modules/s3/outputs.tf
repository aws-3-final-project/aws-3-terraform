output "log_bucket_name" {
  description = "로그 저장 버킷 이름"
  value       = aws_s3_bucket.log.bucket
}
