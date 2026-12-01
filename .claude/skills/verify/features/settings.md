# 설정

## Sub-features

- 모달 `#modalOverlay`(제목 "설정"): 언어 한국어/English.

## How to get to it (user POV)

상단 "⚙".

## Driving it with agent-browser

```bash
agent-browser --session $S click '#btnSettings'
agent-browser --session $S eval 'JSON.stringify({modal:getComputedStyle(document.getElementById("modalOverlay")).display, title:document.getElementById("modalTitle").textContent})'
agent-browser --session $S click '#modalClose'
```

끝 상태: 열면 `modal` "flex"·`title` "설정", `modalContent`에 "언어"가 있고, 닫으면 "none".

## Gotchas

- 언어 변경은 눌러 보지 않는다(브라우저에만 저장되지만 화면 문구가 바뀐다).
