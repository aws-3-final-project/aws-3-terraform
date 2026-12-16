# database: RDS, RDS Proxy (아직 리소스 없음)
#   modules/<이름> 에 모듈로 만들고 여기서 불러씀
#   네트워크 값은 data.terraform_remote_state.network.outputs 로 넘김 (datasources.tf)
#   platform state 는 참조하지 않음. 앱 접근은 EKS 보안 그룹 대신 private_app_subnet_cidrs 로 허용
