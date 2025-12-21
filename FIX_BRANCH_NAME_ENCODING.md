# 🔧 修復分支名稱顯示 %00 的問題

## 問題
Jenkins 顯示分支名稱為 `%00`，這是編碼問題或分支檢測配置問題。

## 可能的原因
1. Multibranch Pipeline 的 "Behaviours" 配置有問題
2. 分支過濾規則不正確
3. Jenkins 無法正確解析分支名稱

## 解決方法

### 檢查 Multibranch Pipeline 的 Behaviours 設置

**在 Jenkins 配置頁面中：**

1. **找到 "Behaviours" 部分**
   - 在 Branch Sources 配置區域
   - 應該在 "Repositories" 或 "Branch Specifier" 附近

2. **檢查是否有問題的 Behaviours**
   - 查看是否有 "Filter by name" 或其他過濾行為
   - 如果有，檢查過濾規則是否正確

3. **嘗試添加或修改 "Discover branches" 行為**
   - 點擊 "+ 新增"（Add）按鈕
   - 選擇 "Discover branches"
   - 確保選擇正確的發現策略（例如：所有分支、PR 分支等）

### 或者，檢查是否應該是 GitHub 配置而不是 Git

如果您的 repository 是 GitHub 上的，可能需要：

1. **檢查 Source Code Management 類型**
   - 不應該是 "Single repository & branch"
   - 對於 Multibranch Pipeline，應該使用 "GitHub" 源，而不是 "Git"

2. **如果是 GitHub repository**
   - 在 Branch Sources 中應該選擇 "GitHub"
   - 而不是 "Git"
   - GitHub 源會自動處理分支名稱編碼

### 臨時解決方案：手動觸發構建

即使名稱顯示為 %00，您仍然可以：
1. 點擊該行的綠色三角形（▶️）手動觸發構建
2. 構建應該會正常運行
3. 查看構建的 Console Output，確認使用的是哪個分支

---

**請告訴我：**
1. 在配置頁面中，Source Code Management 選擇的是 "Git" 還是 "GitHub"？
2. 是否有 "Behaviours" 部分？裡面有什麼設置？
3. 手動觸發構建後，Console Output 顯示使用的是哪個分支？

