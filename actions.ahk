#Requires AutoHotkey v2.0

sync_app_state(){
    instances := WinGetList("ESPRIT - ")

    if instances.Length == 0 {
        return
    }

    hwnd := instances[1] 
    
    if hwnd == app_state.active_hwnd {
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
    sync_app_state()
    instances := WinGetList("ESPRIT - ")

    if instances.Length == 0 {
        return ""
    }

    hwnd := instances[1] 
    if hwnd && app_state.instances.Has(hwnd) {
        return app_state.instances.Get(hwnd)
    }

    return ""
}

send_WM_COPYDATA(StringToSend, TargetTitle){
    CopyDataStruct := Buffer(3 * A_PtrSize)
    SizeInBytes := (StrLen(StringToSend) + 1) * 2
    NumPut("ptr", 1, CopyDataStruct, 0)
    NumPut("ptr", SizeInBytes, CopyDataStruct, A_PtrSize)
    NumPut("ptr", StrPtr(StringToSend), CopyDataStruct, A_PtrSize * 2)

    Prev_DetectHiddenWindows := A_DetectHiddenWindows
    Prev_TitleMatchMode := A_TitleMatchMode
    DetectHiddenWindows True
    SetTitleMatchMode 2

    TimeOutTime := 20000

    RetValue := SendMessage(WM_COPYDATA, 0, CopyDataStruct.Ptr, , "HiddenWindow" WinGetID(TargetTitle),,,,TimeOutTime)

    DetectHiddenWindows Prev_DetectHiddenWindows
    SetTitleMatchMode Prev_TitleMatchMode

    return RetValue
}

open_new_esprit_instance(){
    Run(ESPRIT_EXE)
}

force_close_esprit_instance(espInstance){
    if espInstance {
        ProcessClose(espInstance.pid)
    } 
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

; Esprit Toolbar Functions
circle_tool(){
    esp := get_active_instance()
    PostMessage WM_COMMAND, 3005, , , "ahk_id" esp.hwnd
}

trim_tool(){
    esp := get_active_instance()
    PostMessage WM_COMMAND, 3033, , , "ahk_id" esp.hwnd
}

line_tool(){
    esp := get_active_instance()
    PostMessage WM_COMMAND, 3018, , , "ahk_id" esp.hwnd
}

solid_view(){
    esp := get_active_instance()
    PostMessage WM_COMMAND, 6135, , , "ahk_id" esp.hwnd 
}

wireframe_view(){
    esp := get_active_instance()
    PostMessage WM_COMMAND, 6130, , , "ahk_id" esp.hwnd 
}

toggle_simulation(){
    esp := get_active_instance()
    PostMessage WM_COMMAND, 6268, , , "ahk_id" esp.hwnd  
}

generate_path(){
    esp := get_active_instance()
    PostMessage WM_COMMAND, 3054, , , "ahk_id" esp.hwnd
}

swap_path(){
    esp := get_active_instance()
    PostMessage WM_COMMAND, 3145, , , "ahk_id" esp.hwnd
}