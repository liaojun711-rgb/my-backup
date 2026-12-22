#!/bin/bash
# 修复脚本：绕过 ~/sing-box 解压失败的问题，改在 /tmp 解压再复制
# 用法：在 sandbox 终端里执行：bash fix-vless.sh
set -e

SB_DIR="$HOME/sing-box"
mkdir -p "$SB_DIR"
cd "$SB_DIR"

echo "== 检查安装包 =="
ls -lh sing-box.tar.gz || { echo "安装包不见了，请先重新下载"; exit 1; }
echo "== 列出安装包内容（顺便验证完整性） =="
tar tzf sing-box.tar.gz

echo "== 在 /tmp 解压 =="
rm -rf /tmp/sb-extract
mkdir -p /tmp/sb-extract
tar xzf sing-box.tar.gz -C /tmp/sb-extract
ls -lh /tmp/sb-extract/sing-box-1.14.8-linux-amd64/

echo "== 复制程序 =="
cp /tmp/sb-extract/sing-box-1.14.8-linux-amd64/sing-box "$SB_DIR/sing-box"
chmod +x "$SB_DIR/sing-box"
"$SB_DIR/sing-box" version

echo "== 生成密钥 =="
UUID=$("$SB_DIR/sing-box" generate uuid)
KEYS=$("$SB_DIR/sing-box" generate reality-keypair)
PRIVKEY=$(echo "$KEYS" | grep -i "PrivateKey" | awk '{print $2}')
PUBKEY=$(echo "$KEYS" | grep -i "PublicKey" | awk '{print $2}')
SHORTID=$(head -c 8 /dev/urandom | od -An -tx1 | tr -d ' \n')
PORT=443
SNI="www.microsoft.com"
HOST="sg-sgp02.altare.global"

echo "== 写配置文件 =="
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

echo "== 启动服务 =="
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
