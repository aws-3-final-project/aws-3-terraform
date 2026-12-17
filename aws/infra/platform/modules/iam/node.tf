resource "aws_iam_role" "eks_node" {
  name               = local.eks_node_role_name
  assume_role_policy = data.aws_iam_policy_document.eks_node_assume_role.json

  tags = {
    Name = local.eks_node_role_name
  }
}

resource "aws_iam_role_policy_attachment" "eks_node" {
  for_each = data.aws_iam_policy.eks_node

  role       = aws_iam_role.eks_node.name
  policy_arn = each.value.arn
}
