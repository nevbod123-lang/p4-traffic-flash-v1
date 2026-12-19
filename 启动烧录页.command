#!/bin/bash
# 苹果电脑：双击本文件即可打开烧录页（勿直接双击 index.html）
cd "$(dirname "$0")" || exit 1

# 去掉隔离标记（从 Windows U盘/微信拷过来时常需要）
xattr -dr com.apple.quarantine . 2>/dev/null

osascript <<'EOF' 2>/dev/null
display notification "正在打开烧录页…" with title "P4 红绿灯烧录"
EOF

if ! command -v python3 >/dev/null 2>&1; then
  osascript <<'EOF'
display dialog "本机没有 Python3。

最简单两种办法：
1）把整个 flash_web 文件夹发给开发者，让他给你一个网页链接（推荐）
2）打开「终端」安装：xcode-select --install
   装好后再双击本文件" buttons {"知道了"} default button 1 with title "P4 红绿灯烧录" with icon stop
EOF
  exit 1
fi

# 找空闲端口
PORT=8080
while lsof -iTCP:$PORT -sTCP:LISTEN >/dev/null 2>&1; do
  PORT=$((PORT+1))
  if [ "$PORT" -gt 8090 ]; then
    osascript -e 'display dialog "8080-8090 端口都被占用了，请重启电脑后再试。" buttons {"知道了"} default button 1 with title "P4 红绿灯烧录"'
    exit 1
  fi
done

URL="http://localhost:${PORT}"
# 稍等再开浏览器，等服务起来
( sleep 1; open -a "Google Chrome" "$URL" 2>/dev/null || open -a "Microsoft Edge" "$URL" 2>/dev/null || open "$URL" ) &

osascript <<EOF 2>/dev/null
display dialog "烧录页已启动：

$URL

请用 Chrome 打开（已尝试自动打开）。
1. 先插右灯 → 烧右侧主控
2. 再插左灯 → 烧左侧从机

关掉本黑窗口 = 结束烧录服务。" buttons {"开始烧录"} default button 1 with title "P4 红绿灯烧录"
EOF

echo ""
echo " 烧录页: $URL"
echo " 用完请关闭本窗口。"
echo ""
python3 -m http.server "$PORT"
