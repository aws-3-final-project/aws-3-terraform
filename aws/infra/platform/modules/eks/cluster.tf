# EKS Auto Mode 클러스터 생성. 노드는 프라이빗 API, 관리자는 허용한 IP에서만 퍼블릭 API로 접속
resource "aws_eks_cluster" "this" {
  name                          = local.cluster_name
  version                       = var.eks_version
  role_arn                      = var.eks_cluster_role_arn
  bootstrap_self_managed_addons = false
  enabled_cluster_log_types     = local.cluster_log_types

  access_config {
    authentication_mode                         = "API"
    bootstrap_cluster_creator_admin_permissions = false
  }

  vpc_config {
    subnet_ids              = var.private_app_subnet_ids
    security_group_ids      = [aws_security_group.eks_api.id]
    endpoint_private_access = true
    # 퍼블릭 API는 public_access_cidrs 가 있을 때만 연다 (비우면 프라이빗 전용)
    endpoint_public_access = length(var.public_access_cidrs) > 0
    public_access_cidrs    = length(var.public_access_cidrs) > 0 ? var.public_access_cidrs : null
  }

  compute_config {
    enabled    = true
    node_pools = []
  }

  storage_config {
    block_storage {
      enabled = true
    }
  }

  kubernetes_network_config {
    ip_family         = "ipv4"
    service_ipv4_cidr = var.service_ipv4_cidr

    elastic_load_balancing {
      enabled = true
    }
  }

  tags = {
    Name = local.cluster_name
  }

  depends_on = [aws_cloudwatch_log_group.this]
}
