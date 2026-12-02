[Setup]
AppId={code:GetAppId}
AppName=Daemon M2 Tool by Daemon
AppVersion=1.7.125
AppPublisher=Daemon
DefaultDirName={localappdata}\Programs\Daemon Viewer
DefaultGroupName=Daemon M2 Tool
UsePreviousAppDir=yes
UsePreviousLanguage=no
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
AllowRootDirectory=no
DisableProgramGroupPage=yes
CloseApplications=yes
RestartApplications=no
UninstallDisplayIcon={app}\Daemon Viewer.exe
OutputDir=..
OutputBaseFilename=Daemon_Viewer_Full_Setup_1.7.125_x64
SourceDir=runtime
Compression=lzma2/fast
SolidCompression=yes
WizardStyle=modern

[Files]
Source: "*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[InstallDelete]
Type: files; Name: "{app}\resources\app.asar"

[Icons]
Name: "{group}\Daemon M2 Tool"; Filename: "{app}\Daemon Viewer.exe"; Check: NotQA

[Run]
Filename: "{app}\Daemon Viewer.exe"; Description: "Daemon M2 Tool starten"; Flags: nowait postinstall; Check: ShouldLaunch

[Code]
function NotQA: Boolean;
begin
  Result := ExpandConstant('{param:DAEMONQA|0}') <> '1';
end;
function GetAppId(Param: String): String;
begin
  if NotQA then Result := '{82F9184C-7044-4A20-90AC-6BEA1623C997}'
  else Result := 'Daemon-M2-Tool-QA-1.7.125';
end;
function ShouldLaunch: Boolean;
begin
  Result := NotQA and ((not WizardSilent) or (ExpandConstant('{param:DAEMONUPDATE|0}') = '1'));
end;
function PrepareToInstall(var NeedsRestart: Boolean): String;
begin
  if ExpandConstant('{param:DAEMONUPDATE|0}') = '1' then Sleep(2000);
  Result := '';
end;
