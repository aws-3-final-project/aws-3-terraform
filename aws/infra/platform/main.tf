# platform: EKS Cluster 및 Node IAM Role
#   modules/<이름> 에 모듈로 만들고 여기서 불러씀
#   네트워크 값은 data.terraform_remote_state.network.outputs 로 넘김 (datasources.tf)
#   database state 는 참조하지 않음 (서로 참조하면 어느 쪽도 먼저 만들 수 없음)

module "iam" {
  source = "./modules/iam"

  namespace = local.namespace
}
