# EKS 컨트롤 플레인용 IAM 역할 생성
resource "aws_iam_role" "eks_cluster" {
  name               = local.eks_cluster_role_name
  assume_role_policy = data.aws_iam_policy_document.eks_cluster_assume_role.json

  tags = {
    Name = local.eks_cluster_role_name
  }
}

# EKS 클러스터 역할에 AWS 관리형 정책 연결
resource "aws_iam_role_policy_attachment" "eks_cluster" {
  for_each = data.aws_iam_policy.eks_cluster

  role       = aws_iam_role.eks_cluster.name
  policy_arn = each.value.arn
}
