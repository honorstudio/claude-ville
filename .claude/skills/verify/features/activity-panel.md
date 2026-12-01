# 에이전트 활동 패널

에이전트를 고르면 오른쪽에 모델·제공자·토큰·도구 이력·메시지를 2초 폴링으로 보여 준다.

## Sub-features

- `#panelAgentName`·`#panelAgentStatus`·`#panelModel`·`#panelProvider`·`#panelRole`·`#panelTeam`.
- 토큰: `#panelContextSize`·`#panelInputTokens`·`#panelOutputTokens`·`#panelCacheRead`·`#panelTurnCount`·`#panelEstCost`.
- `#panelCurrentTool`·`#panelToolHistory`·`#panelMessages`, 닫기 `#panelClose`.

## How to get to it (user POV)

사이드바에서 에이전트 이름 클릭(월드에서는 캐릭터 클릭, 카메라가 따라간다).

## Driving it with agent-browser

```bash
agent-browser --session $S click '#agentList .sidebar__agent'
agent-browser --session $S wait 2500
agent-browser --session $S eval 'JSON.stringify({panel:getComputedStyle(document.getElementById("activityPanel")).display, name:document.getElementById("panelAgentName").textContent.length>0, provider:document.getElementById("panelProvider").textContent, ctx:document.getElementById("panelContextSize").textContent})'
agent-browser --session $S click '#panelClose'
```

끝 상태: `panel` "flex", 이름이 비어 있지 않고 `provider`가 `claude`·`codex`·`gemini` 중 하나, 닫으면 `display`가 "none".

## Gotchas

- 모델이 `unknown`, 컨텍스트가 `0 / 200.0K`인 에이전트가 있다(기록이 아직 없는 하위 에이전트). 값이 0인 것만으로 실패로 보지 않는다.
- 메시지·도구 이력은 실제 대화 내용이다. 증거 요약에 옮기지 않는다.
