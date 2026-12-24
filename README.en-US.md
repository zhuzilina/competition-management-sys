# Competition Management Platform — Web Frontend

Web admin front end for the university competition management system. It is based on [vue-pure-admin](https://github.com/pure-admin/vue-pure-admin) (v6.3.0) and provides management pages for administrators, teachers and students. The backend lives in `../backend`, and the mobile client lives in `../app`.

> [中文](./README.md) | English

## Features

- **Authentication & permissions**: login, JWT refresh, role-based menus and routes
- **Competitions**: overview, activities, search, entry
- **Awards**: my awards, applications, approval, overview, search, award entry, report printing
- **Certificates**: overview, search, entry
- **Users**: overview, create, search
- **AI assistant**: streaming chat and history on the welcome page (`src/api/ai.ts`)
- **Account**: account settings and profile

## Tech Stack

- Vue 3 + TypeScript + Vite
- Element Plus, Pinia, Vue Router, Tailwind CSS, Sass
- Axios, ECharts, VueUse, Vue I18n, dayjs
- ESLint, Prettier, Stylelint, Husky, lint-staged

## Project Structure

```
frontend/
├── src/
│   ├── api/            # API wrappers (user, comp, award, certificate, apply, team, ai, ...)
│   ├── components/     # Shared components
│   ├── layout/         # Layout components
│   ├── router/         # Routes and permissions (modules/business.ts holds business routes)
│   ├── store/          # Pinia stores
│   ├── utils/          # Utilities (HTTP client, auth, ...)
│   └── views/          # Pages (login, competition, award, certificate, user, welcome, ...)
├── build/              # Vite config and plugins
├── public/             # Static assets and platform-config.json
├── locales/            # i18n messages
├── mock/               # Mock data
├── types/              # Type declarations
├── vite.config.ts      # Dev server, proxy and build config
├── Dockerfile          # Build + Nginx runtime image
└── package.json
```

## Requirements

- Node.js `^20.19.0` or `>=22.13.0` (`.nvmrc` uses v24.12.0)
- pnpm `>= 9`

## Getting Started

```shell
cd frontend
pnpm install
pnpm dev
```

The dev server runs on port `8848` by default (`VITE_PORT` in `.env`), at `http://localhost:8848`.

### Backend Proxy

`vite.config.ts` proxies the following backend prefixes to `http://127.0.0.1:8000`:

`/user-profile`, `/user`, `/comp`, `/cert`, `/award`, `/apply`, `/team`, `/notification`, `/ai`

Add more entries to `server.proxy` if you need other backend modules (such as `/message`, `/mobile-ai`, `/note`).

## Environment Variables

Defined in `.env`, `.env.development`, `.env.production` and `.env.staging`:

| Variable | Description |
| --- | --- |
| `VITE_PORT` | Dev server port (default `8848`) |
| `VITE_APP_TITLE` | Site title |
| `VITE_PUBLIC_PATH` | Deployment base path (default `/`) |
| `VITE_ROUTER_HISTORY` | Router mode: `hash` or `h5` |
| `VITE_CDN` | Replace local libraries with CDN on build |
| `VITE_COMPRESSION` | gzip / brotli compression strategy |

Site title and theme can also be configured in `public/platform-config.json`.

## Scripts

```shell
pnpm dev            # Start dev server
pnpm build          # Build and generate version file
pnpm preview        # Preview build output
pnpm typecheck      # TypeScript / vue-tsc checks
pnpm lint           # ESLint + Prettier + Stylelint
```

## Build & Deploy

```shell
pnpm build
```

The output is in `dist/`. Docker:

```shell
docker build -t competition-admin-web .
docker run -p 80:80 competition-admin-web
```

The `Dockerfile` builds with `node:20-alpine` + pnpm and serves with `nginx:stable-alpine`. The `frontend` service in `../backend/docker-compose.yml` builds this directory as well.

## Backend Integration

- Run the backend on port `8000` (`cd ../backend && python manage.py runserver 0.0.0.0:8000`).
- Login: `/user/login/`; token refresh: `/user/token/refresh/` (`src/api/user.ts`).
- AI chat: `/ai/chat/` and `/ai/history/` (`src/api/ai.ts`).
- Backend environment and test accounts: see [../backend/Readme.md](../backend/Readme.md) and [../backend/testinfo.txt](../backend/testinfo.txt).

## License

This project is licensed under the [MIT License](LICENSE), copyright zhuzilina. It is built on vue-pure-admin (MIT); the original pure-admin copyright notice is retained in `LICENSE`.
