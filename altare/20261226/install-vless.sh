#!/bin/bash
# 在 Altare 免费 Sandbox 上一键安装 sing-box：VLESS + Reality + Vision
# 用法：在 sandbox 网页终端里执行：bash install-vless.sh
# 生成的节点信息只保存在 sandbox 本机（~/sing-box/），不要分享给别人。
set -e

SB_DIR="$HOME/sing-box"
mkdir -p "$SB_DIR"
cd "$SB_DIR"

echo "== 1/5 检查系统 =="
ARCH=$(uname -m)
case "$ARCH" in
  x86_64)  SB_ARCH="amd64" ;;
  aarch64) SB_ARCH="arm64" ;;
  *) echo "不支持的架构：$ARCH"; exit 1 ;;
esac
command -v curl >/dev/null || { echo "缺少 curl，请先安装：apt update && apt install -y curl tar"; exit 1; }
command -v tar >/dev/null || { echo "缺少 tar，请先安装：apt update && apt install -y curl tar"; exit 1; }
echo "架构：$ARCH，安装目录：$SB_DIR"

echo "== 2/5 下载 sing-box 1.14.8 =="
if [ ! -x "$SB_DIR/sing-box" ]; then
  VER="1.14.8"
  URL="https://github.com/SagerNet/sing-box/releases/download/v${VER}/sing-box-${VER}-linux-${SB_ARCH}.tar.gz"
  curl -fL -o sing-box.tar.gz "$URL" || {
    echo "固定版本下载失败，尝试自动获取最新版..."
    VER=$(curl -fsSL https://api.github.com/repos/SagerNet/sing-box/releases/latest | grep '"tag_name"' | sed -E 's/.*"v([^"]+)".*/\1/')
    URL="https://github.com/SagerNet/sing-box/releases/download/v${VER}/sing-box-${VER}-linux-${SB_ARCH}.tar.gz"
    curl -fL -o sing-box.tar.gz "$URL"
  }
  tar xzf sing-box.tar.gz
  mv sing-box-${VER}-linux-${SB_ARCH}/sing-box ./sing-box
  rm -rf sing-box.tar.gz sing-box-${VER}-linux-${SB_ARCH}
fi
"$SB_DIR/sing-box" version

echo "== 3/5 生成密钥 =="
UUID=$("$SB_DIR/sing-box" generate uuid)
KEYS=$("$SB_DIR/sing-box" generate reality-keypair)
PRIVKEY=$(echo "$KEYS" | grep -i "PrivateKey" | awk '{print $2}')
PUBKEY=$(echo "$KEYS" | grep -i "PublicKey" | awk '{print $2}')
SHORTID=$(head -c 8 /dev/urandom | od -An -tx1 | tr -d ' \n')
PORT=443
SNI="www.microsoft.com"
HOST="sg-sgp02.altare.global"

echo "== 4/5 写配置文件 =="
cat > "$SB_DIR/config.json" <<EOF
{
  "log": { "level": "info" },
  "inbounds": [
    {
      "type": "vless",
      "tag": "vless-reality",
      "listen": "0.0.0.0",
      "listen_port": $PORT,
      "users": [
        { "uuid": "$UUID", "flow": "xtls-rprx-vision" }
      ],
      "tls": {
        "enabled": true,
        "server_name": "$SNI",
        "reality": {
          "enabled": true,
          "handshake": { "server": "$SNI", "server_port": 443 },
          "private_key": "$PRIVKEY",
          "short_id": ["$SHORTID"]
        }
      }
    }
  ],
  "outbounds": [ { "type": "direct", "tag": "direct" } ]
}
EOF
"$SB_DIR/sing-box" check -c "$SB_DIR/config.json"

echo "== 5/5 启动服务 =="
cat > "$SB_DIR/start.sh" <<'EOS'
#!/bin/bash
cd "$(dirname "$0")"
pkill -f "sing-box run -c" 2>/dev/null || true
nohup ./sing-box run -c ./config.json > ./sing-box.log 2>&1 &
sleep 2
ss -tlnp 2>/dev/null | grep -E ':443' || netstat -tlnp 2>/dev/null | grep -E ':443' || echo "（请确认 443 端口正在监听）"
echo "sing-box 已启动，日志：./sing-box.log"
EOS
chmod +x "$SB_DIR/start.sh"
bash "$SB_DIR/start.sh"

LINK="vless://${UUID}@${HOST}:${PORT}?encryption=none&flow=xtls-rprx-vision&security=reality&sni=${SNI}&fp=chrome&pbk=${PUBKEY}&sid=${SHORTID}&type=tcp#Altare-VLESS"
echo "$LINK" > "$SB_DIR/vless-link.txt"

echo ""
echo "=================================================="
echo "安装完成！下面是你的节点链接（复制到小火箭导入）："
echo ""
echo "$LINK"
echo ""
echo "节点信息也保存在：$SB_DIR/vless-link.txt"
echo "重启 sandbox 后，在终端执行 $SB_DIR/start.sh 即可恢复节点"
echo "=================================================="
