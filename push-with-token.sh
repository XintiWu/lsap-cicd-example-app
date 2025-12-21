#!/bin/bash
# 使用 GitHub Token 推送代碼的腳本

echo "=== Git Push with Token ==="
echo ""
read -p "請輸入您的 GitHub Personal Access Token: " TOKEN

if [ -z "$TOKEN" ]; then
    echo "錯誤：Token 不能為空"
    exit 1
fi

# 設置 remote URL with token
git remote set-url origin https://${TOKEN}@github.com/XintiWu/lsap-cicd-example-app.git

echo ""
echo "正在推送 main 分支..."
git checkout main
git push origin main

if [ $? -eq 0 ]; then
    echo "✓ main 分支推送成功"
else
    echo "✗ main 分支推送失敗"
    exit 1
fi

echo ""
echo "正在推送 dev 分支..."
git checkout dev
git push origin dev

if [ $? -eq 0 ]; then
    echo "✓ dev 分支推送成功"
else
    echo "✗ dev 分支推送失敗"
    exit 1
fi

echo ""
echo "=== 推送完成 ==="
echo "已切換回 dev 分支"
git checkout dev

