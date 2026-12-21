output "certificate_arn" {
  description = "검증 완료된 인증서 ARN (NLB TLS 리스너에 사용)"
  value       = aws_acm_certificate_validation.this.certificate_arn
}
