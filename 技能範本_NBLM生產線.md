# 技能：NBLM 跨平台生產線 (NBLM Production Pipeline)

## 目的 (Purpose)
透過 MCP 串接 NotebookLM，實現跨筆記本的知識遷移與自動化成品（投影片、講義）生成，讓 AI 從本地端管理到雲端產出。

## 輸入 (Inputs)
- **共享筆記本 ID**：三師爸的共享 NBLM 檔案連結或 ID。
- **目標任務**：例如「生成 10 頁教案簡報」或「生成學生課後練習卷」。

## 執行流程 (Pipeline)
1. **雲端檢索**：使用 `mcp_notebooklm_notebook_query` 讀取共享筆記本中的核心內容。
2. **大綱生成**：將檢索到的資料轉化為結構化的 Markdown 簡報大綱（或講義草稿），並儲存在本機的 `/artifacts/` 下。
3. **建立新筆記本**：
   - 檢查使用者是否已有專案筆記本。
   - 若無，則使用 `mcp_notebooklm_notebook_create` 建立一個新筆記本（命名為：我的AI教案計畫）。
4. **內容遷移**：將本機生成的大綱內容，透過 `mcp_notebooklm_source_add` 上傳至新筆記本。
5. **雲端生成 (Studio)**：呼叫 `mcp_notebooklm_studio_create`，請求生成投影片 (`slide_deck`) 或報告。
6. **成品收回**：監控狀態，待生成完成後，使用 `mcp_notebooklm_download_artifact` 將成品 (PPTX/PDF) 下載回本機資料夾。

## 輸出結果 (Outputs)
- 本地 `/artifacts/` 資料夾中出現 NBLM 產出的最終成果檔案。
- AI 回報：「已完成跨平台銜接，您的簡報已存於本地。」

## 提示字語法 (Prompt Example)
> **「執行 `nblm_pipeline`。共享來源 ID 是 [貼上 ID]，請幫我生出一份給七年級用的媒體識讀簡報，最後下載到我的電腦裡。」**
