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
  count = can(regex("^arn:[a-z0-9-]+:secretsmanager:[a-z0-9-]+:[0-9]{12}:secret:[A-Za-z0-9/_+=.@-]+$", var.rds_secret_arn)) ? 1 : 0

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

# Management
data "aws_iam_policy_document" "management_assume_role" {
  statement {
    effect = "Allow"

    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

data "aws_iam_policy" "management" {
  name = "AmazonSSMManagedInstanceCore"

  lifecycle {
    postcondition {
      condition     = can(regex("^arn:[^:]+:iam::aws:policy/", self.arn))
      error_message = "AmazonSSMManagedInstanceCore 정책은 AWS 관리형 정책이어야 합니다."
    }
  }
}

data "aws_iam_policy_document" "management_eks_describe" {
  statement {
    effect    = "Allow"
    actions   = ["eks:DescribeCluster"]
    resources = [local.management_eks_cluster_arn]
  }
}

# AWS CLI 브라우저 로그인 관리형 정책 조회
data "aws_iam_policy" "cluster_admin_signin" {
  name = "SignInLocalDevelopmentAccess"
}

# 관리자 사용자의 앱 및 RDS 관리자 시크릿 값 조회를 MFA 세션으로 제한
data "aws_iam_policy_document" "cluster_admin_secrets_manager" {
  # Secrets Manager 목록 및 메타데이터 조회 권한
  statement {
    effect = "Allow"

    actions = [
      "secretsmanager:ListSecrets",
      "secretsmanager:DescribeSecret",
      "secretsmanager:ListSecretVersionIds",
    ]

    resources = ["*"]
  }

  statement {
    sid       = "DenySecretReadsWithoutMFA"
    effect    = "Deny"
    actions   = ["secretsmanager:GetSecretValue"]
    resources = ["*"]

    condition {
      test     = "BoolIfExists"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["false"]
    }
  }

  dynamic "statement" {
    for_each = length(local.cluster_admin_secret_arns) == 0 ? [] : [local.cluster_admin_secret_arns]

    content {
      sid           = "DenyOtherSecretReads"
      effect        = "Deny"
      actions       = ["secretsmanager:GetSecretValue"]
      not_resources = statement.value
    }
  }

  dynamic "statement" {
    for_each = length(local.cluster_admin_secret_arns) == 0 ? [] : [local.cluster_admin_secret_arns]

    content {
      sid       = "ReadDatabaseSecretsWithMFA"
      effect    = "Allow"
      actions   = ["secretsmanager:GetSecretValue"]
      resources = statement.value

      condition {
        test     = "Bool"
        variable = "aws:MultiFactorAuthPresent"
        values   = ["true"]
      }
    }
  }

  dynamic "statement" {
    for_each = length(local.cluster_admin_secret_arns) == 0 ? [1] : []

    content {
      sid       = "DenySecretReadsWithoutConfiguredSecrets"
      effect    = "Deny"
      actions   = ["secretsmanager:GetSecretValue"]
      resources = ["*"]
    }
  }
}

# Platform 관리자 접근
data "aws_iam_policy_document" "platform_admin_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = [aws_iam_user.cluster_admin.arn]
    }

    condition {
      test     = "Bool"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["true"]
    }

    condition {
      test     = "StringEquals"
      variable = "sts:RoleSessionName"
      values   = ["&{aws:username}"]
    }
  }
}

data "aws_iam_policy_document" "platform_admin_assume" {
  statement {
    effect    = "Allow"
    actions   = ["sts:AssumeRole"]
    resources = [aws_iam_role.platform_admin.arn]
  }
}

data "aws_iam_policy_document" "platform_admin_eks_describe" {
  statement {
    sid       = "DenyDirectAdminWithoutMFA"
    effect    = "Deny"
    actions   = ["eks:DescribeCluster"]
    resources = [local.management_eks_cluster_arn]

    condition {
      test     = "ArnEquals"
      variable = "aws:PrincipalArn"
      values   = [aws_iam_user.cluster_admin.arn]
    }

    condition {
      test     = "BoolIfExists"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["false"]
    }
  }

  statement {
    effect    = "Allow"
    actions   = ["eks:DescribeCluster"]
    resources = [local.management_eks_cluster_arn]
  }
}

data "aws_iam_policy_document" "platform_admin_ssm" {
  statement {
    sid    = "DenyDirectAdminWithoutMFA"
    effect = "Deny"
    actions = [
      "ec2:DescribeInstances",
      "ssm:DescribeInstanceInformation",
      "ssm:DescribeSessions",
      "ssm:GetConnectionStatus",
      "ssm:ResumeSession",
      "ssm:StartSession",
      "ssm:TerminateSession",
      "ssmmessages:OpenDataChannel",
    ]
    resources = ["*"]

    condition {
      test     = "ArnEquals"
      variable = "aws:PrincipalArn"
      values   = [aws_iam_user.cluster_admin.arn]
    }

    condition {
      test     = "BoolIfExists"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["false"]
    }
  }

  statement {
    effect    = "Allow"
    actions   = ["ssm:StartSession"]
    resources = [local.management_instance_arn_pattern]

    condition {
      test     = "StringEquals"
      variable = "ssm:resourceTag/Name"
      values   = [local.management_instance_name]
    }

    condition {
      test     = "BoolIfExists"
      variable = "ssm:SessionDocumentAccessCheck"
      values   = ["true"]
    }
  }

  statement {
    effect  = "Allow"
    actions = ["ssm:StartSession"]
    resources = [
      "${local.platform_admin_ssm_arn_prefix}:${data.aws_caller_identity.current.account_id}:document/SSM-SessionManagerRunShell",
      "${local.platform_admin_ssm_arn_prefix}::document/AWS-StartPortForwardingSessionToRemoteHost",
    ]
  }

  statement {
    effect = "Allow"
    actions = [
      "ssm:ResumeSession",
      "ssm:TerminateSession",
      "ssmmessages:OpenDataChannel",
    ]
    resources = ["${local.platform_admin_ssm_arn_prefix}:${data.aws_caller_identity.current.account_id}:session/*"]

    condition {
      test     = "StringEquals"
      variable = "ssm:resourceTag/aws:ssmmessages:session-id"
      values   = ["&{aws:userid}"]
    }
  }

  statement {
    effect = "Allow"
    actions = [
      "ssm:DescribeSessions",
      "ssm:DescribeInstanceInformation",
      "ssm:GetConnectionStatus",
      "ec2:DescribeInstances",
    ]
    resources = ["*"]
  }
}

# 조회는 넓게, 변경은 운영에 필요한 대상만 허용 (모두 MFA 필요)
data "aws_iam_policy_document" "cluster_admin_operations" {
  statement {
    sid    = "ReadInfrastructure"
    effect = "Allow"
    actions = [
      "ec2:Describe*",
      "ecr:DescribeRepositories",
      "eks:Describe*",
      "eks:List*",
      "rds:Describe*",
      "rds:ListTagsForResource",
    ]
    resources = ["*"]

    condition {
      test     = "Bool"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["true"]
    }
  }

  statement {
    sid    = "ViewKubernetesResources"
    effect = "Allow"
    actions = [
      "eks:AccessKubernetesApi",
    ]
    resources = [local.management_eks_cluster_arn]

    condition {
      test     = "Bool"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["true"]
    }
  }

  statement {
    sid    = "LoginToEcr"
    effect = "Allow"
    actions = [
      "ecr:GetAuthorizationToken",
    ]
    resources = ["*"]

    condition {
      test     = "Bool"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["true"]
    }
  }

  statement {
    sid    = "PullAndPushImages"
    effect = "Allow"
    actions = [
      "ecr:BatchCheckLayerAvailability",
      "ecr:BatchGetImage",
      "ecr:CompleteLayerUpload",
      "ecr:DescribeImages",
      "ecr:DescribeImageScanFindings",
      "ecr:GetDownloadUrlForLayer",
      "ecr:InitiateLayerUpload",
      "ecr:ListImages",
      "ecr:ListTagsForResource",
      "ecr:PutImage",
      "ecr:UploadLayerPart",
    ]
    resources = local.cluster_admin_ecr_repository_arns

    condition {
      test     = "Bool"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["true"]
    }
  }

  statement {
    sid    = "OperateManagementInstance"
    effect = "Allow"
    actions = [
      "ec2:RebootInstances",
      "ec2:StartInstances",
      "ec2:StopInstances",
    ]
    resources = [local.management_instance_arn_pattern]

    condition {
      test     = "StringEquals"
      variable = "aws:ResourceTag/Name"
      values   = [local.management_instance_name]
    }

    condition {
      test     = "Bool"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["true"]
    }
  }

  statement {
    sid    = "ReadRdsLogs"
    effect = "Allow"
    actions = [
      "rds:DownloadDBLogFilePortion",
    ]
    resources = ["arn:${data.aws_partition.current.partition}:rds:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:db:${var.namespace}-rds"]

    condition {
      test     = "Bool"
      variable = "aws:MultiFactorAuthPresent"
      values   = ["true"]
    }
  }
}

# AWS Environment
data "aws_partition" "current" {}

data "aws_region" "current" {}

data "aws_caller_identity" "current" {}
