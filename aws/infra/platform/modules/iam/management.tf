# 관리 인스턴스의 SSM 접속용 IAM 역할 생성
resource "aws_iam_role" "management" {
  name               = local.management_role_name
  assume_role_policy = data.aws_iam_policy_document.management_assume_role.json

  tags = {
    Name = local.management_role_name
  }
}

# 관리 인스턴스 역할에 SSM 관리형 정책 연결
resource "aws_iam_role_policy_attachment" "management" {
  role       = aws_iam_role.management.name
  policy_arn = data.aws_iam_policy.management.arn
}

# 관리 인스턴스에 IAM 역할을 전달할 프로파일 생성
resource "aws_iam_instance_profile" "management" {
  name = local.management_instance_profile_name
  role = aws_iam_role.management.name
}

# 관리 인스턴스의 EKS 클러스터 조회 정책 생성
resource "aws_iam_policy" "management_eks_describe" {
  name   = local.management_eks_describe_policy_name
  policy = data.aws_iam_policy_document.management_eks_describe.json
}

# 관리 인스턴스 역할에 EKS 클러스터 조회 정책 연결
resource "aws_iam_role_policy_attachment" "management_eks_describe" {
  role       = aws_iam_role.management.name
  policy_arn = aws_iam_policy.management_eks_describe.arn
}
