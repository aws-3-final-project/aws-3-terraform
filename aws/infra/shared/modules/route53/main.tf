# 서비스 도메인 Public Hosted Zone (NS 는 가비아에 위임)
resource "aws_route53_zone" "this" {
  name    = var.domain_name
  comment = "Public hosted zone for ${var.domain_name}"

  tags = {
    Name = var.domain_name
  }

  # 다시 만들면 NS 가 바뀌어 가비아 위임을 다시 해야 함
  lifecycle {
    prevent_destroy = true
  }
}

# 서비스 NLB (EKS Auto Mode LB 컨트롤러가 생성, 읽기만 함)
data "aws_lb" "service" {
  tags = var.service_lb_tags
}

# 서비스 도메인 -> NLB
resource "aws_route53_record" "apex" {
  zone_id = aws_route53_zone.this.zone_id
  name    = var.domain_name
  type    = "A"

  alias {
    name                   = data.aws_lb.service.dns_name
    zone_id                = data.aws_lb.service.zone_id
    evaluate_target_health = true
  }
}

# DR 연습용 도메인 -> Azure LB. AKS 에서 인증서 발급(HTTP-01)과 TLS 를 시험할 때 사용
#   Azure LB 는 AWS 리소스가 아니라 Alias 를 쓸 수 없음
resource "aws_route53_record" "azure" {
  zone_id = aws_route53_zone.this.zone_id
  name    = "azure.${var.domain_name}"
  type    = "A"
  ttl     = 60
  records = [var.azure_lb_ip]
}
