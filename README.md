## 개요

Azure 환경에서 Jumpbox용 VM과 기본 Kubernetes Cluster를 구성하기 위한 VM 생성

생성 결과
- Resource Group (Korea Central)
- Virtual Network (10.0.0.0/16)
- Public Subnet (10.1.0.0/24)
- Private Subnet (10.2.0.0/24)
- Jumpox용 VM 
- ControlPlane VM
- Worker VM 3개

---

## 실행환경 세팅

Terraform 설치

```bash
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
```

Azure cli 설치

```bash
brew update && brew install azure-cli
```

Azure 인증

```bash
az login
export SUB_ID=$(az account show --query "id" --output tsv)
az account set --subscription $SUB_ID
```

Service Principal 생성
(Azure 내부에서 실행하는 게 아니라서 UAMI 불가)

```bash
az ad sp create-for-rbac --role="Contributor" --scopes="/subscriptions/$(echo $SUB_ID)"
```

위의 명령어의 결과를 터미널 환경변수로 저장

```bash
export ARM_CLIENT_ID="<APPID_VALUE>"
export ARM_CLIENT_SECRET="<PASSWORD_VALUE>"
export ARM_SUBSCRIPTION_ID="<SUBSCRIPTION_ID>"
export ARM_TENANT_ID="<TENANT_VALUE>"
```

---

## 배포

init

```bash
terraform init
```

validate

```bash
terraform validate
```

배포 전 확인

```bash
terraform plan

## 파일로 save하려면 -out 옵션 사용
terraform plan -out <FILE_NAME>
```

실제 적용

```bash
terraform apply
```

`terraform.tfstate` 에서 결과 확인 가능

```bash
terraform state
terraform state list
```

---
## 클린업

```
rm -rf .terraform terraform.tfstate terraform.tfstate.backup
```

---

## 삭제

```bash
terraform destroy
```
