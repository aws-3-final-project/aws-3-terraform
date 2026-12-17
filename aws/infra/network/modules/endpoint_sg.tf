# 인터페이스 엔드포인트용 보안 그룹 생성
resource "aws_security_group" "vpce" {
  name        = "${var.namespace}-sg-vpce"
  description = "Security group for VPC interface endpoints"
  vpc_id      = aws_vpc.this.id

  tags = {
    Name = "${var.namespace}-sg-vpce"
  }
}

# 애플리케이션 서브넷에서 엔드포인트로의 HTTPS 접근 허용
resource "aws_vpc_security_group_ingress_rule" "vpce_https" {
  for_each = local.private_app_subnets

  security_group_id = aws_security_group.vpce.id
  cidr_ipv4         = each.value.cidr_block
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
  description       = "Allow HTTPS from ${each.key}"
}
