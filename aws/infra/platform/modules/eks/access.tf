# Platform 관리자 IAM 역할을 클러스터 접근 주체로 등록
resource "aws_eks_access_entry" "platform_admin" {
  for_each = var.eks_access_admin_principals

  cluster_name  = aws_eks_cluster.this.name
  principal_arn = each.value
  type          = "STANDARD"
}

# Platform 관리자에게 클러스터 전체 관리 권한 부여
resource "aws_eks_access_policy_association" "platform_admin" {
  for_each = aws_eks_access_entry.platform_admin

  cluster_name  = aws_eks_cluster.this.name
  principal_arn = each.value.principal_arn
  policy_arn    = local.cluster_admin_policy_arn

  access_scope {
    type = "cluster"
  }
}

# Custom NodeClass의 노드 IAM 역할을 클러스터에 등록
resource "aws_eks_access_entry" "node" {
  cluster_name  = aws_eks_cluster.this.name
  principal_arn = var.eks_node_role_arn
  type          = "EC2"
}

# Auto Mode 노드의 클러스터 가입에 필요한 권한 부여
resource "aws_eks_access_policy_association" "node" {
  cluster_name  = aws_eks_cluster.this.name
  principal_arn = aws_eks_access_entry.node.principal_arn
  policy_arn    = local.auto_node_policy_arn

  access_scope {
    type = "cluster"
  }
}

# 관리 인스턴스 IAM 역할을 클러스터 접근 주체로 등록
resource "aws_eks_access_entry" "management" {
  count = var.management_role_arn != null ? 1 : 0

  cluster_name  = aws_eks_cluster.this.name
  principal_arn = var.management_role_arn
  type          = "STANDARD"
}

# 관리 인스턴스에 클러스터 전체 관리 권한 부여
resource "aws_eks_access_policy_association" "management" {
  count = length(aws_eks_access_entry.management)

  cluster_name  = aws_eks_cluster.this.name
  principal_arn = aws_eks_access_entry.management[count.index].principal_arn
  policy_arn    = local.cluster_admin_policy_arn

  access_scope {
    type = "cluster"
  }
}
