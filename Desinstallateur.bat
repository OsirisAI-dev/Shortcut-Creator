@echo off
setlocal enabledelayedexpansion

echo Nettoyage du menu clic droit en cours...

:: Créer un script VBScript temporaire pour localiser et supprimer le raccourci
set "vbsUninstall=%temp%\uninstall_shortcut.vbs"
echo Set oWS = WScript.CreateObject("WScript.Shell") > "%vbsUninstall%"
echo Set fso = CreateObject("Scripting.FileSystemObject") >> "%vbsUninstall%"
echo sendToPath = oWS.SpecialFolders("SendTo") >> "%vbsUninstall%"
echo shortcutFile = sendToPath ^& "\Createur de Raccourcis.lnk" >> "%vbsUninstall%"
echo If fso.FileExists(shortcutFile) Then >> "%vbsUninstall%"
echo     fso.DeleteFile shortcutFile, True >> "%vbsUninstall%"
echo     WScript.Echo "Success" >> "%vbsUninstall%"
echo Else >> "%vbsUninstall%"
echo     WScript.Echo "NotFound" >> "%vbsUninstall%"
echo End If >> "%vbsUninstall%"

:: Exécuter le script et récupérer le résultat
for /f "delims=" %%A in ('cscript //nologo "%vbsUninstall%"') do set "Result=%%A"
del "%vbsUninstall%"

:: Affichage du message personnalisé
if "%Result%"=="Success" (
    echo L'option "Createur de raccourcis" a ete supprimee avec succes !
) else (
    echo L'option n'a pas ete trouvee (deja supprimee).
)

echo La fenetre se fermera automatiquement...
timeout /t 3 >nul
exit
