#Requires AutoHotkey v2.0
#SingleInstance Force

; ============================================================
;  高燃截取｜遊戲中只按 2 就剪
;
;  需要先準備：
;    1. AutoHotkey v2（免費）：https://www.autohotkey.com/
;    2. 「高燃截取」的快捷鍵擴充功能（hotkey-extension），
;       而且快捷鍵是 Ctrl+Shift+2、範圍設成「全域」
;
;  原理：在遊戲裡按鍵盤上排的 2 → 這個小工具送出 Ctrl+Shift+2
;        → 擴充功能收到 → 「高燃截取」網頁剪下片段
;  遊戲本身照樣會收到 2，原本 2 的功能不受影響。
;
;  如果你在 chrome://extensions/shortcuts 把擴充的快捷鍵改掉了，
;  下面 Send 那一行也要跟著改（^ = Ctrl、+ = Shift、! = Alt）。
; ============================================================

; ---- 只在這些遊戲的視窗裡生效（在別的地方打字按 2 不會剪）----
; 要加別的遊戲：複製一行，把 exe 名稱換成那個遊戲的程式名稱
; （開遊戲後，工作管理員 →「詳細資料」分頁可以看到）。
GroupAdd "HypeclipGames", "ahk_exe dwrg.exe"               ; 第五人格 電腦版

; Minecraft 的 2 是「切換快捷欄第 2 格」，打開後每切一次都會剪一段。
; 確定要的話，把下面兩行最前面的分號 ; 拿掉：
; GroupAdd "HypeclipGames", "ahk_exe javaw.exe"              ; Minecraft Java 版
; GroupAdd "HypeclipGames", "ahk_exe Minecraft.Windows.exe"  ; Minecraft 基岩版

; 想讓任何視窗都能按 2 剪：在下面這行最前面加一個分號 ;
#HotIf WinActive("ahk_group HypeclipGames")

; ~ = 遊戲照樣收到 2；* = 同時按著 Shift／Ctrl（例如奔跑、蹲下）也有效
~*2:: {
    Send "^+2"      ; 通知擴充功能剪片
    KeyWait "2"     ; 按住不放只算一次
}

#HotIf

TrayTip "在設定的遊戲視窗裡按 2 就會剪下高燃片段。", "高燃截取小工具已啟動"
