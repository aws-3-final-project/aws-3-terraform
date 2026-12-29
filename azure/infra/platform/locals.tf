locals {
  org       = "kdt6"
  project   = "aws3-final"
  env       = "prod"
  namespace = "${local.org}-${local.project}-${local.env}" # 예: kdt6-aws3-final-prod

  # azurerm 에는 default_tags 가 없음 -> 리소스마다 tags = local.tags 로 넘김
  tags = {
    Organization = local.org
    Project      = local.project
    Environment  = local.env
    ManagedBy    = "Terraform"
  }

  # AKS 클러스터 설정
  aks_version      = "1.36" # EKS 와 같은 버전
  aks_pod_cidr     = "10.244.0.0/16"
  aks_service_cidr = "172.21.0.0/16"

  # AKS 시스템 노드. 늘릴 때는 node_count 만 바꿈
  aks_system_node_vm_size = "Standard_D4as_v5" # 4 vCPU, 16 GiB
  aks_system_node_count   = 1
}
