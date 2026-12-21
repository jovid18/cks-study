# 강의 VM 설정

강의(26:50~29:00)에서 콘솔 "Create an instance"로 만드는 VM 설정이다. `cks-master`를 먼저 만들고, `cks-worker`를 같은 설정으로 만든다. Terraform은 이 값을 따른다.

| 항목 | 강의 값 | 우리 값 |
|---|---|---|
| 이름 | `cks-master`, `cks-worker` | 같음 |
| 리전 / 존 | `europe-west3` / `europe-west3-c` | `asia-northeast3` (서울) |
| 머신 | E2 시리즈, `e2-medium` (vCPU 2 shared, 4GB) | 같음 |
| Confidential VM | 끔 | 같음 |
| 컨테이너 배포 | 끔 | 같음 |
| 부트 디스크 | 50GB standard persistent disk, Ubuntu | 50GB, Ubuntu 24.04 LTS |
| 서비스 계정 | Compute Engine default service account | 같음 |
| 액세스 범위 | Allow default access | 같음 |
| 방화벽 | HTTP, HTTPS 둘 다 체크 안 함 | 같음 |
| 외부 IP | 있음 (임시 IP) | 같음 |
| 접속 | 콘솔의 SSH 버튼 | 같음 |

부트 디스크 OS는 영상에서 세 번 바뀐다. 화면에는 18.04를 고르지만, 편집 자막은 20.04를 고르라고 하고, 영상 설명란은 24.04를 쓰라고 한다. 최신 안내인 24.04를 따른다.

강의 화면 기준 예상 비용: VM 1대에 월 $31.99, 시간당 약 $0.044.
