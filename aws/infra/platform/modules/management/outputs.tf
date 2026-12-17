output "instance_id" {
  description = "Management EC2 인스턴스 ID"
  value       = aws_instance.this.id
}

output "private_ip" {
  description = "Management EC2의 프라이빗 IPv4 주소"
  value       = aws_instance.this.private_ip
}

output "security_group_id" {
  description = "Management EC2 보안 그룹 ID"
  value       = aws_security_group.this.id
}
