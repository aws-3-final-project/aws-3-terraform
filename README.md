# aws-3-terraform

AWS 인프라를 Terraform으로 관리하는 저장소입니다. **배포는 GitHub Actions로만 합니다.**

## 작업 흐름

```text
브랜치 생성 → push → PR → plan 통과 + 관리자(@milk024) 승인 → main 머지 → production 승인 → apply
```

| 단계 | 실행 주체 | 비고 |
|---|---|---|
| fmt / validate / plan | CI (PR마다) | 읽기 전용 Role, 결과가 PR 댓글로 달림 |
| 머지 | 팀원 또는 관리자 | plan 통과, 관리자 승인, 최신 main 반영 필요 |
| apply | CI (main 머지 후) | 관리자(@milk024) 승인 후 실행 |

- 팀원은 main에 직접 push할 수 없습니다.
- 모든 PR은 [CODEOWNERS](.github/CODEOWNERS)에 따라 관리자가 리뷰어로 자동 지정되며, 다른 팀원의 승인만으로는 머지할 수 없습니다.
- 승인 후 커밋을 추가하면 승인이 취소되어 다시 받아야 합니다.
- `.md`만 바뀐 변경은 머지 후 plan/apply를 실행하지 않습니다. PR에서는 plan이 실행됩니다.
- fork에서 올린 PR은 AWS 인증이 되지 않습니다. 이 저장소에 브랜치를 만드세요.

## 브랜치 규칙

- 기능 작업: `feature/<팀원명>` (예: `feature/jung-g`)
- 그 외 작업: `<타입>/<작업-내용>`
- 영어 소문자를 쓰고 단어는 `-`로 연결합니다.

| 타입 | 용도 | 예시 |
|---|---|---|
| `feature` | 팀원별 리소스·기능 추가 | `feature/jung-g` |
| `fix` | 오류 수정 | `fix/sg-ingress-rule` |
| `refactor` | 동작 변화 없는 구조 변경 | `refactor/network-module` |
| `docs` | 문서 | `docs/readme` |
| `ci` | GitHub Actions 변경 (관리자와 협의) | `ci/update-actions` |
| `test` | 테스트 | `test/first-pr` |

- 항상 **최신 main**에서 만듭니다.
- 자기 이름의 `feature` 브랜치에만 push합니다.
- PR 하나에 작업 하나만 담습니다. 머지한 브랜치는 삭제하고, 다음 작업은 최신 main에서 같은 이름으로 다시 만듭니다.
- `feature/jung-g/vpc`처럼 하위 이름을 붙이지 않습니다. (`feature/jung-g`와 함께 존재할 수 없음)
- 한글, 공백, 대문자는 쓰지 않습니다. (Windows/macOS는 대소문자 구분이 달라 충돌할 수 있음)

```text
git switch main
git pull
git switch -c feature/jung-g

terraform fmt -recursive
git add <변경한 파일>
git commit -m "feat: VPC 추가"
git push -u origin feature/jung-g
```

머지 후 다음 작업을 시작할 때 (GitHub에서 **Delete branch**를 누른 뒤):

```text
git switch main
git pull --prune
git branch -d feature/jung-g
git switch -c feature/jung-g
```

main이 앞서 나가 머지할 수 없으면 PR의 **Update branch**를 누르거나 다음을 실행합니다.

```text
git fetch origin
git merge origin/main
git push
```

커밋 메시지는 `<타입>: <내용>` 형식입니다. 타입: `feat`, `fix`, `refactor`, `docs`, `ci`, `test`, `chore`

## 손대면 안 되는 곳

### 관리자와 협의 없이 수정 금지

| 대상 | 이유 |
|---|---|
| `.github/workflows/` | 배포 파이프라인. job 이름은 필수 체크, `environment`는 AWS 인증 조건과 연결됨 |
| `.github/CODEOWNERS` | PR 필수 승인자 지정 |
| `providers.tf` | backend의 `bucket`, `key`를 바꾸면 기존 state와 연결이 끊김 |
| `locals.tf`의 `org`, `project` | 이름·태그에 쓰여 바꾸면 리소스가 변경되거나 재생성될 수 있음 |
| `.terraform-version` | 워크플로의 Terraform 버전과 같아야 함 |
| `.terraform.lock.hcl` | 직접 편집 금지. 변경은 아래 "Provider 변경" 참고 |
| `.gitignore`, `.gitattributes` | 비밀 파일 유출 방지, 줄바꿈(LF) 통일 |

### AWS에서 건드리지 말 것

| 대상 | 이유 |
|---|---|
| tfstate S3 버킷과 그 안의 객체 | 전체 인프라의 상태 파일 |
| GitHub Actions용 IAM Role, OIDC Provider | 바꾸면 CI/CD 인증이 중단됨 |
| Terraform이 만든 리소스 (콘솔 수정) | 코드와 달라져 다음 apply에서 되돌아가거나 삭제될 수 있음 |

위 IAM Role, OIDC Provider, S3 버킷은 관리자가 별도로 관리하며 이 저장소에 코드가 없습니다.

### 하면 안 되는 일

- **로컬에서 `terraform apply` / `destroy` 실행**
- 협의 없이 `terraform state` 변경 명령, `import`, `force-unlock` 실행
- main 직접 push, force push
- plan을 확인하지 않고 승인·머지 (특히 `destroy`, `must be replaced`)
- 비밀번호, Access Key, `*.tfvars`, `*.tfstate`, `*.pem`, `.env` 커밋

> 이 저장소는 **public**이며 plan 결과도 공개됩니다. 비밀 값을 코드에 넣지 마세요.
> `sensitive = true`는 출력만 가리고 state에는 값이 그대로 남습니다.
> 실수로 올렸다면 커밋을 지우는 것으로는 부족합니다. 키를 즉시 폐기하고 관리자에게 알리세요.

## 로컬 환경

- Terraform **1.17.x** (CI는 `.terraform-version`과 같은 버전 사용)
- macOS / Windows 공통. 코드 검사만 할 때는 AWS 자격 증명이 필요 없습니다.

```text
terraform fmt -recursive
terraform init -backend=false
terraform validate
```

로컬에서 AWS plan을 돌릴 필요는 없습니다. PR을 올리면 CI가 실행합니다.

### Provider 변경

관리자와 협의한 뒤 세 플랫폼의 해시를 모두 기록해서 커밋합니다.

```text
terraform init -backend=false -upgrade
terraform providers lock -platform=darwin_arm64 -platform=windows_amd64 -platform=linux_amd64
```

## PR 전 확인

- [ ] 최신 main을 반영했다
- [ ] `terraform fmt`, `validate`를 통과했다
- [ ] 비밀 값이 없다
- [ ] PR의 plan에 의도하지 않은 변경·삭제가 없다
