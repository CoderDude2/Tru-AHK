#Requires AutoHotkey v2.0

sync_app_state(){
    hwnd := WinExist("ESPRIT - ")
    app_state.hwnd := hwnd 
    app_state.pid := hwnd ? WinGetPID(hwnd) : 0
}

; Documentation Functions
open_keymap(){
    Run RESOURCES_FOLDER "\keymap.html"
}

open_changelog(){
    Run RESOURCES_FOLDER "\changelog.html"
}

; View Functions
view1(use_starting_angle := false){

}

view2(use_starting_angle := false){

}

view3(use_starting_angle := false){

}

view4(use_starting_angle := false){

}

face_view(){

}

rear_view(){

}