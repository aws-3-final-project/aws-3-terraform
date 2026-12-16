# platform: EKS, 노드 IAM (아직 리소스 없음)
#   modules/<이름> 에 모듈로 만들고 여기서 불러씀
#   네트워크 값은 data.terraform_remote_state.network.outputs 로 넘김 (datasources.tf)
#   database state 는 참조하지 않음 (서로 참조하면 어느 쪽도 먼저 만들 수 없음)
