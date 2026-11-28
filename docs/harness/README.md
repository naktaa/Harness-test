# Harness v2 (Claude Code)

미션과 개인 프로젝트를 같은 흐름으로 진행하기 위한 Claude Code용 작업 하네스입니다. 역할(PM·구현·리뷰)은 나누되, 에이전트끼리 대화하는 대신 **TASK 파일 계약과 세션 경계**로 나눠 토큰을 아낍니다. 배경과 이유는 [0001 결정 기록](/docs/harness/decisions/0001-claude-code-harness-v2.md)에 있습니다.

## 흐름

```
[사용자와 대화]  시작(mission-start) → 계획(task-new)  ✅ 승인
──────────────── 여기부터 자동 ────────────────
구현 → 점검 → 리뷰(review, 등급에 따라) → 범위 안 수정 → 고친 부분 재확인(1회)
  ↳ 계획 밖 변경 · 되돌릴 수 없는 작업 · Critical/Major 미수정 · 계획과 코드 불일치 때만 멈춤
──────────────── 다시 사용자 ────────────────
통합 보고 → 사용자 테스트 → 마감(task-close)  ✅ 커밋 → /clear
```

슬래시 명령 없이 말로 해도 됩니다. 스킬은 요청 의도에 맞춰 자동으로 적용됩니다.

| 이렇게 말하면 | 적용되는 스킬 |
| --- | --- |
| 미션 원문 붙여넣기, "이런 프로젝트 만들고 싶어" | `mission-start` |
| "다음 작업 하자", "이 기능 추가하자", "이 버그 고치자" | `task-new` (승인 후 리뷰까지 자동) |
| "리뷰해줘" (또는 등급이 REQUIRED일 때 자동) | `review` |
| "테스트 통과했어", "마무리하자" | `task-close` |
| "이걸로 하자" 같은 중요한 결정 | `decision` |

## 구조

```
README.md                     자리표시 (mission-start가 프로젝트 README로 교체)
CLAUDE.md                     공통 규칙 (80줄 이내)
.claude/
├── settings.json             opusplan, git 쓰기 확인, 위험 명령 차단, 상태 주입 훅
├── hooks/session-status.sh   시작·/clear·압축 직후 STATUS 자동 주입
├── agents/
│   ├── reviewer.md           독립 리뷰 (sonnet, 리뷰 파일에만 쓰기)
│   └── scout.md              긴 로그·다수 파일 탐색 요약 (haiku, 읽기 전용)
├── skills/                   mission-start · task-new · review · task-close · decision
└── rules/                    c-cpp · python · shell (해당 파일을 다룰 때만 로드)
docs/harness/
├── MISSION.md                원문 또는 프로젝트 개요 (최종 기준)
├── REQUIREMENTS.md           요구사항 체크리스트 (mission-start가 생성)
├── STATUS.md                 지금 상태 (덮어쓰기, 30줄 이내)
├── LOG.md                    한 줄 연대기 (100줄 넘으면 log/로 이동)
├── README.md                 이 문서 (하네스 사용법)
├── tasks/  reviews/  decisions/  log/
docs/study-note.md            TASK별 학습 노트 (task-close가 생성)
```

## 새 레포에 적용

1. GitHub에서 이 레포의 **Use this template**으로 새 레포를 만듭니다. (`gh repo create <이름> --template naktaa/Harness-test --private --clone`)
2. 레포 루트에서 `claude`를 실행하고 미션 원문을 붙여넣거나 만들고 싶은 것을 말합니다.
3. mission-start가 MISSION·REQUIREMENTS·STATUS를 쓰고, 로드맵과 함께 README 골격을 제안합니다. 승인하면 루트의 자리표시 `README.md`가 프로젝트 README로 바뀝니다.
4. `docs/harness/LOG.md`의 첫 줄과 `decisions/0001`은 하네스 자체 기록이라 지워도 됩니다.

이미 있는 레포에 붙일 때는 Claude에게 "Harness-test 하네스를 이 레포에 넣어줘"라고 요청합니다. 같은 이름의 파일은 덮어쓰지 않고 합칩니다.

## 필요 환경

- Claude Code. reviewer·scout의 `omitClaudeMd`는 v2.1.271 이상에서 동작하고, 그보다 낮으면 무시되어 CLAUDE.md를 함께 읽습니다.
- bash, git (상태 주입 훅)
- `/clear`는 Claude가 직접 실행할 수 없어 사용자가 입력합니다. 입력하면 훅이 상태를 다시 넣어 바로 이어집니다.

## 모델 기준

| 일 | 모델 | effort |
| --- | --- | --- |
| 미션 시작 | opus | high |
| 계획 (plan 모드) | opus (`opusplan`) | medium, HIGH는 high |
| 구현 LOW / MEDIUM / HIGH | sonnet (`opusplan`) | low / medium / high |
| 리뷰 기본 / 고위험 | sonnet / opus | medium / high |
| 탐색 | haiku | low |

시범 적용 뒤 `/usage`로 스킬·서브에이전트별 사용 비중을 보고 조정합니다.

## 참고

- Anthropic, Effective harnesses for long-running agents / Harness design for long-running application development
- Claude Code 공식 문서: subagents, skills, memory, hooks, costs, best practices
- [obra/superpowers](https://github.com/obra/superpowers) (MIT): 2단계 리뷰, 판정 기록, 자동 구간과 멈춤 조건, 모델 선택 기준
- [github/spec-kit](https://github.com/github/spec-kit) (MIT): 명세 → 계획 → 작업 흐름
- [MADR](https://adr.github.io/madr/): 결정 기록 양식
