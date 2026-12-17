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
  cluster_name  = aws_eks_cluster.this.name
  principal_arn = var.management_role_arn
  type          = "STANDARD"
}

# 관리 인스턴스에 클러스터 전체 관리 권한 부여
resource "aws_eks_access_policy_association" "management" {
  cluster_name  = aws_eks_cluster.this.name
  principal_arn = aws_eks_access_entry.management.principal_arn
  policy_arn    = local.cluster_admin_policy_arn

  access_scope {
    type = "cluster"
  }
}

moved {
  from = aws_eks_access_entry.management[0]
  to   = aws_eks_access_entry.management
}

moved {
  from = aws_eks_access_policy_association.management[0]
  to   = aws_eks_access_policy_association.management
}

# Platform Admin 역할을 클러스터 접근 주체로 등록
resource "aws_eks_access_entry" "platform_admin" {
  cluster_name  = aws_eks_cluster.this.name
  principal_arn = var.platform_admin_role_arn
  type          = "STANDARD"
}

# Platform Admin 역할에 클러스터 전체 관리 권한 부여
resource "aws_eks_access_policy_association" "platform_admin" {
  cluster_name  = aws_eks_cluster.this.name
  principal_arn = aws_eks_access_entry.platform_admin.principal_arn
  policy_arn    = local.cluster_admin_policy_arn

  access_scope {
    type = "cluster"
  }
}

# Platform Admin IAM 사용자를 클러스터 접근 주체로 등록
resource "aws_eks_access_entry" "platform_admin_user" {
  cluster_name  = aws_eks_cluster.this.name
  principal_arn = var.platform_admin_user_arn
  type          = "STANDARD"
}

# Platform Admin IAM 사용자에 클러스터 전체 관리 권한 부여
resource "aws_eks_access_policy_association" "platform_admin_user" {
  cluster_name  = aws_eks_cluster.this.name
  principal_arn = aws_eks_access_entry.platform_admin_user.principal_arn
  policy_arn    = local.cluster_admin_policy_arn

  access_scope {
    type = "cluster"
  }
}
