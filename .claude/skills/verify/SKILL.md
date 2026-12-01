---
name: verify
description: ClaudeVille(AI 코딩 에이전트 시각화 대시보드, cv.dvsharp.com)을 사용자처럼 열어 월드·대시보드 모드, 에이전트 활동 패널, 설정, REST API를 읽기 전용으로 증명한다. 이미 떠 있는 운영(127.0.0.1:4000)을 agent-browser와 curl로 연다. server.js·adapters·화면 변경을 배포한 뒤, "화면에서 확인했다"를 말하기 전에 쓴다. 기존 verify-server·verify-architecture·verify-widget-build는 서버 기동·구조·위젯 빌드 점검이고, 이 스킬은 떠 있는 화면 조작이다.
---

# ClaudeVille 화면 검증

운영 인스턴스를 읽기만 한다. 재시작·배포하지 않는다. 포트 4000은 바꾸지 않는다(`claudeville/CLAUDE.md`). 포트 4000이 비어 있어야 하는 `verify-server`와 달리 이 스킬은 이미 떠 있는 서버를 쓴다.

## 띄우기

띄우지 않는다. `http://127.0.0.1:4000`(`bin/projects.tsv`의 claude-ville, 공개 `cv.dvsharp.com`)을 쓴다. 서버는 이 서버의 `~/.claude`·`~/.codex` 세션 기록을 읽어 보여 주므로 화면의 에이전트는 지금 돌고 있는 세션이다. 이름·메시지는 개인 정보라 문서·PR에 옮기지 않는다.

## 사전 점검

```bash
bash .claude/skills/verify/doctor.sh   # 포트 4000·/·/api/providers·/api/sessions·/api/usage 200과 JSON 모양. 어긋나면 1
```

## 조작

로그인은 없다. 화면은 클릭·`eval`로 조작한다(월드 모드는 캔버스라 요소 ref가 없고, 사이드바 에이전트 목록과 위 버튼이 접근 가능한 요소다).

```bash
export GLOBAL_RULES_BROWSER_OFFLOAD=0
S=cv-verify-$$
agent-browser --session $S open http://127.0.0.1:4000/
agent-browser --session $S set viewport 1440 900
agent-browser --session $S snapshot -i -c                      # button "월드"·"대시보드"·"⚙", 에이전트 목록
agent-browser --session $S click '#btnModeDashboard'           # 대시보드 모드
agent-browser --session $S click '#agentList .sidebar__agent'  # 에이전트 선택 → 우측 활동 패널
agent-browser --session $S eval 'getComputedStyle(document.getElementById("activityPanel")).display'
```

- 요소 id: 사이드바 항목 클래스 `sidebar__agent`(프로젝트별 `sidebar__project-group`로 묶임), `btnModeCharacter`·`btnModeDashboard`·`btnSettings`, `agentList`, `dashboardGrid`, `activityPanel`(`panelAgentName`·`panelModel`·`panelProvider`·`panelContextSize`), `modalOverlay`(`modalTitle`·`modalContent`·`modalClose`), 상단 통계 `statTokens`·`statCost`·`badgeWorking`·`badgeIdle`·`badgeWaiting`·`agentCount`.
- 누르지 않는 것: 설정 모달의 언어 변경은 브라우저 localStorage만 바꾸지만 운영 화면 기본값을 흔들 수 있어 눌러 보지 않는다. 서버에 쓰는 동작은 화면에 없다(REST는 GET만).

## 증거

- `~/.cache/claude-ville-verify/<날짜-시각>-<기능>/`에 캡처(`agent-browser --session $S screenshot <경로>`)와 `eval` 출력, `curl` 응답 앞부분을 남긴다. 정리해도 지우지 않는다.
- 화면 값은 API로 따로 맞춘다: `curl -s http://127.0.0.1:4000/api/sessions | jq '.sessions | length'`가 화면 `agentCount`와 같아야 한다(`agentList`의 직계 자식 수는 프로젝트 그룹 수라 다르다)(둘 사이에 세션이 바뀔 수 있어 같은 몇 초 안에 잰다).

## 정리

```bash
agent-browser --session $S close
```

시작한 세션만 닫는다. 이름으로 프로세스를 끄지 않는다.

## 주의

- 에이전트 목록은 2초 폴링으로 바뀐다. 첫 번째 항목은 매번 다를 수 있다. 이름 대신 위치로 고르고, 이름을 증거 요약에 쓰지 않는다.
- 기능별 경로·id는 `features/`에 있다.
