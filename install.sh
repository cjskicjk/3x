#!/bin/bash
# 3x-ui 一键安装脚本（不要域名版）
# 用法：bash install.sh
# 全自动安装：随机面板端口/账号/密码/路径，装完把登录信息记下来

set -e

if [ "$(id -u)" != "0" ]; then
  echo "请用 root 运行：sudo bash install.sh"
  exit 1
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "正在安装 curl..."
  if command -v apt-get >/dev/null 2>&1; then
    apt-get update && apt-get install -y curl
  elif command -v dnf >/dev/null 2>&1; then
    dnf install -y curl
  elif command -v yum >/dev/null 2>&1; then
    yum install -y curl
  else
    echo "找不到包管理器，请先手动安装 curl"
    exit 1
  fi
fi

URL="https://raw.github""usercontent.com/Teminuosi/3x-ui/main/install.sh"

echo "开始全自动安装 3x-ui（不要域名）..."
XUI_AUTO=1 bash <(curl -Ls "$URL")

echo ""
echo "安装完成。记下上面生成的面板地址、用户名、密码。"
echo "管理菜单：输入 x-ui"
echo "面板切换中文：登录面板 → Settings → Language → 中文（简体）"
