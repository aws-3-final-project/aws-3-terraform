# EKS 컨트롤 플레인 로그를 보관할 로그 그룹 생성
resource "aws_cloudwatch_log_group" "this" {
  name              = local.cluster_log_group_name
  retention_in_days = var.log_retention_days

  tags = {
    Name = local.cluster_log_group_name
  }
}
