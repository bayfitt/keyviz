!macro NSIS_HOOK_PREINSTALL
  SetShellVarContext all
  IfFileExists "$SMSTARTUP\Sticky Modifier Indicator.lnk" 0 startup_available
  !insertmacro IsShortcutTarget "$SMSTARTUP\Sticky Modifier Indicator.lnk" "$INSTDIR\${MAINBINARYNAME}.exe"
  Pop $0
  ${If} $0 != 1
    Abort "An existing startup shortcut belongs to another program. Installation was stopped to preserve it."
  ${EndIf}
  startup_available:
!macroend

!macro NSIS_HOOK_POSTINSTALL
  SetShellVarContext all
  ClearErrors
  CreateShortcut "$SMSTARTUP\Sticky Modifier Indicator.lnk" "$INSTDIR\${MAINBINARYNAME}.exe" "" "$INSTDIR\${MAINBINARYNAME}.exe" 0
  IfErrors 0 +2
    Abort "Could not create the all-users startup shortcut."
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  SetShellVarContext all
  !insertmacro IsShortcutTarget "$SMSTARTUP\Sticky Modifier Indicator.lnk" "$INSTDIR\${MAINBINARYNAME}.exe"
  Pop $0
  ${If} $0 = 1
    Delete "$SMSTARTUP\Sticky Modifier Indicator.lnk"
  ${EndIf}
!macroend
