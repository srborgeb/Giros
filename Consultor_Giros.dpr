program Consultor_Giros;

uses
  Vcl.Forms,
  uPrincipalReportePagos in 'uPrincipalReportePagos.pas' {frmReportePagos},
  UComun in '..\comunes\Codigo\UComun.pas',
  UConfiguradorDB in '..\comunes\Codigo\UConfiguradorDB.pas' {FormConfiguradorDB},
  uClases in 'uClases.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmReportePagos, frmReportePagos);
  Application.CreateForm(TFormConfiguradorDB, FormConfiguradorDB);
  Application.Run;
end.
