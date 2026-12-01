#!/usr/bin/env bash
# 떠 있는 ClaudeVille(4000)이 확인할 만한지 읽기만으로 판정한다. 켜거나 바꾸지 않는다.
set -uo pipefail
B=${CLAUDEVILLE_BASE:-http://127.0.0.1:4000}
fail=0
ss -ltnH "sport = :4000" | grep -q . && echo "포트 4000 열림" || { echo "포트 4000 꺼짐. 켜지 않는다." >&2; exit 1; }
code=$(curl -s -m 10 -o /dev/null -w '%{http_code}' "$B/"); echo "/: $code"; [ "$code" = 200 ] || fail=1
chk() { # 경로 jq조건
  local out; out=$(curl -s -m 15 "$B$1")
  if echo "$out" | jq -e "$2" >/dev/null 2>&1; then echo "$1: 정상"; else echo "$1: 응답 모양 어긋남" >&2; fail=1; fi
}
chk /api/providers '.count>=1 and (.providers|length)==.count'
chk /api/sessions '(.sessions|type)=="array"'
chk /api/usage '.account!=null and .totals!=null'
echo "세션 수: $(curl -s -m 15 "$B/api/sessions" | jq '.sessions|length')"
exit $fail
