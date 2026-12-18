output "zone_id" {
  description = "Hosted Zone ID (ACM 검증, 레코드 생성에 사용)"
  value       = aws_route53_zone.this.zone_id
}

output "name_servers" {
  description = "가비아에 등록할 NS 4개"
  value       = aws_route53_zone.this.name_servers
}
