resource "aws_iam_role" "was" {
  name               = local.was_role_name
  assume_role_policy = data.aws_iam_policy_document.was_assume_role.json

  tags = {
    Name = local.was_role_name
  }
}

resource "aws_iam_policy" "was_rds_connect" {
  count = length(data.aws_iam_policy_document.was_rds_connect)

  name   = "${var.namespace}-iampolicy-was-rds-connect"
  policy = data.aws_iam_policy_document.was_rds_connect[0].json
}

resource "aws_iam_role_policy_attachment" "was" {
  count = length(aws_iam_policy.was_rds_connect)

  role       = aws_iam_role.was.name
  policy_arn = aws_iam_policy.was_rds_connect[count.index].arn
}
