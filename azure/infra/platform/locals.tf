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

  # 관리 VM
  mgmt_vm_size = "Standard_B2als_v2" # 2 vCPU, 4 GiB

  # 관리 VM 기본 계정의 SSH 공개 키 (비상용. 공개 키라 Git 에 있어도 됨)
  mgmt_admin_ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDNYQJWp094s5kfHZ3v9YbzQ1ahfCVIMPd7c3xOoelhG+JkPD8t6RAh2p4uRrGUH9Y8jgjupd1nzFqJDmTXszrsYI/YBnCZrEPhENpMaqVyfLyH4NM2NuLaix61FGh+dC8tgyp5asX5zaQDX14Dko9IMvzxUH/+KnqPSOMZjCBSA5R9/aM6HIvI3+YOK4YPMp6hV6aFogJt9k+8AK4jB5P5whm8ROf2xYPeuYei2TdsKYbAS7UD5WjIyYP/uI1y5J81rb0+te+OMZpXDbA2JmZVyw1XvZJ5h6qCPI7fzioDtkUz18U5lGfL6dqU2Fce6IBYz2g3DsrosNIs11tTL5klE7XJQ9yleufTovqH2nld6ynZ5eoaa4Zzy2LGQ2WHTPpi9/suyPpanQHpyGipXq+Nzpkvt9qjZc87NJjepqnSx/Pt95y7pZlYzUTLU5fe7N5+qxyHM4u+8anFehyvbxR/hN9ICT00I5tmgDblC4UAvj/skUnBbqrjiJl7JdLDtykqvsD+GWUMGh2FdQcLLFtzmMHcLnGGBRUm8jrwnPvMOkb5ZABkIJB/yDX4ZqhNLz0JKZG1ossODD+KDOucRmXTBXl5Q7Whhzlp1ytjVKJh0cHWxxwmNWtUVdAAHQgtg7hYv3erXTUdz12WBN6jVPX1DuE33RCuvOOahC040ltw3Q== mgmt-vm"
}
