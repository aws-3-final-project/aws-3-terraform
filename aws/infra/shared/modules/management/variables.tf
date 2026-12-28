variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "vpc_id" {
  description = "Management Security Group을 생성할 VPC ID"
  type        = string
}

variable "subnet_id" {
  description = "Management EC2를 배치할 프라이빗 서브넷 ID"
  type        = string
}

variable "eks_api_security_group_id" {
  description = "Management EC2의 443 접근을 허용할 EKS API 보안 그룹 ID"
  type        = string
}
