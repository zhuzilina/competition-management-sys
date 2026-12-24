# 学科竞赛管理平台前端

学科竞赛管理系统的 Web 管理端，基于 [vue-pure-admin](https://github.com/pure-admin/vue-pure-admin)（v6.3.0）改造，面向管理员、教师和学生提供竞赛业务管理界面。后端服务见 `../backend`，移动端见 `../app`。

> 中文 | [English](./README.en-US.md)

## 功能模块

- **登录与权限**：账号登录、JWT 刷新、按角色控制的菜单与路由
- **竞赛管理**：总览、竞赛活动、查询竞赛、竞赛录入
- **获奖管理**：我的获奖、获奖申请、审核、总览、查询、奖项录入、报表打印
- **证书管理**：总览、证书查询、证书录入
- **用户管理**：总览、创建用户、查询用户
- **小易 AI**：首页内置 AI 对话（流式输出、历史记录），接口见 `src/api/ai.ts`
- **个人中心**：账号设置、个人资料

## 技术栈

- Vue 3 + TypeScript + Vite
- Element Plus、Pinia、Vue Router、Tailwind CSS、Sass
- Axios、ECharts、VueUse、Vue I18n、dayjs 等
- 代码规范：ESLint、Prettier、Stylelint、Husky、lint-staged

## 目录结构

```
frontend/
├── src/
│   ├── api/            # 接口封装：user、comp、award、certificate、apply、team、ai 等
│   ├── assets/         # 静态资源
│   ├── components/     # 通用组件
│   ├── config/         # 平台配置
│   ├── directives/     # 自定义指令
│   ├── layout/         # 布局
│   ├── plugins/        # 插件注册
│   ├── router/         # 路由与权限（modules/business.ts 为业务路由）
│   ├── store/          # Pinia 状态
│   ├── style/          # 样式
│   ├── utils/          # 工具（含 http 封装、auth）
│   └── views/          # 页面：login、competition、award、certificate、user、welcome 等
├── build/              # Vite 构建配置与插件
├── public/             # 静态资源与 platform-config.json
├── locales/            # 国际化文案
├── mock/               # 模拟数据
├── types/              # 类型声明
├── vite.config.ts      # Vite 配置（端口、代理、构建）
├── Dockerfile          # 构建 + Nginx 运行镜像
├── nginx.conf          # Nginx 配置
├── pnpm-workspace.yaml # pnpm allowBuilds 配置
└── package.json
```

## 环境要求

- Node.js：`^20.19.0` 或 `>=22.13.0`（仓库 `.nvmrc` 为 v24.12.0）
- pnpm：`>= 9`（项目使用 pnpm，`pnpm-lock.yaml` 为锁定文件）

## 快速开始

```shell
cd frontend
pnpm install
pnpm dev
```

开发服务器默认端口 `8848`（`.env` 中的 `VITE_PORT`），访问 `http://localhost:8848`。

### 后端接口代理

`vite.config.ts` 中 `BASE_URL = "http://127.0.0.1:8000"`，开发环境已代理以下后端前缀：

`/user-profile`、`/user`、`/comp`、`/cert`、`/award`、`/apply`、`/team`、`/notification`、`/ai`

如需访问其他后端模块（如 `/message`、`/mobile-ai`、`/note` 等），请在 `server.proxy` 中补充对应代理规则，或直接使用后端完整地址。

## 环境变量

变量定义在 `.env`、`.env.development`、`.env.production`、`.env.staging`：

| 变量 | 说明 |
| --- | --- |
| `VITE_PORT` | 本地开发端口，默认 `8848` |
| `VITE_APP_TITLE` | 站点标题（`易优学科竞赛管理平台`） |
| `VITE_PUBLIC_PATH` | 部署基础路径，默认 `/` |
| `VITE_ROUTER_HISTORY` | 路由模式：`hash` 或 `h5` |
| `VITE_CDN` | 打包时是否使用 CDN 替换本地库 |
| `VITE_COMPRESSION` | gzip / brotli 压缩策略 |

站点标题、主题等还可在 `public/platform-config.json` 中配置。

## 常用脚本

```shell
pnpm dev            # 启动开发服务器
pnpm build          # 类型检查/构建并生成版本文件
pnpm preview        # 预览构建产物
pnpm typecheck      # TypeScript / vue-tsc 类型检查
pnpm lint           # ESLint + Prettier + Stylelint
```

## 构建与部署

```shell
pnpm build
```

产物输出到 `dist/`。镜像构建：

```shell
docker build -t competition-admin-web .
docker run -p 80:80 competition-admin-web
```

`Dockerfile` 使用 `node:20-alpine` 安装 pnpm 并构建，运行阶段基于 `nginx:stable-alpine`。后端 `../backend/docker-compose.yml` 中的 `frontend` 服务也会构建本目录。

## 与后端联调

- 确保后端已在 `8000` 端口运行（`cd ../backend && python manage.py runserver 0.0.0.0:8000`）。
- 登录接口为 `/user/login/`，令牌刷新接口为 `/user/token/refresh/`，详见 `src/api/user.ts`。
- AI 对话接口为 `/ai/chat/` 与 `/ai/history/`，详见 `src/api/ai.ts`。
- 后端环境变量与测试账号见 [../backend/Readme.md](../backend/Readme.md) 和 [../backend/testinfo.txt](../backend/testinfo.txt)。

## 开源协议

本项目采用 [MIT License](LICENSE) 开源协议，版权归 zhuzilina 所有；项目基于 vue-pure-admin 改造，`LICENSE` 中保留了 pure-admin 的原始版权声明。
