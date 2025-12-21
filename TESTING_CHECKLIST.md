# CI/CD Pipeline 測試檢查清單

## 前置檢查 ✓

- [x] Jenkinsfile 已提交到 GitHub
- [x] Multibranch Pipeline 已創建
- [x] Jenkins Credentials 已配置：
  - [x] docker-hub-credentials
  - [x] discord-webhook-url
  - [x] user-name
  - [x] student-id

## Phase 1: Development and Staging Deployment

### 步驟：
1. 確保在 dev 分支
   ```bash
   cd /home/classuser/lsap-cicd-example-app
   git checkout dev
   ```

2. 做一個小的代碼更改（例如修改 app.js）
   ```bash
   # 可以修改一個註釋或添加一行代碼
   # 例如在 app.js 中添加一個註釋
   ```

3. 提交並推送
   ```bash
   git add .
   git commit -m "test: staging deployment test"
   git push origin dev
   ```

4. 在 Jenkins 中驗證：
   - [ ] Jenkins 自動觸發了 dev 分支的構建
   - [ ] Static Analysis 階段通過
   - [ ] Build & Deploy 階段成功
   - [ ] 查看 Console Output 確認沒有錯誤

5. 驗證 Staging 環境：
   ```bash
   docker ps | grep dev-app
   # 應該看到 dev-app 運行在 port 8081
   
   curl http://localhost:8081/health
   # 應該返回 {"status":"healthy",...}
   ```

## Phase 2: GitOps Promotion to Production

### 步驟：
1. 切換到 main 分支並合併 dev
   ```bash
   git checkout main
   git merge dev
   ```

2. 修改 deploy.config 文件
   ```bash
   # 查看 Jenkins 中 dev 分支最後一次構建的 BUILD_NUMBER
   # 例如如果是 dev-5，則修改 deploy.config 為：
   echo "dev-5" > deploy.config
   git add deploy.config
   git commit -m "update deploy config to dev-5"
   git push origin main
   ```

3. 在 Jenkins 中驗證：
   - [ ] Jenkins 自動觸發了 main 分支的構建
   - [ ] 構建成功（注意：main 分支不應該重新構建，只應該 pull、retag、push）
   - [ ] 查看 Console Output 確認執行了 GitOps 流程

4. 驗證 Production 環境：
   ```bash
   docker ps | grep prod-app
   # 應該看到 prod-app 運行在 port 8082
   
   curl http://localhost:8082/health
   # 應該返回 {"status":"healthy",...}
   ```

## Phase 3: Rollback

### 步驟：
1. 執行 git revert
   ```bash
   git log --oneline -5  # 查看提交歷史
   git revert HEAD  # revert 最後一次 commit (deploy.config 的修改)
   git push origin main
   ```

2. 在 Jenkins 中驗證：
   - [ ] Jenkins 自動觸發了新的構建
   - [ ] 構建成功
   - [ ] 部署了之前的穩定版本

3. 驗證 Rollback 成功：
   ```bash
   docker ps | grep prod-app
   # 確認容器運行正常
   curl http://localhost:8082/health
   ```

## 測試 Discord/Slack 通知

### 測試失敗通知：
1. 在 dev 分支引入一個 linting 錯誤（例如在 app.js 中添加語法錯誤）
2. 提交並推送
3. 檢查 Discord/Slack channel，應該收到失敗通知，包含：
   - [ ] 您的姓名
   - [ ] 學號
   - [ ] Job Name
   - [ ] Build Number
   - [ ] GitHub Repo URL
   - [ ] Branch
   - [ ] Status

## 檢查清單總結

完成所有測試後，確認：
- [ ] Phase 1 測試通過
- [ ] Phase 2 測試通過
- [ ] Phase 3 測試通過
- [ ] Discord/Slack 通知正常
- [ ] 所有容器運行正常
- [ ] 健康檢查端點正常響應

## 常見問題排查

1. **Jenkins 構建失敗**：
   - 檢查 Console Output 查看錯誤訊息
   - 確認所有 credentials 配置正確
   - 確認 Docker 服務運行正常

2. **容器無法啟動**：
   - 檢查端口是否被佔用：`netstat -tuln | grep 8081` 或 `netstat -tuln | grep 8082`
   - 檢查 Docker 日誌：`docker logs dev-app` 或 `docker logs prod-app`

3. **GitOps 流程問題**：
   - 確認 deploy.config 文件中的 tag 確實存在於 Docker Hub
   - 確認 Jenkinsfile 中正確讀取了 deploy.config

