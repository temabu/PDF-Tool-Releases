; NSIS installer for the self-contained dist\PdfTool publish.
; Compiling requires the code-signing certificate and timestamp server.

!include "MUI2.nsh"
!include "StrFunc.nsh"
!include "WordFunc.nsh"
!include "LogicLib.nsh"
${Using:StrFunc} StrRep

!uninstfinalize '"$%WINDIR%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "${__FILEDIR__}\Codesigning-encrypt.ps1" -Target Uninstaller -FilePath "%1"' = 0

!define APPNAME "PDF Tool"
!ifndef VERSION
  !define VERSION "1.6.1.0"
!endif
!ifndef DISTDIR
  !define DISTDIR "${__FILEDIR__}\dist\PdfTool"
!endif
!define UNINSTALL_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\PDFTool"

Var PreviousDir
Var BackupDir

!macro RemoveObsoleteTemplate FILENAME
  ${If} ${FileExists} "$INSTDIR\templates\${FILENAME}"
    ClearErrors
    Delete "$INSTDIR\templates\${FILENAME}"
    ${If} ${Errors}
      DetailPrint "Could not remove obsolete template ${FILENAME}."
      SetErrorLevel 1
      Abort
    ${EndIf}
  ${EndIf}
!macroend

!ifndef SETUP_OUTFILE
  !define SETUP_OUTFILE "${__FILEDIR__}\dist\PDFTool-Setup.exe"
!endif

Name "${APPNAME} ${VERSION}"
OutFile "${SETUP_OUTFILE}"
InstallDir "$PROFILE\OneDrive - ING\Documents\Apps\Professionals Dont Fail v2"
InstallDirRegKey HKCU "Software\PDFTool" "InstallDir"
RequestExecutionLevel user
Unicode True

Icon "${DISTDIR}\pdftool.ico"
UninstallIcon "${DISTDIR}\pdftool.ico"

!define MUI_ABORTWARNING
!define MUI_ICON "${DISTDIR}\pdftool.ico"
!define MUI_UNICON "${DISTDIR}\pdftool.ico"

!insertmacro MUI_PAGE_LICENSE "${__FILEDIR__}\LICENSE"
!insertmacro MUI_PAGE_COMPONENTS
!define MUI_PAGE_CUSTOMFUNCTION_PRE SkipDirectoryForUpgrade
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES

!insertmacro MUI_LANGUAGE "English"

Function .onInit
  ReadRegStr $PreviousDir HKCU "Software\PDFTool" "InstallDir"
  StrCmp $PreviousDir "" init_done
  IfFileExists "$PreviousDir\*.*" 0 no_previous_install

  ReadRegStr $0 HKCU "${UNINSTALL_KEY}" "DisplayVersion"
  StrCmp $0 "" version_ok
  ${VersionCompare} "$0" "${VERSION}" $1
  StrCmp $1 "1" 0 version_ok
  MessageBox MB_OK|MB_ICONSTOP "PDF Tool $0 is newer than this installer (${VERSION}). The installation will not be downgraded."
  SetErrorLevel 1
  Abort

  version_ok:
  StrCpy $INSTDIR $PreviousDir
  IfSilent init_done
  MessageBox MB_OKCANCEL|MB_ICONINFORMATION "An existing installation was found at:$\r$\n$PreviousDir$\r$\n$\r$\nIt will be updated in place. Please exit PDF Tool using its system tray icon before continuing." IDOK init_done
  Abort

  no_previous_install:
  StrCpy $PreviousDir ""
  init_done:
FunctionEnd

Function SkipDirectoryForUpgrade
  StrCmp $PreviousDir "" +2
  Abort
FunctionEnd

Section "${APPNAME}" SEC_APP
  SectionIn RO
  SetShellVarContext current

  ; A running executable cannot be updated safely. Retry only after it has exited.
  IfFileExists "$INSTDIR\PdfTool.App.exe" 0 executable_closed
  check_executable:
    System::Call 'kernel32::CreateFileW(w "$INSTDIR\PdfTool.App.exe", i 0x40000000, i 0, p 0, i 3, i 0x80, p 0) p .r0'
    IntCmp $0 -1 executable_locked
    System::Call 'kernel32::CloseHandle(p r0)'
    Goto executable_closed
  executable_locked:
    IfSilent executable_error
    MessageBox MB_RETRYCANCEL|MB_ICONEXCLAMATION "Cannot update PDF Tool. Exit it from the system tray and close any other programs using its files, then select Retry." IDRETRY check_executable
  executable_error:
    SetErrorLevel 1
    Abort
  executable_closed:

  ; Preserve existing PDFs, including user-customized templates, before updating them.
  IfFileExists "$INSTDIR\templates\*.pdf" 0 backup_done
  ClearErrors
  CreateDirectory "$LOCALAPPDATA\PDF Tool\Watermark Backups"
  IfErrors backup_error
  GetTempFileName $BackupDir "$LOCALAPPDATA\PDF Tool\Watermark Backups"
  IfErrors backup_error
  Delete "$BackupDir"
  IfErrors backup_error
  CreateDirectory "$BackupDir"
  IfErrors backup_error
  CopyFiles /SILENT /FILESONLY "$INSTDIR\templates\*.pdf" "$BackupDir"
  IfErrors backup_error
  DetailPrint "Existing watermark PDFs backed up to $BackupDir"
  Goto backup_done
  backup_error:
    MessageBox MB_OK|MB_ICONSTOP "Could not back up the existing watermark PDFs. Installation has been stopped; existing templates have not been changed."
    SetErrorLevel 1
    Abort
  backup_done:

  SetOutPath "$INSTDIR"

  ; Use current source templates rather than potentially stale files in the publish folder.
  SetOverwrite try
  ClearErrors
  File /r /x "pdfsettings.json" /x "templates" "${DISTDIR}\*.*"
  IfErrors install_error
  SetOutPath "$INSTDIR\templates"
  ClearErrors
  File "${__FILEDIR__}\Templates\*.pdf"
  IfErrors install_error
  SetOverwrite on
  SetOutPath "$INSTDIR"

  ; Only remove names shipped by older versions, after their PDFs have been backed up.
  !insertmacro RemoveObsoleteTemplate "ARCHIVED.pdf"
  !insertmacro RemoveObsoleteTemplate "CONFIDENTIAL.pdf"
  !insertmacro RemoveObsoleteTemplate "DESTROY.pdf"
  !insertmacro RemoveObsoleteTemplate "DONT-COPY.pdf"
  !insertmacro RemoveObsoleteTemplate "DRAFT.pdf"
  !insertmacro RemoveObsoleteTemplate "FINAL.pdf"
  !insertmacro RemoveObsoleteTemplate "FOR-REVIEW.pdf"
  !insertmacro RemoveObsoleteTemplate "MOST-CONFIDENTIAL.pdf"
  !insertmacro RemoveObsoleteTemplate "PPT-DESTROY.pdf"
  !insertmacro RemoveObsoleteTemplate "PPT-DRAFT.pdf"
  !insertmacro RemoveObsoleteTemplate "PPT-FINAL.pdf"
  !insertmacro RemoveObsoleteTemplate "PPT-REVIEW.pdf"

  ; Keep existing settings on upgrades; seed new installs with the packaged QPDF and source defaults.
  IfFileExists "$INSTDIR\pdfsettings.json" settings_exists settings_create
  settings_create:
    ${StrRep} $1 "$INSTDIR" "\" "/"
    ${StrRep} $2 "$PROFILE\OneDrive - ING\Documents\Apps" "\" "/"
    ClearErrors
    FileOpen $0 "$INSTDIR\pdfsettings.json" w
    IfErrors settings_write_error
    FileWrite $0 "{$\r$\n"
    FileWrite $0 "  $\"qpdf_path$\": $\"$1/qpdf/bin$\",$\r$\n"
    FileWrite $0 "  $\"source_path$\": $\"$2$\"$\r$\n"
    FileWrite $0 "}$\r$\n"
    FileClose $0
    IfErrors settings_write_error
    Goto settings_done
  settings_write_error:
    MessageBox MB_ICONSTOP "Could not create pdfsettings.json in $INSTDIR."
    Abort
  settings_exists:
  settings_done:

  WriteUninstaller "$INSTDIR\Uninstall.exe"
  WriteRegStr HKCU "Software\PDFTool" "InstallDir" "$INSTDIR"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayName" "${APPNAME}"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayIcon" "$INSTDIR\pdftool.ico"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "UninstallString" "$\"$INSTDIR\Uninstall.exe$\""
  WriteRegDWORD HKCU "${UNINSTALL_KEY}" "NoModify" 1
  WriteRegDWORD HKCU "${UNINSTALL_KEY}" "NoRepair" 1

  CreateDirectory "$SMPROGRAMS\${APPNAME}"
  CreateShortcut "$SMPROGRAMS\${APPNAME}\${APPNAME}.lnk" "$INSTDIR\PdfTool.app.exe" "" "$INSTDIR\pdftool.ico" 0 SW_SHOWNORMAL "" "${APPNAME}" "$INSTDIR"
  CreateShortcut "$SMPROGRAMS\${APPNAME}\Uninstall ${APPNAME}.lnk" "$INSTDIR\Uninstall.exe"
  Goto install_done
  install_error:
    MessageBox MB_OK|MB_ICONSTOP "Could not update all application files. Close PDF Tool and other programs using its files, then run the installer again. Existing settings have been preserved."
    SetErrorLevel 1
    Abort
  install_done:
SectionEnd

Section "Desktop shortcut" SEC_DESKTOP
  SetShellVarContext current
  CreateShortcut "$DESKTOP\${APPNAME}.lnk" "$INSTDIR\PdfTool.app.exe" "" "$INSTDIR\pdftool.ico" 0 SW_SHOWNORMAL "" "${APPNAME}" "$INSTDIR"
SectionEnd

Section "Uninstall"
  SetShellVarContext current
  Delete "$DESKTOP\${APPNAME}.lnk"
  Delete "$SMPROGRAMS\${APPNAME}\${APPNAME}.lnk"
  Delete "$SMPROGRAMS\${APPNAME}\Uninstall ${APPNAME}.lnk"
  RMDir "$SMPROGRAMS\${APPNAME}"
  DeleteRegKey HKCU "${UNINSTALL_KEY}"
  DeleteRegKey HKCU "Software\PDFTool"
  RMDir /r "$INSTDIR"
SectionEnd
