data "aws_region" "current" {}

# AWS 서비스에 사설로 연결하는 인터페이스 엔드포인트 생성
resource "aws_vpc_endpoint" "interface" {
  for_each = local.interface_endpoints

  vpc_id              = aws_vpc.this.id
  service_name        = "com.amazonaws.${data.aws_region.current.region}.${each.key}"
  vpc_endpoint_type   = "Interface"
  private_dns_enabled = true
  subnet_ids          = [for key in local.endpoint_subnet_keys : aws_subnet.private_app[key].id]
  security_group_ids  = [aws_security_group.vpce.id]

  tags = {
    Name = "${var.namespace}-vpce-${replace(each.key, ".", "-")}"
  }
}

# S3 사설 접속을 위한 게이트웨이 엔드포인트 생성
resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.this.id
  service_name      = "com.amazonaws.${data.aws_region.current.region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [aws_route_table.application.id]

  tags = {
    Name = "${var.namespace}-vpce-s3"
  }
}
