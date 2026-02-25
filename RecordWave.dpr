program RecordWave;

uses
  Forms,
  RecWave in 'RecWave.pas' {Form1},
  About in 'About.pas' {AboutBox};

{$R *.res}

begin
  Application.Initialize;
  Application.Title := ' €ÌÌ— ’œ«';
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TAboutBox, AboutBox);
  Application.Run;
end.
