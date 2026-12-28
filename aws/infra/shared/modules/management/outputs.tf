output "instance_id" {
  description = "Management EC2 인스턴스 ID"
  value       = aws_instance.this.id
}
