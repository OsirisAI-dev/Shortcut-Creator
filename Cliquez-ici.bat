@echo off
setlocal enabledelayedexpansion

:: Get the absolute path of the folder where this installer is running
set "CurrentDir=%~dp0"
:: Remove trailing backslash if present
if "%CurrentDir:~-1%"=="\" set "CurrentDir=%CurrentDir:~0,-1%"

:: Build the dynamic configuration script
set "vbsInstall=%temp%\install_shortcut.vbs"
echo Set oWS = WScript.CreateObject("WScript.Shell") > "%vbsInstall%"
echo sLinkFile = oWS.SpecialFolders("SendTo") ^& "\Createur de raccourcis.lnk" >> "%vbsInstall%"
echo Set oLink = oWS.CreateShortcut(sLinkFile) >> "%vbsInstall%"
echo oLink.TargetPath = "wscript.exe" >> "%vbsInstall%"
:: FIXED: We only pass the VBS path. Windows will naturally append the target file to the end.
echo oLink.Arguments = """%CurrentDir%\executionsilencieuse.vbs""" >> "%vbsInstall%"
echo oLink.Description = "Createur de raccourcis" >> "%vbsInstall%"

:: Check if icon.ico exists in the portable folder, and assign it if found
if exist "%CurrentDir%\icon.ico" (
    echo oLink.IconLocation = "%CurrentDir%\icon.ico" >> "%vbsInstall%"
)
echo oLink.Save >> "%vbsInstall%"

cscript //nologo "%vbsInstall%"
del "%vbsInstall%"

echo Configuration reussie ! Votre icone personnalisee a ete ajoutee au menu clic-droit.
echo La fenetre se fermera automatiquement...

:: Auto-close option: Waits for 3 seconds before closing automatically
timeout /t 3 >nul
exit