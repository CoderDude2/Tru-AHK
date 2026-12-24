#Requires AutoHotkey v2.0

SetDefaultMouseSpeed 0

; PATHS
RESOURCES_FOLDER := A_ScriptDir "\resources"
ESPRIT_EXE := "C:\Program Files (x86)\D.P.Technology\ESPRIT\Prog\esprit.exe"

; WINDOW MESSAGES
LoadSTLMsg := DllCall("RegisterWindowMessageW", "Str", "LOAD_STL")