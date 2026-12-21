# External Secrets Operator 가 읽을 Secret ARN 목록
output "app_secret_arns" {
  description = "앱 비밀 값 Secret ARN (External Secrets Operator 읽기 대상)"
  value = [
    aws_secretsmanager_secret.was_keys.arn,
    aws_secretsmanager_secret.redis_auth.arn,
  ]
}

output "was_keys_secret_name" {
  description = "WAS 암호화 키 Secret 이름"
  value       = aws_secretsmanager_secret.was_keys.name
}

output "redis_auth_secret_name" {
  description = "Redis 비밀번호 Secret 이름"
  value       = aws_secretsmanager_secret.redis_auth.name
}
