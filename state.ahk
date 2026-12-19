#Requires AutoHotkey v2.0

class EspritInstance{
    hwnd := 0
    pid := 0
}

class State{
    active_hwnd := 0
    instances := Map() 
}

app_state := State()