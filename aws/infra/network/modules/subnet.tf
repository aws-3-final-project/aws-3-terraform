# 공개 로드 밸런서용 퍼블릭 서브넷 생성
resource "aws_subnet" "public" {
  for_each = local.public_subnets

  vpc_id                  = aws_vpc.this.id
  availability_zone       = each.value.availability_zone
  cidr_block              = each.value.cidr_block
  map_public_ip_on_launch = false

  tags = {
    Name                     = "${var.namespace}-subnet-${each.key}"
    "kubernetes.io/role/elb" = "1"
  }
}

# 워크로드용 프라이빗 애플리케이션 서브넷 생성
resource "aws_subnet" "private_app" {
  for_each = local.private_app_subnets

  vpc_id                  = aws_vpc.this.id
  availability_zone       = each.value.availability_zone
  cidr_block              = each.value.cidr_block
  map_public_ip_on_launch = false

  tags = {
    Name                              = "${var.namespace}-subnet-${each.key}"
    "kubernetes.io/role/internal-elb" = "1"
  }
}

# RDS용 프라이빗 데이터베이스 서브넷 생성
resource "aws_subnet" "private_db" {
  for_each = local.private_db_subnets

  vpc_id                  = aws_vpc.this.id
  availability_zone       = each.value.availability_zone
  cidr_block              = each.value.cidr_block
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.namespace}-subnet-${each.key}"
  }
}
