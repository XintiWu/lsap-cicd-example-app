# 🔍 排查 Discord 通知問題 - 完整檢查清單

## 構建 #6 已失敗，但 Discord 沒有收到通知

需要檢查以下幾點：

## 步驟 1: 檢查構建 #6 的 Console Output（最重要！）

**在 Jenkins UI 中：**
1. 點擊構建 #6（藍色高亮的那個）
2. 點擊 "Console Output"
3. **向下滾動到最底部**
4. 查找以下內容：

### 應該看到的內容：

#### A. 如果 Discord webhook 配置正確：
應該看到類似：
```
[Pipeline] post
[Pipeline] { (Failure)
[Pipeline] script
[Pipeline] {
[Pipeline] echo
🚨 **Build Failed** ❌
[Pipeline] sh
+ curl -X POST 'https://discord.com/api/webhooks/...'
```

#### B. 如果看到錯誤訊息：
- `Discord webhook not configured` → credential 沒有找到
- `curl: (404)` → webhook URL 無效
- `curl: (401)` → webhook URL 過期
- `[Pipeline] post` 沒有執行 → post 階段沒有觸發

#### C. 如果完全沒有 Discord 相關訊息：
- 可能 post failure 階段沒有執行
- 或者 credential 加載失敗

---

## 步驟 2: 確認構建確實進入了 failure 狀態

在 Console Output 中應該看到：
```
[Pipeline] }
[Pipeline] }
ERROR: script returned exit code 1
Finished: FAILURE
```

然後才應該看到 post failure 階段。

---

## 步驟 3: 檢查 Credentials 配置

**在 Jenkins UI 中：**
1. Manage Jenkins → Credentials → System → Global credentials
2. 確認有一個 ID 為 `discord-webhook-url` 的 credential
3. 確認類型是 "Secret text"
4. 確認內容是完整的 Discord webhook URL

---

## 步驟 4: 檢查 Jenkinsfile 中的配置

確認 Jenkinsfile 中：
- environment 區塊有：`DISCORD_WEBHOOK = credentials('discord-webhook-url')`
- post failure 區塊中有 Discord 發送邏輯

---

**請先執行步驟 1，查看構建 #6 的 Console Output 底部，然後告訴我看到了什麼內容！**

