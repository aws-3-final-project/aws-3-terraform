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

variable "instance_profile_name" {
  description = "Management EC2에 연결할 IAM 인스턴스 프로파일 이름"
  type        = string
}
