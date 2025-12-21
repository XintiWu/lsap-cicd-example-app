# 📝 錄影時需要修改的文件

## Phase 1 需要修改的文件

**文件：** `app.js`  
**路徑：** `/home/classuser/lsap-cicd-example-app/app.js`

**當前內容（第 5-7 行）：**
```javascript
app.get("/", (req, res) => {
  res
    .status(200)
    .send("<h1>Welcome to the CI/CD Workshop!</h1><p>Testing Phase 1: Staging Deployment</p>");
});
```

**建議修改：**
您可以修改第 7 行的文字，例如：
- 改成：`<p>Testing Phase 1: Staging Deployment - Build #X</p>`
- 或者：`<p>Phase 1 Demo - Updated</p>`
- 或者任何簡單的文字更改

**修改後要執行：**
```bash
git add app.js
git commit -m "test: staging deployment test"
git push origin dev
```

---

## Phase 2 需要修改的文件

**文件：** `deploy.config`  
**路徑：** `/home/classuser/lsap-cicd-example-app/deploy.config`

**當前內容：**
```
dev-1
```

**需要修改為：**
```
dev-9
```
（將 9 替換為 Jenkins 中 dev 分支實際的構建號碼）

**修改後要執行：**
```bash
git add deploy.config
git commit -m "update deploy config to dev-9"
git push origin main
```

