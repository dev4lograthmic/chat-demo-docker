# syntax=docker/dockerfile:1

FROM caddy:2-alpine
COPY ./dist /usr/share/caddy
RUN cat > /etc/caddy/Caddyfile <<'EOF'
{
    log {
        format console
    }
}

:80 {
    root * /usr/share/caddy
    try_files {path} /index.html
    file_server
}
EOF
EXPOSE 80