# network: VPC, 서브넷, 라우팅, NAT, VPC Endpoint
#   platform, database 가 이 state 의 output 을 읽으므로 가장 먼저 apply 됨

module "network" {
  source    = "./modules/network"
  namespace = local.namespace
}
