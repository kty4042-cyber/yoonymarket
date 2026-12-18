# 유니마켓 (Yoonymarket) 웹페이지

Threads `@yoonymarket1004` 프로필에 연결하는 '유니마켓' 모바일 상품 모음 페이지입니다.
GitHub Pages로 배포되며, **`products.json`만 수정해서 push하면 페이지에 상품 카드가 자동으로 추가**됩니다.

- 배포 주소: https://kty4042-cyber.github.io/yoonymarket/
- 로컬 경로: `projects/yoonymarket`

## 파일 구조

| 파일 | 역할 |
| --- | --- |
| `index.html` | 페이지 전체 (디자인·검색·카테고리 필터·카드 렌더링 스크립트 포함, 외부 빌드 없음) |
| `products.json` | 상품 목록 데이터 (배열) |
| `icon.svg` | 파비콘 |

## 상품 추가 방법

`products.json`은 아래 형태의 **JSON 배열**입니다. 배열에 객체를 추가하고 commit → push 하면 1~2분 안에 페이지에 반영됩니다.

```json
[
  {
    "id": "p001",
    "number": 1,
    "title": "상품 이름",
    "category": "생활/주방",
    "summary": "한두 줄 소개 문구",
    "badge": "오늘의 특가",
    "image": "https://.../image.jpg",
    "url": "https://link.coupang.com/a/...",
    "date": "2026-12-21"
  }
]
```

### 필드 설명

| 필드 | 필수 | 설명 |
| --- | --- | --- |
| `id` | 권장 | 상품 고유 ID (검색에도 사용됨) |
| `number` | 권장 | 화면에 `No. 12`처럼 표시되는 상품 번호. 검색창에서 번호로 찾을 수 있음 |
| `title` | 필수 | 상품명 |
| `category` | 권장 | `생활/주방`, `가전/디지털`, `식품/생필품` 중 하나. 다른 값을 쓰면 필터에 자동으로 추가됨 |
| `summary` | 선택 | 카드에 보여줄 짧은 설명 |
| `badge` | 선택 | 카드 이미지 위 배지 문구 (예: `오늘의 특가`, `가성비 추천`) |
| `image` | 선택 | 상품 이미지 URL. 없으면 카테고리 아이콘 플레이스홀더가 표시됨 |
| `url` | 권장 | 쿠팡 파트너스 링크 (`https://`로 시작해야 함). 없으면 '링크 준비 중'으로 표시 |
| `date` | 권장 | `YYYY-MM-DD`. 최신 날짜가 위로 정렬됨 |

### 규칙

- `products.json`이 빈 배열 `[]`이면 "오늘의 추천 특가를 준비 중이에요 · 곧 업데이트됩니다" 안내 카드가 보입니다.
- 상품이 1개 이상이면 자동으로 카드 목록으로 바뀌고, 검색창과 카테고리 필터가 동작합니다.
- 상품이 없을 때 가짜 상품이나 깨진 링크를 넣지 않습니다.
- 페이지 하단에 쿠팡 파트너스 고지 문구가 고정으로 들어가 있습니다.

## git push 후

GitHub Pages는 이 저장소의 **`gh-pages` 브랜치**에서 배포됩니다. (기본 브랜치 `main`에는 같은 내용이 사본으로 있음)
이 저장소의 로컬 git에는 `git push` 한 번으로 `main`과 `gh-pages`에 함께 올라가도록 설정되어 있습니다.

```bash
cd projects/yoonymarket
# products.json 수정 후
git add -A
git commit -m "Add product #1"
git push
```

또는 `./publish.sh "Add product #1"` 을 실행하면 커밋과 두 브랜치 push를 한 번에 합니다.
push 후 1~2분 안에 https://kty4042-cyber.github.io/yoonymarket/ 에 반영됩니다.
