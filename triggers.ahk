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

; Documentation Keys
^f1::{
    open_keymap()
}

^f2::{
    open_changelog()
}


; View Controls

a::{
    view1()
}

s::{
    view2()
}

d::{
    view3()
}

f::{
    view4()
}

c::{
    face_view()
}

v::{
    rear_view()
}