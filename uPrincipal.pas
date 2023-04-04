unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.WinXCtrls,
  Vcl.ComCtrls, Data.DB, Data.Win.ADODB, Vcl.Samples.Spin, DBGridEhGrouping,
  ToolCtrlsEh, DBGridEhToolCtrls, DynVarsEh, EhLibVCL, GridsEh, DBAxisGridsEh,
  DBGridEh, Math,uClases, MemTableDataEh, MemTableEh, Vcl.Buttons, frxClass,
  frxDBSet;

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
    btnGuardar: TButton;
    lblGiroInvalido: TLabel;
    DS: TDataSource;
    tData: TADOTable;
    QueryGiros: TADOQuery;
    txtCodOper: TEdit;
    Label8: TLabel;
    btnCalcular: TBitBtn;
    btnImprimir: TButton;
    lstTipoCredito: TComboBox;
    Label9: TLabel;

    function fxExisteCliente(Codigo: string): Boolean;
    function fxNombreCliente(Codigo: string): String;
    function CalcularFecha(Fecha: TDate): TDate;
    function fxBuscarProximoNumero(Tipo: string): Integer;

    procedure txtMontoKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure InicializarVariables;
    procedure txtMontoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure txtRifChange(Sender: TObject);
    procedure CalcularCuotas;
    procedure spinGirosChange(Sender: TObject);

    procedure dtpVencimientoChange(Sender: TObject);
    procedure InicializarDataSet(Pos: Integer);
    procedure btnGuardarClick(Sender: TObject);
    procedure txtMontoCuotaExit(Sender: TObject);

    procedure CalcularMontoCuota;
    procedure txtMontoCuotaChange(Sender: TObject);
    procedure txtMontoCuotaKeyPress(Sender: TObject; var Key: Char);
    procedure btnCalcularClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);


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
  aGiros                : array of rGiros;
  dMonto                : Double;
  iGiros                : integer;
  dMontoCuota           : Double;
  dMontoResta           : double;

implementation

  uses UComun, UConfiguradorDB, uCatalogo;

{$R *.dfm}
//------------------------------------------------------------------------------
procedure TfrmPrincipal.FormCreate(Sender: TObject);
begin
  CentrarFormulario(frmPrincipal);

  ObtenerDatosPC();
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.FormShow(Sender: TObject);
begin
  strConexionPrincipal := LeerXML_BD;
  InicializarVariables;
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
procedure TfrmPrincipal.txtMontoCuotaChange(Sender: TObject);
begin
  dMontoCuota := StrToFloat(StringReplace(txtMontoCuota.Text, SeparadorMiles, '', [rfReplaceAll, rfIgnoreCase]));
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtMontoCuotaExit(Sender: TObject);
begin
  dMontoCuota := StrToFloat(StringReplace(txtMonto.Text, SeparadorMiles, '', [rfReplaceAll, rfIgnoreCase]));;
  txtMontoCuota.Text := FormatearNumero2d(txtMontoCuota.Text);
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtMontoCuotaKeyPress(Sender: TObject; var Key: Char);
begin
  key := SoloDecimalEnCaja(txtMontoCuota,Key);
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtMontoExit(Sender: TObject);
begin
  txtMonto.Text := FormatearNumero2d(txtMonto.Text);
  iGiros := StrToInt(StringReplace(spinGiros.Text, SeparadorMiles, '', [rfReplaceAll, rfIgnoreCase]));
  dMontoCuota := Ceil(dMonto/iGiros);
  txtMontoCuota.Text := FormatearNumero2d(FloatToStr(dMontoCuota));
  CalcularMontoCuota;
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
  QueryGiros.ConnectionString := strConexionPrincipal;
  tData.ConnectionString := strConexionPrincipal;
  txtRif.Text := EmptyStr;
  txtNombrecliente.text := EmptyStr;
  txtNombrecliente.Enabled := False;
  gbFactura.Enabled := False;
  txtFactura.Text := EmptyStr;
  txtMonto.Text := FormatearNumero2d('0');
  txtMonto.Alignment := taRightJustify;
  txtMontoCuota.Text := FormatearNumero2d('0');
  txtMontoCuota.Alignment := taRightJustify;
  txtCodOper.text := EmptyStr;
  spinGiros.Text := '1';
  dtpVencimiento.DateTime := Now;
  dtpVencimiento.Enabled := True;
  lblGiroInvalido.Caption := 'Cuota Invalida';
  lblGiroInvalido.Visible := False;

  Grid.Columns[0].Title.Caption := 'Rif';
  Grid.Columns[0].FieldName := 'Rif';
  Grid.Columns[0].Width := 60;
  Grid.Columns[0].Title.Alignment := taCenter;
  Grid.Columns[0].Title.Font.Style := [fsBold];
  Grid.Columns[0].ReadOnly := True;
  Grid.Columns[0].AutoFitColWidth := True;

  Grid.Columns[1].Width := 70;
  Grid.Columns[1].Title.Caption := 'Fecha Cuota';
  Grid.Columns[1].FieldName := 'Fecha';
  Grid.Columns[1].Title.Alignment := taCenter;
//  Grid.Columns[1].DisplayFormat := 'dd/mm/yyyy';

  Grid.Columns[1].Title.Font.Style := [fsBold];
  Grid.Columns[1].ReadOnly := True;

  Grid.Columns[2].Title.Caption := 'Numero D';
  Grid.Columns[2].FieldName := 'NumeroD';
  Grid.Columns[2].Title.Alignment := taCenter;
  Grid.Columns[2].Title.Font.Style := [fsBold];
  Grid.Columns[2].ReadOnly := True;
  Grid.Columns[2].AutoFitColWidth := True;

  Grid.Columns[3].Title.Caption := 'Numero Factura';
  Grid.Columns[3].FieldName := 'NumeroFactura';
  Grid.Columns[3].Title.Alignment := taCenter;
  Grid.Columns[3].Title.Font.Style := [fsBold];
  Grid.Columns[3].ReadOnly := True;
  Grid.Columns[3].AutoFitColWidth := True;

  Grid.Columns[4].Title.Caption := 'Monto';
  Grid.Columns[4].FieldName := 'Monto';
  Grid.Columns[4].Title.Alignment := taCenter;
  Grid.Columns[4].Title.Font.Style := [fsBold];
  Grid.Columns[4].DisplayFormat := fmNumero2d;
  Grid.Columns[4].Color := clInactiveCaption;
  Grid.Columns[4].ReadOnly := true;
  Grid.Columns[4].AutoFitColWidth := True;

  Grid.Columns[5].Title.Caption := 'Saldo';
  Grid.Columns[5].FieldName := 'Saldo';
  Grid.Columns[5].Title.Alignment := taCenter;
  Grid.Columns[5].Title.Font.Style := [fsBold];
  Grid.Columns[5].DisplayFormat := fmNumero2d;
  Grid.Columns[5].ReadOnly := true;
  Grid.Columns[5].AutoFitColWidth := True;

  Grid.Columns[6].Title.Caption := 'Monto Neto';
  Grid.Columns[6].FieldName := 'MontoNeto';
  Grid.Columns[6].Title.Alignment := taCenter;
  Grid.Columns[6].Title.Font.Style := [fsBold];
  Grid.Columns[6].DisplayFormat := fmNumero2d;
  Grid.Columns[6].Color := clInactiveCaption;
  Grid.Columns[6].ReadOnly := true;
  Grid.Columns[6].AutoFitColWidth := True;

  Grid.Columns[7].Title.Caption := 'TipoCXC';
  Grid.Columns[7].FieldName := 'TipoCXC';
  Grid.Columns[7].Title.Alignment := taCenter;
  Grid.Columns[7].Title.Font.Style := [fsBold];
  Grid.Columns[7].Color := clInactiveCaption;
  Grid.Columns[7].ReadOnly := true;
  Grid.Columns[7].AutoFitColWidth := True;
  Grid.Columns[7].Visible := False;

  Grid.Columns[8].Title.Caption := 'CodEsta';
  Grid.Columns[8].FieldName := 'CodEsta';
  Grid.Columns[8].Title.Alignment := taCenter;
  Grid.Columns[8].Title.Font.Style := [fsBold];
  Grid.Columns[8].DisplayFormat := fmNumero2d;
  Grid.Columns[8].Color := clInactiveCaption;
  Grid.Columns[8].ReadOnly := True;
  Grid.Columns[8].Visible := False;
  Grid.Columns[8].AutoFitColWidth := True;
  //Grid.Columns[8].Visible := False;

  Grid.Columns[9].Title.Caption := 'CodUsua';
  Grid.Columns[9].FieldName := 'CodUsua';
  Grid.Columns[9].Title.Alignment := taCenter;
  Grid.Columns[9].Title.Font.Style := [fsBold];
  Grid.Columns[9].DisplayFormat := fmNumero2d;
  Grid.Columns[9].Color := clInactiveCaption;
  Grid.Columns[9].ReadOnly := true;
  Grid.Columns[9].AutoFitColWidth := True;
  Grid.Columns[9].Visible := False;
  Grid.AutoFitColWidths := True;
  tData.Close;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.spinGirosChange(Sender: TObject);
begin
  if Length(spinGiros.Text) = 0 then spinGiros.Text := '1';
  txtMonto.Text := FormatearNumero2d(txtMonto.Text);
  iGiros := StrToInt(StringReplace(spinGiros.Text, SeparadorMiles, '', [rfReplaceAll, rfIgnoreCase]));
  dMontoCuota := Ceil(dMonto/iGiros);
  txtMontoCuota.Text := FormatearNumero2d(FloatToStr(dMontoCuota));
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.btnCalcularClick(Sender: TObject);
begin
  dMontoCuota := StrToFloat(StringReplace(txtMontoCuota.Text, SeparadorMiles, '', [rfReplaceAll, rfIgnoreCase]));
  CalcularMontoCuota;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.btnGuardarClick(Sender: TObject);
var
  SQL     : string;
  I       : Integer;
  iAno    : Word;
  iMes    : Word;
  iDia    : Word;
  Control : string;
  iNumero : Integer;
  sNumero : String;

begin
  if Trim(txtFactura.Text) = EmptyStr then
  begin
    txtFactura.SetFocus;
    ShowMessage('Debe ingresar un numero de documento');
    Abort;
  end;

  if trim(txtCodOper.Text) = EmptyStr then
  begin
    txtCodOper.SetFocus;
    ShowMessage('Debe indicar un codigo de operador');
    Abort;
  end;

  DecodeDate(Now, iAno, iMes, iDia);

  iNumero := fxBuscarProximoNumero(lstTipoCredito.Text);
  sNumero := Format('%.4D',[iNumero]);

  Control := lstTipoCredito.Text+IntToStr(iAno)+Format('%.2D',[iMes])+'-'+sNumero;


  SQL := 'INSERT INTO dbo.ENCABEZADO_GIROS (Notas1, Fecha, Monto, IDCliente, FechaRegistro, CantidadGiros, Control, Tipo, Numero) ' +
         'VALUES (:Notas1, :Fecha, :Monto, :IDCliente, GETDATE(), :CantidadGiros, :Control, :Tipo, :Numero)';
  QueryGiros.SQL.Clear;
  QueryGiros.SQL.Text := SQL;
  QueryGiros.Parameters.ParamByName('Notas1').Value := aGiros[0].NumeroFactura;
  QueryGiros.Parameters.ParamByName('Fecha').Value := Now;
  QueryGiros.Parameters.ParamByName('Monto').Value := aGiros[0].MontoNeto;
  QueryGiros.Parameters.ParamByName('IDCliente').Value := aGiros[0].Rif;
  QueryGiros.Parameters.ParamByName('CantidadGiros').Value := Grid.RowCount-1;
  QueryGiros.Parameters.ParamByName('Control').Value := Control;
  QueryGiros.Parameters.ParamByName('Tipo').Value := lstTipoCredito.Text;
  QueryGiros.Parameters.ParamByName('Numero').Value := iNumero;
  QueryGiros.ExecSQL;

  for I := 0 to Length(aGiros)-1 do
  Begin
    SQL := 'INSERT INTO SAACXC (CodSucu, CodClie, FechaV, NumeroD, NumeroF, Monto,' +
                              ' Saldo, MontoNeto, TipoCXC, CodEsta, CodUsua, FechaI, FechaE, ' +
                              ' FechaT, FechaR, Notas1, Notas2, Notas3, CodOper, Document) ' +
           'VALUES (:CodSucu, :Rif, :FechaV, :NumeroD, :NumeroF, :Monto, :Saldo, :MontoNeto, ' +
                   ':TipoCXC, :CodEsta, :CodUsua, :FechaI, :FechaE, :FechaT, :FechaR, ' +
                   ':Notas1, :Notas2, :Notas3, :CodOper, :Document)' ;
    QueryGiros.SQL.Clear;
    QueryGiros.SQL.Text := SQL;
    QueryGiros.Parameters.ParamByName('CodSucu').Value := '00000';
    QueryGiros.Parameters.ParamByName('Rif').Value := aGiros[I].Rif ;
    QueryGiros.Parameters.ParamByName('FechaV').DataType := ftDate;
    QueryGiros.Parameters.ParamByName('FechaV').Value :=  aGiros[I].FechaCuota;
    QueryGiros.Parameters.ParamByName('NumeroD').Value := aGiros[I].NumeroD + IntToStr(Length(aGiros));
    QueryGiros.Parameters.ParamByName('NumeroF').Value := aGiros[I].NumeroFactura ;
    QueryGiros.Parameters.ParamByName('Monto').Value := aGiros[I].Monto ;
    QueryGiros.Parameters.ParamByName('Saldo').Value := aGiros[I].Monto ;
    QueryGiros.Parameters.ParamByName('MontoNeto').Value := aGiros[I].Saldo ;
    QueryGiros.Parameters.ParamByName('TipoCXC').Value := aGiros[I].TipoCXC ;
    QueryGiros.Parameters.ParamByName('CodEsta').Value := aGiros[I].CodEsta ;
    QueryGiros.Parameters.ParamByName('CodUsua').Value := aGiros[I].CodUsua ;
    QueryGiros.Parameters.ParamByName('FechaI').Value :=  Now;
    QueryGiros.Parameters.ParamByName('FechaE').Value :=  Now;
    QueryGiros.Parameters.ParamByName('FechaT').Value :=  Now;
    QueryGiros.Parameters.ParamByName('FechaR').Value :=  Now;
    QueryGiros.Parameters.ParamByName('Notas1').Value :=  aGiros[I].NumeroFactura;
    QueryGiros.Parameters.ParamByName('Notas2').Value :=  IntToStr(Length(aGiros));
    QueryGiros.Parameters.ParamByName('Notas3').Value :=  aGiros[I].MontoNeto ;
    QueryGiros.Parameters.ParamByName('CodOper').Value := aGiros[I].CodOper;
    QueryGiros.Parameters.ParamByName('Document').Value := aGiros[I].NumeroFactura + ' ' + aGiros[I].NumeroD + IntToStr(Length(aGiros));
    QueryGiros.ExecSQL;
  End;
  ShowMessage('Se ha insertado correctamente la informacion.');

  Application.Terminate;

end;
procedure TfrmPrincipal.btnImprimirClick(Sender: TObject);
begin
  frmCatalogo.ShowModal;
end;

//------------------------------------------------------------------------------
procedure TfrmPrincipal.CalcularCuotas;
Var
  iCantCuotas : integer;
  iSobrante   : Integer;
  UltimaFecha : TDate;
  SQL         : String;
  Tabla       : string;
  I           : Integer;

begin
  if dMontoCuota = 0 then
    Abort;

  Tabla := '##_' + GenerarCadenaAleatoria(6);

  SQL := 'CREATE TABLE ' + Tabla + ' ([Rif] [VARCHAR](60) NOT NULL, ' +
                                     '[Fecha] [DATE] NOT NULL, ' +
                                     '[NumeroD] [VARCHAR](60) NOT NULL, ' +
                                     '[NumeroFactura] [VARCHAR](60) NOT NULL, ' +
                                     '[Monto] [NUMERIC](24, 2) NOT NULL, ' +
                                     '[Saldo] [NUMERIC](24, 2) NOT NULL, ' +
                                     '[MontoNeto] [NUMERIC](24, 2) NOT NULL, ' +
                                     '[TipoCXC] [INT] NOT NULL, ' +
                                     '[CodEsta] [VARCHAR](60) NOT NULL, ' +
                                     '[CodUsua] [VARCHAR](60) NOT NULL ' +
                                     ') ON [PRIMARY]';

  QueryGiros.SQL.Clear;
  QueryGiros.SQL.Text := SQL;
  QueryGiros.ExecSQL;

  Grid.StartLoadingStatus('Recalculando Cuotas');
  tData.Active := False;

  SetLength(aGiros,0);
  dMontoResta := dMonto;

  UltimaFecha := dtpVencimiento.Date;
  iGiros := 0;

  while dMontoCuota <= dMontoResta do
  begin
    SetLength(aGiros, length(aGiros)+1);
    dMontoResta := dMontoResta - dMontoCuota;
    iGiros := iGiros + 1;
    UltimaFecha := CalcularFecha(UltimaFecha);
    aGiros[iGiros-1].Rif := txtRif.Text;
    aGiros[iGiros-1].FechaCuota := UltimaFecha;
    aGiros[iGiros-1].NumeroFactura := txtFactura.Text;
    aGiros[iGiros-1].NumeroD := 'Cuota ' + IntToStr(iGiros) + ' de ';
    aGiros[iGiros-1].Monto := dMontoCuota;
    aGiros[iGiros-1].Saldo := dMontoResta;
    aGiros[iGiros-1].MontoNeto := dMonto;
    aGiros[iGiros-1].CodOper := txtCodOper.Text;
  end;

  if dMontoResta > 0 then
  begin
    SetLength(aGiros, length(aGiros)+1);
    iGiros := iGiros + 1;
    UltimaFecha := CalcularFecha(UltimaFecha);
    aGiros[iGiros-1].Rif := txtRif.Text;
    aGiros[iGiros-1].FechaCuota := UltimaFecha;
    aGiros[iGiros-1].NumeroFactura := txtFactura.Text;
    aGiros[iGiros-1].NumeroD := 'Cuota ' + IntToStr(iGiros) + ' de ';
    aGiros[iGiros-1].Monto := dMontoResta;
    aGiros[iGiros-1].Saldo := 0;
    aGiros[iGiros-1].MontoNeto := dMonto;
    aGiros[iGiros-1].CodOper := txtCodOper.Text;
  end;

  for I := 0 to iGiros-1 do
  Begin
    SQL := 'INSERT INTO ' + Tabla + ' (Rif, Fecha, NumeroD, NumeroFactura, Monto,' +
                                    ' Saldo, MontoNeto, TipoCXC, CodEsta, CodUsua) ' +
           'VALUES (:Rif, :Fecha, :NumeroD, :NumeroFactura, :Monto, :Saldo, :MontoNeto, ' +
                   ':TipoCXC, :CodEsta, :CodUsua)';
    QueryGiros.SQL.Clear;
    QueryGiros.SQL.Text := SQL;
    QueryGiros.Parameters.ParamByName('Rif').Value := aGiros[I].Rif ;
    QueryGiros.Parameters.ParamByName('Fecha').DataType := ftDate;
    QueryGiros.Parameters.ParamByName('Fecha').Value :=  aGiros[I].FechaCuota;
    QueryGiros.Parameters.ParamByName('NumeroD').Value := aGiros[I].NumeroD + IntToStr(iGiros);
    QueryGiros.Parameters.ParamByName('NumeroFactura').Value := aGiros[I].NumeroFactura ;
    QueryGiros.Parameters.ParamByName('Monto').Value := aGiros[I].Monto ;
    QueryGiros.Parameters.ParamByName('Saldo').Value := aGiros[I].Saldo ;
    QueryGiros.Parameters.ParamByName('MontoNeto').Value := aGiros[I].MontoNeto ;
    QueryGiros.Parameters.ParamByName('TipoCXC').Value := aGiros[I].TipoCXC ;
    QueryGiros.Parameters.ParamByName('CodEsta').Value := aGiros[I].CodEsta ;
    QueryGiros.Parameters.ParamByName('CodUsua').Value := aGiros[I].CodUsua ;
    QueryGiros.ExecSQL;
  End;

  tData.TableName := Tabla;
  tData.Active := True;
  DS.DataSet := tData;
  Grid.DataSource := DS;

  Grid.FinishLoadingStatus();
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

  //if (iDia >= Dia2) or (iDia = Dia1) then
 // begin
    Fecha := IncMonth(Fecha, 1);
  //end;

  DecodeDate(Fecha, iAno, iMes, iDia);

  if (iDia > Dia1) AND (iDia < Dia2) then
    iDia := Dia2;

  if (iDia < Dia1) OR (iDia > Dia2) then
    iDia := Dia1;

  Fecha := EncodeDate(iAno, iMes, iDia);

  Result := Fecha;
{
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

  if iDia >= Dia2 then
  begin
    Fecha := IncMonth(Fecha, 1);
  end;

  DecodeDate(Fecha, iAno, iMes, iDia);

  if (iDia >= Dia1) AND (iDia < Dia2) then
  begin
    iDia := Dia2;
    Fecha := EncodeDate(iAno,iMes,iDia);
  end
    else
    begin
      iDia := Dia1;
      Fecha := EncodeDate(iAno,iMes,iDia);
    end;

  Result := Fecha;
  }
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.dtpVencimientoChange(Sender: TObject);
begin
  CalcularCuotas;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.InicializarDataSet(Pos: Integer);
Var
  Fecha : string;
begin
    {mtData.CanModify;
    mtData.DisableControls;
    mtData.Insert;
    mtData.FieldByName('Rif').Value := aGiros[Pos].Rif;
    mtData.FieldByName('CodUsua').Value := aGiros[Pos].CodUsua;
    mtData.FieldByName('CodEsta').Value := aGiros[Pos].CodEsta;
    mtData.FieldByName('TipoCXC').Value := aGiros[Pos].TipoCXC;
    mtData.FieldByName('MontoNeto').Value := aGiros[Pos].MontoNeto;


    mtData.FieldByName('Fecha').Value := aGiros[Pos].FechaCuota;

    mtData.FieldByName('NumeroD').Value := aGiros[Pos].NumeroD;
    mtData.FieldByName('NumeroFactura').Value := aGiros[Pos].NumeroFactura;
    mtData.FieldByName('Monto').Value := aGiros[Pos].Monto;
    mtData.FieldByName('Saldo').Value := aGiros[Pos].Saldo;
                                                                      }
    //mtData.Post;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.CalcularMontoCuota;
begin
  if Length(txtMonto.Text) = 0 then Abort;
  if Length(spinGiros.Text) = 0 then Abort;
  if Length(txtMontoCuota.Text) = 0 then Abort;
  if spinGiros.Text = '0' then Abort;
  iGiros := strtoint(spinGiros.Text);
  dMonto := StrToFloat(StringReplace(txtMonto.Text, SeparadorMiles, '', [rfReplaceAll, rfIgnoreCase]));

  CalcularCuotas;
end;
//------------------------------------------------------------------------------
function tfrmprincipal.fxBuscarProximoNumero(Tipo: string): Integer;
var
  SQL : String;
  Numero : Integer;
begin
  Numero := 0;
  SQL := 'SELECT ISNULL(MAX(Numero),0) AS Numero ' +
         'FROM dbo.ENCABEZADO_GIROS ' +
         'WHERE Tipo = :Tipo ' +
         'AND MONTH(FechaRegistro) = MONTH(GETDATE()) AND YEAR(FechaRegistro) = YEAR(GETDATE())';
  QueryFunciones.Close;
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.Parameters.ParamByName('Tipo').Value := Tipo;
  QueryFunciones.Open;
  if not QueryFunciones.Eof then
    Numero := QueryFunciones.FieldByName('Numero').Value;
  QueryFunciones.Close;

  Numero := Numero + 1;
  Result := Numero;
end;
//------------------------------------------------------------------------------
end.
