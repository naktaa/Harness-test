#!/usr/bin/env bash
# 세션 시작·/clear·압축·재개 직후 현재 상태를 맥락에 넣는다.
# stdout(exit 0)이 그대로 맥락에 추가되므로 사실만 짧게 출력한다.

cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0

status_file="docs/harness/STATUS.md"

echo "[하네스 상태 자동 주입]"
if [ -f "$status_file" ]; then
  # 비정상적으로 커진 경우에도 맥락을 과하게 쓰지 않도록 앞부분만 넣는다.
  head -c 6000 "$status_file"
else
  echo "STATUS.md가 없다. 아직 미션이나 프로젝트가 시작되지 않은 상태다."
fi

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo
  echo "브랜치: $(git branch --show-current 2>/dev/null)"
  echo "최근 커밋:"
  git log --oneline -3 2>/dev/null
  changed=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  echo "커밋되지 않은 변경 파일: ${changed}개"
fi

exit 0
