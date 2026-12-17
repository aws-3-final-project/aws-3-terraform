# RDS Proxy
resource "aws_db_proxy" "this" {
  name                = "${var.namespace}-rds-proxy"
  engine_family       = upper(var.engine)
  role_arn            = var.proxy_role_arn
  idle_client_timeout = var.idle_client_timeout
  require_tls         = true
  debug_logging       = false

  # Network
  vpc_subnet_ids         = var.private_db_subnet_ids
  vpc_security_group_ids = [aws_security_group.rds-proxy.id]

  # Authentication
  auth {
    auth_scheme               = "SECRETS"
    secret_arn                = aws_secretsmanager_secret.app.arn
    iam_auth                  = "DISABLED"
    client_password_auth_type = "MYSQL_CACHING_SHA2_PASSWORD"
  }

  tags = {
    Name = "${var.namespace}-rds-proxy"
  }

  depends_on = [
    aws_secretsmanager_secret_version.app
  ]
}

# RDS Proxy Target Group
resource "aws_db_proxy_default_target_group" "this" {
  db_proxy_name = aws_db_proxy.this.name

  connection_pool_config {
    max_connections_percent      = var.max_connections_percent
    max_idle_connections_percent = var.max_idle_connections_percent
  }
}

# RDS Proxy Target
resource "aws_db_proxy_target" "this" {
  db_proxy_name          = aws_db_proxy.this.name
  target_group_name      = aws_db_proxy_default_target_group.this.name
  db_instance_identifier = aws_db_instance.this.identifier
}