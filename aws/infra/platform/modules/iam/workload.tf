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

# Grafana 파드의 Pod Identity용 IAM 역할 생성
resource "aws_iam_role" "grafana" {
  name               = local.grafana_role_name
  assume_role_policy = data.aws_iam_policy_document.grafana_assume_role.json

  tags = {
    Name = local.grafana_role_name
  }
}

# Grafana의 CloudWatch 읽기 전용 정책 생성
resource "aws_iam_policy" "grafana_cloudwatch_read" {
  name   = "${var.namespace}-iampolicy-grafana-cloudwatch-read"
  policy = data.aws_iam_policy_document.grafana_cloudwatch_read.json
}

# Grafana 역할에 CloudWatch 읽기 정책 연결
resource "aws_iam_role_policy_attachment" "grafana" {
  role       = aws_iam_role.grafana.name
  policy_arn = aws_iam_policy.grafana_cloudwatch_read.arn
}

# External Secrets Operator 파드의 Pod Identity용 IAM 역할 생성
resource "aws_iam_role" "external_secrets" {
  name               = local.external_secrets_role_name
  assume_role_policy = data.aws_iam_policy_document.external_secrets_assume_role.json

  tags = {
    Name = local.external_secrets_role_name
  }
}

# 앱 Secret(was-keys · redis-auth · grafana-admin · alertmanager-slack)과 RDS 관리형 Secret 만 읽는 정책 생성
resource "aws_iam_policy" "external_secrets_read" {
  name   = "${var.namespace}-iampolicy-external-secrets-read"
  policy = data.aws_iam_policy_document.external_secrets_read.json
}

# External Secrets 역할에 Secret 읽기 정책 연결
resource "aws_iam_role_policy_attachment" "external_secrets" {
  role       = aws_iam_role.external_secrets.name
  policy_arn = aws_iam_policy.external_secrets_read.arn
}

# Loki 파드의 Pod Identity용 IAM 역할 생성
resource "aws_iam_role" "loki" {
  name               = local.loki_role_name
  assume_role_policy = data.aws_iam_policy_document.loki_assume_role.json

  tags = {
    Name = local.loki_role_name
  }
}

# Loki의 로그 버킷 접근 정책 생성
resource "aws_iam_policy" "loki_s3" {
  name   = "${var.namespace}-iampolicy-loki-s3"
  policy = data.aws_iam_policy_document.loki_s3.json
}

# Loki 역할에 로그 버킷 접근 정책 연결
resource "aws_iam_role_policy_attachment" "loki" {
  role       = aws_iam_role.loki.name
  policy_arn = aws_iam_policy.loki_s3.arn
}
