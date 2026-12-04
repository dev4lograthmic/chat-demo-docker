FROM --platform=$BUILDPLATFORM node:22-alpine AS builder
WORKDIR /app
COPY . .
RUN npm install -g pnpm@latest
RUN pnpm build

FROM caddy:2-alpine
COPY --from=builder /app/dist /usr/share/caddy
EXPOSE 80