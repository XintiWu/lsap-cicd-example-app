# 🔍 Discord 通知問題排查

## 構建已失敗，但 Discord 沒有收到通知

### 可能的原因和解決方法：

## 1. 檢查 Jenkins Console Output

**在 Jenkins UI 中：**
1. 點擊失敗的構建（#2 或最新的失敗構建）
2. 點擊 "Console Output"
3. 向下滾動到底部，查看是否有：
   - Discord webhook 相關的錯誤訊息
   - "Discord webhook not configured" 訊息
   - curl 命令失敗的錯誤

## 2. 確認 Credentials 配置

**在 Jenkins UI 中檢查：**
1. 前往：Manage Jenkins → Credentials → System → Global credentials
2. 確認有一個 ID 為 `discord-webhook-url` 的 credential
3. 確認類型是 "Secret text"
4. 確認內容是完整的 Discord webhook URL（格式：https://discord.com/api/webhooks/...）

## 3. 測試 Discord Webhook URL

您可以在終端測試 webhook 是否有效：

```bash
# 替換 <YOUR_WEBHOOK_URL> 為您的實際 webhook URL
curl -X POST '<YOUR_WEBHOOK_URL>' \
  -H 'Content-Type: application/json' \
  -d '{"content": "測試訊息"}'
```

如果成功，您應該在 Discord channel 看到 "測試訊息"。

## 4. 檢查 Jenkinsfile 中的配置

確認 Jenkinsfile 中使用的是正確的 credential ID：
- 應該使用：`credentials('discord-webhook-url')`
- 環境變量名稱：`DISCORD_WEBHOOK`

## 5. 常見問題

### 問題 A: Credential ID 不匹配
- **症狀：** Console Output 顯示 "Discord webhook not configured"
- **解決：** 檢查 Jenkinsfile 中的 credential ID 與 Jenkins 中設置的 ID 是否完全一致

### 問題 B: Webhook URL 無效或過期
- **症狀：** Console Output 顯示 curl 錯誤（如 404, 401）
- **解決：** 在 Discord 中重新生成 webhook URL

### 問題 C: Webhook 發送但 Discord 沒有顯示
- **症狀：** Console Output 顯示成功，但 Discord 沒有訊息
- **解決：** 確認您查看的是正確的 Discord channel

## 6. 手動測試通知

如果上述都檢查無誤，可以手動觸發一次構建來測試：
1. 在 Jenkins UI 中點擊分支旁邊的綠色三角形（▶️）
2. 手動觸發構建
3. 構建應該會立即失敗（因為代碼中有 linting 錯誤）
4. 檢查 Discord 是否收到通知

