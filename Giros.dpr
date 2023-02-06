program Giros;

uses
  Vcl.Forms,
  uPrincipal in 'uPrincipal.pas' {frmPrincipal},
  UComun in '..\comunes\Codigo\UComun.pas',
  UConfiguradorDB in '..\comunes\Codigo\UConfiguradorDB.pas' {FormConfiguradorDB},
  uClases in 'uClases.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.CreateForm(TFormConfiguradorDB, FormConfiguradorDB);
  Application.Run;
end.
