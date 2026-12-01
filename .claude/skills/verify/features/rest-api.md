# REST API

화면이 폴링하는 읽기 전용 JSON(서버는 GET만 받는다).

## Sub-features

- `/api/providers`: 감지된 CLI(`providers[].provider`, `count`).
- `/api/sessions`: 세션 목록(`sessions[].sessionId·provider·model·status·project`).
- `/api/usage`: `account`·`quota`·`activity`·`totals`.
- `/api/teams`·`/api/tasks`·`/api/session-detail`.

## How to get to it (user POV)

사용자는 직접 열지 않는다. 화면이 쓴다.

## Driving it with curl

```bash
curl -s http://127.0.0.1:4000/api/providers | jq -c '[.providers[].provider], .count'
curl -s http://127.0.0.1:4000/api/sessions | jq '.sessions|length'
curl -s http://127.0.0.1:4000/api/usage | jq '.activity.today'
```

끝 상태: `doctor.sh`가 세 경로의 모양을 통과시킨다. `/api/providers`는 이 서버에서 `claude`·`codex` 두 개(Gemini CLI는 설치되어 있지 않아 감지되지 않는다).

## Gotchas

- `quota.fiveHour`·`sevenDay`가 null이면 화면 상단 쿼터 막대(`#quotaSection`)는 숨겨진다.
