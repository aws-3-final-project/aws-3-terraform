output "dr_bucket_name" {
  description = "DR 데이터 저장 버킷 이름"
  value       = aws_s3_bucket.dr.bucket
}

output "dr_bucket_arn" {
  description = "DR 데이터 저장 버킷 ARN"
  value       = aws_s3_bucket.dr.arn
}
