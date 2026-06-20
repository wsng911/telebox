# wsng911/telebox Docker 镜像

基于 TeleBoxOrg/TeleBox，支持 `linux/amd64` + `linux/arm64`，预装 Node.js 24 + PM2。

Docker Hub：[wsng911/telebox](https://hub.docker.com/r/wsng911/telebox)

## 快速部署

```bash
mkdir -p /home/telebox/plugins
cd /home/telebox

cat > .env << 'EOF'
TB_PREFIX=,
TB_SUDO_PREFIX=# $
TB_LISTENER_HANDLE_EDITED=sudo sure
EOF

cat > config.json << 'EOF'
{
  "api_id": YOUR_API_ID,
  "api_hash": "YOUR_API_HASH"
}
EOF

cat > docker-compose.yml << 'EOF'
services:
  telebox:
    image: wsng911/telebox:latest
    container_name: telebox
    restart: unless-stopped
    volumes:
      - ./config.json:/app/config.json
      - ./plugins:/app/plugins
      - ./.env:/app/.env
    stdin_open: true
    tty: true
EOF

docker compose up -d
```

## 构建镜像

```bash
# 克隆源码
git clone https://github.com/TeleBoxOrg/TeleBox.git app

# 多平台构建并推送
docker buildx build --platform linux/arm64,linux/amd64 \
  -t wsng911/telebox:latest \
  -t wsng911/telebox:2.8 \
  --push .
```

## 常用命令

```bash
# 查看日志
docker logs telebox --tail 50

# 更新镜像
cd /home/telebox
docker compose pull && docker compose up -d

# 重启
docker restart telebox

# 进入容器
docker exec -it telebox bash
```

## 插件安装

在 Telegram 发送消息安装（`,` 为默认前缀）：

```
,tpm i <插件名>               # 安装单个插件
,tpm i plugin1 plugin2       # 批量安装
,tpm i all                   # 安装全部
,tpm ls                      # 查看已安装
,tpm update                  # 更新所有插件
```

## 版本历史

| Tag | 说明 |
|-----|------|
| `2.8` / `latest` | Node.js 24，TeleBox v0.2.8，支持 arm64+amd64 |
| `2.1` | Node.js 20，TeleBox v0.2.7 |
