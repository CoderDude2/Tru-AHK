#Requires AutoHotkey v2.0

SetDefaultMouseSpeed 0

; PATHS
RESOURCES_FOLDER := A_ScriptDir "\resources"

; WINDOW MESSAGES
LoadSTLMsg := DllCall("RegisterWindowMessageW", "Str", "LOAD_STL")