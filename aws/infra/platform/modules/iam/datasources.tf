# EKS
data "aws_iam_policy_document" "eks_cluster_assume_role" {
  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole",
      "sts:TagSession",
    ]

    principals {
      type        = "Service"
      identifiers = ["eks.amazonaws.com"]
    }
  }
}

data "aws_iam_policy_document" "eks_node_assume_role" {
  statement {
    effect = "Allow"

    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

data "aws_iam_policy" "eks_cluster" {
  for_each = toset([
    "AmazonEKSClusterPolicy",
    "AmazonEKSComputePolicy",
    "AmazonEKSBlockStoragePolicyV2",
    "AmazonEKSLoadBalancingPolicy",
    "AmazonEKSNetworkingPolicy",
  ])

  name = each.key

  lifecycle {
    postcondition {
      condition     = can(regex("^arn:[^:]+:iam::aws:policy/", self.arn))
      error_message = "${each.key} 정책은 AWS 관리형 정책이어야 합니다."
    }
  }
}

data "aws_iam_policy" "eks_node" {
  for_each = toset([
    "AmazonEKSWorkerNodeMinimalPolicy",
    "AmazonEC2ContainerRegistryPullOnly",
  ])

  name = each.key

  lifecycle {
    postcondition {
      condition     = can(regex("^arn:[^:]+:iam::aws:policy/", self.arn))
      error_message = "${each.key} 정책은 AWS 관리형 정책이어야 합니다."
    }
  }
}

# Database
data "aws_iam_policy_document" "rds_monitoring_assume_role" {
  statement {
    effect = "Allow"

    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["monitoring.rds.amazonaws.com"]
    }
  }
}

data "aws_iam_policy" "rds_monitoring" {
  name = "AmazonRDSEnhancedMonitoringRole"

  lifecycle {
    postcondition {
      condition     = can(regex("^arn:[^:]+:iam::aws:policy/", self.arn))
      error_message = "AmazonRDSEnhancedMonitoringRole 정책은 AWS 관리형 정책이어야 합니다."
    }
  }
}

# Workload
data "aws_iam_policy_document" "grafana_assume_role" {
  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole",
      "sts:TagSession",
    ]

    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }
  }
}

# Grafana CloudWatch 데이터소스용 읽기 전용 권한
data "aws_iam_policy_document" "grafana_cloudwatch_read" {
  statement {
    sid    = "CloudWatchMetricsRead"
    effect = "Allow"
    actions = [
      "cloudwatch:ListMetrics",
      "cloudwatch:GetMetricData",
      "cloudwatch:GetMetricStatistics",
      "cloudwatch:DescribeAlarms",
      "cloudwatch:DescribeAlarmsForMetric",
      "cloudwatch:DescribeAlarmHistory",
    ]
    resources = ["*"]
  }

  statement {
    sid    = "CloudWatchLogsRead"
    effect = "Allow"
    actions = [
      "logs:DescribeLogGroups",
      "logs:GetLogGroupFields",
      "logs:StartQuery",
      "logs:StopQuery",
      "logs:GetQueryResults",
      "logs:GetLogEvents",
    ]
    resources = ["*"]
  }
}

data "aws_iam_policy_document" "external_secrets_assume_role" {
  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole",
      "sts:TagSession",
    ]

    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }
  }
}

# 앱 Secret 읽기 전용 권한 (AWS 관리형 키 aws/secretsmanager 로 암호화되어 kms 권한은 필요 없음)
#   Secret ARN 은 이름 뒤에 임의 6자가 붙는다 (-??????). 이름이 같은 Secret 만 읽을 수 있다
data "aws_iam_policy_document" "external_secrets_read" {
  statement {
    sid    = "AppSecretsRead"
    effect = "Allow"
    actions = [
      "secretsmanager:GetSecretValue",
      "secretsmanager:DescribeSecret",
    ]
    resources = [
      for name in var.app_secret_names :
      "arn:${data.aws_partition.current.partition}:secretsmanager:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:secret:${name}-??????"
    ]
  }

  # RDS 관리형 Secret 은 ARN 하나만 허용한다 (RDS를 조회하지 않으면 추가하지 않음)
  dynamic "statement" {
    for_each = var.rds_secret_arn == null ? [] : [var.rds_secret_arn]

    content {
      sid    = "RdsMasterSecretRead"
      effect = "Allow"
      actions = [
        "secretsmanager:GetSecretValue",
        "secretsmanager:DescribeSecret",
      ]
      resources = [statement.value]
    }
  }
}

data "aws_iam_policy_document" "loki_assume_role" {
  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole",
      "sts:TagSession",
    ]

    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }
  }
}

# Loki 로그 버킷 읽기/쓰기 권한
data "aws_iam_policy_document" "loki_s3" {
  statement {
    sid       = "LokiBucketList"
    effect    = "Allow"
    actions   = ["s3:ListBucket"]
    resources = [local.log_bucket_arn]
  }

  statement {
    sid    = "LokiObjectReadWrite"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject",
    ]
    resources = ["${local.log_bucket_arn}/*"]
  }
}

# AWS Environment
data "aws_partition" "current" {}

data "aws_region" "current" {}

data "aws_caller_identity" "current" {}
