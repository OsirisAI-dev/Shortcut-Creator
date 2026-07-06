@echo off
setlocal enabledelayedexpansion

:: Récupérer le fichier envoyé par l'utilisateur
set "TargetFile=%~1"
if "%TargetFile%"=="" (
    exit
)

:: Obtenir le nom d'origine par défaut
set "DefaultName=%~n1"

:: Générer l'invite VBScript pour renommer le fichier
set "vbsRename=%temp%\rename_input.vbs"
echo NewName = InputBox("Entrez un nom pour le raccourci :", "Renommer le raccourci", "%DefaultName%") > "%vbsRename%"
echo WScript.Echo NewName >> "%vbsRename%"
for /f "delims=" %%A in ('cscript //nologo "%vbsRename%"') do set "NewName=%%A"
del "%vbsRename%"

:: Si l'utilisateur annule ou laisse vide, on quitte
if "%NewName%"=="" exit

:: Générer l'invite VBScript pour choisir le dossier de destination
set "vbsFolder=%temp%\folder_input.vbs"
echo Set objShell = CreateObject("Shell.Application") > "%vbsFolder%"
echo Set objFolder = objShell.BrowseForFolder(0, "Sélectionnez le chemin de destination :", 0, 0) >> "%vbsFolder%"
echo If Not objFolder Is Nothing Then WScript.Echo objFolder.Self.Path >> "%vbsFolder%"
for /f "delims=" %%A in ('cscript //nologo "%vbsFolder%"') do set "DestPath=%%A"
del "%vbsFolder%"

:: Si l'utilisateur annule le choix du dossier, on quitte
if "%DestPath%"=="" exit

:: Génération finale du raccourci système Windows (.lnk)
set "ShortcutFile=%DestPath%\%NewName%.lnk"
set "vbsMake=%temp%\make_shortcut.vbs"
echo Set oWS = WScript.CreateObject("WScript.Shell") > "%vbsMake%"
echo sLinkFile = "%ShortcutFile%" >> "%vbsMake%"
echo Set oLink = oWS.CreateShortcut(sLinkFile) >> "%vbsMake%"
echo oLink.TargetPath = "%TargetFile%" >> "%vbsMake%"
echo oLink.Save >> "%vbsMake%"
cscript //nologo "%vbsMake%"
del "%vbsMake%"

exit