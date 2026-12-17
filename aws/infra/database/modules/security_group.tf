# RDS Security Group
resource "aws_security_group" "rds" {
  name        = "${var.namespace}-sg-rds"
  description = "RDS Security Group"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.namespace}-sg-rds"
  }
}

# RDS Proxy Security Group
resource "aws_security_group" "rds-proxy" {
  name        = "${var.namespace}-sg-rds-proxy"
  description = "RDS Proxy Security Group"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.namespace}-sg-rds-proxy"
  }
}

# App Subnet CIDR에서 RDS Proxy 접근 허용
resource "aws_vpc_security_group_ingress_rule" "proxy_ingress" {
  for_each = toset(var.private_app_subnet_cidrs)

  security_group_id = aws_security_group.rds-proxy.id
  ip_protocol       = "tcp"
  cidr_ipv4         = each.value
  from_port         = local.port
  to_port           = local.port
  description       = "Allow MySQL from app subnet"
}

# RDS Proxy -> RDS (Outbound)
resource "aws_vpc_security_group_egress_rule" "proxy_egress" {
  security_group_id            = aws_security_group.rds-proxy.id
  referenced_security_group_id = aws_security_group.rds.id
  ip_protocol                  = "tcp"
  from_port                    = local.port
  to_port                      = local.port
  description                  = "Allow MySQL to RDS"
}

# RDS Proxy -> RDS (Inbound)
resource "aws_vpc_security_group_ingress_rule" "rds_ingress" {
  security_group_id            = aws_security_group.rds.id
  referenced_security_group_id = aws_security_group.rds-proxy.id
  ip_protocol                  = "tcp"
  from_port                    = local.port
  to_port                      = local.port
  description                  = "Allow MySQL from RDS Proxy"
}

# Management EC2 -> RDS
resource "aws_vpc_security_group_ingress_rule" "rds_from_management" {
  security_group_id            = aws_security_group.rds.id
  referenced_security_group_id = var.management_sg_id
  ip_protocol                  = "tcp"
  from_port                    = local.port
  to_port                      = local.port
  description                  = "Allow MySQL from management EC2"
}