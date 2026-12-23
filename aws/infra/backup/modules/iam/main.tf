# AWS Backup 작업용 IAM 역할 생성
resource "aws_iam_role" "backup" {
  name               = local.backup_role_name
  assume_role_policy = data.aws_iam_policy_document.backup_assume_role.json

  tags = {
    Name = local.backup_role_name
  }
}

# 백업 역할에 AWS 관리형 정책 연결
resource "aws_iam_role_policy_attachment" "backup" {
  role       = aws_iam_role.backup.name
  policy_arn = data.aws_iam_policy.backup.arn
}

# AWS Backup 복구 작업용 IAM 역할 생성
resource "aws_iam_role" "restore" {
  name               = local.restore_role_name
  assume_role_policy = data.aws_iam_policy_document.restore_assume_role.json

  tags = {
    Name = local.restore_role_name
  }
}

# 복구 역할에 AWS 관리형 정책 연결
resource "aws_iam_role_policy_attachment" "restore" {
  role       = aws_iam_role.restore.name
  policy_arn = data.aws_iam_policy.restore.arn
}

# 백업 역할에 S3 백업 정책 연결
resource "aws_iam_role_policy_attachment" "s3_backup" {
  role       = aws_iam_role.backup.name
  policy_arn = data.aws_iam_policy.s3_backup.arn
}

# 복구 역할에 S3 복원 정책 연결
resource "aws_iam_role_policy_attachment" "s3_restore" {
  role       = aws_iam_role.restore.name
  policy_arn = data.aws_iam_policy.s3_restore.arn
}
