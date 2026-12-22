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
data "aws_iam_policy_document" "rds_proxy_assume_role" {
  statement {
    effect = "Allow"

    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["rds.amazonaws.com"]
    }
  }
}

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

data "aws_iam_policy_document" "rds_proxy_secrets" {
  count = can(regex("^arn:[a-z0-9-]+:secretsmanager:[a-z0-9-]+:[0-9]{12}:secret:[A-Za-z0-9/_+=.@!-]+$", var.rds_secret_arn)) ? 1 : 0

  statement {
    effect    = "Allow"
    actions   = ["secretsmanager:GetSecretValue"]
    resources = [var.rds_secret_arn]
  }

  dynamic "statement" {
    for_each = can(regex("^arn:[a-z0-9-]+:kms:[a-z0-9-]+:[0-9]{12}:key/[A-Za-z0-9-]+$", var.rds_secret_kms_key_arn)) ? [var.rds_secret_kms_key_arn] : []

    content {
      effect    = "Allow"
      actions   = ["kms:Decrypt"]
      resources = [statement.value]

      condition {
        test     = "StringEquals"
        variable = "kms:ViaService"
        values   = ["secretsmanager.${data.aws_region.current.region}.${data.aws_partition.current.dns_suffix}"]
      }
    }
  }
}

# Backup & Restore
data "aws_iam_policy_document" "backup_assume_role" {
  statement {
    effect = "Allow"

    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["backup.amazonaws.com"]
    }
  }
}

data "aws_iam_policy_document" "restore_assume_role" {
  statement {
    effect = "Allow"

    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["backup.amazonaws.com"]
    }
  }
}

data "aws_iam_policy" "backup" {
  name = "AWSBackupServiceRolePolicyForBackup"

  lifecycle {
    postcondition {
      condition     = can(regex("^arn:[^:]+:iam::aws:policy/", self.arn))
      error_message = "AWSBackupServiceRolePolicyForBackup 정책은 AWS 관리형 정책이어야 합니다."
    }
  }
}

data "aws_iam_policy" "restore" {
  name = "AWSBackupServiceRolePolicyForRestores"

  lifecycle {
    postcondition {
      condition     = can(regex("^arn:[^:]+:iam::aws:policy/", self.arn))
      error_message = "AWSBackupServiceRolePolicyForRestores 정책은 AWS 관리형 정책이어야 합니다."
    }
  }
}

# Workload
data "aws_iam_policy_document" "was_assume_role" {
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

data "aws_iam_policy_document" "was_rds_connect" {
  count = (
    can(regex("^prx-[A-Za-z0-9]+$", var.rds_proxy_resource_id)) &&
    can(regex("^[A-Za-z0-9_.@-]+$", var.rds_db_username))
  ) ? 1 : 0

  statement {
    effect  = "Allow"
    actions = ["rds-db:connect"]
    resources = [
      "arn:${data.aws_partition.current.partition}:rds-db:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:dbuser:${var.rds_proxy_resource_id}/${var.rds_db_username}",
    ]
  }
}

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
    resources = [local.loki_bucket_arn]
  }

  statement {
    sid    = "LokiObjectReadWrite"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject",
    ]
    resources = ["${local.loki_bucket_arn}/*"]
  }
}

# AWS Environment
data "aws_partition" "current" {}

data "aws_region" "current" {}

data "aws_caller_identity" "current" {}
