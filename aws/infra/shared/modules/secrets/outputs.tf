output "secret_names" {
  description = "앱 Secret 이름 (값은 CLI 로 넣는다: aws-3-deploy README)"
  value = {
    was_keys           = aws_secretsmanager_secret.was_keys.name
    redis_auth         = aws_secretsmanager_secret.redis_auth.name
    grafana_admin      = aws_secretsmanager_secret.grafana_admin.name
    alertmanager_slack = aws_secretsmanager_secret.alertmanager_slack.name
  }
}
