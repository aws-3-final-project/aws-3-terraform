# PITR 7일은 database의 RDS 자동 백업에서 관리한다. AWS Backup은 정기 스냅샷만 생성한다.
resource "aws_backup_plan" "plan" {
  name = "${var.namespace}-backup-plan"

  rule {
    rule_name                    = "daily-backup"
    target_vault_name            = aws_backup_vault.vitapet.name
    schedule                     = "cron(0 0 * * ? *)"
    schedule_expression_timezone = "Asia/Seoul"
    enable_continuous_backup     = false
    start_window                 = 60

    lifecycle {
      delete_after = 30
    }
  }

  # 일간 백업과 시작 허용 시간이 겹치지 않도록 매월 1일 03시에 실행한다.
  rule {
    rule_name                    = "monthly-backup"
    target_vault_name            = aws_backup_vault.vitapet.name
    schedule                     = "cron(0 3 1 * ? *)"
    schedule_expression_timezone = "Asia/Seoul"
    enable_continuous_backup     = false
    start_window                 = 60

    lifecycle {
      delete_after = 366
    }
  }
}

# 로그 S3와 Prometheus EBS가 같은 일간 백업 계획을 사용한다.
resource "aws_backup_plan" "log" {
  name = "${var.namespace}-backup-plan-log"

  rule {
    rule_name                    = "daily-backup"
    target_vault_name            = aws_backup_vault.vitapet.name
    schedule                     = "cron(0 3 * * ? *)"
    schedule_expression_timezone = "Asia/Seoul"
    enable_continuous_backup     = false
    start_window                 = 60

    lifecycle {
      delete_after = 30
    }
  }
}
