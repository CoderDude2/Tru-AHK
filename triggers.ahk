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

^f1::{
    open_keymap()
}

^f2::{
    open_changelog()
}