# 🔧 修復 Jenkins 分支配置問題

## 問題診斷

從 Console Output 看到：
```
ERROR: Couldn't find any revision to build.
> git rev-parse refs/remotes/origin/master^{commit}
ERROR: Couldn't find any revision to build.
```

**問題：** Jenkins 在尋找 `origin/master` 分支，但您的 repository 中使用的是 `main` 分支，不是 `master`。

## 解決方法

### 在 Jenkins UI 中修復分支配置：

1. **打開 Multibranch Pipeline 配置**
   - 點擊左側邊欄的 **"Configure"**（配置）

2. **檢查 Branch Sources 配置**
   - 找到 "Branch Sources" 部分
   - 確認 "GitHub" 或 "Git" 配置正確
   - 檢查 "Behaviours" 部分

3. **確認分支過濾設置**
   - 查看是否有 "Filter by name (with wildcards)" 或類似選項
   - 確認過濾規則是否正確
   - 應該包含 `dev` 和 `main` 分支

4. **保存並重新掃描**
   - 點擊 "Save"
   - 然後點擊 "Scan Multibranch Pipeline Now"

## 或者，檢查是否有其他構建

可能有多個構建。請檢查：
- 是否有其他構建成功進入了 pipeline？
- 構建 #3 可能是一個失敗的掃描構建，不是實際的 pipeline 執行

---

**但是，我們還有另一個問題：即使構建失敗，Discord 通知也應該在 post failure 階段發送。但如果構建在 checkout 階段就完全失敗，可能不會觸發 post 階段。**

讓我先確認一下：這個構建 #3 的失敗，是因為 checkout 失敗，還是因為 linting 失敗？

