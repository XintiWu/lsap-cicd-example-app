# Phase 2: GitOps Promotion to Production - 步驟指南

## 📹 **錄影提示：現在繼續錄製 Phase 2**

### 步驟 1: 切換到 main 並合併 dev
```bash
git checkout main
git merge dev
```

### 步驟 2: 查看 Jenkins 構建號碼並更新 deploy.config
**重要：** 您需要先查看 Jenkins 中 dev 分支的構建號碼
- 打開 Jenkins UI
- 找到 dev 分支的最新構建
- 記下 BUILD_NUMBER（例如：如果是 build #5，則使用 dev-5）

然後更新 deploy.config：
```bash
# 將 dev-XX 替換為實際的構建號碼
echo "dev-XX" > deploy.config
git add deploy.config
git commit -m "update deploy config to dev-XX"
git push origin main
```

### 步驟 3: 在 Jenkins UI 中驗證
- 確認 main 分支的構建自動觸發
- 確認構建成功
- 查看 Console Output，應該看到：
  - 讀取 deploy.config
  - Pull 指定的 image
  - Retag 為 prod-XX
  - Push 到 Docker Hub
  - Deploy 到 8082 端口

### 步驟 4: 驗證 Production 環境（在錄影中執行）
```bash
docker ps | grep prod-app
curl http://localhost:8082/health
```

