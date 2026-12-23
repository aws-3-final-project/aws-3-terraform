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
