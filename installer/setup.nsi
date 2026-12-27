; My Manager 설치 프로그램 — makensis -DVER=1.0.0 [-DUPDATE_URL=https://...] setup.nsi
Unicode true
ManifestDPIAware true
SetCompressor /SOLID lzma
!include MUI2.nsh
!include x64.nsh
!include WinVer.nsh
!include FileFunc.nsh
!include LogicLib.nsh
!define APP "My Manager"
!define RK "Software\My Tools\My Manager"
!define UK "Software\Microsoft\Windows\CurrentVersion\Uninstall\MyManager"
!define TASK "My Tools\My Manager update check"
!define OFWR "My Manager 외부 전송 차단"
!define FWR "My Manager - block outbound"
Name "${APP}"
OutFile "..\dist\MyManager-Setup-${VER}.exe"
InstallDir "$PROGRAMFILES64\My Tools\My Manager"
RequestExecutionLevel admin
BrandingText "github.com/SIK0121"
VIProductVersion "${VER}.0"
VIAddVersionKey /LANG=1033 ProductName "My Manager"
VIAddVersionKey /LANG=1033 CompanyName "SIK0121"
VIAddVersionKey /LANG=1033 FileDescription "My Manager Setup"
VIAddVersionKey /LANG=1033 FileVersion "${VER}"
VIAddVersionKey /LANG=1033 ProductVersion "${VER}"
VIAddVersionKey /LANG=1033 LegalCopyright "Copyright (C) 2026 SIK0121"
VIAddVersionKey /LANG=3082 ProductName "My Manager"
VIAddVersionKey /LANG=3082 CompanyName "SIK0121"
VIAddVersionKey /LANG=3082 FileDescription "My Manager Setup"
VIAddVersionKey /LANG=3082 FileVersion "${VER}"
VIAddVersionKey /LANG=3082 ProductVersion "${VER}"
VIAddVersionKey /LANG=3082 LegalCopyright "Copyright (C) 2026 SIK0121"
VIAddVersionKey /LANG=1034 ProductName "My Manager"
VIAddVersionKey /LANG=1034 CompanyName "SIK0121"
VIAddVersionKey /LANG=1034 FileDescription "My Manager Setup"
VIAddVersionKey /LANG=1034 FileVersion "${VER}"
VIAddVersionKey /LANG=1034 ProductVersion "${VER}"
VIAddVersionKey /LANG=1034 LegalCopyright "Copyright (C) 2026 SIK0121"
VIAddVersionKey /LANG=2052 ProductName "My Manager"
VIAddVersionKey /LANG=2052 CompanyName "SIK0121"
VIAddVersionKey /LANG=2052 FileDescription "My Manager Setup"
VIAddVersionKey /LANG=2052 FileVersion "${VER}"
VIAddVersionKey /LANG=2052 ProductVersion "${VER}"
VIAddVersionKey /LANG=2052 LegalCopyright "Copyright (C) 2026 SIK0121"
VIAddVersionKey /LANG=1041 ProductName "My Manager"
VIAddVersionKey /LANG=1041 CompanyName "SIK0121"
VIAddVersionKey /LANG=1041 FileDescription "My Manager Setup"
VIAddVersionKey /LANG=1041 FileVersion "${VER}"
VIAddVersionKey /LANG=1041 ProductVersion "${VER}"
VIAddVersionKey /LANG=1041 LegalCopyright "Copyright (C) 2026 SIK0121"
VIAddVersionKey /LANG=1042 ProductName "My Manager"
VIAddVersionKey /LANG=1042 CompanyName "SIK0121"
VIAddVersionKey /LANG=1042 FileDescription "My Manager 설치"
VIAddVersionKey /LANG=1042 FileVersion "${VER}"
VIAddVersionKey /LANG=1042 ProductVersion "${VER}"
VIAddVersionKey /LANG=1042 LegalCopyright "Copyright (C) 2026 SIK0121"
!define MUI_ICON "..\res\app.ico"
!define MUI_UNICON "..\res\app.ico"
!define MUI_WELCOMEFINISHPAGE_BITMAP side.bmp
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_BITMAP head.bmp
!define MUI_HEADERIMAGE_RIGHT
!define MUI_ABORTWARNING
!define MUI_WELCOMEPAGE_TITLE "$(T_TITLE)"
!define MUI_WELCOMEPAGE_TEXT "$(T_DESC)"
!define MUI_FINISHPAGE_RUN "$INSTDIR\MyManager.exe"
!define MUI_FINISHPAGE_RUN_TEXT "$(T_RUN)"
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE English          ; Windows 언어가 한국어가 아니면 영어로 표시한다
!insertmacro MUI_LANGUAGE Korean
!insertmacro MUI_LANGUAGE Japanese
!insertmacro MUI_LANGUAGE SimpChinese
!insertmacro MUI_LANGUAGE Spanish
!insertmacro MUI_LANGUAGE SpanishInternational
LangString T_DESC 1041 "実行中のプログラム、ネットワーク、ディスク、ファイルを一か所で確認し管理するプログラムです。$\r$\n$\r$\nインストール時に、My Manager の外部送信を防ぐ規則を Windows ファイアウォールに追加します。PC 情報と使用記録はこの PC の中にのみ保存されます。$\r$\n$\r$\n続けるには [次へ] を押してください。"
LangString T_DESC 2052 "在一处查看和管理正在运行的程序、网络、磁盘和文件。$\r$\n$\r$\n安装时会在 Windows 防火墙中添加规则，阻止 My Manager 向外发送数据。电脑信息和使用记录仅保存在此电脑。$\r$\n$\r$\n请单击“下一步”继续。"
LangString T_DESC 1034 "Consulta y administra en un solo lugar los programas en ejecución, la red, los discos y los archivos.$\r$\n$\r$\nLa instalación añade una regla al Firewall de Windows que impide que My Manager envíe datos. La información del PC y el historial se guardan solo en este PC.$\r$\n$\r$\nSelecciona Siguiente para continuar."
LangString T_DESC 3082 "Consulta y administra en un solo lugar los programas en ejecución, la red, los discos y los archivos.$\r$\n$\r$\nLa instalación añade una regla al Firewall de Windows que impide que My Manager envíe datos. La información del PC y el historial se guardan solo en este PC.$\r$\n$\r$\nSelecciona Siguiente para continuar."
LangString T_TITLE 1041 "My Manager ${VER} のインストール"
LangString T_TITLE 2052 "安装 My Manager ${VER}"
LangString T_TITLE 1034 "Instalación de My Manager ${VER}"
LangString T_TITLE 3082 "Instalación de My Manager ${VER}"
LangString T_RUN 1041 "My Manager を実行"
LangString T_RUN 2052 "运行 My Manager"
LangString T_RUN 1034 "Abrir My Manager"
LangString T_RUN 3082 "Abrir My Manager"
LangString T_X64 1041 "64 ビット版の Windows にのみインストールできます。"
LangString T_X64 2052 "只能安装在 64 位 Windows 上。"
LangString T_X64 1034 "Solo se puede instalar en Windows de 64 bits."
LangString T_X64 3082 "Solo se puede instalar en Windows de 64 bits."
LangString T_W10 1041 "Windows 10 以降にインストールできます。"
LangString T_W10 2052 "需要 Windows 10 或更高版本。"
LangString T_W10 1034 "Se necesita Windows 10 o posterior."
LangString T_W10 3082 "Se necesita Windows 10 o posterior."
LangString T_FW 1041 "ファイアウォールの規則を追加できませんでした。他のセキュリティソフトがファイアウォールを管理している可能性があります。$\r$\nMy Manager には外部に送信する機能がないため、そのままお使いいただけます。"
LangString T_FW 2052 "无法添加防火墙规则，可能由其他安全软件管理防火墙。$\r$\nMy Manager 没有向外发送数据的功能，可以照常使用。"
LangString T_FW 1034 "No se pudo añadir la regla del firewall. Puede que otro programa de seguridad lo administre.$\r$\nMy Manager no tiene ninguna función que envíe datos, así que puedes usarlo igualmente."
LangString T_FW 3082 "No se pudo añadir la regla del firewall. Puede que otro programa de seguridad lo administre.$\r$\nMy Manager no tiene ninguna función que envíe datos, así que puedes usarlo igualmente."
LangString T_KEEP 1041 "履歴と設定も一緒に削除しますか?$\r$\n残しておくと、再インストールしたときにそのまま使えます。"
LangString T_KEEP 2052 "是否同时删除历史记录和设置？$\r$\n保留后，重新安装时可继续使用。"
LangString T_KEEP 1034 "¿Eliminar también el historial y la configuración?$\r$\nSi los conservas, se usarán de nuevo al reinstalar."
LangString T_KEEP 3082 "¿Eliminar también el historial y la configuración?$\r$\nSi los conservas, se usarán de nuevo al reinstalar."
LangString T_DESC 1033 "See and manage running programs, network, disks and files in one place.$\r$\n$\r$\nSetup adds a Windows Firewall rule that blocks My Manager from sending data out. PC information and history are saved only on this PC.$\r$\n$\r$\nPress Next to continue."
LangString T_DESC 1042 "실행 중인 프로그램과 네트워크, 디스크, 파일을 한곳에서 확인하고 관리하는 프로그램입니다.$\r$\n$\r$\n설치하면서 Windows 방화벽에 My Manager의 외부 전송을 막는 규칙을 추가합니다. PC 정보와 사용 기록은 이 PC 안에만 저장됩니다.$\r$\n$\r$\n계속하려면 [다음]을 눌러 주세요."
LangString T_TITLE 1033 "My Manager ${VER} Setup"
LangString T_TITLE 1042 "My Manager ${VER} 설치"
LangString T_RUN 1033 "Run My Manager"
LangString T_RUN 1042 "My Manager 실행"
LangString T_X64 1033 "My Manager can only be installed on 64-bit Windows."
LangString T_X64 1042 "64비트 Windows에서만 설치할 수 있습니다."
LangString T_W10 1033 "My Manager needs Windows 10 or later."
LangString T_W10 1042 "Windows 10 이상에서 설치할 수 있습니다."
LangString T_FW 1033 "The firewall rule could not be added. Another security program may be managing the firewall.$\r$\nMy Manager has no feature that sends data out, so you can still use it."
LangString T_FW 1042 "방화벽 규칙을 추가하지 못했습니다. 다른 보안 프로그램이 방화벽을 관리하고 있을 수 있습니다.$\r$\nMy Manager에는 외부로 전송하는 기능이 없으므로 그대로 사용해도 됩니다."
LangString T_KEEP 1033 "Also delete your history and settings?$\r$\nIf you keep them, they will be used again when you reinstall."
LangString T_KEEP 1042 "종료 기록과 설정도 함께 지울까요?$\r$\n남겨 두면 다시 설치했을 때 그대로 이어서 사용할 수 있습니다."
Var UPD

Function .onInit
  ${IfNot} ${RunningX64}
    MessageBox MB_ICONSTOP "$(T_X64)" /SD IDOK
    Abort
  ${EndIf}
  ${IfNot} ${AtLeastWin10}
    MessageBox MB_ICONSTOP "$(T_W10)" /SD IDOK
    Abort
  ${EndIf}
  SetRegView 64
  SetShellVarContext all
  ReadRegStr $0 HKLM "${RK}" InstallDir
  ${If} $0 != ""
    StrCpy $INSTDIR $0
  ${EndIf}
  StrCpy $UPD 0
  ${GetParameters} $1
  ClearErrors
  ${GetOptions} $1 "/UPDATE" $2
  ${IfNot} ${Errors}
    StrCpy $UPD 1
    SetSilent silent
  ${EndIf}
FunctionEnd

; 실행 중이면 창 닫기를 먼저 요청하고, 5초 안에 닫히지 않으면 종료한다
!macro CLOSEAPP un
Function ${un}closeApp
  FindWindow $0 "MyManagerWindow"
  ${If} $0 != 0
    SendMessage $0 32774 0 0 /TIMEOUT=3000
    Sleep 300
    FindWindow $0 "MyManagerWindow"
    ${If} $0 != 0
      SendMessage $0 16 0 0 /TIMEOUT=3000
    ${EndIf}
    StrCpy $1 0
    ${Do}
      Sleep 250
      FindWindow $0 "MyManagerWindow"
      IntOp $1 $1 + 1
      ${If} $1 > 20
        StrCpy $0 0
      ${EndIf}
    ${LoopUntil} $0 = 0
  ${EndIf}
  nsExec::Exec '"$SYSDIR\taskkill.exe" /f /im MyManager.exe'
  Pop $0
  nsExec::Exec '"$SYSDIR\taskkill.exe" /f /im MyManagerUpdate.exe'
  Pop $0
  Sleep 400
FunctionEnd
!macroend
!insertmacro CLOSEAPP ""
!insertmacro CLOSEAPP "un."

Section "install"
  SetRegView 64
  SetShellVarContext all
  Call closeApp
  SetOutPath $INSTDIR
  SetOverwrite on
  File ..\build\MyManager.exe
  File ..\build\MyManagerUpdate.exe
  SetOutPath $INSTDIR\fonts
  File ..\fonts\Pretendard-Regular.ttf
  File ..\fonts\Pretendard-SemiBold.ttf
  File ..\fonts\Pretendard-LICENSE.txt
  File ..\fonts\PretendardJP-Regular.ttf
  File ..\fonts\PretendardJP-SemiBold.ttf
  File ..\fonts\PretendardJP-LICENSE.txt
  SetOutPath $INSTDIR
  WriteUninstaller "$INSTDIR\Uninstall.exe"

  ; 본 프로그램의 외부 전송을 방화벽에서 막는다
  nsExec::Exec '"$SYSDIR\netsh.exe" advfirewall firewall delete rule name="${OFWR}"'
  Pop $0
  nsExec::Exec '"$SYSDIR\netsh.exe" advfirewall firewall delete rule name="${FWR}"'
  Pop $0
  nsExec::Exec '"$SYSDIR\netsh.exe" advfirewall firewall add rule name="${FWR}" dir=out action=block program="$INSTDIR\MyManager.exe" enable=yes profile=any'
  Pop $0
  ${If} $0 != 0
    MessageBox MB_ICONEXCLAMATION "$(T_FW)" /SD IDOK
  ${EndIf}

  WriteRegStr HKLM "${RK}" InstallDir $INSTDIR
!ifdef UPDATE_URL
  WriteRegStr HKLM "${RK}" UpdateUrl "${UPDATE_URL}"
!endif

  ; 하루 한 번 새 버전만 확인하고 끝나는 예약 작업 (일반 권한)
  InitPluginsDir
  FileOpen $3 "$PLUGINSDIR\t.xml" w
  FileWriteUTF16LE /BOM $3 '<?xml version="1.0" encoding="UTF-16"?><Task version="1.2" xmlns="http://schemas.microsoft.com/windows/2004/02/mit/task"><RegistrationInfo><Author>SIK0121</Author><Description>Checks once a day for a new version of My Manager. No PC information is sent.</Description></RegistrationInfo>'
  FileWriteUTF16LE $3 '<Triggers><CalendarTrigger><StartBoundary>2026-01-01T10:20:00</StartBoundary><RandomDelay>PT2H</RandomDelay><ScheduleByDay><DaysInterval>1</DaysInterval></ScheduleByDay></CalendarTrigger></Triggers><Principals><Principal id="A"><GroupId>S-1-5-32-545</GroupId><RunLevel>LeastPrivilege</RunLevel></Principal></Principals>'
  FileWriteUTF16LE $3 '<Settings><MultipleInstancesPolicy>IgnoreNew</MultipleInstancesPolicy><DisallowStartIfOnBatteries>false</DisallowStartIfOnBatteries><StopIfGoingOnBatteries>false</StopIfGoingOnBatteries><StartWhenAvailable>true</StartWhenAvailable><RunOnlyIfNetworkAvailable>true</RunOnlyIfNetworkAvailable><ExecutionTimeLimit>PT30M</ExecutionTimeLimit></Settings>'
  FileWriteUTF16LE $3 '<Actions Context="A"><Exec><Command>"$INSTDIR\MyManagerUpdate.exe"</Command><Arguments>/auto</Arguments></Exec></Actions></Task>'
  FileClose $3
  nsExec::Exec '"$SYSDIR\schtasks.exe" /Create /F /TN "${TASK}" /XML "$PLUGINSDIR\t.xml"'
  Pop $0

  CreateDirectory "$SMPROGRAMS\My Tools"
  CreateShortCut "$SMPROGRAMS\My Tools\My Manager.lnk" "$INSTDIR\MyManager.exe"
  ${If} $UPD = 0
  ${OrIf} ${FileExists} "$DESKTOP\My Manager.lnk"
    CreateShortCut "$DESKTOP\My Manager.lnk" "$INSTDIR\MyManager.exe"
  ${EndIf}

  WriteRegStr HKLM "${UK}" DisplayName "My Manager"
  WriteRegStr HKLM "${UK}" DisplayVersion "${VER}"
  WriteRegStr HKLM "${UK}" Publisher "SIK0121"
  WriteRegStr HKLM "${UK}" URLInfoAbout "https://github.com/SIK0121"
  System::Call 'shell32::SHChangeNotify(i 0x08000000, i 0, p 0, p 0)' ; 바뀐 아이콘을 바로 보이게 한다
  WriteRegStr HKLM "${UK}" DisplayIcon "$INSTDIR\MyManager.exe"
  WriteRegStr HKLM "${UK}" InstallLocation "$INSTDIR"
  WriteRegStr HKLM "${UK}" UninstallString '"$INSTDIR\Uninstall.exe"'
  WriteRegStr HKLM "${UK}" QuietUninstallString '"$INSTDIR\Uninstall.exe" /S'
  WriteRegDWORD HKLM "${UK}" NoModify 1
  WriteRegDWORD HKLM "${UK}" NoRepair 1
  ${GetSize} "$INSTDIR" "/S=0K" $0 $1 $2
  IntFmt $0 "0x%08X" $0
  WriteRegDWORD HKLM "${UK}" EstimatedSize "$0"
  ${If} $UPD = 1
    Exec '"$INSTDIR\MyManager.exe"'
  ${EndIf}
SectionEnd

Function un.onInit
  SetRegView 64
  SetShellVarContext all
FunctionEnd

Section "Uninstall"
  Call un.closeApp
  ; 네트워크 탭에서 막아 둔 연결을 모두 풀고 지운다
  ExecWait '"$INSTDIR\MyManager.exe" /unblock'
  nsExec::Exec '"$SYSDIR\netsh.exe" advfirewall firewall delete rule name="${FWR}"'
  Pop $0
  nsExec::Exec '"$SYSDIR\schtasks.exe" /Delete /F /TN "${TASK}"'
  Pop $0
  Delete "$INSTDIR\MyManager.exe"
  Delete "$INSTDIR\MyManagerUpdate.exe"
  Delete "$INSTDIR\fonts\Pretendard-Regular.ttf"
  Delete "$INSTDIR\fonts\Pretendard-SemiBold.ttf"
  Delete "$INSTDIR\fonts\Pretendard-LICENSE.txt"
  Delete "$INSTDIR\fonts\PretendardJP-Regular.ttf"
  Delete "$INSTDIR\fonts\PretendardJP-SemiBold.ttf"
  Delete "$INSTDIR\fonts\PretendardJP-LICENSE.txt"
  RMDir "$INSTDIR\fonts"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
  RMDir "$PROGRAMFILES64\My Tools"   ; 다른 My Tools 프로그램이 있으면 지워지지 않는다
  Delete "$SMPROGRAMS\My Tools\My Manager.lnk"
  RMDir "$SMPROGRAMS\My Tools"
  Delete "$DESKTOP\My Manager.lnk"
  DeleteRegKey HKLM "${UK}"
  DeleteRegKey HKLM "${RK}"
  DeleteRegKey /ifempty HKLM "Software\My Tools"
  MessageBox MB_YESNO|MB_ICONQUESTION "$(T_KEEP)" /SD IDNO IDNO keep
    SetShellVarContext current
    RMDir /r "$LOCALAPPDATA\My Tools\My Manager"
    RMDir "$LOCALAPPDATA\My Tools"
    DeleteRegKey HKCU "${RK}"
    DeleteRegKey /ifempty HKCU "Software\My Tools"
  keep:
SectionEnd
