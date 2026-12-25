#Requires AutoHotkey v2.0
#SingleInstance Force
SendMode("Event")
SetKeyDelay(-1, -1)

; Estimated initial coordinates from game data, plus a gameplay-tested Wasabi edge hold.
; Each entry: name, W milliseconds, D milliseconds.
targets := [
    ["Humpy (01)", 453, 2067],
    ["Muffy (02)", 261, 3533],
    ["Saki (03)", 1748, 3867],
    ["Poopie A (04)", 1783, 2333],
    ["Smokey (05)", 2347, 333],
    ["Grindy (06)", 4136, 267],
    ["Princess Robot Bubblegum (07)", 4250, 2000],
    ["Shiny Wasabi Kitty (08; edge)", 6000, 6000],
    ["Master Hentai (09)", 3162, 3267],
    ["Poopie B (04)", 2916, 1533]
]

; Adjust these only after observing the actual machine.
entryWait := 6000
axisWait := 350
resultWait := 18000
batchLimit := 50
offsetStep := 75
; Longer holds allow the edge target to reach the physical stops.
wLimit := 6000
dLimit := 6000
; Local search: center, then 8 surrounding points.
offsets := [[0,0], [-1,0], [1,0], [0,-1], [0,1],
            [-1,-1], [-1,1], [1,-1], [1,1]]
ini := A_ScriptDir "\KittyClaw.ini"
logFile := A_ScriptDir "\KittyClaw_attempts.csv"
target := 1
try target := Max(1, Min(targets.Length, Integer(IniRead(ini, "Settings", "Target", "1"))))
localScan := false
try localScan := Integer(IniRead(ini, "Settings", "LocalScan", "0")) != 0
running := false
busy := false
gameHwnd := 0
held := ""
limit := 0
OnExit(Cleanup)

; Stand at the cabinet with its interaction prompt visible.
; F5: single attempt. F6: batch. F7: stop. F8: exit.
; F9: select target. F10: center/local search. F11: adjust target timings.
F5::Start(1)
F6::ToggleBatch()
F7::Stop()
F8::ExitApp()
F9::ChooseTarget()
F10::ToggleScan()
F11::Calibrate()

ToggleBatch() {
    global busy, batchLimit
    if busy {
        Stop()
        return
    }
    Start(batchLimit)
}

Start(n) {
    global busy, running, gameHwnd, limit
    if busy
        return
    hwnd := WinExist("A")
    exe := ""
    try exe := WinGetProcessName("ahk_id " hwnd)
    if !(StrLower(exe) = "gta5.exe" || StrLower(exe) = "gta5_enhanced.exe") {
        Notice("Activate GTA V first.")
        return
    }
    gameHwnd := hwnd
    limit := n
    busy := true
    running := true
    SetTimer(Worker, -1)
}

Stop() {
    global running
    running := false
    ReleaseHeld()
}

ReleaseHeld() {
    global held
    Critical("On")
    if held != "" {
        key := held
        held := ""
        SendEvent("{" key " up}")
    }
    Critical("Off")
}

Cleanup(*) {
    Stop()
    ToolTip()
}

Alive() {
    global running, gameHwnd
    return running && !!WinActive("ahk_id " gameHwnd)
}

WaitMs(ms) {
    if !Alive()
        return false
    deadline := DllCall("GetTickCount64", "UInt64") + ms
    while Alive() {
        left := deadline - DllCall("GetTickCount64", "UInt64")
        if left <= 0
            return true
        Sleep(Min(10, left))
    }
    return false
}

Hold(key, ms) {
    global held
    Critical("On")
    if !Alive() {
        Critical("Off")
        return false
    }
    held := key
    SendEvent("{" key " down}")
    Critical("Off")
    try {
        return WaitMs(ms)
    } finally {
        ReleaseHeld()
    }
}

Worker() {
    global running, busy, target, targets, localScan, offsets, offsetStep
    global entryWait, axisWait, resultWait, limit, wLimit, dLimit, ini, logFile
    name := targets[target][1]
    wBase := targets[target][2]
    dBase := targets[target][3]
    try wBase := Integer(IniRead(ini, "Calibration", "W" target, wBase))
    try dBase := Integer(IniRead(ini, "Calibration", "D" target, dBase))
    count := 0
    try count := Integer(IniRead(ini, "Attempts", "Target" target, "0"))
    try {
        Loop limit {
            if !Alive()
                break
            idx := localScan ? Mod(count, offsets.Length) + 1 : 1
            w := Max(60, Min(wLimit, wBase + offsets[idx][1] * offsetStep))
            d := Max(60, Min(dLimit, dBase + offsets[idx][2] * offsetStep))
            ToolTip(name "`nBatch: " A_Index "/" limit " | Sent: " count
                . "`nW: " w " ms | D: " d " ms"
                . "`nF7 stops; Alt-Tab also stops.")
            if !Hold("e", 200) || !WaitMs(entryWait)
                break
            if !Hold("w", w) || !WaitMs(axisWait)
                break
            if !Hold("d", d) || !WaitMs(axisWait)
                break
            if !Hold("Enter", 150)
                break
            ; Count a submitted input sequence, not a confirmed in-game grab.
            count += 1
            try IniWrite(count, ini, "Attempts", "Target" target)
            try {
                if !FileExist(logFile)
                    FileAppend("time,target,w_ms,d_ms,submitted_total`n", logFile, "UTF-8")
                FileAppend(FormatTime(, "yyyy-MM-dd HH:mm:ss") "," name "," w "," d "," count "`n", logFile, "UTF-8")
            }
            if !WaitMs(resultWait)
                break
        }
    } finally {
        running := false
        ReleaseHeld()
        busy := false
        Notice("Stopped: " name " | sequences sent: " count)
    }
}

ChooseTarget() {
    global busy, targets, target, ini
    if busy {
        Notice("Stop first (F7).")
        return
    }
    message := "Enter target number. Stand at cabinet again before starting.`n`n"
    for i, t in targets
        message .= i ". " t[1] "`n"
    answer := InputBox(message, "KittyClaw target", "w450 h390", target)
    if answer.Result != "OK" || !RegExMatch(answer.Value, "^\d+$")
        return
    n := Integer(answer.Value)
    if n < 1 || n > targets.Length
        return
    target := n
    try IniWrite(target, ini, "Settings", "Target")
    Notice("Target: " targets[target][1])
}

ToggleScan() {
    global busy, localScan, ini
    if busy {
        Notice("Stop first (F7).")
        return
    }
    localScan := !localScan
    try IniWrite(localScan ? 1 : 0, ini, "Settings", "LocalScan")
    Notice(localScan ? "Mode: 3 x 3 local scan" : "Mode: repeat center")
}

Calibrate() {
    global busy, targets, target, ini, wLimit, dLimit
    if busy {
        Notice("Stop first (F7).")
        return
    }
    w := targets[target][2]
    d := targets[target][3]
    try w := Integer(IniRead(ini, "Calibration", "W" target, w))
    try d := Integer(IniRead(ini, "Calibration", "D" target, d))
    answer := InputBox("Enter W and D (ms), separated by a comma.", targets[target][1], "w420", w "," d)
    if answer.Result != "OK" || !RegExMatch(answer.Value, "^\s*(\d+)\s*,\s*(\d+)\s*$", &m)
        return
    w := Integer(m[1]), d := Integer(m[2])
    if w < 60 || w > wLimit || d < 60 || d > dLimit {
        Notice("Timings out of range.")
        return
    }
    IniWrite(w, ini, "Calibration", "W" target)
    IniWrite(d, ini, "Calibration", "D" target)
    Notice("Saved W=" w " D=" d)
}

Notice(message) {
    ToolTip(message)
    SetTimer(ClearNotice, -2500)
}
ClearNotice() {
    global busy
    if !busy
        ToolTip()
}
