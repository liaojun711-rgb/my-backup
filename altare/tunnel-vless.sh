#!/bin/bash
# Altare sandbox：把 VLESS 节点改成 WebSocket，并用免费 Cloudflare Tunnel 暴露出去
# 原理：Cloudflare 隧道在出方向建连接，不需要 Altare 再分配入站端口
# 用法：在 sandbox 终端里执行：bash tunnel-vless.sh
set -e

SB_DIR="$HOME/sing-box"
CF_DIR="$HOME/cloudflared"
mkdir -p "$CF_DIR"

echo "== 1/6 检测架构 =="
ARCH=$(uname -m)
case "$ARCH" in
  x86_64|amd64) CF_ARCH="amd64" ;;
  aarch64|arm64) CF_ARCH="arm64" ;;
  *) echo "不支持的架构: $ARCH"; exit 1 ;;
esac
echo "架构: $ARCH -> $CF_ARCH"

echo "== 2/6 下载 cloudflared =="
if [ ! -x "$CF_DIR/cloudflared" ]; then
  curl -fL "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-${CF_ARCH}" -o "$CF_DIR/cloudflared"
  chmod +x "$CF_DIR/cloudflared"
fi
"$CF_DIR/cloudflared" --version

echo "== 3/6 读取原有 UUID（保持节点不变） =="
UUID=$(grep -o '"uuid": *"[^"]*"' "$SB_DIR/config.json" | head -1 | cut -d'"' -f4)
if [ -z "$UUID" ]; then UUID=$("$SB_DIR/sing-box" generate uuid); echo "未找到原 UUID，已生成新 UUID"; fi
echo "UUID: $UUID"

echo "== 4/6 改写 sing-box 配置为 VLESS + WebSocket（本机 10000 端口） =="
pkill -f "sing-box run" 2>/dev/null || true
sleep 1
cat > "$SB_DIR/config.json" <<EOF
{
  "log": { "level": "info" },
  "inbounds": [
    {
      "type": "vless",
      "tag": "vless-ws",
      "listen": "127.0.0.1",
      "listen_port": 10000,
      "users": [ { "uuid": "$UUID" } ],
      "transport": {
        "type": "ws",
        "path": "/vless"
      }
    }
  ],
  "outbounds": [ { "type": "direct", "tag": "direct" } ]
}
EOF
"$SB_DIR/sing-box" check -c "$SB_DIR/config.json"

cat > "$SB_DIR/start.sh" <<'EOS'
#!/bin/bash
cd "$(dirname "$0")"
pkill -f "sing-box run" 2>/dev/null || true
nohup ./sing-box run -c ./config.json > ./sing-box.log 2>&1 &
sleep 2
pgrep -f "sing-box run" >/dev/null && echo "sing-box 运行中" || echo "sing-box 启动失败，请看 ./sing-box.log"
EOS
chmod +x "$SB_DIR/start.sh"
bash "$SB_DIR/start.sh"

echo "== 5/6 写入一键恢复脚本（sandbox 重启后用它恢复，隧道地址会变） =="
cat > "$CF_DIR/start-tunnel.sh" <<'EOS'
#!/bin/bash
SB_DIR="$HOME/sing-box"
CF_DIR="$HOME/cloudflared"
bash "$SB_DIR/start.sh"
pkill -f "cloudflared tunnel" 2>/dev/null || true
sleep 1
nohup "$CF_DIR/cloudflared" tunnel --url http://localhost:10000 > "$CF_DIR/tunnel.log" 2>&1 &
echo "隧道启动中，最多等 60 秒..."
HOST=""
for i in $(seq 1 30); do
  sleep 2
  HOST=$(grep -o 'https://[a-z0-9-]*\.trycloudflare\.com' "$CF_DIR/tunnel.log" 2>/dev/null | head -1 | sed 's|https://||')
  if [ -n "$HOST" ]; then break; fi
done
if [ -z "$HOST" ]; then
  echo "未拿到隧道地址，请查看日志：$CF_DIR/tunnel.log"
  tail -20 "$CF_DIR/tunnel.log"
  exit 1
fi
UUID=$(grep -o '"uuid": *"[^"]*"' "$SB_DIR/config.json" | head -1 | cut -d'"' -f4)
LINK="vless://${UUID}@${HOST}:443?encryption=none&security=tls&sni=${HOST}&fp=chrome&type=ws&path=%2Fvless#Altare-VLESS-CF"
echo "$LINK" > "$SB_DIR/vless-link-cf.txt"
echo ""
echo "=================================================="
echo "隧道已建立！下面是新的节点链接（扫码或复制导入小火箭）："
echo ""
echo "$LINK"
echo ""
echo "节点信息也保存在：$SB_DIR/vless-link-cf.txt"
echo "注意：隧道地址每次重启都会变，重启 sandbox 后执行 $CF_DIR/start-tunnel.sh 会打印新链接"
echo "=================================================="
EOS
chmod +x "$CF_DIR/start-tunnel.sh"

echo "== 6/6 启动隧道 =="
bash "$CF_DIR/start-tunnel.sh"
