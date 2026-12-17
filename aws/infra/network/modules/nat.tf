# 가용 영역별 아웃바운드 통신을 위한 리전 NAT 게이트웨이 생성
resource "aws_nat_gateway" "this" {
  vpc_id            = aws_vpc.this.id
  availability_mode = "regional"
  connectivity_type = "public"

  tags = {
    Name = "${var.namespace}-nat"
  }

  depends_on = [aws_internet_gateway.this]
}
