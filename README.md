# 高燃截取｜回溯錄影

背景一直錄影，但只留最近 N 秒在記憶體裡；精彩瞬間按一下，就把「往前 N 秒＋往後 M 秒」存成 MP4，連同按下那一瞬間的截圖（PNG）。原理和 NVIDIA 即時重播、OBS 重播緩衝區一樣，只是全部在網頁裡完成，不用安裝程式。

## 檔案

| 檔案 | 用途 |
| --- | --- |
| `index.html` | 主程式，單一檔案。直接用 Chrome／Edge 開，或放到 GitHub Pages |
| `hotkey-extension/` | Chrome／Edge 擴充功能，讓你在遊戲中按 `Ctrl+Shift+2` 就能剪 |
| `hypeclip-2key.ahk` | 選用的 AutoHotkey 小工具，讓你在遊戲中只按 `2` 就能剪 |

## 放到 GitHub Pages

1. 新開一個 repo（例如 `hypeclip`），把 `index.html` 上傳到根目錄。
2. Settings → Pages → Source 選 `main` 分支、`/ (root)`。
3. 用 `https://你的帳號.github.io/hypeclip/` 開啟。

直接雙擊開本機的 `index.html` 也能用，只是擴充功能要多開「允許存取檔案網址」，放 GitHub Pages 比較省事。

## 使用方式

1. 用電腦版 Chrome 或 Edge 開網頁，按「開始回溯錄影」。
2. 選「整個畫面」，並勾選「同時分享系統音訊」（不勾就沒有遊戲聲音）。
3. 回到遊戲照常玩，網頁分頁要一直開著（視窗縮小沒關係）。
4. 打出神操作就在遊戲裡按 `Ctrl+Shift+2`（要裝擴充），裝了小工具就只要按 `2`，不用切回網頁。網頁本身是目前視窗時，按 `2` 也能剪（可以在設定裡換成別的鍵）。
5. 「再錄」期間又按一次，同一段會延長，不會拆成兩段。

想先確認能不能用：網址後面加 `#demo`（例如 `.../hypeclip/#demo`），會用一個測試畫面代替螢幕，不用分享畫面。

## 安裝遊戲中快捷鍵（擴充功能）

網頁在你玩遊戲時收不到鍵盤，所以要靠擴充功能轉送全域快捷鍵。

1. 網址列輸入 `chrome://extensions`（Edge：`edge://extensions`），打開「開發人員模式」。
2. 按「載入未封裝項目」，選 `hotkey-extension` 資料夾。
3. 到 `chrome://extensions/shortcuts`，確認「剪下高燃片段」是 `Ctrl+Shift+2`，範圍選「全域」。以前裝過舊版（`Ctrl+Shift+9`）的話，在這裡改成 `Ctrl+Shift+2`。
4. 若是直接開本機 HTML 檔，要在擴充功能「詳細資料」打開「允許存取檔案網址」。
5. 重新整理網頁，右上角「快捷鍵擴充」變綠燈就完成。按快捷鍵時，擴充圖示會閃 `OK`（剪到了）、`OFF`（網頁還沒開始錄）或 `?`（找不到網頁）。

擴充預設只在 `github.io`、`netlify.app`、`web.app`、`firebaseapp.com`、`localhost` 和本機檔案上作用；放在別的網域，要把網域加進 `manifest.json` 的 `content_scripts.matches`。

## 遊戲中只按 2（選用，AutoHotkey 小工具）

Chrome 規定擴充功能的快捷鍵一定要含 `Ctrl` 或 `Alt`，所以「只按 2」要靠 `hypeclip-2key.ahk`：你按鍵盤上排的 `2`，它就送出 `Ctrl+Shift+2` 給擴充功能，遊戲本身照樣收到 `2`。

1. 先裝好上面的擴充功能（快捷鍵 `Ctrl+Shift+2`、範圍「全域」）。
2. 安裝免費的 [AutoHotkey v2](https://www.autohotkey.com/)。
3. 雙擊 `hypeclip-2key.ahk`，工作列右下角出現綠色 H 圖示就是在執行。
4. 預設只在第五人格電腦版（`dwrg.exe`）的視窗裡有效，在聊天軟體打字按 2 不會剪。要加別的遊戲，用記事本打開檔案照說明加一行。Minecraft 的 2 是切換快捷欄第 2 格，所以預設關著，檔案裡有現成的兩行，拿掉分號就能打開。
5. 想開機自動執行：`Win+R` 輸入 `shell:startup`，把這個檔案的捷徑放進去。

注意：在遊戲裡每按一次 2 都會剪一段；有反作弊的遊戲可能擋這類小工具，那時就直接按 `Ctrl+Shift+2`。

## 設定說明

- **往前保留**：按下時往回存幾秒（10～60 秒）。
- **按下後再錄**：按下後再多錄幾秒，抓到後續反應。
- **解析度／幀率／畫質**：遊戲變卡就調低。下方「編碼」顯示「顯卡」代表有用到顯示卡硬體編碼。
- **自動偵測高燃**：聲音突然比平常大很多時自動剪（大叫、爆炸、團戰）。聲音條上的白線是觸發門檻，用靈敏度調整。
- **自動存到資料夾**：選一個資料夾，之後每段 MP4 和截圖會直接存進去。

## 已知限制

- 只支援電腦版 Chrome／Edge（需要 WebCodecs 和 MediaStreamTrackProcessor）；Firefox、Safari、手機瀏覽器不行。
- 網頁沒辦法錄手機畫面，手機遊戲請用手機內建錄影。
- 遊戲用「獨佔全螢幕」可能錄成黑畫面，改「無邊框視窗」。
- 片段放在分頁記憶體裡，關分頁就沒了；請下載或設定自動存到資料夾。
- 輸出是 MP4（H.264 影像；聲音在 Windows／Mac 是 AAC，其他系統可能是 Opus）。

影片封裝使用 [mp4-muxer](https://github.com/Vanilagy/mp4-muxer)（MIT 授權）。錄影全部在你的電腦上處理，不會上傳。
