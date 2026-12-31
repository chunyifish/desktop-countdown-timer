# 極簡浮動倒數計時器

Windows 桌面倒數計時器，使用內建的 Windows PowerShell，無須安裝其他程式。

## 開啟與操作

1. 雙擊桌面上的 `倒數計時器.exe`。使用原始碼時，將 `Start-Countdown.cmd` 與 `countdown.ps1` 放在同一個資料夾，雙擊 `Start-Countdown.cmd`。
2. 選擇 1、5、10 或 25 分鐘，或點擊數字輸入 `時:分:秒`，再按「開始」。不足一小時時，主畫面顯示分和秒。
3. 按「暫停」可暫停；按「+1 分鐘」可增加時間。選取快選時間會停止目前的倒數。
4. 拖曳左上角的標題可移動視窗，拖曳邊緣可調整大小。按右上角的「置頂」可切換是否保持最上層。
5. 時間到時播放 Windows 系統提示音。播放結果受系統音量及音效設定影響。

編輯時間時倒數會暫停。按 Enter 確定或按 Esc 取消，原本正在進行的倒數會繼續。

## 建立 Windows 執行檔

在專案資料夾執行 `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\build.ps1`。把產生的 `倒數計時器.exe` 複製到桌面即可單獨執行。修改 `countdown.ps1` 後，請重新建置並更新桌面上的檔案。

## 專案文件

- [AGENTS.md](AGENTS.md)：專案協作規範。
- [PROGRESS.md](PROGRESS.md)：目前進度與待確認事項。
- [TODO.md](TODO.md)：後續工作。
