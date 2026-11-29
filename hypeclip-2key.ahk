﻿#Requires AutoHotkey v2.0
#SingleInstance Force

; ============================================================
;  高燃截取｜遊戲中只按 2 就剪
;
;  需要先準備：
;    1. AutoHotkey v2（免費）：https://www.autohotkey.com/
;    2. 「高燃截取」的快捷鍵擴充功能（hotkey-extension），
;       快捷鍵設成 Ctrl+2、範圍設成「通用」（英文介面叫 Global）
;
;  原理：在遊戲裡按鍵盤上排的 2 → 這個小工具送出 Ctrl+2
;        → 擴充功能收到 → 「高燃截取」網頁剪下片段
;  遊戲本身照樣會收到 2，原本 2 的功能不受影響。
;
;  排查：滑鼠移到右下角工作列的綠色 H 圖示上，會顯示最近一次
;        在哪個程式按了 2、有沒有送出剪片，以及目前的權限。
;
; ============================================================

; ---- 要送出的組合鍵：一定要跟 chrome://extensions/shortcuts 裡
;      「剪下高燃片段」設定的一樣 ----
;      ^ = Ctrl、+ = Shift、! = Alt。例如 Ctrl+2 寫 "^2"、Ctrl+Shift+2 寫 "^+2"
ClipKey := "^2"

; ---- 用系統管理員權限執行 ----
; 遊戲若用系統管理員權限執行，Windows 會擋掉一般權限的小工具，
; 讓它收不到遊戲裡的按鍵，所以啟動時會先要求系統管理員權限（跳出視窗時按「是」）。
; 按「否」也能繼續用，只是在那類遊戲裡會沒反應。
full_command_line := DllCall("GetCommandLine", "str")
if !(A_IsAdmin || RegExMatch(full_command_line, " /restart(?!\S)")) {
    try {
        Run '*RunAs "' A_AhkPath '" /restart "' A_ScriptFullPath '"'
        ExitApp
    }
}

; ---- 只在這些遊戲的視窗裡生效（在別的地方打字按 2 不會剪）----
; 要加別的遊戲：複製一行，把 exe 名稱換成那個遊戲的程式名稱
; （開遊戲後，工作管理員 →「詳細資料」分頁可以看到；
;   或是在遊戲裡按一下 2，再看 H 圖示上顯示的程式名稱）。
GroupAdd "HypeclipGames", "ahk_exe dwrg.exe"               ; 第五人格 電腦版

; Minecraft 的 2 是「切換快捷欄第 2 格」，打開後每切一次都會剪一段。
; 確定要的話，把下面兩行最前面的分號 ; 拿掉：
; GroupAdd "HypeclipGames", "ahk_exe javaw.exe"              ; Minecraft Java 版
; GroupAdd "HypeclipGames", "ahk_exe Minecraft.Windows.exe"  ; Minecraft 基岩版

UpdateTip("還沒偵測到按 2")

; ~ = 遊戲照樣收到 2；* = 同時按著 Shift／Ctrl（例如奔跑、蹲下）也有效
#HotIf WinActive("ahk_group HypeclipGames")
~*2:: {
    Send ClipKey    ; 通知擴充功能剪片
    UpdateTip("在 " ActiveExe() " 按了 2 → 已送出剪片")
    KeyWait "2"     ; 按住不放只算一次
}
#HotIf

; 其他視窗按 2：不剪，只記下是哪個程式（方便確認遊戲的程式名稱）
~*2:: {
    UpdateTip("在 " ActiveExe() " 按了 2 → 不在遊戲清單，沒剪")
    KeyWait "2"
}

ActiveExe() {
    try return WinGetProcessName("A")
    return "（不明視窗）"
}

UpdateTip(msg) {
    A_IconTip := "高燃截取小工具（" (A_IsAdmin ? "系統管理員權限" : "一般權限") "）`n" FormatTime(, "HH:mm:ss") " " msg
}

TrayTip "在第五人格裡按 2 就會剪下高燃片段。" (A_IsAdmin ? "" : "`n目前是一般權限：遊戲若用系統管理員執行，會收不到按鍵。"), "高燃截取小工具已啟動"
