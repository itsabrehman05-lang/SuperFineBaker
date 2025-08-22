\
; Super Fine Bakers - Inno Setup Script
#define MyAppName "Super Fine Bakers"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Super Fine Bakers"
#define MyAppExeName "SuperFineBakers.exe"

[Setup]
AppId={{D5A1E3B7-9D2C-4B3A-8E3F-1234567890AB}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={pf}\{#MyAppName}
DefaultGroupName={#MyAppName}
OutputBaseFilename=SuperFineBakersSetup
Compression=lzma
SolidCompression=yes
PrivilegesRequired=admin

[Files]
Source: "release\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "superfine.db"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{commondesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Launch {#MyAppName}"; Flags: nowait postinstall skipifsilent
