variable "name" {
  description = "인증서 Name 태그"
  type        = string
}

variable "domain_name" {
  description = "인증서 도메인 (apex). SAN 으로 *.<domain> 자동 추가"
  type        = string
}

variable "zone_id" {
  description = "검증 레코드를 만들 Hosted Zone ID"
  type        = string
}
