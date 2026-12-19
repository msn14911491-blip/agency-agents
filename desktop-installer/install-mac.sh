#!/usr/bin/env bash
# ============================================================
#  Agency Agents AI 角色庫｜macOS 桌面一鍵安裝
#  Desktop one-click installer for macOS
#  Repo: https://github.com/msn14911491-blip/agency-agents
#  使用方式 / Usage:  bash install-mac.sh
# ============================================================
set -euo pipefail

REPO_URL="https://github.com/msn14911491-blip/agency-agents.git"
ZIP_URL="https://github.com/msn14911491-blip/agency-agents/archive/refs/heads/main.zip"
DESKTOP="$HOME/Desktop"
TARGET="$DESKTOP/Agency-Agents-AI角色庫"

echo ""
echo "=== Agency Agents AI 角色庫 安裝程式 / Installer ==="
echo "安裝位置 / Install location: $TARGET"
echo ""

mkdir -p "$DESKTOP"

if [ -d "$TARGET" ]; then
  if [ -d "$TARGET/.git" ] && command -v git >/dev/null 2>&1; then
    echo "資料夾已存在，正在更新到最新版本... / Folder exists, updating..."
    git -C "$TARGET" pull --ff-only
  else
    echo "資料夾已存在，為避免覆蓋你的檔案，這次不安裝。"
    echo "如需重新安裝，請先將舊資料夾改名或移除後再執行一次。"
    open "$TARGET" || true
    exit 0
  fi
elif command -v git >/dev/null 2>&1 && git --version >/dev/null 2>&1; then
  echo "偵測到 Git，使用 git clone 下載... / Git found, cloning..."
  git clone --depth 1 --branch main "$REPO_URL" "$TARGET"
else
  echo "未偵測到 Git，改為下載 ZIP 並解壓縮... / Git not found, downloading ZIP..."
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TMP_DIR"' EXIT
  curl -fsSL "$ZIP_URL" -o "$TMP_DIR/agency-agents.zip"
  unzip -q "$TMP_DIR/agency-agents.zip" -d "$TMP_DIR"
  mv "$TMP_DIR"/agency-agents-main "$TARGET"
fi

if [ -f "$TARGET/README.md" ]; then
  echo ""
  echo "安裝完成！/ Installation complete!"
  echo "桌面資料夾 / Desktop folder: $TARGET"
  echo "下一步：打開資料夾中的 desktop-installer/UNIVERSAL-AI-GUIDE.md 學習如何在各種 AI 工具中使用角色。"
  open "$TARGET" || true
else
  echo "安裝似乎沒有完成，請檢查網路連線後再試一次。"
  exit 1
fi
