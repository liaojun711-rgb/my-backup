#!/bin/bash
cd "$(dirname "$0")"
pkill -f "sing-box run" 2>/dev/null || true
nohup ./sing-box run -c ./config.json > ./sing-box.log 2>&1 &
sleep 2
pgrep -f "sing-box run" >/dev/null && echo "sing-box 运行中" || echo "sing-box 启动失败，请看 ./sing-box.log"
