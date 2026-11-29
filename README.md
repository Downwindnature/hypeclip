# 高燃截取｜回溯錄影

背景一直錄影，但只留最近 N 秒在記憶體裡；精彩瞬間按一下，就把「往前 N 秒＋往後 M 秒」存成 MP4（想要的話，也能另外存按下那一瞬間的 PNG 截圖）。原理和 NVIDIA 即時重播、OBS 重播緩衝區一樣，只是全部在網頁裡完成，不用安裝程式。

## 給朋友用

- 安裝教學：https://downwindnature.github.io/hypeclip/guide.html
- 網站：https://downwindnature.github.io/hypeclip/
- 工具包（擴充功能＋小工具）：https://downwindnature.github.io/hypeclip/hypeclip-tools.zip

## 檔案

| 檔案 | 用途 |
| --- | --- |
| `index.html` | 主程式，單一檔案。直接用 Chrome／Edge 開，或放到 GitHub Pages |
| `hotkey-extension/` | Chrome／Edge 擴充功能，讓你在遊戲中按 `Ctrl+2` 就能剪 |
| `hypeclip-2key.ahk` | 選用的 AutoHotkey 小工具，讓你在遊戲中只按 `2` 就能剪 |
| `guide.html` | 給第一次用的人看的安裝教學頁 |
| `hypeclip-tools.zip` | 給朋友下載的工具包（`hotkey-extension` 和 `hypeclip-2key.ahk`），內容改了要重新打包 |

## 放到 GitHub Pages

1. 新開一個 repo（例如 `hypeclip`），把 `index.html` 上傳到根目錄。
2. Settings → Pages → Source 選 `main` 分支、`/ (root)`。
3. 用 `https://你的帳號.github.io/hypeclip/` 開啟。

直接雙擊開本機的 `index.html` 也能用，只是擴充功能要多開「允許存取檔案網址」，放 GitHub Pages 比較省事。

## 使用方式

1. 用電腦版 Chrome 或 Edge 開網頁，按「開始回溯錄影」。
2. 選「整個畫面」，並勾選「同時分享系統音訊」（不勾就沒有遊戲聲音）。雙螢幕要選有遊戲的那個螢幕。
3. 回到遊戲照常玩，網頁分頁要一直開著（視窗縮小沒關係）。
4. 打出神操作就在遊戲裡按 `Ctrl+2`（要裝擴充），裝了小工具就只要按 `2`，不用切回網頁。網頁本身是目前視窗時，按 `2` 也能剪（可以在設定裡換成別的鍵）。
5. 「再錄」期間又按一次，同一段會延長，不會拆成兩段。

想先確認能不能用：網址後面加 `#demo`（例如 `.../hypeclip/#demo`），會用一個測試畫面代替螢幕，不用分享畫面。

## 安裝遊戲中快捷鍵（擴充功能）

網頁在你玩遊戲時收不到鍵盤，所以要靠擴充功能轉送全域快捷鍵。

1. 網址列輸入 `chrome://extensions`（Edge：`edge://extensions`），打開「開發人員模式」。
2. 按「載入未封裝項目」，選 `hotkey-extension` 資料夾。
3. 到 `chrome://extensions/shortcuts`，把「剪下高燃片段」改成 `Ctrl+2`，範圍選「通用」（英文介面叫 Global）。剛裝好時預設是 `Ctrl+Shift+2`，因為 Chrome 只允許擴充功能預設成 `Ctrl+Shift+數字`，所以要自己改一次。改成 `Ctrl+2` 後，Chrome 開著的時候，在其他程式按 `Ctrl+2` 也會變成剪片（Chrome 本身「切到第 2 個分頁」也會被佔用）。
4. 若是直接開本機 HTML 檔，要在擴充功能「詳細資料」打開「允許存取檔案網址」。
5. 重新整理網頁，右上角「快捷鍵擴充」變綠燈就完成。按快捷鍵時，擴充圖示會閃 `OK`（剪到了）、`OFF`（網頁還沒開始錄）或 `?`（找不到網頁）。

擴充預設只在 `github.io`、`netlify.app`、`web.app`、`firebaseapp.com`、`localhost` 和本機檔案上作用；放在別的網域，要把網域加進 `manifest.json` 的 `content_scripts.matches`。

## 遊戲中只按 2（選用，AutoHotkey 小工具）

Chrome 規定擴充功能的快捷鍵一定要含 `Ctrl` 或 `Alt`，所以「只按 2」要靠 `hypeclip-2key.ahk`：你按鍵盤上排的 `2`，它就送出 `Ctrl+2` 給擴充功能，遊戲本身照樣收到 `2`。

1. 先裝好上面的擴充功能（快捷鍵 `Ctrl+2`、範圍「通用」）。快捷鍵若設成別的組合，要改小工具檔案最上面的 `ClipKey` 那一行（`^` = Ctrl、`+` = Shift、`!` = Alt）。
2. 安裝免費的 [AutoHotkey v2](https://www.autohotkey.com/)。
3. 雙擊 `hypeclip-2key.ahk`，跳出系統管理員權限的確認視窗時按「是」（遊戲常用系統管理員權限執行，小工具也要同樣權限才收得到按鍵）。工作列右下角出現綠色 H 圖示就是在執行；滑鼠移到圖示上，會顯示最近一次在哪個程式按了 2、有沒有送出剪片。
4. 預設只在第五人格電腦版（`dwrg.exe`）的視窗裡有效，在聊天軟體打字按 2 不會剪。要加別的遊戲，用記事本打開檔案照說明加一行。Minecraft 的 2 是切換快捷欄第 2 格，所以預設關著，檔案裡有現成的兩行，拿掉分號就能打開。
5. 想開機自動執行：`Win+R` 輸入 `shell:startup`，把這個檔案的捷徑放進去（每次開機會問一次權限）。

按 2 沒反應時，先在遊戲裡直接按 `Ctrl+2`：有剪到，問題就在小工具（看 H 圖示上的權限和程式名稱）；也沒剪到，就檢查網頁是否「回溯錄影中」、擴充是否綠燈、快捷鍵範圍是否「通用」。

注意：在遊戲裡每按一次 2 都會剪一段；有反作弊的遊戲可能擋這類小工具，那時就直接按 `Ctrl+2`。

## 設定說明

- **往前保留**：按下時往回存幾秒（10～60 秒）。
- **按下後再錄**：按下後再多錄幾秒，抓到後續反應。
- **解析度／幀率／畫質**：遊戲變卡就調低。下方「編碼」顯示「顯卡」代表有用到顯示卡硬體編碼。
- **自動偵測高燃**：聲音突然比平常大很多時自動剪（大叫、爆炸、團戰）。聲音條上的白線是觸發門檻，用靈敏度調整。
- **存截圖**：預設關閉。打開後，每段片段會另外存一張按下那一瞬間的 PNG。
- **自動存到資料夾**：選一個資料夾，之後每段 MP4（有開「存截圖」才會加上 PNG）會直接存進去。

## 已知限制

- 只支援電腦版 Chrome／Edge（需要 WebCodecs 和 MediaStreamTrackProcessor）；Firefox、Safari、手機瀏覽器不行。
- 網頁沒辦法錄手機畫面，手機遊戲請用手機內建錄影。
- 遊戲用「獨佔全螢幕」可能錄成黑畫面，改「無邊框視窗」。
- 片段放在分頁記憶體裡，關分頁就沒了；請下載或設定自動存到資料夾。
- 輸出是 MP4（H.264 影像；聲音在 Windows／Mac 是 AAC，其他系統可能是 Opus）。

影片封裝使用 [mp4-muxer](https://github.com/Vanilagy/mp4-muxer)（MIT 授權）。錄影全部在你的電腦上處理，不會上傳。
