# 관리 인스턴스의 SSM 접속용 IAM 역할 생성
resource "aws_iam_role" "this" {
  name               = local.role_name
  assume_role_policy = data.aws_iam_policy_document.assume_role.json

  tags = {
    Name = local.role_name
  }
}

# 관리 인스턴스 역할에 SSM 관리형 정책 연결
resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.this.name
  policy_arn = data.aws_iam_policy.ssm.arn
}

# 관리 인스턴스에 IAM 역할을 전달할 프로파일 생성
resource "aws_iam_instance_profile" "this" {
  name = local.instance_profile_name
  role = aws_iam_role.this.name
}
