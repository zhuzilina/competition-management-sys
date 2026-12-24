FROM node:20-alpine as build-stage

WORKDIR /app

# ==================== 彻底移除 Corepack，改用纯 NPM 方案 ====================
# 1. 先把自带的 npm 镜像源改成国内的
RUN npm config set registry https://registry.npmmirror.com

# 2. 直接用 npm 全局安装 pnpm（绕过 corepack 的在线下载限制）
RUN npm install -g pnpm

# 3. 确保 pnpm 也使用国内源
RUN pnpm config set registry https://registry.npmmirror.com
# =========================================================================

COPY .npmrc package.json pnpm-lock.yaml ./

RUN pnpm install --frozen-lockfile

COPY . .
RUN pnpm build

FROM nginx:stable-alpine as production-stage

COPY --from=build-stage /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]