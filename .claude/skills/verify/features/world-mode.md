# 월드 모드

에이전트가 아이소메트릭 픽셀 마을의 캐릭터로 보이는 기본 화면.

## Sub-features

- `canvas#worldCanvas`: 캐릭터 렌더링(요소 ref는 `Canvas` 하나).
- 상단 통계: `statTokens`·`statCost`·`statTime`, 상태 배지 `badgeWorking`·`badgeIdle`·`badgeWaiting`.
- 사이드바 `agentList`: 프로젝트별 그룹, 항목 `.sidebar__agent`.

## How to get to it (user POV)

`https://cv.dvsharp.com/` 첫 화면.

## Driving it with agent-browser

```bash
agent-browser --session $S open http://127.0.0.1:4000/
agent-browser --session $S wait 3000
agent-browser --session $S eval 'JSON.stringify({world:getComputedStyle(document.getElementById("characterMode")).display, canvas:document.getElementById("worldCanvas").width, agents:document.getElementById("agentCount").textContent})'
agent-browser --session $S screenshot "$E/world.png"
```

끝 상태: `world`가 `flex` 또는 `block`(`none` 아님), canvas 폭 > 0, `agents`가 `/api/sessions`의 세션 수와 같다. 캡처에 캐릭터가 그려져 있다.

## Gotchas

- 캔버스 안은 접근성 트리에 없다. 캐릭터 존재는 캡처와 `agentCount`로 본다.
