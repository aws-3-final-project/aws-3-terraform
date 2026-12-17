resource "aws_iam_role" "eks_cluster" {
  name               = local.eks_cluster_role_name
  assume_role_policy = data.aws_iam_policy_document.eks_cluster_assume_role.json

  tags = {
    Name = local.eks_cluster_role_name
  }
}

resource "aws_iam_role_policy_attachment" "eks_cluster" {
  for_each = data.aws_iam_policy.eks_cluster

  role       = aws_iam_role.eks_cluster.name
  policy_arn = each.value.arn
}
