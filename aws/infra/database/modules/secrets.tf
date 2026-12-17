# Application DB Password
ephemeral "aws_secretsmanager_random_password" "app" {
  password_length     = 32
  exclude_punctuation = true
}

# Application DB Secret
resource "aws_secretsmanager_secret" "app" {
  name                    = "${var.namespace}-rds-app"
  description             = "RDS application credentials"
  recovery_window_in_days = 7

  tags = {
    Name = "${var.namespace}-rds-app"
  }
}

# Application DB Secret Version
resource "aws_secretsmanager_secret_version" "app" {
  secret_id = aws_secretsmanager_secret.app.id

  secret_string_wo = jsonencode({
    username = var.username
    password = ephemeral.aws_secretsmanager_random_password.app.random_password
  })

  secret_string_wo_version = 1
}