#Requires AutoHotkey v2.0

sync_app_state(){
    hwnd := WinActive("ahk_exe esprit.exe")
    
    if !hwnd {
        return
    }

    if hwnd = app_state.active_hwnd {
        return
    }

    for id in app_state.instances{
        if not WinExist("ahk_id " id) {
            app_state.instances.Delete(id)
        }
    }

    if !app_state.instances.Has(hwnd) {
        instance := EspritInstance()
        instance.hwnd := hwnd
        instance.pid := WinGetPID("ahk_id " hwnd)
        app_state.instances.Set(hwnd, instance)
    }

    app_state.active_hwnd := hwnd
}

get_active_instance(){
    hwnd := WinActive("ahk_exe esprit.exe")
    if hwnd && app_state.instances.Has(hwnd) {
        return app_state.instances.Get(hwnd)
    }

    return ""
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

; Tool Functions
