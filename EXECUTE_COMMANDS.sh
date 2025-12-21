#!/bin/bash
# CI/CD 測試錄影 - 實際執行指令

echo "=========================================="
echo "🎬 Phase 1: Development and Staging Deployment"
echo "=========================================="

# 確保在正確的目錄
cd /home/classuser/lsap-cicd-example-app

# 確保在 dev 分支
git checkout dev

# Phase 1 (a): 推送代碼到 dev
echo ""
echo "【Phase 1 (a)】推送代碼到 dev 分支..."
git push origin dev

echo ""
echo "✅ Phase 1 (a) 完成！"
echo "📹 現在在錄影中："
echo "   1. 等待 Jenkins 自動觸發構建（約 1-2 分鐘）"
echo "   2. 在 Jenkins UI 中顯示 dev 分支的構建成功狀態"
echo "   3. 然後執行以下命令驗證容器："
echo ""
echo "docker ps | grep dev-app"
echo "curl http://localhost:8081/health"
echo ""
echo "按 Enter 繼續 Phase 2..."
read

echo ""
echo "=========================================="
echo "🎬 Phase 2: GitOps Promotion to Production"
echo "=========================================="

# Phase 2 (a): 合併到 main
echo ""
echo "【Phase 2 (a)】合併 dev 到 main..."
git checkout main
git merge dev

# Phase 2 (b): 修改 deploy.config
echo ""
echo "【Phase 2 (b)】修改 deploy.config..."
echo ""
echo "⚠️  重要：請先查看 Jenkins 中 dev 分支的最新構建號碼"
echo "   例如：如果構建號碼是 #9，則使用 dev-9"
echo ""
read -p "請輸入構建號碼（例如：9，會自動轉換為 dev-9）: " BUILD_NUM

echo "dev-${BUILD_NUM}" > deploy.config
git add deploy.config
git commit -m "update deploy config to dev-${BUILD_NUM}"
git push origin main

echo ""
echo "✅ Phase 2 (a-b) 完成！"
echo "📹 現在在錄影中："
echo "   1. 等待 Jenkins 自動觸發 main 分支的構建"
echo "   2. 在 Jenkins UI 中顯示 main 分支的構建成功狀態"
echo "   3. 顯示 Console Output 確認 GitOps 流程"
echo "   4. 然後執行以下命令驗證容器："
echo ""
echo "docker ps | grep prod-app"
echo "curl http://localhost:8082/health"
echo ""
echo "按 Enter 繼續 Phase 3..."
read

echo ""
echo "=========================================="
echo "🎬 Phase 3: Rollback"
echo "=========================================="

# Phase 3 (a): git revert
echo ""
echo "【Phase 3 (a)】執行 git revert..."
git log --oneline -5
git revert HEAD --no-edit
git push origin main

echo ""
echo "✅ Phase 3 (a) 完成！"
echo "📹 現在在錄影中："
echo "   1. 等待 Jenkins 自動觸發新的構建"
echo "   2. 在 Jenkins UI 中顯示構建成功狀態"
echo "   3. 顯示 Console Output 確認 rollback 成功"
echo "   4. 驗證部署了之前的穩定版本"
echo ""
echo "🎉 所有測試完成！"

