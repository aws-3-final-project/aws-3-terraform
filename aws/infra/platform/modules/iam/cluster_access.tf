# 클러스터 관리자 IAM 사용자 생성
resource "aws_iam_user" "cluster_admin" {
  name = local.cluster_admin_user_name

  tags = {
    Name = local.cluster_admin_user_name
  }
}

# Cluster Admin AWS CLI 브라우저 로그인 권한
resource "aws_iam_user_policy_attachment" "cluster_admin_signin" {
  user       = aws_iam_user.cluster_admin.name
  policy_arn = data.aws_iam_policy.cluster_admin_signin.arn
}

# 관리자 시크릿 조회용 고객 관리형 정책
resource "aws_iam_policy" "cluster_admin_secrets_manager" {
  name   = "${var.namespace}-iampolicy-cluster-admin-secrets-manager"
  policy = data.aws_iam_policy_document.cluster_admin_secrets_manager.json
}

# Cluster Admin 시크릿 조회 정책 연결
resource "aws_iam_user_policy_attachment" "cluster_admin_secrets_manager" {
  user       = aws_iam_user.cluster_admin.name
  policy_arn = aws_iam_policy.cluster_admin_secrets_manager.arn
}

# MFA 인증을 거친 관리자가 맡을 IAM 역할 생성
resource "aws_iam_role" "platform_admin" {
  name               = local.platform_admin_role_name
  assume_role_policy = data.aws_iam_policy_document.platform_admin_assume_role.json

  tags = {
    Name = local.platform_admin_role_name
  }
}

# 관리자 역할 전환에 필요한 정책 생성
resource "aws_iam_policy" "platform_admin_assume" {
  name   = local.platform_admin_assume_policy_name
  policy = data.aws_iam_policy_document.platform_admin_assume.json
}

# 관리자 사용자에 역할 전환 정책 연결
resource "aws_iam_user_policy_attachment" "cluster_admin" {
  user       = aws_iam_user.cluster_admin.name
  policy_arn = aws_iam_policy.platform_admin_assume.arn
}

# 대상 EKS 클러스터 조회 정책 생성
resource "aws_iam_policy" "platform_admin_eks_describe" {
  name   = local.platform_admin_describe_policy_name
  policy = data.aws_iam_policy_document.platform_admin_eks_describe.json
}

# 관리자 역할에 EKS 조회 정책 연결
resource "aws_iam_role_policy_attachment" "platform_admin_eks_describe" {
  role       = aws_iam_role.platform_admin.name
  policy_arn = aws_iam_policy.platform_admin_eks_describe.arn
}

# 관리 인스턴스의 SSM 접속 정책 생성
resource "aws_iam_policy" "platform_admin_ssm" {
  name   = local.platform_admin_ssm_policy_name
  policy = data.aws_iam_policy_document.platform_admin_ssm.json
}

# 관리자 역할에 SSM 접속 정책 연결
resource "aws_iam_role_policy_attachment" "platform_admin_ssm" {
  role       = aws_iam_role.platform_admin.name
  policy_arn = aws_iam_policy.platform_admin_ssm.arn
}

# 관리자 IAM 사용자에 EKS 조회 정책 직접 연결
resource "aws_iam_user_policy_attachment" "platform_admin_eks_describe" {
  user       = aws_iam_user.cluster_admin.name
  policy_arn = aws_iam_policy.platform_admin_eks_describe.arn
}

# 관리자 IAM 사용자에 SSM 접속 정책 직접 연결
resource "aws_iam_user_policy_attachment" "platform_admin_ssm" {
  user       = aws_iam_user.cluster_admin.name
  policy_arn = aws_iam_policy.platform_admin_ssm.arn
}

# 관리자 IAM 사용자의 EKS, ECR, EC2, RDS 운영 정책 생성
resource "aws_iam_policy" "cluster_admin_operations" {
  name   = local.cluster_admin_operations_policy_name
  policy = data.aws_iam_policy_document.cluster_admin_operations.json
}

# 관리자 IAM 사용자에 운영 정책 직접 연결
resource "aws_iam_user_policy_attachment" "cluster_admin_operations" {
  user       = aws_iam_user.cluster_admin.name
  policy_arn = aws_iam_policy.cluster_admin_operations.arn
}
