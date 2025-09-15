#NoEnv
SendMode Input
SetWorkingDir %A_ScriptDir%
#Persistent
#SingleInstance Force

; === Variables ===
Running := false
Interval := 100
SelectedKey := ""
MinInterval := 10

; === GUI ===
Gui, +Resize
Gui, Add, Tab, x10 y10 w430 h330 vMainTab, Auto Clicker|Settings|Instructions

; --- Auto Clicker Tab ---
Gui, Tab, Auto Clicker
Gui, Add, Text, x20 y40, Select Key or Mouse Button:
Gui, Add, DropDownList, vKeyChoice x20 y60 w200, Left Mouse|Right Mouse|Middle Mouse|XButton1|XButton2|A|B|C|D|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z|1|2|3|4|5|6|7|8|9|0
Gui, Add, Text, x20 y100, Interval (ms):
Gui, Add, Edit, vInterval x20 y120 w100, 100
Gui, Add, Button, gStartStop x20 y160 w100, Start
Gui, Add, Button, gExit x140 y160 w100, Exit

; --- Settings Tab ---
Gui, Tab, Settings
Gui, Add, Text, x20 y40, Minimum Interval (ms):
Gui, Add, Edit, vMinInterval x20 y60 w100, 10
Gui, Add, Text, x20 y100, Extra options can go here...

; --- Instructions Tab ---
Gui, Tab, Instructions
Gui, Add, Edit, x20 y40 w390 h220 ReadOnly +WantCtrlA, 
(
Instructions:

1. Go to the "Auto Clicker" tab to select a key or mouse button.
2. Set the interval in milliseconds.
3. Click "Start" to begin auto-clicking or pressing the key.
4. Click "Stop" to pause.
5. Use the "Settings" tab to adjust minimum interval or other options.
6. Make sure the AHK script is running while using this tool.
)

Gui, Tab  ; Finish tab creation
Gui, Show, w450 h350, Auto Clicker Tool
return

; === Functions ===
StartStop:
    Gui, Submit, NoHide
    Interval := Interval > MinInterval ? Interval : MinInterval
    SelectedKey := KeyChoice
    Running := !Running
    GuiControl,, Start, % Running ? "Stop" : "Start"
    if (Running)
        SetTimer, AutoClick, %Interval%
    else
        SetTimer, AutoClick, Off
return

AutoClick:
    if SelectedKey in "Left Mouse,Right Mouse,Middle Mouse,XButton1,XButton2"
        Click %SelectedKey%
    else
        SendInput, {%SelectedKey%}
return

Exit:
GuiClose:
    ExitApp
return
