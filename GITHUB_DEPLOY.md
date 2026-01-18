# GitHub 배포 가이드

이 가이드는 한국제기차기협회 웹사이트를 GitHub에 배포하는 방법을 설명합니다.

---

## 방법 1: 자동 스크립트 사용 (추천)

### 전제 조건
- Git 설치 필요
- GitHub 계정 필요
- GitHub 저장소 생성 필요

### 단계 1: GitHub 저장소 생성

1. [GitHub](https://github.com) 접속
2. 로그인 후 **New repository** 클릭
3. 저장소 이름 입력 (예: `koja-website`)
4. Public/Private 선택
5. **Create repository** 클릭
6. 생성된 저장소 URL 복사 (예: `https://github.com/username/koja-website.git`)

### 단계 2: 배포 스크립트 실행

```bash
cd koja-website
./git-deploy.sh
```

스크립트가 다음 단계들을 자동으로 수행합니다:
- Git 저장소 초기화
- 원격 저장소 연결
- 파일 추가 및 커밋
- GitHub에 푸시

### 단계 3: GitHub Pages 활성화

1. GitHub 저장소 접속
2. **Settings** > **Pages** 클릭
3. **Source** 설정:
   - Branch: `main` (또는 `master`)
   - Folder: `/ (root)`
4. **Save** 클릭

배포가 완료되면 GitHub에서 제공하는 URL로 웹사이트 접속 가능합니다.

---

## 방법 2: 수동으로 배포

### 단계 1: Git 설치 확인

```bash
git --version
```

설치되어 있지 않으면:
- **Windows**: https://git-scm.com/download/win
- **macOS**: `brew install git`
- **Linux**: `sudo apt-get install git`

### 단계 2: Git 사용자 설정

```bash
git config --global user.name "이름"
git config --global user.email "이메일@example.com"
```

### 단계 3: Git 저장소 초기화

```bash
cd koja-website
git init
git branch -M main
```

### 단계 4: 원격 저장소 연결

```bash
git remote add origin https://github.com/username/repository.git
```

`username/repository` 부분을 본인의 저장소 정보로 교체하세요.

### 단계 5: 파일 추가 및 커밋

```bash
git add .
git commit -m "feat: 한국제기차기협회 웹사이트 초기 배포"
```

### 단계 6: GitHub에 푸시

```bash
git push -u origin main
```

처음 푸시할 때 GitHub 사용자명과 비밀번호 (또는 Personal Access Token)가 필요합니다.

---

## 방법 3: SSH 키 사용 (보안 강화)

### SSH 키 생성

```bash
ssh-keygen -t ed25519 -C "이메일@example.com"
```

### SSH 키 복사

```bash
cat ~/.ssh/id_ed25519.pub
```

복사된 내용을:
1. GitHub > Settings > SSH and GPG keys
2. New SSH key
3. Key에 붙여넣기
4. Add SSH key

### SSH URL로 연결

```bash
git remote set-url origin git@github.com:username/repository.git
git push -u origin main
```

---

## GitHub로 푸시 후 GitHub Pages 설정

### 단계 1: Settings 접속

GitHub 저장소 > **Settings** 탭

### 단계 2: Pages 설정

왼쪽 메뉴에서 **Pages** 클릭

### 단계 3: Build and deployment 설정

- **Source**: Deploy from a branch
- **Branch**: `main`
- **Folder**: `/ (root)`
- **Save** 클릭

### 단계 4: 배포 확인

약 1-2분 후 배포가 완료되면 다음 URL로 접속 가능:

```
https://username.github.io/repository/
```

---

## 트러블슈팅

### 오류: Permission denied (publickey)

**해결:** SSH 키를 설정했는지 확인
```bash
ssh -T git@github.com
```

### 오류: ! [rejected] main -> main (fetch first)

**해결:** 원격 저장소와 병합
```bash
git pull --rebase origin main
git push origin main
```

### 오류: remote: Invalid username or password

**해결:** Personal Access Token 사용
1. GitHub > Settings > Developer settings > Personal access tokens
2. Generate new token (classic)
3. 토큰 생성 후 비밀번호 대신 사용

---

## 지속적인 업데이트

### 변경 후 푸시

```bash
git add .
git commit -m "feat: 업데이트 내용"
git push origin main
```

### GitHub Pages 자동 배포

GitHub Pages가 자동으로 감지하여 1-2분 내에 배포됩니다.

---

## 참고 자료

- [GitHub Pages 공식 문서](https://docs.github.com/en/pages)
- [Git 사용법](https://git-scm.com/docs)
- [GitHub CLI 설치](https://cli.github.com/)

---

## 도움말

문제가 발생하면:
1. GitHub 저장소 URL이 올바른지 확인
2. Git 사용자 정보가 설정되었는지 확인
3. SSH 키가 올바르게 설정되었는지 확인