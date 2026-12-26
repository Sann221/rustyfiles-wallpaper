Unicode true
Name "rustyfiles + Wallpaper"
OutFile "rustyfiles-wallpaper-Setup.exe"
RequestExecutionLevel user
ShowInstDetails show
!include MUI2.nsh
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Indonesian"

Section
  InitPluginsDir
  SetOutPath $PLUGINSDIR
  File rustyfiles-win-Setup.exe
  File apply.ps1
  DetailPrint "Memasang rustyfiles..."
  ExecWait '"$PLUGINSDIR\rustyfiles-win-Setup.exe" --silent' $0
  StrCmp $0 0 +3
    MessageBox MB_ICONSTOP "Pemasangan rustyfiles gagal (kode $0)."
    Abort
  nsExec::Exec 'taskkill /F /IM rustyfiles.exe'
  Pop $0
  Sleep 1500
  ; rustyfiles.exe hasil patch (animasi) hanya ada kalau dibuild lewat GitHub Actions
  SetOutPath "$LOCALAPPDATA\rustyfiles\current"
  File /nonfatal rustyfiles.exe
  SetOutPath "$APPDATA\rustyfiles"
  File bg.gif
  nsExec::ExecToLog 'powershell -NoProfile -ExecutionPolicy Bypass -File "$PLUGINSDIR\apply.ps1"'
  Pop $0
  StrCmp $0 0 +2
    MessageBox MB_ICONEXCLAMATION "Aplikasi terpasang, tetapi latar belum diatur. Pilih $APPDATA\rustyfiles\bg.gif di Settings > Appearance."
  SetOutPath "$LOCALAPPDATA\rustyfiles"
  Exec '"$LOCALAPPDATA\rustyfiles\rustyfiles.exe"'
SectionEnd
