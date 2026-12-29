output "mysql_fqdn" {
  description = "복원 작업과 WAS에서 사용할 사설 DNS 호스트명"
  value       = one(module.mysql[*].fqdn)
}

output "mysql_server_id" {
  value = one(module.mysql[*].id)
}
