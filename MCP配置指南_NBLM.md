# 🔗 MCP 配置指南：NotebookLM (NBLM)

要讓您的助教 (Agent) 能像三師爸一樣直接「操控」雲端筆記本，您需要完成以下一次性的身分認證。

## 第一步：啟動終端機
請在您的 VS Code 或終端機中，輸入以下指令：

```bash
npx @google/antigravity
```
(如果已經在執行，請新開一個分頁或終端機視窗)

## 第二步：執行登入指令
在終端機中輸入：

```bash
nlm login
```

### 會發生什麼事？
1. **瀏覽器啟動**：您的預設瀏覽器會開啟 NotebookLM 的登入頁面。
2. **身分驗證**：請使用您的 Google 帳號登入。
3. **完成授權**：看到「Successfully logged in」字樣後，即可關閉瀏覽器。

## 第三步：讓助教認識 NBLM
回到反重力對話框，對助教說：
> **「請檢查我的 MCP server，確認你是否已經連接到我的 NotebookLM了。請列出我目前的筆記本清單。」**

---

## 💡 常見問題排解
- **如果報錯**：請嘗試在終端機輸入 `nlm login --refresh`。
- **權限不夠**：請確保您的 Google 帳號已經開通 NotebookLM 的使用權限（目前多數區域已開放）。
- **進階技巧**：如果您想換帳號，請輸入 `nlm login switch default`。

**完成這一步後，您就可以開始執行「NBLM 跨平台生產線」了！**
