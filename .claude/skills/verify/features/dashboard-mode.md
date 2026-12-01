# 대시보드 모드

프로젝트별 섹션(`.dashboard__section`) 안에 에이전트 카드로 도구 사용·활동을 모니터링하는 화면.

## Sub-features

- `#dashboardGrid`의 직계 자식 `.dashboard__section`(프로젝트 그룹당 1개, 안에 에이전트 카드), 비면 `#dashboardEmpty`.

## How to get to it (user POV)

상단 버튼 "대시보드".

## Driving it with agent-browser

```bash
agent-browser --session $S click '#btnModeDashboard'
agent-browser --session $S wait 3000
agent-browser --session $S eval 'JSON.stringify({dash:getComputedStyle(document.getElementById("dashboardMode")).display, world:getComputedStyle(document.getElementById("characterMode")).display, sections:document.querySelectorAll("#dashboardGrid > *").length})'
agent-browser --session $S click '#btnModeCharacter'     # 월드로 되돌리기
```

끝 상태: `dash` "block", `world` "none", `sections` ≥ 1(에이전트가 있을 때, 사이드바 프로젝트 그룹 수와 같다).

## Gotchas

- 클릭 직후 1.5초 안에는 `sections`가 0일 수 있다(2026-12-01 확인). 3초 기다린 뒤 읽는다. 섹션 수는 에이전트 수가 아니다.
