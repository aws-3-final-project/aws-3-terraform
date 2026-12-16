variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC의 IPv4 CIDR 블록"
  type        = string
}

variable "public_subnets" {
  description = "이름별 Public Subnet의 가용 영역과 IPv4 CIDR 블록"
  type = map(object({
    availability_zone = string
    cidr_block        = string
  }))
}

variable "private_app_subnets" {
  description = "이름별 Private Application Subnet의 가용 영역과 IPv4 CIDR 블록"
  type = map(object({
    availability_zone = string
    cidr_block        = string
  }))
}

variable "private_db_subnets" {
  description = "이름별 Private Database Subnet의 가용 영역과 IPv4 CIDR 블록"
  type = map(object({
    availability_zone = string
    cidr_block        = string
  }))
}

variable "interface_endpoints" {
  description = "Interface Endpoint를 생성할 AWS 서비스 이름의 접미사"
  type        = set(string)
}

variable "endpoint_subnet_keys" {
  description = "Interface Endpoint를 배치할 Private Application Subnet 키"
  type        = set(string)
}
