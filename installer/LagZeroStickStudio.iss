; LAG|ZERO STICK STUDIO - Windows Installer Script (Inno Setup 6)
#define MyAppName "LAG|ZERØ STICK STUDIO"
#define MyAppSafeName "LAGZERO Stick Studio"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "LAG|ZERØ"
#define MyAppURL "https://github.com/ademtasdemir-dev/lagzero-stick-studio"
#define MyAppDiscordURL "https://discord.gg/wUFMj2dGX8"
#define MyAppExeName "LagZeroStickStudio.exe"

[Setup]
AppId={{E4A19F2C-7B38-4D91-9A24-6C8F30D5B1E7}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppDiscordURL}
AppUpdatesURL={#MyAppURL}/releases
VersionInfoVersion={#MyAppVersion}.0
VersionInfoProductName={#MyAppName}
DefaultDirName={autopf}\LAGZERO Stick Studio
DefaultGroupName={#MyAppSafeName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=commandline
OutputDir=Output
OutputBaseFilename=LAGZERO-Stick-Studio-Setup-x64-v{#MyAppVersion}
SetupIconFile=app.ico
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppName}

[Languages]
Name: "german"; MessagesFile: "compiler:Languages\German.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "..\publish\win-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#MyAppSafeName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"
Name: "{group}\LAGZERO Discord Community"; Filename: "{#MyAppDiscordURL}"
Name: "{group}\{cm:UninstallProgram,{#MyAppSafeName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppSafeName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppSafeName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
Filename: "{#MyAppDiscordURL}"; Description: "LAG|ZERØ Discord Community oeffnen"; Flags: shellexec postinstall skipifsilent unchecked
