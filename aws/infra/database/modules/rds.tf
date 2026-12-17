resource "aws_db_instance" "this" {
  identifier = "${var.namespace}-rds"

  # RDS
  engine         = lower(var.engine)
  engine_version = var.engine_version
  instance_class = var.instance
  db_name        = var.db_name
  port           = local.port

  # Account
  username                    = var.master_username
  manage_master_user_password = true

  # Storage
  allocated_storage     = var.base_storage
  max_allocated_storage = var.max_storage
  storage_type          = var.storage_type
  storage_encrypted     = true

  # Network
  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [aws_security_group.rds.id]
  publicly_accessible    = false

  # Availability & Backup
  multi_az                = var.multi_az
  backup_retention_period = var.rds_autobackup

  # Protection
  deletion_protection       = true
  skip_final_snapshot       = false
  final_snapshot_identifier = "${var.namespace}-rds-final"

  tags = {
    Name = "${var.namespace}-rds"
  }
}