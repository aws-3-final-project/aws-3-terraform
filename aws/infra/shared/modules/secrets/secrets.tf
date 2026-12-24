# 앱 비밀 값 보관소 (Secrets Manager)
#   Terraform 은 빈 Secret 만 만든다. 값은 aws-3-deploy README 절차대로 한 번 CLI 로 넣는다
#   (Terraform 이 값을 만들면 state 에 평문으로 남고, 다시 만들어지면 암호화 키가 바뀐다)
#   클러스터에는 External Secrets Operator(aws-3-deploy)가 K8s Secret 으로 옮겨 준다
#   shared 에 두는 이유: EKS(platform)를 다시 만들어도 Secret 과 값은 남아야 한다
#   ESO 읽기 권한(platform)은 이 이름으로 ARN 을 만든다. 이름을 바꾸면 platform 의 local.app_secret_names 도 고친다

# WAS 데이터 암호화 키 · 전화번호 검색 키
#   값: {"VITAPET_ENCRYPTION_KEY":"<base64 32바이트>","VITAPET_PHONE_KEY":"<base64 32바이트>"}
#   잃으면 DB 의 암호화 데이터를 영구히 읽지 못한다. Terraform 으로 지우지 못하게 막고,
#   콘솔에서 실수로 지워도 30일 안에는 복구할 수 있게 둔다
resource "aws_secretsmanager_secret" "was_keys" {
  name                    = "${var.namespace}-secret-was-keys"
  description             = "VitaPet WAS 데이터 암호화 키(AES-256-GCM) · 전화번호 검색 키(HMAC-SHA-256)"
  recovery_window_in_days = 30

  tags = {
    Name = "${var.namespace}-secret-was-keys"
  }

  lifecycle {
    prevent_destroy = true
  }
}

# Redis(클러스터 안 세션 저장소) 비밀번호. redis 와 was 가 같이 쓴다
#   값: {"password":"<임의 문자열>"}
resource "aws_secretsmanager_secret" "redis_auth" {
  name                    = "${var.namespace}-secret-redis-auth"
  description             = "VitaPet Redis(로그인 세션 저장소) requirepass"
  recovery_window_in_days = 7

  tags = {
    Name = "${var.namespace}-secret-redis-auth"
  }
}

# Grafana 관리자 계정 (kube-prometheus-stack 의 grafana.admin.existingSecret)
#   값: {"admin-user":"admin","admin-password":"<임의 문자열>"}
resource "aws_secretsmanager_secret" "grafana_admin" {
  name                    = "${var.namespace}-secret-grafana-admin"
  description             = "VitaPet Grafana 관리자 계정"
  recovery_window_in_days = 7

  tags = {
    Name = "${var.namespace}-secret-grafana-admin"
  }
}

# Alertmanager 가 알림을 보낼 Slack Incoming Webhook 주소 (kube-prometheus-stack 의 Secret alertmanager-slack)
#   값: {"webhook-url":"<Slack Webhook URL>"}
#   주소를 아는 사람은 누구나 채널에 글을 쓸 수 있으므로 Git 과 state 에 남기지 않는다
resource "aws_secretsmanager_secret" "alertmanager_slack" {
  name                    = "${var.namespace}-secret-alertmanager-slack"
  description             = "VitaPet Alertmanager Slack Webhook 주소"
  recovery_window_in_days = 7

  tags = {
    Name = "${var.namespace}-secret-alertmanager-slack"
  }
}
