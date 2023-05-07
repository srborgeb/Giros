program Giros;

uses
  Vcl.Forms,
  uPrincipal in 'uPrincipal.pas' {frmPrincipal},
  UComun in '..\comunes\Codigo\UComun.pas',
  UConfiguradorDB in '..\comunes\Codigo\UConfiguradorDB.pas' {FormConfiguradorDB},
  uClases in 'uClases.pas',
  Vcl.Themes,
  Vcl.Styles,
  uCatalogo in 'uCatalogo.pas' {frmCatalogo},
  uReportePagos in 'uReportePagos.pas' {frmReportePagos};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Calcular Giros';
  TStyleManager.TrySetStyle('Metropolis UI Blue');
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.CreateForm(TFormConfiguradorDB, FormConfiguradorDB);
  Application.CreateForm(TfrmCatalogo, frmCatalogo);
  Application.CreateForm(TfrmReportePagos, frmReportePagos);
  Application.Run;
end.
