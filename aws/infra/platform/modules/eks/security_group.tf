# Kubernetes 프라이빗 API용 보안 그룹 생성
resource "aws_security_group" "eks_api" {
  name        = local.api_security_group_name
  description = "Security group for the EKS private API"
  vpc_id      = var.vpc_id

  tags = {
    Name = local.api_security_group_name
  }
}

# EKS 워커 노드용 보안 그룹 생성
resource "aws_security_group" "eks_node" {
  name        = local.node_security_group_name
  description = "Security group for EKS worker nodes"
  vpc_id      = var.vpc_id

  tags = {
    Name = local.node_security_group_name
  }
}

# 워커 노드의 Kubernetes API 접근 허용
resource "aws_vpc_security_group_ingress_rule" "api_from_node" {
  security_group_id            = aws_security_group.eks_api.id
  referenced_security_group_id = aws_security_group.eks_node.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
}

# 관리 인스턴스의 Kubernetes API 접근 허용
resource "aws_vpc_security_group_ingress_rule" "api_from_management" {
  security_group_id            = aws_security_group.eks_api.id
  referenced_security_group_id = var.management_security_group_id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
}

# 같은 노드 보안 그룹을 사용하는 노드와 파드 간 통신 허용
resource "aws_vpc_security_group_ingress_rule" "node_from_node" {
  security_group_id            = aws_security_group.eks_node.id
  referenced_security_group_id = aws_security_group.eks_node.id
  ip_protocol                  = "-1"
}

# 컨트롤 플레인의 Kubelet 접근 허용
resource "aws_vpc_security_group_ingress_rule" "node_kubelet_from_cluster" {
  security_group_id            = aws_security_group.eks_node.id
  referenced_security_group_id = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
  ip_protocol                  = "tcp"
  from_port                    = 10250
  to_port                      = 10250
}

# 컨트롤 플레인의 HTTPS 웹훅 접근 허용
resource "aws_vpc_security_group_ingress_rule" "node_webhook_from_cluster" {
  security_group_id            = aws_security_group.eks_node.id
  referenced_security_group_id = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
}

# 노드의 IPv4 아웃바운드 통신 허용
resource "aws_vpc_security_group_egress_rule" "node_ipv4" {
  security_group_id = aws_security_group.eks_node.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

moved {
  from = aws_vpc_security_group_ingress_rule.api_from_management[0]
  to   = aws_vpc_security_group_ingress_rule.api_from_management
}
