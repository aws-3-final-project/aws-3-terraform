# 인바운드 규칙이 없는 관리 인스턴스 보안 그룹 생성
resource "aws_security_group" "this" {
  name        = local.security_group_name
  description = "Security group for the management instance"
  vpc_id      = var.vpc_id

  tags = {
    Name = local.security_group_name
  }
}

# 관리 인스턴스의 IPv4 아웃바운드 통신 허용
resource "aws_vpc_security_group_egress_rule" "ipv4" {
  security_group_id = aws_security_group.this.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
