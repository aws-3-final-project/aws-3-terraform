# database/modules/rds.tf 의 Name 태그가 일치하는 DB 인스턴스만 선택한다.
resource "aws_backup_selection" "rds" {
  name         = "${var.namespace}-backup-selection-rds"
  plan_id      = aws_backup_plan.plan.id
  iam_role_arn = var.backup_role_arn
  resources    = [var.rds_arn_pattern]

  condition {
    string_equals {
      key   = "aws:ResourceTag/Name"
      value = "${var.namespace}-rds"
    }
  }
}

# monitoring/modules/s3 의 로그 버킷 전체를 백업한다.
resource "aws_backup_selection" "log" {
  name         = "${var.namespace}-backup-selection-log"
  plan_id      = aws_backup_plan.log.id
  iam_role_arn = var.backup_role_arn
  resources    = ["arn:${var.partition}:s3:::${var.log_bucket_name}"]

  condition {
    string_equals {
      key   = "aws:ResourceTag/Name"
      value = var.log_bucket_name
    }
  }
}

# Prometheus PVC의 EBS를 로그 버킷과 같은 일간 백업 계획에 연결한다.
resource "aws_backup_selection" "prometheus" {
  name         = "${var.namespace}-backup-selection-prometheus"
  plan_id      = aws_backup_plan.log.id
  iam_role_arn = var.backup_role_arn
  resources    = [var.ebs_arn_pattern]

  condition {
    string_equals {
      key   = "aws:ResourceTag/eks:eks-cluster-name"
      value = "${var.namespace}-eks"
    }

    string_equals {
      key   = "aws:ResourceTag/kubernetes.io/created-for/pvc/namespace"
      value = "monitoring"
    }

    string_like {
      key   = "aws:ResourceTag/kubernetes.io/created-for/pvc/name"
      value = "prometheus-monitoring-kube-prometheus-prometheus-db-*"
    }
  }
}
