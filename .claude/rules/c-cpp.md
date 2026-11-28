---
paths:
  - "**/*.{c,h,cc,cpp,hpp}"
---

# C/C++ 안전 점검

구현 점검과 리뷰에서 이번 변경에 해당하는 항목만 확인합니다.

- 포인터: null·dangling·초기화 안 된 포인터, 해제 후 사용, 이중 해제
- 경계: 배열 인덱스, 버퍼 길이, 문자열 종료 문자, 정수 오버플로
- 소유권·수명: 누가 할당하고 누가 해제하는지, 실패 경로에서도 해제되는지
- 자원: 파일·소켓·fd를 모든 경로에서 닫는지
- 학습 미션에서 malloc/free·new/delete가 요구되면 피하지 말고 올바른 사용과 해제를 보여줍니다. 그렇지 않으면 불필요한 동적 할당을 만들지 않습니다.
- 소유권이 넘어가는 함수와 해제 책임은 주석으로 남깁니다.
- 빌드 점검은 경고를 켜고 합니다: `-Wall -Wextra -g`. 가능하면 `-fsanitize=address,undefined`로 부작용 없는 테스트를 돌립니다.
- 누수 확인: Linux는 sanitizer(LeakSanitizer 포함)로 봅니다. macOS는 LeakSanitizer를 지원하지 않으므로 sanitizer 없이 빌드해 `leaks --atExit -- ./build/<실행 파일>`로 확인합니다.
- 빌드 결과와 임시 테스트 파일은 `build/`(임시는 `build/tmp/`)에만 둡니다.
