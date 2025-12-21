# 🎬 錄影指南 - 完整測試流程

## ✅ 已完成
- [x] Discord 失敗通知截圖 ✅
- [x] 修復 Jenkinsfile 語法錯誤 ✅
- [x] 修復代碼 linting 錯誤 ✅

## 🎥 現在開始錄影測試

### 📹 Phase 1: Development and Staging Deployment

#### (a) 代碼更改和推送
**在終端執行（錄影中顯示）：**
```bash
cd /home/classuser/lsap-cicd-example-app
git checkout dev
# 可以做一個小的代碼更改（可選，或直接推送已修復的版本）
git add .
git commit -m "test: staging deployment test"
git push origin dev
```

#### (b) 顯示 Jenkins 構建成功
**在 Jenkins UI 中（錄影中顯示）：**
- 打開 Jenkins
- 找到 dev 分支的構建（應該會自動觸發）
- 顯示藍色的成功狀態 ✅
- 可選：顯示 Console Output 確認所有階段都通過

#### (c) 驗證 Staging 容器
**在終端執行（錄影中顯示）：**
```bash
docker ps | grep dev-app
# 應該看到 dev-app 運行在 8081 端口

curl http://localhost:8081/health
# 應該返回 {"status":"healthy",...}
```

---

### 📹 Phase 2: GitOps Promotion to Production

#### (a) 合併到 main
**在終端執行（錄影中顯示）：**
```bash
git checkout main
git merge dev
```

#### (b) 修改 deploy.config 並推送
**重要：** 先查看 Jenkins 中 dev 分支的構建號碼（例如 build #9 = dev-9）

**在終端執行（錄影中顯示）：**
```bash
# 查看構建號碼後，更新 deploy.config
echo "dev-9" > deploy.config  # 替換為實際的構建號碼
git add deploy.config
git commit -m "update deploy config to dev-9"
git push origin main
```

#### (c) 顯示 Jenkins 構建成功
**在 Jenkins UI 中（錄影中顯示）：**
- 找到 main 分支的構建
- 顯示藍色的成功狀態 ✅
- 顯示 Console Output 確認執行了 GitOps 流程（pull, retag, push）

#### (d) 驗證 Production 容器
**在終端執行（錄影中顯示）：**
```bash
docker ps | grep prod-app
# 應該看到 prod-app 運行在 8082 端口

curl http://localhost:8082/health
# 應該返回 {"status":"healthy",...}
```

---

### 📹 Phase 3: Rollback

#### (a) 執行 git revert
**在終端執行（錄影中顯示）：**
```bash
git log --oneline -5  # 查看提交歷史
git revert HEAD  # revert 最後一次 commit（deploy.config 的修改）
git push origin main
```

#### (b) 顯示 Jenkins 構建和 Rollback
**在 Jenkins UI 中（錄影中顯示）：**
- 找到 main 分支的新構建
- 顯示藍色的成功狀態 ✅
- 顯示 Console Output
- 驗證部署了之前的穩定版本

---

## 📝 錄影注意事項

1. **連續錄影：** 從 Phase 1 到 Phase 3 連續錄製，不要中斷
2. **顯示重要步驟：** 確保所有命令執行和 Jenkins UI 都清晰可見
3. **驗證結果：** 每個階段都要顯示驗證結果（容器狀態、健康檢查等）
4. **上傳 YouTube：** 錄影完成後上傳到 YouTube，設置為 "Unlisted" 或 "Public"

---

## 🚀 開始！

**現在先執行 Phase 1：**
1. 推送已修復的代碼到 dev 分支
2. 等待 Jenkins 構建成功
3. 驗證容器運行
4. 然後繼續 Phase 2 和 Phase 3

準備好了嗎？我們開始吧！

