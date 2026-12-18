#Requires AutoHotkey v2.0

#SuspendExempt true

; G1
f13::
^.::{
    Reload
}

; Ctrl + G1
^f13::
^+.::{
    Suspend
}

#SuspendExempt false

#HotIf WinActive("ahk_exe esprit.exe")