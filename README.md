# aws-3-terraform

AWS / Azure 인프라를 Terraform으로 관리하는 저장소입니다. **팀 계정 배포는 GitHub Actions로만 합니다.**

## 폴더 구조

```text
aws/
  infra/        폴더 하나 = state 하나. 여기서 plan / apply (환경은 운영(prod) 하나)
    shared/     ECR, Route 53, ACM, 앱 Secret (Secrets Manager), 관리용 EC2
    network/    VPC, 서브넷, 라우팅, NAT, VPC Endpoint
    platform/   EKS, 노드 IAM (리소스 추가 전)
    database/   RDS, RDS Proxy (리소스 추가 전)
    monitoring/ 운영 모니터링 (리소스 추가 전)
    backup/     AWS Backup용 IAM Role (Vault, 백업 계획은 추가 전)
    */modules/  위 6개 영역마다 있음. 그 영역에서만 쓰는 리소스 코드
  .tflint.hcl
azure/          aws/와 같은 구조
  infra/
    shared/     ACR
    network/, platform/, database/  (리소스 추가 전)
    */modules/  위 4개 영역마다 있음
  .tflint.hcl
```

- 클라우드별로 폴더와 CI가 나뉩니다. `aws/`만 바꾼 PR은 `aws-*` 워크플로만, `azure/`만 바꾼 PR은 `azure-*` 워크플로만 실제로 검사합니다.
- 아래 설명은 `aws/` 기준이며 `azure/`도 구조와 배포 순서가 같습니다. 다른 점은 [Azure](#azure)에 있습니다.
- 리소스는 `aws/infra/<영역>/modules/<이름>`에 모듈로 만들고, 그 영역의 `main.tf`에서 불러씁니다. (`source = "./modules/<이름>"`)
- 다른 영역의 `modules/`는 불러쓰지 않습니다. 여러 영역에서 같이 쓸 모듈이 생기면 그것만 `aws/modules/<이름>`에 둡니다.
- 이미 배포된 모듈은 `module "network"` 같은 이름을 바꾸지 않습니다. 이름이 바뀌면 리소스를 삭제하고 다시 만드는 plan이 나옵니다.
- 리소스 이름에는 `local.namespace`(`kdt6-aws3-final-prod`)를 붙입니다.
- 팀 AWS 계정에는 운영 환경만 만듭니다. 직접 만들어 확인하고 싶으면 [본인 계정에서 테스트](#본인-계정에서-테스트)를 따릅니다.

### State 분리

한 번의 변경이 미치는 범위를 해당 영역으로 줄이려고 state를 나눴습니다. 예를 들어 `platform`을 apply해도 VPC는 바뀌지 않습니다.

| 영역 | state key (`kdt6-aws3-final-tfstate-852138520988` 버킷) | 먼저 있어야 하는 것 |
|---|---|---|
| `shared` | `aws-3-terraform/prod/shared/terraform.tfstate` | `network`, `platform` (관리용 EC2, NLB 조회) |
| `network` | `aws-3-terraform/prod/network/terraform.tfstate` | 없음 |
| `platform` | `aws-3-terraform/prod/platform/terraform.tfstate` | `network` |
| `database` | `aws-3-terraform/prod/database/terraform.tfstate` | `network` |
| `monitoring` | `aws-3-terraform/prod/monitoring/terraform.tfstate` | `platform`, `database` |
| `backup` | `aws-3-terraform/prod/backup/terraform.tfstate` | `platform`, `database` |

다른 영역의 값은 `module.*`로 참조할 수 없습니다. `network`가 `outputs.tf`로 내보낸 값을 `terraform_remote_state`로 읽습니다. (`platform`, `database`의 `datasources.tf`에 이미 있음)

```hcl
# aws/infra/platform/main.tf
module "eks" {
  source     = "./modules/eks"
  namespace  = local.namespace
  subnet_ids = data.terraform_remote_state.network.outputs.private_app_subnet_ids
}
```

- **새 output은 먼저 운영에 반영해야 합니다.** `network`에 output을 추가하는 PR을 `main`까지 머지해 apply한 뒤, 그 값을 쓰는 PR을 올립니다. 한 PR에 같이 넣으면 output이 아직 state에 없어 `platform`, `database`의 plan이 실패합니다.
- **`platform`과 `database`는 서로 참조하지 않습니다.** 서로 참조하면 어느 쪽도 먼저 만들 수 없습니다. RDS 보안 그룹은 EKS 보안 그룹 대신 `private_app_subnet_cidrs`를 허용합니다.
- 보안 그룹과 IAM Role은 그것을 쓰는 영역에 둡니다.
- 영역을 추가하면 `aws-review.yaml`의 `matrix.stack`과 댓글 job의 목록, `aws-deploy.yaml`의 job에도 추가합니다.

### Azure

| 항목 | AWS와 다른 점 |
|---|---|
| state | Storage Account의 `tfstate` 컨테이너. key는 `aws-3-terraform/prod/<영역>/terraform.tfstate` |
| 영역 이름 | AWS의 `backup` 자리에 `failback`이 있음 (리소스 추가 전) |
| Storage Account 이름 | 코드에 적지 않고 저장소 변수 `AZURE_STATE_STORAGE_ACCOUNT`로 넘김 |
| 태그 | provider에 `default_tags`가 없어 리소스마다 `tags = local.tags`를 넘김 |
| 이미지 저장소 | ACR은 레지스트리 하나에 저장소를 모두 담고, 저장소는 첫 push 때 생김. 같은 태그 덮어쓰기를 레지스트리 전체에서 막는 설정이 없어 CI가 커밋 SHA 태그를 써야 함 |
| 네트워크 값 읽기 | `platform`, `database`의 `datasources.tf`가 주석 상태. `network`를 처음 apply한 뒤 해제 (state가 없을 때 읽으면 plan이 실패함) |

### 다른 Region에 리소스 만들기

기본 Region은 서울(`ap-northeast-2`)입니다. 다른 Region이 필요한 리소스만 따로 지정합니다.
(예: CloudFront용 ACM 인증서는 반드시 `us-east-1`)

리소스 하나만 다른 Region에 둘 때 (AWS provider 6.x의 `region` 인자):

```hcl
resource "aws_s3_bucket" "replica" {
  region = "us-east-1" # 이 리소스만 버지니아. 생략하면 서울
  bucket = "${local.namespace}-replica"
}
```

모듈 전체를 다른 Region에 둘 때 (alias provider를 `aws/infra/*/providers.tf`에 추가, 관리자와 협의):

```hcl
# aws/infra/*/providers.tf
provider "aws" {
  alias  = "use1"
  region = "us-east-1"

  default_tags { # 기본 provider와 같은 태그 (alias provider에는 자동 적용 안 됨)
    tags = {
      Organization = local.org
      Project      = local.project
      Environment  = local.env
      ManagedBy    = "Terraform"
    }
  }
}

# aws/infra/*/main.tf
module "cdn_cert" {
  source    = "./modules/acm"
  providers = { aws = aws.use1 }
}
```

바꾸지 않는 것:

| 대상 | 이유 |
|---|---|
| `provider "aws"`의 기본 `region` | 바꾸면 기존 서울 리소스가 전부 새 Region에 다시 만들어지는 plan이 나옴 |
| `backend "s3"`의 `region` | state 버킷 위치. 리소스가 어느 Region에 있든 state는 서울 버킷 하나에 저장 |
| 워크플로의 `AWS_REGION` | CI 인증(OIDC)용 값. 리소스 Region과 무관 |

- 같은 이름을 쓰는 리소스(S3 버킷 등)는 Region이 달라도 이름이 겹치면 안 됩니다. 이름에 Region을 넣는 것을 권장합니다.
- IAM, Route 53, CloudFront는 글로벌 서비스라 Region을 지정하지 않습니다.

## 작업 흐름

![브랜치 · 배포 흐름](docs/branch-flow.png)

| 브랜치 | 역할 | apply |
|---|---|---|
| `dev` | 작업을 모으고 검증. PR마다 운영 state 기준으로 plan | 하지 않음 |
| `main` | 운영 배포 | 변경이 있는 영역마다 관리자(@milk024) 승인 후 (`production` environment) |

```text
feature/* ──PR(6개 영역 plan)──▶ dev ──PR(6개 영역 plan)──▶ main ──▶ 영역별 plan → 승인 → apply
hotfix/*  ──PR──▶ main  (머지 후 main → dev 역머지)
```

| 단계 | 실행 주체 | 비고 |
|---|---|---|
| validate, plan | CI (PR마다, `aws-review`) | fmt, validate, tflint, trivy 검사와 6개 영역 plan. 결과가 PR 댓글 하나로 달림 |
| 머지 | 팀원 또는 관리자 | plan 통과 + 승인 필요 (`dev`: 팀원 아무나 1명, `main`: 관리자) |
| apply | CI (`main` 머지 후, `aws-deploy`) | 영역별로 다시 plan하고, 변경이 있는 영역만 승인을 받아 실행 |

`main`에 머지하면 아래 순서로 실행됩니다.

```text
aws-deploy.yaml
  ├─ shared    plan → 승인 → apply
  └─ network   plan → 승인 → apply
       ├─ platform   plan → 승인 → apply
       └─ database   plan → 승인 → apply
            ├─ monitoring   plan → 승인 → apply  (platform, database 가 끝난 뒤)
            └─ backup       plan → 승인 → apply  (platform, database 가 끝난 뒤)
```

- `platform`, `database`는 `network`의 apply가 끝난 뒤에 plan합니다. `network`가 실패하거나 승인이 거부되면 실행되지 않습니다.
- 변경이 없는 영역은 승인을 요청하지 않고 넘어갑니다.
- 한 번의 배포에서 승인을 여러 번 요청할 수 있습니다. **승인 전에 그 영역의 plan 로그를 확인합니다.**
- 중간에 실패하면 실행 화면의 **Re-run failed jobs**를 쓰지 말고 **Re-run all jobs**로 다시 실행합니다. 새로 plan해서 남은 변경만 apply합니다.

| 파일 | 실행 시점 | 역할 |
|---|---|---|
| `aws-review.yaml` | `dev`, `main`으로 PR | PR 검사. `aws/`가 바뀌었을 때만 validate, plan. 필수 검사 `aws-ci`를 만듦 |
| `aws-deploy.yaml` | `main`에 push (머지), `aws/`가 바뀐 경우만 | 영역의 실행 순서를 정하고 `aws-stack.yaml`을 호출 |
| `aws-stack.yaml` | 직접 실행되지 않음 (deploy가 호출) | 영역 하나를 plan → 승인 → apply |
| `aws-plan.yaml` | 직접 실행되지 않음 (review, stack이 호출) | 영역 하나를 읽기 전용 Role로 plan하고 결과를 artifact로 업로드 |
| `azure-*.yaml` | 위 `aws-*.yaml`과 같음 (`azure/` 기준) | 구성과 순서가 같음. 필수 검사 `azure-ci` |

- 필수 검사를 `aws-ci`, `azure-ci` 하나씩으로 모은 이유: 경로에 따라 job이 건너뛰어져도(skipped) 필수 검사는 항상 결과가 남아야 머지가 막히지 않기 때문입니다.
- artifact(`tfplan-aws-network`), PR 댓글(`terraform-plan:aws`), 동시 실행 그룹(`deploy-aws-prod`)에 클라우드 이름이 붙어 서로 섞이지 않습니다.

- 모든 변경은 먼저 `dev`에 머지되고, `dev → main` PR로 운영에 반영됩니다. (hotfix 제외)
- `dev → main`, `main → dev` PR은 관리자가 올립니다. **Create a merge commit**으로 머지하고 (Squash 하면 두 브랜치 이력이 어긋나 다음 PR에서 충돌), **Delete branch를 누르지 않습니다.**
- 팀원은 `dev`, `main`에 직접 push할 수 없습니다. 모두 PR로 머지합니다.

| 보호 규칙 | `dev` (검증용, 느슨하게) | `main` (운영, 엄격하게) |
|---|---|---|
| 직접 push, force push, 브랜치 삭제 | 금지 | 금지 |
| 필수 검사 `aws-ci`, `azure-ci` | 통과 필요 | 통과 필요 |
| 승인 | **팀원 아무나 1명** (본인 제외) | **관리자(@milk024)** ([CODEOWNERS](.github/CODEOWNERS)) |
| 승인 후 커밋 추가 시 | 승인 유지 | 승인 취소, 다시 받아야 함 |
| 대상 브랜치 최신 반영 | 필요 | 필요 |

- `dev` PR의 plan도 운영 state 기준이라 실제로 바뀔 내용이 그대로 나옵니다. 다만 `dev`에 머지됐지만 아직 `main`에 반영되지 않은 변경도 함께 나옵니다.
- plan은 권한, 할당량, 이름 중복처럼 apply할 때 나는 오류를 잡지 못합니다. 큰 변경은 머지 전에 [본인 계정에서 테스트](#본인-계정에서-테스트)하는 것을 권장합니다.
- `.github/workflows/` 변경은 `dev`로 올리더라도 관리자와 협의합니다. (apply는 관리자 권한 Role로 실행됨)
- 머지 후 plan/apply는 해당 클라우드 폴더(`aws/`, `azure/`)의 `.md`가 아닌 파일이 바뀌었을 때만 실행됩니다. PR에서는 폴더 안 파일이 하나라도 바뀌면 plan이 실행됩니다.
- fork에서 올린 PR은 AWS 인증이 되지 않습니다. 이 저장소에 브랜치를 만드세요.

## 브랜치 규칙

- 기능 작업: `feature/<이니셜>` (예: `feature/jg`) → **`dev`에서 만들고 `dev`로 PR**
- 긴급 수정: `hotfix/<작업-내용>` → **`main`에서 만들고 `main`으로 PR** (관리자와 협의)
- 그 외 작업: `<타입>/<작업-내용>` → `dev`에서 만들고 `dev`로 PR
- 영어 소문자를 쓰고 단어는 `-`로 연결합니다.

| 타입 | 용도 | 예시 |
|---|---|---|
| `feature` | 팀원별 리소스·기능 추가 | `feature/jg` |
| `hotfix` | 운영(prod) 긴급 수정 | `hotfix/rds-sg-port` |
| `fix` | 오류 수정 | `fix/sg-ingress-rule` |
| `refactor` | 동작 변화 없는 구조 변경 | `refactor/network-module` |
| `docs` | 문서 | `docs/readme` |
| `ci` | GitHub Actions 변경 (관리자와 협의) | `ci/update-actions` |
| `test` | 테스트 | `test/first-pr` |

- 항상 **최신 `dev`**에서 만듭니다. (hotfix만 최신 `main`)
- PR을 올릴 때 **base 브랜치가 `dev`인지** 확인합니다.
- 자기 이름의 `feature` 브랜치에만 push합니다.
- PR 하나에 작업 하나만 담습니다. 머지한 브랜치는 삭제하고, 다음 작업은 최신 `dev`에서 같은 이름으로 다시 만듭니다.
- `feature/jg/vpc`처럼 하위 이름을 붙이지 않습니다. (`feature/jg`와 함께 존재할 수 없음)
- 한글, 공백, 대문자는 쓰지 않습니다. (Windows/macOS는 대소문자 구분이 달라 충돌할 수 있음)

```text
git switch dev
git pull
git switch -c feature/jg

terraform fmt -recursive
git add <변경한 파일>
git commit -m "feat: add VPC to aws/infra/network"
git push -u origin feature/jg
```

머지 후 다음 작업을 시작할 때 (GitHub에서 **Delete branch**를 누른 뒤):

```text
git switch dev
git pull --prune
git branch -d feature/jg
git switch -c feature/jg
```

`dev`가 앞서 나가 머지할 수 없으면 PR의 **Update branch**를 누르거나 다음을 실행합니다.

```text
git fetch origin
git merge origin/dev
git push
```

hotfix를 `main`에 머지한 뒤에는 관리자가 `main → dev` PR을 올려 `dev`에도 반영합니다. (안 하면 다음 `dev → main` PR에서 충돌하거나 수정이 되돌아감)

## 커밋 메시지

```text
<타입>: <무엇을 했는지>

(선택) 본문: 왜 바꿨는지 (한국어 가능)
```

- 제목은 **영어 명령형**으로 씁니다. (`add`, `update`, `remove` / `added`, `adding` X)
- 소문자로 시작하고 마침표를 찍지 않습니다. 고유명사(README, GitHub, VPC 등)는 그대로 씁니다.
- 72자 이내로 씁니다.
- 커밋 하나에 목적 하나만 담습니다. `&`로 이어야 하면 커밋을 나눕니다.
- 무엇을 바꿨는지 구체적으로 씁니다. (`docs: update README` X → `docs: add tflint guide to README`)
- 부가 정보는 제목 끝 괄호에 씁니다. (`ci: update actions (Node 20 -> Node 24)`)
- PR 제목도 같은 형식으로 씁니다. (`Dev`, `PR TEST` 같은 기본 제목 X)

| 타입 | 용도 | 예시 |
|---|---|---|
| `feat` | 리소스·모듈·환경 추가 | `feat: add RDS module to aws/infra/database` |
| `fix` | 인프라 코드 오류 수정 | `fix: correct RDS security group port` |
| `refactor` | 동작 변화 없는 구조 변경 | `refactor: split network module files` |
| `ci` | GitHub Actions, OIDC Role 변경 (관리자와 협의) | `ci: split terraform.yaml into plan, review, deploy` |
| `docs` | README, 다이어그램 | `docs: add Windows install guide to README` |
| `test` | 테스트 | `test: add PR check test` |
| `chore` | CODEOWNERS, `.gitignore`, 버전 고정 등 기타 | `chore: bump terraform to 1.17.2` |
| `style` | `terraform fmt`만 적용 | `style: apply terraform fmt` |

apply 시 리소스 교체·삭제가 일어나는 변경은 타입 뒤에 `!`를 붙입니다. (`feat!: replace RDS instance class`)

## 손대면 안 되는 곳

### 관리자와 협의 없이 수정 금지

| 대상 | 이유 |
|---|---|
| `.github/workflows/` | 배포 파이프라인. job 이름은 필수 체크, `environment`는 AWS 인증 조건과 연결됨 |
| `.github/CODEOWNERS` | PR 필수 승인자 지정 |
| `aws/infra/*/providers.tf` | backend의 `bucket`, `key`를 바꾸면 기존 state와 연결이 끊김 |
| `aws/infra/*/locals.tf`의 `org`, `project`, `env` | 이름·태그에 쓰여 바꾸면 리소스가 변경되거나 재생성될 수 있음 |
| `.terraform-version` | 워크플로의 Terraform 버전과 같아야 함 |
| `aws/infra/*/.terraform.lock.hcl` | 직접 편집 금지. 변경은 아래 "Provider 변경" 참고 |
| `.gitignore`, `.gitattributes` | 비밀 파일 유출 방지, 줄바꿈(LF) 통일 |

### AWS에서 건드리지 말 것

| 대상 | 이유 |
|---|---|
| tfstate S3 버킷과 그 안의 객체 | 전체 인프라의 상태 파일 |
| GitHub Actions용 IAM Role, OIDC Provider | 바꾸면 CI/CD 인증이 중단됨 |
| Terraform이 만든 리소스 (콘솔 수정) | 코드와 달라져 다음 apply에서 되돌아가거나 삭제될 수 있음 |

위 IAM Role, OIDC Provider, S3 버킷은 관리자가 별도로 관리하며 이 저장소에 코드가 없습니다.

### 하면 안 되는 일

- **팀 계정에 로컬에서 `terraform apply` / `destroy` 실행** ([본인 계정에서 테스트](#본인-계정에서-테스트)는 가능)
- 팀 state 버킷(`kdt6-aws3-final-tfstate-*`)에 연결한 채로 로컬 apply
- 협의 없이 `terraform state` 변경 명령, `import`, `force-unlock` 실행
- `dev`, `main` 직접 push, force push
- plan을 확인하지 않고 승인·머지 (특히 `destroy`, `must be replaced`)
- 비밀번호, Access Key, `*.tfvars`, `*.tfstate`, `*.pem`, `.env` 커밋

> 이 저장소는 **public**이며 plan 결과도 공개됩니다. 비밀 값을 코드에 넣지 마세요.
> `sensitive = true`는 출력만 가리고 state에는 값이 그대로 남습니다.
> 실수로 올렸다면 커밋을 지우는 것으로는 부족합니다. 키를 즉시 폐기하고 관리자에게 알리세요.

## 비밀번호 변경 (3개월마다)

1 · 4 · 7 · 10월 1일에 사람이 바꿉니다. 알림은 EKS의 Alertmanager가 Slack으로 보냅니다. (`aws-3-deploy`에 알림 규칙 추가 전)

| Secret | 방법 |
|---|---|
| `kdt6-aws3-final-prod-secret-redis-auth` | 아래 절차. **redis · was를 다시 시작하므로 모든 사용자가 다시 로그인합니다** |
| `kdt6-aws3-final-prod-secret-grafana-admin` | 아래 절차 |
| RDS 관리자 (`rds!db-...`) | AWS가 90일마다 자동으로 바꿈. 할 일 없음 |
| `kdt6-aws3-final-prod-secret-was-keys` | **바꾸지 않습니다.** DB 암호화 키라서 바꾸면 기존 데이터를 읽지 못합니다 |

### 변경 절차

macOS · Linux · WSL 터미널에서 실행합니다. 예시는 Redis이며, Grafana는 `SECRET`과 2 · 3번 명령만 다릅니다.

1. 지금 값에 백업 라벨을 붙입니다. 라벨이 붙은 버전은 자동으로 정리되지 않습니다.

   ```bash
   export AWS_REGION=ap-northeast-2
   SECRET=kdt6-aws3-final-prod-secret-redis-auth   # Grafana: kdt6-aws3-final-prod-secret-grafana-admin
   OLD=$(aws secretsmanager list-secret-version-ids --secret-id "$SECRET" \
     --query "Versions[?contains(VersionStages, 'AWSCURRENT')].VersionId" --output text)
   aws secretsmanager update-secret-version-stage --secret-id "$SECRET" \
     --version-stage "backup-$(date +%Y%m%d)" --move-to-version-id "$OLD"
   ```

2. 새 값을 넣습니다.

   ```bash
   # Redis
   aws secretsmanager put-secret-value --secret-id "$SECRET" \
     --secret-string "{\"password\":\"$(openssl rand -hex 32)\"}"
   # Grafana
   aws secretsmanager put-secret-value --secret-id "$SECRET" \
     --secret-string "{\"admin-user\":\"admin\",\"admin-password\":\"$(openssl rand -base64 24)\"}"
   ```

3. 클러스터에 바로 반영하고 다시 시작합니다. 첫 명령을 생략하면 최대 1시간 뒤에 반영됩니다. `kubectl get externalsecret`의 `STATUS`가 `SecretSynced`인지 보고 다시 시작합니다.

   ```bash
   # Redis
   kubectl -n vitapet annotate externalsecret redis-auth force-sync="$(date +%s)" --overwrite
   kubectl -n vitapet get externalsecret redis-auth
   kubectl -n vitapet rollout restart deploy/redis deploy/was
   # Grafana
   kubectl -n monitoring annotate externalsecret grafana-admin force-sync="$(date +%s)" --overwrite
   kubectl -n monitoring get externalsecret grafana-admin
   kubectl -n monitoring rollout restart deploy/monitoring-grafana
   ```

### 되돌리기

1번을 실행한 터미널에서 이전 버전을 다시 현재 값으로 지정하고, 3번을 다시 실행합니다. 터미널을 닫았다면 `list-secret-version-ids`에서 `backup-<날짜>` 라벨이 붙은 버전 ID를 `OLD`에 넣습니다.

```bash
NEW=$(aws secretsmanager list-secret-version-ids --secret-id "$SECRET" \
  --query "Versions[?contains(VersionStages, 'AWSCURRENT')].VersionId" --output text)
aws secretsmanager update-secret-version-stage --secret-id "$SECRET" \
  --version-stage AWSCURRENT --move-to-version-id "$OLD" --remove-from-version-id "$NEW"
```

## 로컬 환경

- Terraform **1.17.x** (CI는 `.terraform-version`과 같은 버전 사용)
- macOS / Windows 공통. 코드 검사만 할 때는 AWS 자격 증명이 필요 없습니다.

```text
terraform fmt -recursive

# 바꾼 영역에서 실행 (shared, network, platform, database, monitoring, backup)
cd aws/infra/network
terraform init -backend=false
terraform validate
```

팀 계정 plan은 로컬에서 돌릴 필요가 없습니다. PR을 올리면 CI가 실행합니다.

### 본인 계정에서 테스트

실제로 만들어 보고 싶으면 **본인 AWS 계정**에서, state를 **로컬 파일**에 저장해 실행합니다. 아래 override 파일 없이 실행하면 팀 운영 state에 연결되므로 **2번을 건너뛰지 않습니다.**

1. 본인 계정인지 확인합니다. `852138520988`(팀 계정)이 나오면 멈춥니다.

   ```text
   aws sts get-caller-identity --query Account --output text
   ```

2. 테스트할 영역 폴더에 `backend_override.tf`를 만듭니다. `.gitignore`에 있어 커밋되지 않습니다.

   ```hcl
   # aws/infra/network/backend_override.tf (shared도 같음)
   terraform {
     backend "local" {}
   }
   ```

   `platform`, `database`는 네트워크 값도 로컬 state에서 읽게 합니다.

   ```hcl
   # aws/infra/platform/backend_override.tf (database도 같음)
   terraform {
     backend "local" {}
   }

   data "terraform_remote_state" "network" {
     backend = "local"

     config = {
       path = "../network/terraform.tfstate"
     }
   }
   ```

3. `network`부터 실행하고, 확인이 끝나면 **반드시 반대 순서로 지웁니다.** 비용은 본인 계정에 청구됩니다.

   ```text
   cd aws/infra/network
   terraform init -reconfigure
   terraform plan
   terraform apply

   # platform, database를 먼저 destroy한 뒤
   terraform destroy
   ```

4. 다 쓴 뒤 `backend_override.tf`와 로컬 `terraform.tfstate*`를 지웁니다. `destroy`가 끝나기 전에 state를 지우면 남은 리소스를 Terraform으로 지울 수 없습니다.

### tflint

CI는 validate 다음에 tflint를 실행합니다. 없는 인스턴스 타입 같은 **error**가 있으면 PR이 실패하므로, PR 전에 로컬에서 확인하는 것을 권장합니다. 설정은 클라우드 폴더마다 있습니다. (`aws/.tflint.hcl`, `azure/.tflint.hcl`)

설치 (한 번만, CI와 같은 **v0.66.0** 이상):

```text
# macOS
brew install tflint

# Windows (PowerShell) - 둘 중 하나
winget install --id TerraformLinters.tflint -e
choco install tflint
```

Linux (amd64) / WSL:

```text
TFLINT_VERSION=v0.66.0
curl -fsSLO "https://github.com/terraform-linters/tflint/releases/download/${TFLINT_VERSION}/tflint_linux_amd64.zip"
curl -fsSLO "https://github.com/terraform-linters/tflint/releases/download/${TFLINT_VERSION}/checksums.txt"
sha256sum --ignore-missing -c checksums.txt     # tflint_linux_amd64.zip: OK 확인
unzip -o tflint_linux_amd64.zip                 # unzip 이 없으면: sudo apt install -y unzip
sudo install -m 755 tflint /usr/local/bin/tflint
rm -f tflint tflint_linux_amd64.zip checksums.txt
tflint --version
```

WSL에서 쓸 때:

- WSL 안에서는 위 **Linux 설치**를 씁니다. Windows에 winget으로 깐 `tflint.exe`와 WSL의 `tflint`는 별개이며, 플러그인 폴더(`~/.tflint.d`)도 따로라서 각각 `--init`이 필요합니다.
- 저장소는 WSL 홈(`~/...`)에 clone하는 것을 권장합니다. `/mnt/c/...`(Windows 드라이브)에서도 동작하지만 느립니다.
- Windows와 WSL에서 같은 폴더를 번갈아 쓰면 `.terraform/`이 섞여 오류가 날 수 있습니다. 한쪽에서만 작업하거나, 바꿀 때 `aws/infra/*/.terraform`을 지우고 `init`을 다시 합니다.
- 줄바꿈은 `.gitattributes`로 LF로 고정돼 있으니 `git config core.autocrlf`를 따로 바꾸지 않습니다.

실행 (**`aws/` 폴더에서**, macOS·Linux·WSL 터미널 / Windows PowerShell 공통. azure는 `azure/`에서):

```text
cd aws
tflint --init --config "$PWD/.tflint.hcl"
tflint --recursive --config "$PWD/.tflint.hcl"
```

- `--init`은 AWS(azure는 azurerm) 규칙 플러그인을 내려받습니다. 처음 한 번, 그리고 `.tflint.hcl`의 플러그인 버전이 바뀌었을 때 다시 실행합니다.
- `--recursive`로 `infra/*`와 그 안의 `modules/*`를 모두 검사합니다. `--config`는 꼭 절대 경로(`$PWD/...`)로 줍니다. (하위 폴더에서는 상대 경로를 못 찾음)
- CI는 **error만** 실패 처리하고 warning(미사용 변수 등)은 로그에만 남깁니다. 로컬에서는 warning도 표시되니 가능하면 같이 고칩니다.

### Provider 변경

관리자와 협의한 뒤 `aws/infra/*` 6개 폴더 **각각에서** 세 플랫폼의 해시를 모두 기록해서 커밋합니다.

```text
terraform init -backend=false -upgrade
terraform providers lock -platform=darwin_arm64 -platform=windows_amd64 -platform=linux_amd64
```

## PR 전 확인

- [ ] 대상 브랜치(`dev` 또는 `main`)의 최신 내용을 반영했다
- [ ] `terraform fmt`, `validate`, `tflint`를 통과했다
- [ ] 비밀 값이 없다
- [ ] 커밋 메시지와 PR 제목이 [커밋 메시지](#커밋-메시지) 형식을 따른다
- [ ] PR의 plan 댓글에 의도하지 않은 변경·삭제가 없다
