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
