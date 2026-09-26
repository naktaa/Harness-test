# Requirements

최종 기준은 MISSION.md 원문입니다. 아래는 원문과 구분한 PM 해석이며 모든 기능은 미구현·미검증입니다.

## Required

- [ ] REQ-001 실행/CLI: 모든 명령 --help, 기본 대화형 입력, 옵션 표기는 --로 통일(원문 4절; 7절 충돌은 Notes 참고). search/list/summary/export/import/delete는 옵션 허용, update 방식은 하나로 고정해 문서화.
- [ ] REQ-002 모델: 유일 id, income/expense type, YYYY-MM-DD date, 양수 amount, category, 선택 memo/tags를 갖는 dataclass 또는 동등 구조. 최소 2개 클래스(4절).
- [ ] REQ-003 검증: 잘못된 날짜·0/음수 금액·type·미등록 category를 재입력 또는 오류로 처리(4절). CSV amount는 양수 정수.
- [ ] REQ-004 저장: JSONL 또는 CSV 한 포맷, transactions/categories/budgets 등 최소 3개 파일 영구 저장, 저장 폴더 옵션 변경 지원. 파일 부재 시 생성 또는 초기화 안내; 빈 카테고리는 기본값 생성 또는 등록 안내 후 add 차단 중 선택(2·4·7절).
- [ ] REQ-005 add: 대화형 필드 입력, 등록 카테고리 확인, 저장 후 생성 id 출력(4절).
- [ ] REQ-006 list: 최신순, 기본값 있는 --limit N, 파일 전체 일괄 로드 없이 제너레이터 스트리밍(4절).
- [ ] REQ-007 update/delete: id 기반 수정·삭제, 없는 id 메시지, update 입력 방식 고정, 파일 재작성 안정성 고려(4절). 원자적 교체 자체는 권장/보너스.
- [ ] REQ-008 search: --from/--to/--category/--type/--q/--tag 조건, 최신순, 제너레이터 스트리밍 유지(4절).
- [ ] REQ-009 summary: --month, --top N, 총수입/총지출/잔액, 카테고리별 지출 TOP N, 데이터 없는 달 안내(4절).
- [ ] REQ-010 budget: set --month --amount 영구 저장, summary에서 설정 예산 사용률과 초과 경고 및 조회(2·4절).
- [ ] REQ-011 category: add/list/remove, 사용 중인 카테고리는 삭제 차단 또는 대체 요구(4절).
- [ ] REQ-012 import/export: CSV 일괄 등록 및 조건부 내보내기, 처리 건수 출력. export는 월 또는 기간 조건 필수. UTF-8/헤더, 필수 date/type/category/amount, 선택 memo/tags, tags는 쉼표 구분(4절).
- [ ] REQ-013 공통 처리: 데코레이터 1개 이상 구현·실제 적용, 오류는 원인+해결 힌트로 출력하고 스택트레이스 금지, 정상 exit 0/오류 nonzero(4·7절).
- [ ] REQ-014 구조/학습: 최소 3개 모듈, 타입 힌트 적용, 모델/저장소/서비스/CLI 책임과 제너레이터·데코레이터·타입 계약 설명 가능(1·3·4절).
- [ ] REQ-015 README: 실행 방법, 저장 위치/형식, 주요 명령 예시, import/export CSV 스키마, update 입력 방식 명시(2·4절).

## Optional

독립적인 선택 기능은 아래 Bonus에 분류합니다. 다음은 필수 기능의 구현 선택지이며 기능 생략 허용이 아닙니다.

- 저장 포맷 JSONL/CSV, update 옵션/대화형, 초기 카테고리 기본 생성/등록 안내, 사용 중 카테고리 삭제 차단/대체 요구: 미결정.
- python -m budget_app 실행, ./data 기본 경로, CLI/서비스/저장소/모델 책임 분리는 권장안.

## Bonus

모두 미채택이며 필수 완료 조건에 포함하지 않습니다(5절).

- [ ] BONUS-001 타임스탬프 백업.
- [ ] BONUS-002 반복 내역 등록 및 특정 월 자동 생성.
- [ ] BONUS-003 외부 라이브러리 없는 출력 테이블 정렬.
- [ ] BONUS-004 update/delete 임시 파일 + rename 원자적 교체 강화.

## Constraints

- Python 3.10 이상, 표준 라이브러리만 사용, 외부 pip 의존성 금지(6·7절).
- 영구 저장은 JSONL/CSV 중 한 가지. 교환용 import/export CSV는 별도 필수 요구.
- 실행·테스트는 사용자 수행. 구현만으로 완료 체크하지 않음(AGENTS.md).

## Notes

### 사용자 확인이 필요한 해석

1. 옵션 표기: 4절은 -- 통일, 7절은 - 통일로 충돌. 구체적 설명 및 실행 예시에 맞춰 -- 사용을 제안하며 승인 전 미확정.
2. 최신순: 거래 날짜 내림차순을 제안. 동일 날짜 순서는 구현 계획에서 명시. 입력/등록 순서를 의미하는지 확인 필요하며 스트리밍 저장·조회 설계에 영향.
3. import 오류 행 정책(전체 취소/정상 행 반영), 중복 행 정책은 원문 미지정. 해당 Step 전에 결정하며 예시의 skipped=0을 특정 정책 의무로 해석하지 않음.
4. 금액은 CSV 스키마와 일관되게 모든 입력에서 양수 정수를 쓰는 방안을 제안. 일반 거래의 소수 허용 여부는 원문 미지정.
5. 2절은 “10가지”라고 서술하면서 import/export를 함께 나열함. 두 명령 모두 필수로 추적.
6. import/export 구문의 깨진 경로 표기는 2절 및 8절 예시로 보완해 해석하되 원문은 수정하지 않음.

완료 체크는 사용자 실제 검증 결과와 TASK/WORKLOG 근거로만 갱신합니다.
