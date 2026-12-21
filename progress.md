# 현재 상태

- 강의 위치: **33:05** (Course Cluster Setup — VM 2대에 클러스터 설치 완료 장면)
- 공부 중: 아님
- 다음 할 일: VM을 다시 만들고(`terraform apply`), `cluster-setup.md` 순서대로 클러스터를 설치한다. 설치 스크립트가 Ubuntu 24.04에서 도는지 먼저 본다.

## GCP

- 계정: gcloud는 개인 계정으로 로그인돼 있다.
- 프로젝트: `cks-study-12220147` (gcloud 기본 프로젝트). 결제 계정 "내 결제 계정 1"에 연결돼 있다.
- Compute Engine API: 켜져 있다.
- VM: 없다. `terraform/`로 만들고 지운다. 켜져 있으면 2대에 시간당 약 $0.10이 나간다.
- Terraform 실행: `GOOGLE_OAUTH_ACCESS_TOKEN=$(gcloud auth print-access-token) terraform -chdir=terraform apply` (끌 때는 `destroy`)

## 문서

- `vm-settings.md`: 강의 VM 설정과 우리 값
- `cluster-setup.md`: 클러스터 설치 명령 순서

## 강의와 달라진 점

- VM은 Ubuntu 20.04가 아니라 24.04로 만든다 (영상 설명란 안내).
- 콘솔 메뉴 "Home > Dashboard"는 "Cloud 개요 > 대시보드"로 바뀌었다. 이 대시보드는 2027년에 없어지고 Cloud Hub로 대체될 예정이다.
- VM은 강의의 콘솔 화면 대신 Terraform으로 만든다. 목적이 k8s라서 VM은 켜고 끄기 쉬운 쪽을 택했다.
- 새 프로젝트라서 Compute Engine API를 직접 켜야 했다 (강의에는 없음).
