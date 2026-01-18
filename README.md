# 한국제기차기협회 웹사이트

전통의 현대적 계승, 세계로 향한 제기차기의 길

---

## 프로젝트 개요

한국제기차기협회 공식 웹사이트 리디자인 프로젝트입니다. 
전통적인 한지 스타일과 모던한 디자인을 융합하여, 제기차기의 역사와 현대적 가치를 효과적으로 전달하는 웹사이트를 구축합니다.

---

## 디자인 방향성

### 컨셉
"전통의 정체성을 현대적 감각으로 재해석"

### 핵심 요소
- **컬러 테마**: 따뜻한 베이지/골드 톤 유지 (#83662d, #e2c98c)
- **폰트**: 나눔명조 (제목) + Noto Sans KR (본문) 조합
- **레이아웃**: 반응형 그리드, 모던한 카드 디자인
- **패턴**: 한지 질감, 전통 띠무늬 패턴 활용

---

## 프로젝트 구조

```
koja-website/
├── index.html              # 메인 HTML 파일
├── css/
│   └── styles.css          # 메인 스타일시트
├── js/
│   └── main.js             # 메인 JavaScript 파일
├── images/
│   └── IMAGE_PROMPTS.md    # 이미지 생성 프롬프트 가이드
├── assets/                 # 이미지, 폰트 등 리소스 (추가 필요)
└── README.md              # 이 파일
```

---

## 기능 설명

### 1. 네비게이션
- 고정 헤더 (스크롤 시 스타일 변경)
- 모바일 햄버거 메뉴
- 스크롤에 따른 현재 섹션 하이라이트

### 2. 히어로 섹션
- 전체 화면 랜딩 페이지
- 스크롤 인디케이터
- 애니메이션 효과

### 3. 콘텐츠 섹션
- **역사**: 제기차기의 역사와 문화적 가치
- **협회 소개**: 비전, ESG 역할, 핵심 가치
- **사업 안내**: 6대 사업 분야 테이블
- **조직 구성**: 4단계 조직화 플랜
- **CTA**: 문의하기 및 연락처

### 4. 인터랙션
- 스크롤 애니메이션 (Fade-in 효과)
- 호버 효과 (카드, 버튼 등)
- 스무스 스크롤

---

## 설치 및 실행

### 로컬에서 실행하기

1. 프로젝트 디렉토리로 이동:
```bash
cd koja-website
```

2. 로컬 서버 시작 (선택사항):
```bash
# Python 3
python -m http.server 8000

# 또는 Node.js (http-server 설치 필요)
npx http-server
```

3. 브라우저에서 접속:
```
http://localhost:8000
```

### 단순 파일 열기
`index.html` 파일을 더블클릭하여 브라우저에서 바로 열 수 있습니다.

---

## 이미지 추가 방법

### 방법 1: 직접 이미지 추가
1. `assets/` 디렉토리에 이미지 파일 저장
2. `index.html`에서 이미지 태그 수정

### 방법 2: AI 이미지 생성
`images/IMAGE_PROMPTS.md` 파일에 있는 프롬프트를 사용하여 이미지 생성 후 추가

**추천 도구:**
- **Midjourney**: 예술적 퀄리티 높음
- **DALL-E 3**: 텍스트 렌더링 능력 우수
- **Leonardo.ai**: 인물 사진, 제품샷 강점

---

## 브라우저 호환성

- Chrome/Edge: 최신 버전
- Firefox: 최신 버전
- Safari: 최신 버전
- 모바일 브라우저: iOS Safari, Chrome Mobile

---

## 반응형 브레이크포인트

- **Desktop**: 1025px 이상
- **Tablet**: 769px ~ 1024px
- **Mobile**: 768px 이하

---

## 커스터마이징

### 색상 변경
`css/styles.css`에서 `:root` 변수 수정:

```css
:root {
  --primary: #83662d;      /* 메인 색상 */
  --secondary: #e2c98c;    /* 보조 색상 */
  --accent: #00695c;       /* 강조 색상 */
  /* ... */
}
```

### 폰트 변경
Google Fonts URL을 변경하여 폰트 커스터마이징 가능

### 로고 변경
`index.html`의 `.logo` 섹션 수정 또는 이미지로 교체

---

## GitHub 배포

### 빠른 배포 (자동 스크립트)

```bash
cd koja-website
./git-deploy.sh
```

자동 스크립트가 Git 초기화, 원격 저장소 연결, 커밋, 푸시를 자동으로 수행합니다.

상세 가이드: [GITHUB_DEPLOY.md](GITHUB_DEPLOY.md)

### GitHub Pages 설정

1. GitHub 저장소 > Settings > Pages
2. Source: `main` / `/ (root)`
3. Save 클릭
4. 배포 완료 후 URL로 접속

---

## 추후 개선 사항

### Phase 1 (필수)
- [ ] 실제 이미지 추가 (로고, 히어로 배경 등)
- [ ] SEO 메타 태그 최적화
- [ ] Favicon 추가
- [ ] GitHub에 배포 완료

### Phase 2 (추천)
- [ ] 동영상 컨텐츠 추가 (제기차기 시연)
- [ ] 인터랙티브 제기차기 게임
- [ ] 다국어 지원 (영문, 중문)

### Phase 3 (고급)
- [ ] 백엔드 연동 (공지사항, 대회 일정 등)
- [ ] 회원 가입/로그인 기능
- [ ] 온라인 선수 등록 시스템

---

## 연락처

- **웹사이트**: www.koja.co.kr
- **이메일**: info@koja.co.kr

---

## 라이선스

Copyright © 2025 Korea Jegichagi Association. All rights reserved.

---

## 제작자

디자인 기획 및 개발: OpenCode AI Assistant