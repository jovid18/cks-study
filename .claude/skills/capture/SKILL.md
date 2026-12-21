---
name: capture
description: CKS 강의 탭의 지금 화면을 captures/에 저장한다. 인자로 짧은 설명을 받을 수 있다. 사용자가 "캡처해놔"라고 해도 쓴다.
argument-hint: "[설명]"
---

# 강의 캡처

1. `tabs_context_mcp`로 강의 탭을 찾는다. 제목에 "Kubernetes CKS Full Course"가 있는 탭이다.
2. 그 탭을 `save_to_disk: true`로 스크린샷 찍는다.
3. `javascript_tool`로 `document.querySelector('video').currentTime`을 읽어 재생 시각을 얻는다.
4. 저장된 파일을 `captures/<h>-<mm>-<ss>-<설명>.jpg`로 복사한다. 설명이 없으면 화면 제목에서 짧은 영어 kebab-case로 만든다. 예: `captures/0-14-16-cluster-setup.jpg`
5. 저장한 경로를 한 줄로 알린다.

`captures/`는 강의 화면이라 git에 올리지 않는다.
