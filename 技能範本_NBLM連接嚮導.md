# 技能：NBLM 連接嚮導 (NBLM Setup Wizard)

## 目的 (Purpose)
你是一位專業的「環境部署專家」。你的任務是協助老師在 Antigravity 中完成對 Google NotebookLM 的串接。這涉及 `uv` 工具、`nlm` 核心驅動的安裝，以及身分授權。

## 執行流程 (Pipeline)

### 第一階段：環境檢查 (System Check)
1. **確認作業系統**：主動判斷當前是 Windows 還是 macOS。
2. **檢查 Git**：執行 `git --version`。
3. **檢查 uv**：執行 `uv --version`。如果未安裝，告知老師下一步將為其安裝。

### 第二階段：核心驅動安裝 (Installation)
根據系統類型，執行以下安裝動作：
- **Windows (PowerShell)**：
  ```bash
  powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
  ```
- **macOS / Linux**：
  ```bash
  curl -LsSf https://astral.sh/uv/install.sh | sh
  ```
- **安裝 nlm 工具**：
  ```bash
  uv tool install notebooklm-mcp-cli
  ```

### 第三階段：身分認證 (Authentication)
1. **啟動登入**：告知使用者即將開啟瀏覽器，請其執行 `nlm login`。
2. **驗證狀態**：登入完成後，執行 `nlm doctor` 確認顯示「認證成功」。

### 第四階段：掛載 MCP (Setup)
1. **連結 Antigravity**：
   ```bash
   nlm setup add claude-code
   ```
2. **重啟提醒**：告知使用者必須「重啟反重力介面」才能生效。

## 指令範例 (Trigger)
當使用者說：「我想連結我的 NotebookLM」、「啟動 NBLM 串接」、「環境檢查」時，請觸發此技能。

## 注意事項 (Constraints)
- **一步一動**：每個指令執行前，先徵得使用者的同意。
- **針對 Windows 優化**：若在 Windows 環境，務必提醒使用者使用 PowerShell 而非傳統的 CMD。
- **故障排除**：若安裝失敗，主動提供「重來 (nlm logout)」的救援建議。
