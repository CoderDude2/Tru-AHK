#Requires AutoHotkey v2.0

SetDefaultMouseSpeed 0

; PATHS
RESOURCES_FOLDER := A_ScriptDir "\resources"
ESPRIT_EXE       := "C:\Program Files (x86)\D.P.Technology\ESPRIT\Prog\esprit.exe"
STL_PATH         := "C:\Users\TruUser\Desktop\작업\스캔파일"

; WINDOW MESSAGES
WM_COPYDATA := 0x004A
WM_COMMAND  := 0x0111
LoadSTLMsg  := DllCall("RegisterWindowMessageW", "Str", "LOAD_STL")