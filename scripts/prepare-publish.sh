#!/usr/bin/env bash
# Архив проекта для загрузки на сервер (без Docker).
# Использование: bash scripts/prepare-publish.sh

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

ARCHIVE="tm-shop-deploy.tar.gz"

echo "=== Архив «ТМ-сервис» для сервера (Node.js) ==="
echo ""

echo "1. Проверка сборки..."
npm run build
npm run build --prefix server

echo ""
echo "2. Архив:"
tar czf "$ARCHIVE" \
  --exclude=node_modules \
  --exclude=server/node_modules \
  --exclude=dist \
  --exclude=server/dist \
  --exclude=.git \
  --exclude='*.tar.gz' \
  --exclude=server/prisma/*.db \
  .
echo "   Создан: $ROOT/$ARCHIVE"
echo ""
echo "3. На сервере:"
echo "   tar xzf $ARCHIVE -C tm-shop && cd tm-shop"
echo "   npm install && cd server && npm install && cp .env.example .env && cd .."
echo "   npm run build && cd server && npm run db:push && npm run db:seed && npm run build"
echo "   NODE_ENV=production npm run start --prefix server"
echo ""
echo "Подробно: DEPLOY.md"
