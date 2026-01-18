#!/bin/bash

# 한국제기차기협회 웹사이트 GitHub 배포 스크립트
# 사용법: ./git-deploy.sh

set -e

echo "=================================="
echo "  한국제기차기협회 웹사이트 배포"
echo "=================================="
echo ""

# 설정 변수
PROJECT_NAME="koja-website"
DEFAULT_BRANCH="main"

# 저장소 URL 확인
if [ -z "$1" ]; then
    echo "GitHub 저장소 URL을 입력해주세요:"
    echo "예시: https://github.com/username/repository.git"
    read -p "> " REPO_URL
else
    REPO_URL="$1"
fi

if [ -z "$REPO_URL" ]; then
    echo "오류: 저장소 URL이 입력되지 않았습니다."
    exit 1
fi

# 사용자 정보 확인
echo ""
echo "Git 사용자 정보 확인"
read -p "이름 (Name): " GIT_NAME
read -p "이메일 (Email): " GIT_EMAIL

if [ -n "$GIT_NAME" ]; then
    git config user.name "$GIT_NAME"
fi
if [ -n "$GIT_EMAIL" ]; then
    git config user.email "$GIT_EMAIL"
fi

# 현재 디렉토리 확인
CURRENT_DIR=$(basename "$(pwd)")
if [ "$CURRENT_DIR" != "$PROJECT_NAME" ]; then
    echo "오류: $PROJECT_NAME 디렉토리에서 이 스크립트를 실행해주세요."
    exit 1
fi

# Git 초기화 여부 확인
if [ -d ".git" ]; then
    echo ""
    echo "이미 Git 저장소가 초기화되어 있습니다."
    read -p "계속하시겠습니까? (y/n): " CONTINUE
    if [ "$CONTINUE" != "y" ] && [ "$CONTINUE" != "Y" ]; then
        echo "취소되었습니다."
        exit 0
    fi
else
    echo ""
    echo "1. Git 저장소 초기화 중..."
    git init
    git branch -M "$DEFAULT_BRANCH"
    echo "   ✓ 초기화 완료"
fi

# 원격 저장소 연결
echo ""
echo "2. 원격 저장소 연결 중..."
if git remote get-url origin > /dev/null 2>&1; then
    echo "   기존 원격 저장소 발견"
    git remote set-url origin "$REPO_URL"
    echo "   ✓ 원격 저장소 URL 업데이트 완료"
else
    git remote add origin "$REPO_URL"
    echo "   ✓ 원격 저장소 연결 완료"
fi

# 파일 추가
echo ""
echo "3. 파일 추가 중..."
git add .
echo "   ✓ 파일 추가 완료"

# 변경 사항 확인
if [ -z "$(git status --porcelain)" ]; then
    echo ""
    echo "커밋할 변경 사항이 없습니다."
    exit 0
fi

# 커밋 메시지
echo ""
echo "4. 변경 사항 커밋 중..."
COMMIT_MESSAGE="feat: 한국제기차기협회 웹사이트 초기 배포

- 전통+현대 융합 디자인 적용
- 반응형 레이아웃 구현
- 모바일 지원 추가
- 이미지 생성 프롬프트 가이드 포함"

git commit -m "$COMMIT_MESSAGE"
echo "   ✓ 커밋 완료"

# 푸시
echo ""
echo "5. GitHub로 푸시 중..."
echo "   저장소: $REPO_URL"
echo ""

git push -u origin "$DEFAULT_BRANCH"

echo ""
echo "=================================="
echo "  ✓ 배포 완료!"
echo "=================================="
echo ""
echo "GitHub 저장소에서 웹사이트를 확인하세요:"
echo "$REPO_URL"
echo ""
echo "GitHub Pages로 호스팅하려면:"
echo "Settings > Pages > Source: main / root"
echo ""