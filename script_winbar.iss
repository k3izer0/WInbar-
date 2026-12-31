#define MyAppName "Winbar"
#define MyAppVersion "0.0.1"
#define MyAppPublisher "k3izer0"
#define MyAppURL "https://github.com/k3izer0/WInbar-/tree/master"

[Setup]
AppId={{98DE1993-6B66-4B6C-964E-278D0E4DD485}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=admin
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
UninstallDisplayIcon={app}\Runtime\qsw.exe
OutputDir=C:\Users\Cog\Desktop
OutputBaseFilename=Winbar-Setup
SolidCompression=yes
WizardStyle=modern dark

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Files]
Source: "C:\Development\WinbarInstaller\Payload\Runtime\*"; DestDir: "{app}\Runtime"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "C:\Development\WinbarInstaller\Payload\config\*"; DestDir: "{localappdata}\quickshell\winbar"; Excludes: "config.json"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "C:\Development\WinbarInstaller\Payload\config\config.json"; DestDir: "{localappdata}\quickshell\winbar"; Flags: onlyifdoesntexist

[Icons]
Name: "{group}\Winbar"; Filename: "{app}\Runtime\qsw.exe"; Parameters: "-c winbar"; WorkingDir: "{app}\Runtime"
Name: "{group}\{cm:ProgramOnTheWeb,{#MyAppName}}"; Filename: "{#MyAppURL}"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"

[Run]
Filename: "{app}\Runtime\qsw.exe"; Parameters: "-c winbar"; WorkingDir: "{app}\Runtime"; Description: "Launch Winbar"; Flags: postinstall nowait skipifsilent
