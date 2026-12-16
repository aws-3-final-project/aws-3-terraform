resource "aws_security_group" "vpce" {
  name        = "${var.namespace}-sg-vpce"
  description = "Security group for VPC interface endpoints"
  vpc_id      = aws_vpc.this.id

  tags = {
    Name = "${var.namespace}-sg-vpce"
  }
}

resource "aws_vpc_security_group_ingress_rule" "vpce_https" {
  for_each = local.private_app_subnets

  security_group_id = aws_security_group.vpce.id
  cidr_ipv4         = each.value.cidr_block
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
  description       = "Allow HTTPS from ${each.key}"
}
