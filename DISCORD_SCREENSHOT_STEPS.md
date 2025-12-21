# 📸 Discord 失敗通知截圖步驟

## ✅ 準備工作已完成

我已經在 `app.js` 中引入了一個 linting 錯誤（未使用的變量），這會導致構建失敗。

## 🎬 執行步驟（當您準備好截圖時）：

### 步驟 1: 提交並推送（會觸發失敗構建）
```bash
cd /home/classuser/lsap-cicd-example-app
git add app.js
git commit -m "test: trigger linting failure for Discord notification"
git push origin dev
```

### 步驟 2: 等待 Jenkins 構建失敗
- 打開 Jenkins UI
- 找到 dev 分支的最新構建
- 等待構建失敗（應該會顯示紅色 ❌）
- 構建會在 "Static Analysis" 階段失敗

### 步驟 3: 檢查 Discord Channel
- 打開您的 Discord channel（您設置 webhook 的頻道）
- 應該會收到一條失敗通知訊息
- **等待 1-2 分鐘**（webhook 可能需要一點時間）

### 步驟 4: 截圖 Discord 通知
確保截圖包含以下所有資訊：
- ✅ **Name:** （您的姓名）
- ✅ **Student ID:** （您的學號）
- ✅ **Job Name:** （Jenkins job 名稱）
- ✅ **Build Number:** （構建號碼，例如 #5）
- ✅ **GitHub Repo URL:** （repository URL）
- ✅ **Branch:** （分支名稱，應該是 dev）
- ✅ **Status:** （狀態，應該是 FAILURE）

## 📝 截圖後的後續步驟

截圖完成後，我們需要修復這個錯誤，以便繼續測試正常流程：

```bash
# 移除錯誤的代碼
git checkout HEAD -- app.js  # 恢復到之前的版本
# 或者手動刪除那行 unusedVariable
```

## ⚠️ 注意事項

- 確保 Discord webhook URL 在 Jenkins credentials 中正確配置
- 如果 Discord 沒有收到通知，檢查 Jenkins Console Output 查看是否有錯誤
- 失敗通知會在構建完成（失敗）後發送

