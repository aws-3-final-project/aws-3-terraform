# 서비스 도메인 인증서 (apex + 와일드카드, DNS 검증)
resource "aws_acm_certificate" "this" {
  domain_name               = var.domain_name
  subject_alternative_names = ["*.${var.domain_name}"]
  validation_method         = "DNS"

  tags = {
    Name = var.name
  }

  # 교체 시 새 인증서 발급 후 기존 것 삭제 (리스너 끊김 방지)
  lifecycle {
    create_before_destroy = true
  }
}

# 검증용 CNAME (apex/와일드카드가 같은 레코드라 도메인 기준으로 중복 제거)
resource "aws_route53_record" "validation" {
  for_each = {
    for dvo in aws_acm_certificate.this.domain_validation_options : trimprefix(dvo.domain_name, "*.") => {
      name   = dvo.resource_record_name
      type   = dvo.resource_record_type
      record = dvo.resource_record_value
    }...
  }

  zone_id         = var.zone_id
  name            = each.value[0].name
  type            = each.value[0].type
  records         = [each.value[0].record]
  ttl             = 60
  allow_overwrite = true
}

# 발급(Issued) 완료까지 대기 (가비아 NS 위임이 되어 있어야 통과)
resource "aws_acm_certificate_validation" "this" {
  certificate_arn         = aws_acm_certificate.this.arn
  validation_record_fqdns = [for r in aws_route53_record.validation : r.fqdn]
}
