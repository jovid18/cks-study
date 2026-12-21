---
name: cks
description: CKS 강의 공부 세션을 관리한다. `/cks 시작`은 progress.md의 위치로 강의를 열고, `/cks 종료`는 재생 시각을 기록하고 커밋·푸시하고, `/cks 캡처 [설명]`은 강의 탭을 captures/에 저장한다. 사용자가 "시작하자", "종료한다", "캡처해놔"라고 해도 이 스킬을 쓴다.
argument-hint: 시작 | 종료 | 캡처 [설명]
---

# CKS 공부 세션

- 강의: https://www.youtube.com/watch?v=d9xfB5qaOfg
- 레포 루트: 이 스킬이 있는 레포 (`progress.md`, `captures/`)
- 브라우저: 공부용 Chrome. 어느 브라우저인지는 메모리에 있다.

인자가 없으면 무엇을 할지 묻는다.

## 공통: 브라우저와 강의 탭 찾기

1. `list_connected_browsers`로 공부용 Chrome이 연결됐는지 확인한다. 아니면 멈추고 알린다.
2. `tabs_context_mcp`로 이 세션의 탭을 본다. 제목에 "Kubernetes CKS Full Course"가 있는 탭이 강의 탭이다.

## 시작

1. `progress.md`에서 강의 위치를 읽고 초로 바꾼다.
2. 강의 탭이 있으면 그 탭을, 없으면 새 탭을 `...watch?v=d9xfB5qaOfg&t=<초>s`로 연다.
3. `progress.md`의 "공부 중"을 "예"로 바꾼다.
4. 연 위치를 한 줄로 알린다.

## 종료

1. 강의 탭에서 재생 시각을 읽는다. `javascript_tool`로 `document.querySelector('video').currentTime`을 읽고, 안 되면 스크린샷으로 읽는다.
2. 시각과 그 시점의 파트 이름을 알려 주고, 맞는지 확인받는다.
3. `progress.md`의 강의 위치를 덮어쓰고 "공부 중"을 "아님"으로 바꾼다. 히스토리는 쌓지 않는다.
4. `git-workflow:commit-and-push` 스킬로 커밋·푸시한다. 이 레포는 main에 바로 커밋한다 (사용자 승인).

## 캡처

1. 강의 탭을 `save_to_disk: true`로 스크린샷 찍는다.
2. 재생 시각을 읽는다 (종료 1번과 같은 방법).
3. 저장된 파일을 `captures/<h>-<mm>-<ss>-<설명>.jpg`로 복사한다. 설명이 없으면 화면 제목에서 짧은 영어 kebab-case로 만든다. 예: `captures/0-14-16-cluster-setup.jpg`
4. 저장한 경로를 한 줄로 알린다.

`captures/`는 강의 화면이라 git에 올리지 않는다.
