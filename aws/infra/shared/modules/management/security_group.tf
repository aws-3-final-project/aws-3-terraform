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

# 관리 인스턴스의 Kubernetes API 접근 허용 (보안 그룹은 platform 에서 생성)
resource "aws_vpc_security_group_ingress_rule" "eks_api" {
  security_group_id            = var.eks_api_security_group_id
  referenced_security_group_id = aws_security_group.this.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
}
