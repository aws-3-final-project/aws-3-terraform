output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.this.id
}

output "private_app_subnet_ids" {
  description = "Private Application Subnet ID 목록"
  value       = [for subnet in aws_subnet.private_app : subnet.id]
}

output "private_app_subnet_ids_by_az" {
  description = "가용 영역을 키로 하는 Private Application Subnet ID 맵"
  value       = { for subnet in aws_subnet.private_app : subnet.availability_zone => subnet.id }
}

output "private_app_subnet_cidrs" {
  description = "Private Application Subnet CIDR 목록"
  value       = [for subnet in aws_subnet.private_app : subnet.cidr_block]
}

output "private_db_subnet_ids" {
  description = "Private Database Subnet ID 목록"
  value       = [for subnet in aws_subnet.private_db : subnet.id]
}

output "endpoint_security_group_id" {
  description = "Interface VPC Endpoint용 보안 그룹 ID"
  value       = aws_security_group.vpce.id
}
