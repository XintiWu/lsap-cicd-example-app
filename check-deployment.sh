#!/bin/bash
# 部署狀態檢查腳本

echo "=== 部署狀態檢查 ==="
echo ""

echo "1. 檢查 Docker 容器："
docker ps | grep dev-app || echo "  ❌ dev-app 容器未運行"
echo ""

echo "2. 檢查所有容器（包括已停止的）："
docker ps -a | grep dev-app || echo "  ❌ 沒有 dev-app 容器記錄"
echo ""

echo "3. 檢查 Docker 鏡像："
docker images | grep myapp || echo "  ❌ 沒有 myapp 相關鏡像"
echo ""

echo "4. 檢查 8081 端口："
netstat -tuln | grep 8081 || echo "  ❌ 8081 端口未被占用"
echo ""

echo "5. 檢查最新提交："
git log --oneline -1
echo ""

echo "6. 檢查當前分支："
git rev-parse --abbrev-ref HEAD
echo ""

echo "=== 建議 ==="
echo "請在 Jenkins UI 中檢查："
echo "1. 最新構建的狀態（成功/失敗/進行中）"
echo "2. Console Output 中是否顯示 'Current branch: dev'"
echo "3. 是否執行了 'Build & Deploy' 階段"
echo "4. 'Deploy to Staging' 階段是否有錯誤"

