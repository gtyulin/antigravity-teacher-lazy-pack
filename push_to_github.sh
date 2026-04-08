#!/bin/bash

# 設定參數
REPO_NAME="gtyulin-antigravity-workshop"
TARGET_DIR="/Users/gtyulin/Library/CloudStorage/GoogleDrive-gtyulin@gmail.com/我的雲端硬碟/00Antigravity_gtyulin/workshop_resources"

echo "🚀 開始準備部署 Antigravity 研習教材..."

# 進入目標目錄
cd "$TARGET_DIR" || exit

# 初始化 Git
if [ ! -d ".git" ]; then
    git init
    echo "✅ 已初始化 Git 倉庫"
fi

# 添加檔案
git add .
git commit -m "Initialize workshop resources from Antigravity"

# 檢查 GitHub CLI 狀態
if ! gh auth status &>/dev/null; then
    echo "❌ 錯誤：請先執行 'gh auth login' 登入 GitHub"
    exit 1
fi

# 建立或推送到倉庫
if ! gh repo view "$REPO_NAME" &>/dev/null; then
    echo "📦 正在建立新的 Public 倉庫: $REPO_NAME"
    gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
else
    echo "⚠️ 倉庫已存在，正在推送更新..."
    git push -u origin main || git push -u origin master
fi

echo "✨ 部署完成！"
echo "🔗 您的教材連結：https://github.com/gtyulin/$REPO_NAME"
