# 퍼블릭 라우팅 테이블 생성
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.namespace}-rt-public"
  }
}

# 애플리케이션 라우팅 테이블 생성
resource "aws_route_table" "application" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.namespace}-rt-application"
  }
}

# 데이터베이스 라우팅 테이블 생성
resource "aws_route_table" "database" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.namespace}-rt-database"
  }
}

# 퍼블릭 기본 경로를 인터넷 게이트웨이로 연결
resource "aws_route" "public" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.this.id
}

# 애플리케이션 기본 경로를 NAT 게이트웨이로 연결
resource "aws_route" "application" {
  route_table_id         = aws_route_table.application.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.this.id
}

# 퍼블릭 서브넷에 라우팅 테이블 연결
resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}

# 애플리케이션 서브넷에 라우팅 테이블 연결
resource "aws_route_table_association" "application" {
  for_each = aws_subnet.private_app

  subnet_id      = each.value.id
  route_table_id = aws_route_table.application.id
}

# 데이터베이스 서브넷에 라우팅 테이블 연결
resource "aws_route_table_association" "database" {
  for_each = aws_subnet.private_db

  subnet_id      = each.value.id
  route_table_id = aws_route_table.database.id
}
