#!/bin/sh
# 유니마켓 페이지 publish 스크립트
# 사용법: ./publish.sh "커밋 메시지"
set -e
cd "$(dirname "$0")"
MSG="${1:-Update products.json}"
git add -A
if git diff --cached --quiet; then
  echo "변경 사항이 없습니다."
else
  git commit -m "$MSG"
fi
git push origin main
git push origin main:gh-pages
echo "배포 반영까지 보통 1~2분 걸립니다: https://kty4042-cyber.github.io/yoonymarket/"
