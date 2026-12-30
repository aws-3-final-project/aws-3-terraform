# RDS 관리자 비밀번호 자동 변경 주기 (기본 7일 -> 90일)
#   RDS 가 관리하는 Secret 이라 Lambda 없이 AWS 가 바꿈. External Secrets 가 1분마다 새 값을 WAS Pod 에 전달함
#   바로 바꾸려면: aws secretsmanager rotate-secret --secret-id <Secret ARN>
resource "aws_secretsmanager_secret_rotation" "master" {
  secret_id          = aws_db_instance.this.master_user_secret[0].secret_arn
  rotate_immediately = false # apply 할 때 비밀번호를 바꾸지 않음

  rotation_rules {
    automatically_after_days = 90
  }
}
