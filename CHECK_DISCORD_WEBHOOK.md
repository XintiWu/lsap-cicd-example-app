# 🔍 Discord Webhook 通知沒有收到 - 排查步驟

## 構建已失敗，但 Discord 沒有通知

構建 #3 已經失敗，但 Discord 沒有收到訊息。需要檢查以下幾點：

## 步驟 1: 檢查 Jenkins Console Output（最重要！）

**在 Jenkins UI 中：**
1. 點擊構建 #3（失敗的那個）
2. 點擊 **"Console Output"**（控制台輸出）
3. 向下滾動到底部
4. 查找以下內容：

### 應該看到的內容：

如果 Discord webhook **配置正確**，您應該看到類似：
```
[Pipeline] echo
Sending Discord notification...
[Pipeline] sh
+ curl -X POST 'https://discord.com/api/webhooks/...'
```

如果 Discord webhook **有問題**，您可能會看到：
- `Discord webhook not configured` - 表示 credential 沒有找到
- `curl: (404)` - webhook URL 無效
- `curl: (401)` - webhook URL 過期或無效
- 完全沒有任何 Discord 相關的訊息 - 可能 credential 沒有加載

## 步驟 2: 檢查 Credentials 配置

**在 Jenkins UI 中：**
1. 前往：**Manage Jenkins** → **Credentials** → **System** → **Global credentials (unrestricted)**
2. 確認有一個 ID 為 **`discord-webhook-url`** 的 credential
3. 確認類型是 **"Secret text"**
4. 確認內容是完整的 Discord webhook URL（格式：`https://discord.com/api/webhooks/...`）

## 步驟 3: 確認 Jenkinsfile 中的配置

檢查 Jenkinsfile 是否正確使用了 credential：

應該在 environment 區塊中看到：
```groovy
environment {
    DISCORD_WEBHOOK = credentials('discord-webhook-url')
    ...
}
```

## 步驟 4: 測試 Discord Webhook URL（可選）

如果您想測試 webhook 是否有效，可以在終端執行：

```bash
# 替換 <YOUR_WEBHOOK_URL> 為實際的 webhook URL
curl -X POST '<YOUR_WEBHOOK_URL>' \
  -H 'Content-Type: application/json' \
  -d '{"content": "測試訊息"}'
```

如果成功，您應該在 Discord channel 看到 "測試訊息"。

## 常見問題和解決方法

### 問題 A: Console Output 顯示 "Discord webhook not configured"
**原因：** Credential ID 不匹配或沒有找到
**解決：** 
- 檢查 Jenkins 中的 credential ID 是否為 `discord-webhook-url`
- 檢查 Jenkinsfile 中是否使用 `credentials('discord-webhook-url')`

### 問題 B: Console Output 顯示 curl 404 或 401 錯誤
**原因：** Webhook URL 無效或過期
**解決：** 
- 在 Discord 中重新創建 webhook
- 更新 Jenkins credentials 中的 webhook URL

### 問題 C: Console Output 完全沒有 Discord 相關訊息
**原因：** Post failure 階段可能沒有執行，或 credential 加載失敗
**解決：**
- 檢查 Console Output 是否顯示 `[Pipeline] post` 階段
- 確認構建確實進入了 failure 狀態

---

**請先查看 Console Output，告訴我看到了什麼訊息，我就能幫您準確定位問題！**

