resource "aws_db_subnet_group" "this" {
  name        = "${var.namespace}-db-subnet-group"
  description = "RDS Subnet Group"
  subnet_ids  = var.private_db_subnet_ids

  tags = {
    Name = "${var.namespace}-db-subnet-group"
  }
}