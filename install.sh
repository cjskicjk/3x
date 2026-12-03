#!/bin/bash
# 3x-ui 一键安装脚本（汉化中文版教程配套）
# 用法：bash install.sh [版本号]
# 不带版本号装最新版；带版本号如 bash install.sh v3.7.0 装指定版本

set -e

# 检查 root 权限
if [ "$(id -u)" != "0" ]; then
  echo "请用 root 运行：sudo bash install.sh"
  exit 1
fi

# 检查 curl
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

VERSION="$1"
URL="https://raw.github""usercontent.com/mhsanaei/3x-ui/master/install.sh"

echo "开始安装 3x-ui..."
if [ -n "$VERSION" ]; then
  bash <(curl -Ls "$URL") "$VERSION"
else
  bash <(curl -Ls "$URL")
fi

echo ""
echo "安装完成。记下上面生成的用户名、密码和访问路径。"
echo "管理菜单：输入 x-ui"
echo "面板切换中文：登录面板 → Settings → Language → 中文（简体）"
