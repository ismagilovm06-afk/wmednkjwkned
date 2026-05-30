# Запуск и публикация «ТМ-сервис»

Docker не используется. Проект работает через **Node.js** и **Vite**.

## Локальная разработка

Два терминала:

```bash
# Терминал 1 — API (порт 4000)
cd server
cp .env.example .env   # при первом запуске
npm install
npm run db:push
npm run db:seed
npm run dev
```

```bash
# Терминал 2 — фронтенд (порт 5173)
npm install
npm run dev
```

Откройте: **http://localhost:5173** (запросы `/api` проксируются на 4000).

Демо-вход:
- Админ: `admin@shop.ru` / `admin123`
- Клиент: `client@shop.ru` / `client2026`

## Один сервер (сборка + API + сайт)

Без Vite, всё на порту 4000:

```bash
npm install
cd server && npm install && cp -n .env.example .env && cd ..
npm run preview
```

Откройте: **http://localhost:4000**

Перед production в `server/.env` задайте `JWT_SECRET` (`openssl rand -hex 32`).

## GitHub Pages (бесплатно, без API)

Сайт: **https://ismagilovm06-afk.github.io/E-commerce-website-design/**

1. GitHub → **Settings → Pages → Source: GitHub Actions**
2. Push в `main` — деплой из `.github/workflows/deploy-pages.yml`
3. Локально: `npm run build:pages`

На Pages нет Node.js — каталог, вход и заказы работают через **localStorage** (те же демо-логины).

## Публикация на свой домен (VPS без Docker)

1. Установите **Node.js 22** на сервере.
2. Загрузите проект (`git clone` или архив `bash scripts/prepare-publish.sh`).
3. На сервере:

```bash
npm install
cd server && npm install && cp .env.example .env && nano .env && cd ..
npm run build
cd server && npm run db:push && npm run db:seed && npm run build && cd ..
NODE_ENV=production npm run start --prefix server
```

4. Настройте **Nginx** или **Caddy** как reverse proxy на `127.0.0.1:4000` и HTTPS (Let's Encrypt).

Обновление: `git pull`, снова `npm run build` и перезапуск `npm run start --prefix server`.

## Частые проблемы

| Проблема | Решение |
|----------|---------|
| Пустой каталог | `cd server && npm run db:seed` |
| Ошибка входа локально | Запущен ли API (`npm run dev` в `server/`) |
| GitHub Pages — нет картинок | Пересоберите: `npm run build:pages` и push |
| Production падает при старте | Задайте `JWT_SECRET` в `server/.env` |
