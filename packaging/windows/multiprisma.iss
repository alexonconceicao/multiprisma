; Instalador do Multiprisma (Inno Setup 6). Instala só para o usuário, sem pedir administrador.
#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif

[Setup]
AppId={{6F2C8E3B-6A1F-4D1B-9C1E-5B0E7A2D9F41}
AppName=Multiprisma
AppVersion={#AppVersion}
AppPublisher=Multiprisma
AppPublisherURL=https://github.com/alexonconceicao/multiprisma
AppSupportURL=https://github.com/alexonconceicao/multiprisma/issues
DefaultDirName={localappdata}\Programs\Multiprisma
DefaultGroupName=Multiprisma
DisableProgramGroupPage=yes
UsePreviousAppDir=no
UsePreviousGroup=no
PrivilegesRequired=lowest
OutputDir=..\..\dist
OutputBaseFilename=Multiprisma-Setup-{#AppVersion}
SetupIconFile=multiprisma.ico
UninstallDisplayIcon={app}\Multiprisma.exe
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
LicenseFile=..\..\LICENSE

[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[InstallDelete]
; Até a 0.13.x o app se chamava Gramdesk: tira o executável e os atalhos antigos.
Type: files; Name: "{app}\Gramdesk.exe"
Type: files; Name: "{group}\Gramdesk.lnk"
Type: files; Name: "{userdesktop}\Gramdesk.lnk"
Type: files; Name: "{userprograms}\Gramdesk\Gramdesk.lnk"
Type: dirifempty; Name: "{userprograms}\Gramdesk"

[Files]
Source: "..\..\dist\Multiprisma\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{group}\Multiprisma"; Filename: "{app}\Multiprisma.exe"; AppUserModelID: "io.github.alexonconceicao.Multiprisma"
Name: "{userdesktop}\Multiprisma"; Filename: "{app}\Multiprisma.exe"; Tasks: desktopicon; AppUserModelID: "io.github.alexonconceicao.Multiprisma"

[Run]
Filename: "{app}\Multiprisma.exe"; Description: "{cm:LaunchProgram,Multiprisma}"; Flags: nowait postinstall skipifsilent
