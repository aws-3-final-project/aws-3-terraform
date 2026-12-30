# RDS Security Group
resource "aws_security_group" "rds" {
  name        = "${var.namespace}-sg-rds"
  description = "RDS Security Group"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.namespace}-sg-rds"
  }
}

# App Subnet CIDR에서 RDS 접근 허용
resource "aws_vpc_security_group_ingress_rule" "rds_app_ingress" {
  for_each = toset(var.private_app_subnet_cidrs)

  security_group_id = aws_security_group.rds.id
  ip_protocol       = "tcp"
  cidr_ipv4         = each.value
  from_port         = local.port
  to_port           = local.port
  description       = "Allow MySQL from app subnet"
}
