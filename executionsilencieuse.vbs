Option Explicit
Dim objShell, fso, scriptDir, batPath

' SAFETY CHECK: If no file was sent to the script, quit immediately to prevent an error popup.
If WScript.Arguments.Count = 0 Then
    WScript.Quit
End If

Set objShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

' Find the current path of this VBS file
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
batPath = fso.BuildPath(scriptDir, "Createur de raccourcis.bat")

' Run the companion batch file completely hidden (0)
If fso.FileExists(batPath) Then
    objShell.Run """" & batPath & """ """ & WScript.Arguments(0) & """", 0, False
End If