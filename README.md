# ТМ-сервис — интернет-магазин бытовой техники

React + Vite, API на Node.js (Express, Prisma, SQLite). **Docker не требуется.**

## Быстрый старт

```bash
npm install
cd server && npm install && cp -n .env.example .env && npm run db:push && npm run db:seed && cd ..

# Терминал 1
npm run dev:api

# Терминал 2
npm run dev
```

Сайт: http://localhost:5173

## Команды

| Команда | Описание |
|---------|----------|
| `npm run dev` | Фронтенд (Vite) |
| `npm run dev:api` | API в режиме разработки |
| `npm run preview` | Сборка + один сервер на :4000 |
| `npm run build:pages` | Сборка для GitHub Pages |

Подробнее: [DEPLOY.md](DEPLOY.md)
