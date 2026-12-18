# EKS 운영 관리자(cluster-admin) IAM 사용자와 정책은 aws-3-bootstrap/aws-bootstrap 으로 옮김
#   삭제하지 않고 이 state 에서만 빼고, aws-bootstrap 에서 import 한다
#   EC2·SSM 권한(platform_admin_ssm)은 관리용 EC2와 함께 삭제

removed {
  from = aws_iam_user.cluster_admin

  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_iam_user_policy_attachment.cluster_admin_signin

  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_iam_policy.cluster_admin_secrets_manager

  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_iam_user_policy_attachment.cluster_admin_secrets_manager

  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_iam_policy.platform_admin_eks_describe

  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_iam_user_policy_attachment.platform_admin_eks_describe

  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_iam_policy.cluster_admin_operations

  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_iam_user_policy_attachment.cluster_admin_operations

  lifecycle {
    destroy = false
  }
}
