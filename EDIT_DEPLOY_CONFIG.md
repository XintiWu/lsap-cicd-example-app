# 📝 Phase 2 需要修改的文件

## 文件位置
**完整路徑：** `/home/classuser/lsap-cicd-example-app/deploy.config`

## 當前內容
```
dev-1
```

## 何時需要修改
在 **Phase 2 (b)** 步驟時，您需要：
1. 先查看 Jenkins 中 dev 分支的最新構建號碼
2. 然後修改這個文件

## 修改步驟

1. **打開文件：**
   ```bash
   cd /home/classuser/lsap-cicd-example-app
   # 使用您喜歡的編輯器打開
   nano deploy.config
   # 或
   vi deploy.config
   # 或使用圖形編輯器
   ```

2. **查看 Jenkins 構建號碼：**
   - 打開 Jenkins UI
   - 找到 dev 分支的最新構建
   - 記下構建號碼（例如：build #9）

3. **修改文件內容：**
   - 將 `dev-1` 改為 `dev-9`（9 替換為實際的構建號碼）
   - 保存文件

4. **或者使用命令直接修改：**
   ```bash
   echo "dev-9" > deploy.config  # 替換 9 為實際的構建號碼
   ```

## 注意事項
- 確保構建號碼正確（格式：dev-數字）
- 這個文件會在 Phase 2 中提交到 main 分支

