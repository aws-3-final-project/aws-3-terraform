# 로그 저장 버킷 (Loki 등)
resource "aws_s3_bucket" "log" {
  bucket = var.log_bucket_name

  tags = {
    Name = var.log_bucket_name
  }
}

# 퍼블릭 액세스 차단
resource "aws_s3_bucket_public_access_block" "log" {
  bucket = aws_s3_bucket.log.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# 기본 암호화 (SSE-S3)
resource "aws_s3_bucket_server_side_encryption_configuration" "log" {
  bucket = aws_s3_bucket.log.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# 버저닝. 덮어쓰거나 지운 로그를 이전 버전으로 남겨 복구할 수 있게 한다
resource "aws_s3_bucket_versioning" "log" {
  bucket = aws_s3_bucket.log.id

  versioning_configuration {
    status = "Enabled"
  }
}

# 이전 버전 정리. 현재 버전은 만료시키지 않는다 (로그 삭제는 Loki 의 retention_period 가 맡음)
resource "aws_s3_bucket_lifecycle_configuration" "log" {
  bucket = aws_s3_bucket.log.id

  rule {
    id     = "cleanup-noncurrent"
    status = "Enabled"

    # 버킷 전체에 적용
    filter {}

    # 이전 버전이 된 지 7일 뒤 삭제
    noncurrent_version_expiration {
      noncurrent_days = 7
    }

    # 이전 버전이 없는 삭제 마커 정리
    expiration {
      expired_object_delete_marker = true
    }
  }

  # 버저닝을 먼저 켠 뒤 적용
  depends_on = [aws_s3_bucket_versioning.log]
}
