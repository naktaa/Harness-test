# 공통 작업 지침

- 현재 repository 안에서 현재 TASK Scope에 필요한 파일만 작업한다. 기존 사용자 변경을 보존한다.
- 교육 미션은 `docs/harness/MISSION.md` 원문을 요구사항의 최종 기준으로 삼는다. 필수·선택·보너스를 임의로 확대하거나 축소하지 않는다.
- 기존 구조와 style을 우선한다. 불필요한 dependency, class 계층, 추상화, helper, module, framework, 미래 기능과 과도한 방어 코드를 추가하지 않는다.
- 사용자가 실행 흐름과 학습 개념을 설명할 수 있는 가장 단순한 구현을 선택한다. 단순화를 이유로 필수 요구를 생략하지 않는다.
- **실제 source 수정 전 수정 파일·방향·영향을 설명하고 사용자의 명시적 승인을 기다린다.** TASK 전달이나 PM의 Step 승인은 구현 계획 승인이 아니다. 리뷰 후 수정에도 동일하게 적용한다.
- 승인된 계획 안에서 작업한다. 범위·dependency·복잡도가 실질적으로 바뀌면 변경 계획을 제시하고 다시 승인받는다.
- 어려운 함수·조건·알고리즘·비직관적인 문법·비동기 흐름에는 의도와 이유를 짧게 주석으로 남긴다. 자명한 코드를 번역하는 주석은 피한다.
- PM은 기능 source를 구현하지 않는다. Reviewer는 source를 수정하지 않는다. 실제 실행·테스트는 사용자가 수행한다. 추정한 성공 결과를 기록하지 않는다.
- commit/push/merge/rebase, branch 삭제, remote 변경은 사용자의 명시적 요청 없이는 수행하지 않는다.
- password, API token, secret key, SSH private key 등 실제 credential을 문서나 코드에 넣지 않는다.
- 자동 subagent, Agents API, 자동 worktree/retry, Test/Verifier Agent, custom Skill을 이 템플릿에 추가하지 않는다.
- 역할과 현재 TASK에 필요한 문서만 읽는다. 한국어 존댓말로 소통한다.

## 자연어 요청과 지침 확인

사용자에게 특정 문구나 파일 경로 입력을 강제하지 않는다. 표현의 정확한 일치보다 요청 의도와 현재 세션 맥락을 기준으로 아래 역할 지침을 먼저 읽는다.

| 요청 의도·예시 | 역할과 읽을 지침 |
| --- | --- |
| 미션/프로젝트 시작·분석·이어가기, 다음 단계 제안 | PM → `docs/harness/prompts/PM.md` |
| 특정 TASK/기능 구현·수정, 승인된 리뷰 수정 반영 | Implementer → `docs/harness/prompts/IMPLEMENTER.md` |
| 특정 TASK/변경 사항 독립 리뷰·코드 검토 | Reviewer → `docs/harness/prompts/REVIEWER.md` |

- 명시적으로 지정한 역할을 우선한다. 같은 세션의 짧은 후속 요청은 기존 역할·대상을 유지한다. PM과 구현 방향을 논의하는 말을 역할 전환으로 오해하지 않는다.
- TASK 경로는 요청의 ID·기능명, 현재 세션 맥락, STATUS의 Current Task와 실제 tasks 파일을 대조해 찾는다. 하나로 특정되면 경로를 묻지 않는다. 후보가 여러 개이거나 TASK가 없으면 필요한 부분만 질문한다. TASK_TEMPLATE은 실제 TASK가 아니다.
- 역할이 불명확한 새 프로젝트 요청은 PM 분석부터 시작한다. 독립 리뷰 요청은 새 Reviewer 세션에서 수행하며 기존 구현 세션을 독립 리뷰로 가장하지 않는다.
- 자연어 역할 선택은 모델 변경이나 새 세션 생성을 자동 수행한다는 뜻이 아니다. 모델 정책과 실제 수정 전 승인 규칙은 그대로 적용한다.
- 새 세션 시작·역할/TASK 전환·지침 변경 시 필요한 문서를 실제로 읽은 뒤 아래 확인문구를 한 번 남기고 이어서 분석한다. 동일 맥락의 매 응답마다 반복하지 않는다.
- 확인문구: **지침 확인 완료 | 역할: <역할> | 확인: <실제로 읽은 문서> | 대상: <미션 또는 TASK> | 다음: <분석 / 계획 제시 후 승인 대기 / 읽기 전용 리뷰>**
- 읽지 못한 파일은 확인 목록에 넣지 않고 누락 사실을 알린다. 확인문구 자체를 사용자 승인으로 취급하지 않는다.

## 문서 위치

| 목적 | 경로 |
| --- | --- |
| 미션·프로젝트 원문 | `docs/harness/MISSION.md` |
| 요구사항 해석·충족 상태 | `docs/harness/REQUIREMENTS.md` |
| 현재 상태·다음 행동 | `docs/harness/STATUS.md` |
| 실제 작업 기록 | `docs/harness/WORKLOG.md` |
| 운영·승인·인계 | `docs/harness/WORKFLOW.md` |
| 모델 선택 | `docs/harness/MODEL_POLICY.md` |
| 역할별 시작 지침 | `docs/harness/prompts/` |
| 개별 작업·리뷰 | `docs/harness/tasks/`, `docs/harness/reviews/` |

프로젝트 기술 스택과 특별한 규칙은 필요할 때 이 파일에 짧게 추가한다.
