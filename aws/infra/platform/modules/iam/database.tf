# RDS Proxy용 IAM 역할 생성
resource "aws_iam_role" "rds_proxy" {
  name               = local.rds_proxy_role_name
  assume_role_policy = data.aws_iam_policy_document.rds_proxy_assume_role.json

  tags = {
    Name = local.rds_proxy_role_name
  }
}

# RDS Proxy의 시크릿 접근 정책 생성
resource "aws_iam_policy" "rds_proxy_secrets" {
  count = length(data.aws_iam_policy_document.rds_proxy_secrets)

  name   = "${var.namespace}-iampolicy-rds-proxy-secrets"
  policy = data.aws_iam_policy_document.rds_proxy_secrets[0].json
}

# RDS Proxy 역할에 시크릿 접근 정책 연결
resource "aws_iam_role_policy_attachment" "rds_proxy" {
  count = length(aws_iam_policy.rds_proxy_secrets)

  role       = aws_iam_role.rds_proxy.name
  policy_arn = aws_iam_policy.rds_proxy_secrets[count.index].arn
}

# RDS Enhanced Monitoring용 IAM 역할 생성
resource "aws_iam_role" "rds_monitoring" {
  name               = local.rds_monitoring_role_name
  assume_role_policy = data.aws_iam_policy_document.rds_monitoring_assume_role.json

  tags = {
    Name = local.rds_monitoring_role_name
  }
}

# RDS 모니터링 역할에 AWS 관리형 정책 연결
resource "aws_iam_role_policy_attachment" "rds_monitoring" {
  role       = aws_iam_role.rds_monitoring.name
  policy_arn = data.aws_iam_policy.rds_monitoring.arn
}
