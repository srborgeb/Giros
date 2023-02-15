unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.WinXCtrls,
  Vcl.ComCtrls, Data.DB, Data.Win.ADODB, Vcl.Samples.Spin, DBGridEhGrouping,
  ToolCtrlsEh, DBGridEhToolCtrls, DynVarsEh, EhLibVCL, GridsEh, DBAxisGridsEh,
  DBGridEh, Math;

type
  TfrmPrincipal = class(TForm)
    QueryFunciones: TADOQuery;
    gbCliente: TGroupBox;
    txtRif: TSearchBox;
    txtNombrecliente: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    gbFactura: TGroupBox;
    txtFactura: TEdit;
    Label3: TLabel;
    spinGiros: TSpinEdit;
    dtpVencimiento: TDateTimePicker;
    txtMonto: TEdit;
    txtMontoCuota: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Grid: TDBGridEh;
    Button1: TButton;
    lblGiroInvalido: TLabel;

    function fxExisteCliente(Codigo: string): Boolean;
    function fxNombreCliente(Codigo: string): String;
    function CalcularFecha(Fecha: TDate): TDate;

    procedure txtMontoKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure InicializarVariables;
    procedure txtMontoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure txtRifChange(Sender: TObject);
    procedure CalcularCuotas;
    procedure txtMontoCuotaChange(Sender: TObject);
    procedure spinGirosChange(Sender: TObject);
    procedure txtMontoChange(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrincipal          : TfrmPrincipal;
  strConexionPrincipal  : string;
  bClienteEncontrado    : Boolean;
  bEsCuotaValida        : Boolean;

implementation

  uses UComun, UConfiguradorDB, uClases;

{$R *.dfm}
//------------------------------------------------------------------------------
procedure TfrmPrincipal.FormCreate(Sender: TObject);
begin
  CentrarFormulario(frmPrincipal);

  ObtenerDatosPC();

  InicializarVariables;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.FormShow(Sender: TObject);
begin
  strConexionPrincipal := LeerXML_BD;
end;
//------------------------------------------------------------------------------
function tfrmprincipal.fxExisteCliente(Codigo: string): Boolean;
var
  SQL : string;
begin
  SQL := 'SELECT * FROM SACLIE WHERE CodClie = :Codigo';
  QueryFunciones.ConnectionString := strConexionPrincipal;
  QueryFunciones.Close;
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.Parameters.ParamByName('Codigo').Value := Codigo;
  QueryFunciones.Open;
  Result := (QueryFunciones.RecordCount <> 0);
  QueryFunciones.Close;
end;
//------------------------------------------------------------------------------
function tfrmprincipal.fxNombreCliente(Codigo: string): String;
var
  SQL : string;
begin
  SQL := 'SELECT Descrip FROM SACLIE WHERE CodClie = :Codigo';
  QueryFunciones.ConnectionString := strConexionPrincipal;
  QueryFunciones.Close;
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.Parameters.ParamByName('Codigo').Value := Codigo;
  QueryFunciones.Open;
  Result := (QueryFunciones.FieldByName('Descrip').Value);
  QueryFunciones.Close;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtMontoChange(Sender: TObject);
begin
//  CalcularCuotas;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtMontoCuotaChange(Sender: TObject);
begin
  txtMontoCuota.Text := FormatearNumero2d(txtMontoCuota.Text);
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtMontoExit(Sender: TObject);
begin
  txtMonto.Text := FormatearNumero2d(txtMonto.Text);
  CalcularCuotas;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtMontoKeyPress(Sender: TObject; var Key: Char);
begin
  key := SoloDecimalEnCaja(txtMonto,Key);
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtRifChange(Sender: TObject);
begin
  bClienteEncontrado := fxExisteCliente(txtRif.Text);
  if bClienteEncontrado then
    txtNombrecliente.Text := fxNombreCliente(txtRif.Text)
    else
      txtNombrecliente.Text := EmptyStr;
  gbFactura.Enabled := bClienteEncontrado;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.InicializarVariables;
begin
  txtRif.Text := EmptyStr;
  txtNombrecliente.text := EmptyStr;
  txtNombrecliente.Enabled := False;
  gbFactura.Enabled := False;
  txtFactura.Text := EmptyStr;
  txtMonto.Text := FormatearNumero2d('0');
  txtMontoCuota.Text := FormatearNumero2d('0');
  txtMontoCuota.Enabled := False;
  spinGiros.Text := '1';
  dtpVencimiento.DateTime := Now;
  dtpVencimiento.Enabled := False;
  lblGiroInvalido.Caption := 'Cuota Invalida';
  lblGiroInvalido.Visible := False;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.spinGirosChange(Sender: TObject);
begin
  if Length(spinGiros.Text) = 0 then spinGiros.Text := '1';

  CalcularCuotas;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.CalcularCuotas;
Var
  dMonto      : Double;
  iGiros      : integer;
  dMontoCuota : Double;
  dMontoResta : double;
  iCantCuotas : integer;
  iSobrante   : Integer;
  aGiros      : array of rGiros;
  UltimaFecha : TDate;
begin
  if Length(txtMonto.Text) = 0 then Abort;

  dMonto := StrToFloat(txtMonto.Text);
  iGiros := strtoint(spinGiros.Text);

  dMontoCuota := Ceil(dMonto/iGiros);

  UltimaFecha := dtpVencimiento.Date;
  dMontoResta := dMonto;
  iGiros := 0;
  while dMontoCuota < dMontoResta do
  begin
    SetLength(aGiros,1);
    dMontoResta := dMontoResta - dMontoCuota;
    iGiros := iGiros + 1;
    UltimaFecha := CalcularFecha(UltimaFecha);
    aGiros[iGiros-1].Rif := txtRif.Text;
    aGiros[iGiros-1].FechaCuota := UltimaFecha;
    aGiros[iGiros-1].NumeroFactura := txtFactura.Text;
    aGiros[iGiros-1].NumeroD := '';
    aGiros[iGiros-1].Monto := dMontoCuota;
    aGiros[iGiros-1].Saldo := dMontoResta;
    aGiros[iGiros-1].MontoNeto := dMonto;
  end;

  iSobrante := 0; //(trunc(dMonto) mod  iGiros);

  bEsCuotaValida := (iSobrante = 0);

  lblGiroInvalido.Visible := bEsCuotaValida;

  if bEsCuotaValida then
  begin
    lblGiroInvalido.Visible := False;
  end
    else
    begin
      lblGiroInvalido.Visible := True;
    end;

  txtMontoCuota.Text := FloatToStr(dMontoCuota);


end;
//------------------------------------------------------------------------------
function TfrmPrincipal.CalcularFecha(Fecha: TDate): TDate;
Var
  Dia1  : Integer;
  Dia2  : Integer;
  iAno  : Word;
  iMes  : Word;
  iDia  : Word;
begin
  Dia1 := 5;
  Dia2 := 20;
  DecodeDate(Fecha, iAno, iMes, iDia);
  if (iDia <= Dia1) and (iDia > Dia2) then
  begin
    if iDia > Dia2 then
    begin
      IncMonth(Fecha, 1);
    end;
  end;
  DecodeDate(Fecha, iAno, iMes, iDia);

  if (iDia <= Dia1) and (iDia > Dia2) then
  begin
    iDia := Dia1;
    Fecha := EncodeDate(iAno,iMes,iDia);
  end
    else
    begin
      iDia := Dia2;
      Fecha := EncodeDate(iAno,iMes,iDia);
    end;

  Result := Fecha;
end;
end.
