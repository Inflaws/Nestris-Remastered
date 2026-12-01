
#define MyAppName "Nestris Remastered"
#define MyAppVersion "1.0"
#define MyAppPublisher "Inflaws"
#define MyAppExeName "nestris_x86.exe"

[Setup]
AppId={{B81D6D8A-8F72-4C6D-A9E1-5D3F9C2B7101}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\Nestris Remastered
DefaultGroupName={#MyAppName}
UninstallDisplayIcon={app}\nestris.ico
OutputDir=installer
OutputBaseFilename=NestrisRemastered-Setup-1.0.0
SetupIconFile=build\nestris.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin
LanguageDetectionMethod=none

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"

[Files]
Source: "build-release\nestris_x86.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "build-release\yaml-cpp.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "build\SDL.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "build\SDL_mixer.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "build\nestris.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "build\config.yaml"; DestDir: "{app}"; Flags: onlyifdoesntexist

[Icons]
Name: "{group}\Nestris Remastered"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\nestris.ico"
Name: "{autodesktop}\Nestris Remastered"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\nestris.ico"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Launch Nestris Remastered"; Flags: postinstall nowait skipifsilent
