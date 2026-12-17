# WAS 파드의 Pod Identity용 IAM 역할 생성
resource "aws_iam_role" "was" {
  name               = local.was_role_name
  assume_role_policy = data.aws_iam_policy_document.was_assume_role.json

  tags = {
    Name = local.was_role_name
  }
}

# WAS의 RDS Proxy 접속 정책 생성
resource "aws_iam_policy" "was_rds_connect" {
  count = length(data.aws_iam_policy_document.was_rds_connect)

  name   = "${var.namespace}-iampolicy-was-rds-connect"
  policy = data.aws_iam_policy_document.was_rds_connect[0].json
}

# WAS 역할에 RDS Proxy 접속 정책 연결
resource "aws_iam_role_policy_attachment" "was" {
  count = length(aws_iam_policy.was_rds_connect)

  role       = aws_iam_role.was.name
  policy_arn = aws_iam_policy.was_rds_connect[count.index].arn
}
