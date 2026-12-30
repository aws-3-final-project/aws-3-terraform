variable "domain_name" {
  description = "Hosted Zone 도메인 (예: vitapet.site)"
  type        = string
}

variable "service_lb_tags" {
  description = "Alias 대상 NLB 조회 태그 (NLB 가 없으면 plan 실패)"
  type        = map(string)
}

variable "azure_lb_ip" {
  description = "Azure LB 고정 IP (azure/infra/network 의 output lb_public_ip_address)"
  type        = string
}
