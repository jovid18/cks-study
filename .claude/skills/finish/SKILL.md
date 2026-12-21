---
name: finish
description: CKS 강의 공부를 끝낸다. 강의 탭의 재생 시각을 progress.md에 기록하고 커밋·푸시한다. 사용자가 "종료한다"라고 해도 쓴다.
---

# 공부 종료

1. `tabs_context_mcp`로 강의 탭을 찾는다. 제목에 "Kubernetes CKS Full Course"가 있는 탭이다.
2. 재생 시각을 읽는다. `javascript_tool`로 `document.querySelector('video').currentTime`을 읽고, 안 되면 스크린샷으로 읽는다.
3. 시각과 그 시점의 파트 이름을 알려 주고, 맞는지 확인받는다.
4. `progress.md`의 강의 위치와 파트 이름을 덮어쓰고 "공부 중"을 "아님"으로 바꾼다. 히스토리는 쌓지 않는다.
5. `gcloud compute instances list`로 VM이 켜져 있는지 본다. 켜져 있으면 비용을 알리고 `terraform destroy`를 할지 묻는다. 지우면 `progress.md`의 GCP 섹션도 맞게 고친다.
6. `git-workflow:commit-and-push` 스킬로 커밋·푸시한다. 이 레포는 main에 바로 커밋한다 (사용자 승인).
