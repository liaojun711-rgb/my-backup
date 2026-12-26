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
