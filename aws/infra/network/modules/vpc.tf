# 네트워크 리소스를 배치할 VPC 생성
resource "aws_vpc" "this" {
  cidr_block       = local.vpc_cidr
  instance_tenancy = "default"

  # EKS 및 Interface VPC Endpoint의 프라이빗 DNS 사용을 위해 활성화
  enable_dns_support   = true
  enable_dns_hostnames = true

  assign_generated_ipv6_cidr_block = false

  tags = {
    Name = "${var.namespace}-vpc"
  }
}
