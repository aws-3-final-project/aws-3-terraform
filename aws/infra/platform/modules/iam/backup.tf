resource "aws_iam_role" "backup" {
  name               = local.backup_role_name
  assume_role_policy = data.aws_iam_policy_document.backup_assume_role.json

  tags = {
    Name = local.backup_role_name
  }
}

resource "aws_iam_role_policy_attachment" "backup" {
  role       = aws_iam_role.backup.name
  policy_arn = data.aws_iam_policy.backup.arn
}

resource "aws_iam_role" "restore" {
  name               = local.restore_role_name
  assume_role_policy = data.aws_iam_policy_document.restore_assume_role.json

  tags = {
    Name = local.restore_role_name
  }
}

resource "aws_iam_role_policy_attachment" "restore" {
  role       = aws_iam_role.restore.name
  policy_arn = data.aws_iam_policy.restore.arn
}
