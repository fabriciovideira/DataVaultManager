program DataVaultManager;

uses
  Vcl.Forms,
  uMain in 'forms\uMain.pas' {Main},
  uDataVault in 'units\uDataVault.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TMain, Main);
  Application.Run;
end.
