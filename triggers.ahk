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

f12::{
    esp := get_active_instance()
    force_close_esprit_instance(esp)
}

; G5 Key
f17::{
    open_new_esprit_instance()
}

#HotIf WinActive("ahk_exe esprit.exe")

; Remappings
Space::Enter
w::Delete

; Documentation Keys
^f1::{
    open_keymap()
}

^f2::{
    open_changelog()
}

; File Loading

; G4 Key
f16::{
    esp := get_active_instance()
    PostMessage(LoadSTLMsg, esp.hwnd, , , 0xFFFF)
}

+f16::{
    esp := get_active_instance()
    selected_file := FileSelect(, STL_PATH)

    if selected_file == "" {
        return
    }

    send_WM_COPYDATA("LOAD_STL_MANUAL:" selected_file, "ESPRIT - ")
}

; View Controls
a::view1()
+!a::view1(use_starting_angle := true)

s::view2()
+!s::view2(use_starting_angle := true)

d::view3()
+!d::view3(use_starting_angle := true)

f::view4()
+!f::view4(use_starting_angle := true)

c::face_view()

v::rear_view()

; G2 Key
f14::{
    solid_view()
}

`::{
    wireframe_view()
}

; Simulation Controls
+Space::{
    toggle_simulation()
}

; Tool Controls
+c::{
    circle_tool()
}

!x::
XButton1::{
    trim_tool()
}

CapsLock::{
    line_tool()
}

; Path Controls
+q::{
    generate_path()
}

+w::{
    swap_path()
}