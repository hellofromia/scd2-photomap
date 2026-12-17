# 우리 사진 지도

나와 학우들이 찍은 사진을 한 장의 큰 지도 위에 모으는 사이트예요.
사진을 올리면 대표 색을 읽어서 자리가 정해지고(비슷한 색끼리 모임), 누구나 원본을 내려받고 댓글을 달 수 있어요.

- 사이트: GitHub Pages (이 저장소)
- 사진 파일, 댓글 저장: Supabase (무료 플랜으로 충분)
- `config.js`가 비어 있으면 `demo/`의 샘플 이미지로 보이는 미리보기 모드예요.

## 처음 한 번 설정

1. **Supabase 테이블 만들기**
   Supabase 대시보드 → 프로젝트 선택(새로 만들어도 되고 쓰던 걸 써도 됨) → SQL Editor → `supabase/setup.sql` 내용을 통째로 붙여 넣고 Run.
2. **키 넣기**
   Project Settings → API 에서 `Project URL`과 `anon public` 키를 복사해 `config.js`의 두 칸에 넣기.
   anon 키는 공개돼도 괜찮아요. setup.sql 규칙대로 보기, 올리기, 댓글만 할 수 있어요.
3. **GitHub Pages 켜기**
   저장소 Settings → Pages → Branch를 `main`, 폴더 `/ (root)`로 → Save.
   1~2분 뒤 `https://hellofromia.github.io/scd2-photomap/` 에서 열려요.

## 관리

- 사진 지우기: Supabase → Table Editor → `photos`에서 그 행 삭제(댓글도 같이 지워짐), Storage → `photos` 버킷에서 같은 이름의 파일 두 개(원본, `-t.jpg`) 삭제.
- 댓글 지우기: Table Editor → `comments`에서 행 삭제.
- 자리 옮기기: `photos` 행의 `x`, `y` 숫자를 바꾸면 돼요.

## 파일

- `index.html` 사이트 전체 (지도, 올리기, 내려받기, 댓글)
- `config.js` Supabase 주소와 키
- `supabase/setup.sql` 테이블, 규칙, 사진 보관함 만들기
- `demo/` 미리보기용 샘플 이미지 (실제 사진 아님)
