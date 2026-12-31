# 進度

## 已完成

- 初版使用 Windows PowerShell 與 Windows Forms，提供雙擊啟動檔。
- 提供置頂切換、視窗移動與調整大小、點擊數字編輯、時間快選、加 1 分鐘、開始／暫停及時間到系統提示音。
- 已檢查 PowerShell 語法及時間格式解析；腳本啟動後持續執行直到測試程序停止。

## Google Stitch 改版

- 依 [Google Stitch 設計稿](https://stitch.withgoogle.com/projects/7552666319893844117) 改用 Windows 內建的 WPF，保留 PowerShell 免安裝啟動方式。原稿存於 `.stitch/designs/timer.html` 和 `.stitch/designs/timer.png`。
- 放大時間數字，加入進度條與快選標示，改為在主視窗編輯時間。最小視窗高度調至 234，讓數字有足夠空間。
- 已透過 `Start-Countdown.cmd` 啟動並確認視窗有回應。已透過程式操作驗證四種快選、開始、暫停、加 1 分鐘、時間格式檢查、自訂時間、置頂切換與歸零。已檢視預設及最小尺寸的排版。

## 下次第一步

- 在檔案總管雙擊啟動檔，設定 00:00:03 並開始，確認歸零時能聽到提示音。接著在其他視窗前測試置頂、拖曳與縮放。系統音量與音效設定會影響提示音。
