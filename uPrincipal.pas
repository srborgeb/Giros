unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.WinXCtrls,
  Vcl.ComCtrls, Data.DB, Data.Win.ADODB, Vcl.Samples.Spin, DBGridEhGrouping,
  ToolCtrlsEh, DBGridEhToolCtrls, DynVarsEh, EhLibVCL, GridsEh, DBAxisGridsEh,
  DBGridEh, Math,uClases, MemTableDataEh, MemTableEh, Vcl.Buttons, frxClass,
  frxDBSet, Vcl.Mask, DBCtrlsEh, DBLookupEh, Vcl.DBCtrls;

type
  TfrmPrincipal = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    lblGiroInvalido: TLabel;
    gbCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    txtRif: TSearchBox;
    gbFactura: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    txtFactura: TEdit;
    spinGiros: TSpinEdit;
    dtpVencimiento: TDateTimePicker;
    txtMonto: TEdit;
    txtMontoCuota: TEdit;
    txtCodOper: TEdit;
    btnCalcular: TBitBtn;
    lstTipoCredito: TComboBox;
    Grid: TDBGridEh;
    btnGuardar: TButton;
    btnImprimir: TButton;
    QueryFunciones: TADOQuery;
    DS: TDataSource;
    tData: TADOTable;
    QueryGiros: TADOQuery;
    GroupBox1: TGroupBox;
    Label10: TLabel;
    Label11: TLabel;
    txtClientePago: TSearchBox;
    txtNombreClientePago: TEdit;
    txtNombrecliente: TEdit;
    GridDeudas: TDBGridEh;
    btnGuardarPago: TButton;
    DSDeudas: TDataSource;
    QueryDeudas: TADOQuery;
    gbPagos: TGroupBox;
    txtPago: TEdit;
    txtObservacion: TEdit;
    btnCalcularPagos: TBitBtn;
    Label13: TLabel;
    cmbCtaBan: TDBLookupComboboxEh;
    rbPagoDolares: TRadioButton;
    rbPagoBolivares: TRadioButton;
    QueryCtaBan: TADOQuery;
    DSCtaBan: TDataSource;
    txtMontoPago: TEdit;
    txtTasa: TEdit;
    Label12: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    txtReferencia: TEdit;
    Label18: TLabel;
    Button1: TButton;
    txtRecibo: TEdit;
    Label19: TLabel;
    dtpFechaPago: TDateTimePicker;
    Label20: TLabel;
    GroupBox2: TGroupBox;
    Label21: TLabel;
    txtBuscarReferencia: TSearchBox;
    dtpFecha: TDateTimePicker;
    Label22: TLabel;
    Label23: TLabel;
    DSBancos: TDataSource;
    QueryBancos: TADOQuery;
    lblEstado: TLabel;
    btnUsarPago: TBitBtn;
    cmbBancos: TDBLookupComboboxEh;
    QueryBusqueda: TADOQuery;

    function fxExisteCliente(Codigo: string): Boolean;
    function fxNombreCliente(Codigo: string): String;
    function fxCrearNumeroControl(): string;
    function CalcularFecha(Fecha: TDate): TDate;
    function fxBuscarProximoNumero(Tipo: string): Integer;
    function fxSaldoPendiente(Codigo: string): Boolean;
    function fxCalcularMontoPago: String;
    function fxBuscarProximoNumeroPago: Integer;
    function fxCrearNumeroControlPago: string;
    function fxEsReciboValido(Recibo: string): Boolean;
    function fxEsPagoValido: Boolean;
    function fxNumeroUnicoPAGO(Control: string): Integer;
    function ExisteMovimiento: Boolean;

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
    procedure lstTipoCreditoChange(Sender: TObject);
    procedure txtClientePagoChange(Sender: TObject);
    procedure btnGuardarPagoClick(Sender: TObject);
    procedure ListarDeudas(Cliente: string);
    procedure btnCalcularPagosClick(Sender: TObject);
    procedure txtMontoPagoChange(Sender: TObject);
    procedure rbPagoDolaresClick(Sender: TObject);
    procedure rbPagoBolivaresClick(Sender: TObject);
    procedure txtTasaChange(Sender: TObject);
    procedure txtMontoPagoKeyPress(Sender: TObject; var Key: Char);
    procedure txtTasaKeyPress(Sender: TObject; var Key: Char);
    procedure txtReciboKeyPress(Sender: TObject; var Key: Char);
    procedure txtReciboExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    function fxUbicarCodBanco(Codigo: string): String;
    function ISOStringToDate(const ADateStr: string): TDateTime;

    procedure ListarBancos;
    procedure ActualizarEstado;
    procedure btnUsarPagoClick(Sender: TObject);
    procedure txtBuscarReferenciaChange(Sender: TObject);
    procedure dtpFechaChange(Sender: TObject);
    procedure cmbBancosChange(Sender: TObject);
    procedure MarcarPago;
    procedure ActualizarCuotas(NuevoSaldo: Double);
    procedure PageControl1Change(Sender: TObject);
    procedure GridColumns4UpdateData(Sender: TObject; var Text: string;
      var Value: Variant; var UseText, Handled: Boolean);
    procedure RecalcularCuotasDesde(ModifiedRow: Integer);
    procedure SincronizarArregloConDataset;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

const
  //Efectivo
  BanEfectivo     : string  = 'D000';

  //Nacionales Dolares
  BanDBanesco     : string  = 'D134';
  BanDBNC         : string  = 'D191';
  BanDMercantil   : string  = 'D105';
  BanDProvincial  : string  = 'D108';
  BanDVenezuela   : string  = 'D102';

  //Nacionales
  Ban100Banco     : string  = '0156';
  BanActivo       : string  = '0171';
  BanBanesco      : string  = '0134';
  BanBFC          : string  = '0151';
  BanBNC          : string  = '0191';
  BanBOD          : string  = '0116';
  BanBicentenario : string  = '0175';
  BanBanPlus      : string  = '0174';
  BanCaroni       : string  = '0128';
  BanCaribe       : string  = '0114';
  BanCasaPropia   : string  = '0410';
  BanExterior     : string  = '0115';
  BanMercantil    : string  = '0105';
  BanMercantilXLS : string  = '1105';
  BanProvincial   : string  = '0108';
  BanSofitasa     : string  = '0137';
  BanVenezuela    : string  = '0102';
  BanVenCredito   : string  = '0104';
  BanDelSur       : string  = '0157';
  BanTesoro       : string  = '0163';
  BanBancamiga    : string  = '0172';
  BanPlaza        : string  = '0138';
  BanAgricola     : string  = '0166';

  BanProvincialTDC: string  = 'N108';
  banProvinTDC_Bs : string  = '1108';
  BanBanescoTDC   : string  = 'N134';

  //Internacionales
  BanBanescoPanama: string  = '9998';
  BanChaseBank    : string  = '9997';
  BanBankOfAmerica: string  = '9996';
  BanUSBank       : string  = '9995';

  BanAmerant      : string  = '6206';
  BanBanescoUSA   : string  = '1466';
  BanMercantilPan : string  = '2232';
  BanCityBank     : string  = '2989';
  BanEVenezuela   : string  = 'E102';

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
  FormaPago             : enumFormaPago;
  aPagos                : array of rPagos;
  Banco                 : string;
  Monto                 : Double;
  Tasa                  : Double;
  dMontoSobrante        : Double;
  TablaGeneral          : string;

implementation

  uses UComun, UConfiguradorDB, uCatalogo, uReportePagos;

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
procedure TfrmPrincipal.txtBuscarReferenciaChange(Sender: TObject);
begin
  ActualizarEstado;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtClientePagoChange(Sender: TObject);
begin
  bClienteEncontrado := fxExisteCliente(txtClientePago.Text);
  gbPagos.Enabled := False;
  if bClienteEncontrado then
  begin
    txtNombreClientePago.Text := fxNombreCliente(txtClientePago.Text);
    if Not fxSaldoPendiente(txtClientePago.Text) then
      ShowMessage('Cliente SIN saldos pendiente')
      else
      begin
        GridDeudas.StartLoadingStatus('Cargando');
        ListarDeudas(txtClientePago.Text);
        GridDeudas.FinishLoadingStatus();
        gbPagos.Enabled := True;
        rbPagoDolares.Checked := True;
      end;
  end
  else
    txtNombreClientePago.Text := EmptyStr;
  gbFactura.Enabled := bClienteEncontrado;
  Application.ProcessMessages;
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
procedure TfrmPrincipal.txtMontoPagoChange(Sender: TObject);
begin
  txtPago.Text := fxCalcularMontoPago;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtMontoPagoKeyPress(Sender: TObject; var Key: Char);
begin
  key := SoloDecimalEnCaja(txtMontoPago, Key);
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtReciboExit(Sender: TObject);
begin
  txtRecibo.Text := StringReplace(txtRecibo.Text,SeparadorDecimal,'',[rfReplaceAll]);
  txtRecibo.Text := Derecha('000000'+txtRecibo.Text,6);
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtReciboKeyPress(Sender: TObject; var Key: Char);
begin
  Key := SoloDecimalEnCaja(txtReferencia, Key);
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtRifChange(Sender: TObject);
begin
  bClienteEncontrado := fxExisteCliente(txtRif.Text);
  if bClienteEncontrado then
  begin
    txtNombrecliente.Text := fxNombreCliente(txtRif.Text);
    if fxSaldoPendiente(txtRif.Text) then
      ShowMessage('Cliente con saldo pendiente');
  end
    else
      txtNombrecliente.Text := EmptyStr;
  gbFactura.Enabled := bClienteEncontrado;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtTasaChange(Sender: TObject);
begin
   txtPago.Text := fxCalcularMontoPago;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.txtTasaKeyPress(Sender: TObject; var Key: Char);
begin
  key := SoloDecimalEnCaja(txtTasa, Key);
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.InicializarVariables;
var
  SQL : string;
  EsSoloPagos   : boolean;
begin

  EsSoloPagos := False;

  if EsSoloPagos then
  begin
    PageControl1.ActivePage := TabSheet2; // activa la segunda pestaña
    TabSheet1.TabVisible := False;
  end
    else
    begin
      PageControl1.ActivePage := TabSheet1; // activa la primera pestaña
      TabSheet2.TabVisible := True;
    end;

  QueryGiros.ConnectionString := strConexionPrincipal;
  QueryBancos.ConnectionString := strConexionPrincipal;
  QueryBusqueda.ConnectionString := strConexionPrincipal;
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
  txtMontoCuota.Text := FormatearNumero2d('0');
  dtpFecha.Date := Now;

  txtClientePago.Text := EmptyStr;
  txtNombreClientePago.Text := EmptyStr;
  txtPago.Text := FormatearNumero2d('0');
  txtMontoPago.Text := FormatearNumero2d('0');
  txtTasa.Text := FormatearNumero2d('1');
  txtObservacion.Text := EmptyStr;
  QueryDeudas.Close;
  QueryFunciones.Close;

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
  Grid.Columns[1].ReadOnly := False;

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
  Grid.Columns[4].ReadOnly := False;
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

  GridDeudas.Columns[0].Title.Caption := 'NroUnico';
  GridDeudas.Columns[0].FieldName := 'NroUnico';
  GridDeudas.Columns[0].Width := 60;
  GridDeudas.Columns[0].Title.Alignment := taCenter;
  GridDeudas.Columns[0].Title.Font.Style := [fsBold];
  GridDeudas.Columns[0].ReadOnly := True;
  GridDeudas.Columns[0].AutoFitColWidth := True;
  GridDeudas.Columns[0].Visible := False;

  GridDeudas.Columns[1].Width := 70;
  GridDeudas.Columns[1].Title.Caption := 'Fecha Vencimiento';
  GridDeudas.Columns[1].FieldName := 'FechaV';
  GridDeudas.Columns[1].Title.Alignment := taCenter;
  GridDeudas.Columns[1].Title.Font.Style := [fsBold];
  GridDeudas.Columns[1].ReadOnly := True;

  GridDeudas.Columns[2].Title.Caption := 'Numero D';
  GridDeudas.Columns[2].FieldName := 'NumeroD';
  GridDeudas.Columns[2].Title.Alignment := taCenter;
  GridDeudas.Columns[2].Title.Font.Style := [fsBold];
  GridDeudas.Columns[2].ReadOnly := True;
  GridDeudas.Columns[2].AutoFitColWidth := True;

  GridDeudas.Columns[3].Title.Caption := 'Monto Cuota';
  GridDeudas.Columns[3].FieldName := 'Monto';
  GridDeudas.Columns[3].Title.Alignment := taCenter;
  GridDeudas.Columns[3].Title.Font.Style := [fsBold];
  GridDeudas.Columns[3].ReadOnly := True;
  GridDeudas.Columns[3].AutoFitColWidth := True;
  GridDeudas.Columns[3].DisplayFormat := fmNumero2d;

  GridDeudas.Columns[4].Title.Caption := 'Saldo Pendiente';
  GridDeudas.Columns[4].FieldName := 'Saldo';
  GridDeudas.Columns[4].Title.Alignment := taCenter;
  GridDeudas.Columns[4].Title.Font.Style := [fsBold];
  GridDeudas.Columns[4].DisplayFormat := fmNumero2d;
  GridDeudas.Columns[4].Color := clInactiveCaption;
  GridDeudas.Columns[4].ReadOnly := true;
  GridDeudas.Columns[4].AutoFitColWidth := True;

  GridDeudas.Columns[5].Title.Caption := 'Preview';
  GridDeudas.Columns[5].FieldName := 'Preview';
  GridDeudas.Columns[5].Title.Alignment := taCenter;
  GridDeudas.Columns[5].Title.Font.Style := [fsBold];
  GridDeudas.Columns[5].DisplayFormat := fmNumero2d;
  GridDeudas.Columns[5].Color := clBlue;
  GridDeudas.Columns[5].ReadOnly := true;
  GridDeudas.Columns[5].AutoFitColWidth := True;

  GridDeudas.Columns[6].Title.Caption := 'Monto Deuda';
  GridDeudas.Columns[6].FieldName := 'MontoNeto';
  GridDeudas.Columns[6].Title.Alignment := taCenter;
  GridDeudas.Columns[6].Title.Font.Style := [fsBold];
  GridDeudas.Columns[6].DisplayFormat := fmNumero2d;
  GridDeudas.Columns[6].ReadOnly := true;
  GridDeudas.Columns[6].AutoFitColWidth := True;

  GridDeudas.Columns[7].Title.Caption := 'Nota';
  GridDeudas.Columns[7].FieldName := 'notas1';
  GridDeudas.Columns[7].Title.Alignment := taCenter;
  GridDeudas.Columns[7].Title.Font.Style := [fsBold];
  GridDeudas.Columns[7].Color := clInactiveCaption;
  GridDeudas.Columns[7].ReadOnly := true;
  GridDeudas.Columns[7].AutoFitColWidth := True;

  GridDeudas.Columns[8].Title.Caption := 'CodClie';
  GridDeudas.Columns[8].FieldName := 'CodClie';
  GridDeudas.Columns[8].Title.Alignment := taCenter;
  GridDeudas.Columns[8].Title.Font.Style := [fsBold];
  GridDeudas.Columns[8].Color := clInactiveCaption;
  GridDeudas.Columns[8].ReadOnly := true;
  GridDeudas.Columns[8].AutoFitColWidth := True;
  GridDeudas.Columns[8].Visible := False;

  if Assigned(Grid) and  QueryFunciones.Active then
  begin
    Grid.Options := Grid.Options + [dgEditing];
    Grid.ReadOnly := False;
    DS.AutoEdit := True;
  end;
  {
  else
    ShowMessage('El dataset no está activo. Verifica la consulta SQL.');
   }


  GridDeudas.AutoFitColWidths := True;

  QueryCtaBan.ConnectionString := strConexionPrincipal;
  SQL := 'SELECT CodBanc AS Codigo, Descripcion + '' '' + SUBSTRING(NoCuenta,5,4) + ''**'' + ' +
         'SUBSTRING(NoCuenta, LEN(NoCuenta)-3,4) AS Descripcion ' +
         'FROM SBBANC ';  //+
         //'WHERE SUBSTRING(NoCuenta,1,4) = :CodBanco AND Activo = 1 ';
  QueryCtaBan.SQL.Clear;
  QueryCtaBan.SQL.Text := SQL;
  //QueryCtaBan.Parameters.ParamByName('CodBanco').Value := Banco;
  QueryCtaBan.Open;

  DSCtaBan.DataSet := QueryCtaBan;

  cmbCtaBan.DropDownBox.ListSource := DSCtaBan;
  cmbCtaBan.DropDownBox.ListSourceAutoFilter := True;
  cmbCtaBan.DropDownBox.Rows := 10;
  cmbCtaBan.KeyField := 'Codigo' ;
  cmbCtaBan.ListField := 'Descripcion';
  cmbCtaBan.ListSource := DSCtaBan;
  cmbCtaBan.DropDownBox.Columns[0].Title.Caption  :='Codigo';
  cmbCtaBan.DropDownBox.Columns[0].FieldName := 'Codigo';
  cmbCtaBan.DropDownBox.Columns[0].Width := 50;
  cmbCtaBan.DropDownBox.Columns[1].Title.Caption :='Descripcion';
  cmbCtaBan.DropDownBox.Columns[1].FieldName := 'Descripcion';
  cmbCtaBan.DropDownBox.Columns[1].Width := 200;
  cmbCtaBan.DropDownBox.AutoFitColWidths := True;
  cmbCtaBan.AutoSize := False;
  cmbCtaBan.DropDownBox.Width := 300;
  cmbCtaBan.DropDownBox.ShowTitles := True;

  txtPago.Text := FormatearNumero2d('0');
  txtMontoPago.Text := FormatearNumero2d('0');
  txtTasa.Text := FormatearNumero2d('1');

  KeyPreview := True;
  ListarBancos;
  cmbBancos.ListSource := DSBancos;

  cmbBancos.DropDownBox.ListSource := DSBancos;
  cmbBancos.DropDownBox.ListSourceAutoFilter := True;
  cmbBancos.DropDownBox.Rows := 10;
  cmbBancos.KeyField := 'Codigo' ;
  cmbBancos.ListField := 'Nombre';
  cmbBancos.ListSource := DSBancos;
  cmbBancos.DropDownBox.Columns[0].Title.Caption  :='Codigo';
  cmbBancos.DropDownBox.Columns[0].FieldName := 'Codigo';
  cmbBancos.DropDownBox.Columns[0].Width := 50;
  cmbBancos.DropDownBox.Columns[1].Title.Caption :='Nombre';
  cmbBancos.DropDownBox.Columns[1].FieldName := 'Nombre';
  cmbBancos.DropDownBox.Columns[1].Width := 200;
  cmbBancos.DropDownBox.AutoFitColWidths := True;
  cmbBancos.AutoSize := False;
  cmbBancos.DropDownBox.Width := 300;
  cmbBancos.DropDownBox.ShowTitles := True;

  CambiarFuenteAFormulario(frmPrincipal, 'Segoe UI Variable', True);

  txtReferencia.Enabled := False;
  txtRecibo.Enabled := False;
  txtTasa.Enabled := False;
  dtpFechaPago.Enabled := False;
  rbPagoDolares.Enabled := False;
  rbPagoBolivares.Enabled := False;
  cmbCtaBan.Enabled := False;
  txtMontoPago.Enabled := False;
end;
//------------------------------------------------------------------------------
function TfrmPrincipal.ExisteMovimiento;
var
  Fecha       : string;
  Referencia  : string;
  SQL         : string;
begin
  Result := True;
  Fecha := FormatDateTime('yyyymmdd', dtpFecha.Date);;
  Referencia := trim(txtBuscarReferencia.Text);

  Referencia := QuotedStr(Referencia);
  Fecha := QuotedStr(Fecha);

  SQL := 'SELECT Fecha, Operacion, Referencia, Descripcion, Monto, Saldo, Registro, Nota, Cliente, Nombre, Tasa, Total, CodigoBanco ' +
         'FROM MOV WHERE Referencia = ' + Referencia + ' AND Monto > 0 AND CONVERT(CHAR,Fecha,112) = CONVERT(CHAR,' + Fecha + ',112) ' +
         'AND (Cliente IS NULL) AND CodigoBanco = ' + QuotedStr(Banco) + ' AND Referencia NOT IN (SELECT Referencia_Original FROM MOV_PARTICION)' +
         ' SELECT Fecha, Operacion, Referencia_Original AS Referencia, Descripcion, Monto, Saldo, Registro, Nota, Cliente, Nombre, Tasa, Total, CodigoBanco ' +
         'FROM MOV_Particion WHERE Referencia_Original = ' + Referencia + ' AND Monto > 0 AND CONVERT(CHAR,Fecha,112) = CONVERT(CHAR,' + Fecha + ',112) ' +
         'AND (Cliente IS NULL) AND CodigoBanco = ' + QuotedStr(Banco) + '' ;
  QueryBusqueda.Close;
  QueryBusqueda.SQL.Clear;
  QueryBusqueda.SQL.Text := SQL;
  QueryBusqueda.Open;
  if QueryBusqueda.Eof then
    Result := False
    else
      begin
        Monto := QueryBusqueda.FieldByName('Monto').Value;
        Tasa  := QueryBusqueda.FieldByName('Tasa').Value;
      end;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.lstTipoCreditoChange(Sender: TObject);
begin
  txtFactura.Text := fxCrearNumeroControl;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.rbPagoBolivaresClick(Sender: TObject);
begin
  cmbCtaBan.Text := EmptyStr;
  cmbCtaBan.Enabled := True;
  txtTasa.Text := FormatearNumero2d('1');
  txtTasa.Enabled := True;
  txtPago.Text := FormatearNumero2d('0');
  txtPago.Enabled := False;
  txtMontoPago.Text := FormatearNumero2d('0');
  txtMontoPago.Enabled := True;
  txtReferencia.Text := EmptyStr;
  txtReferencia.Enabled := True;
  cmbCtaBan.SetFocus;
  FormaPago := enumFormaPago.Bolivares;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.rbPagoDolaresClick(Sender: TObject);
begin
  cmbCtaBan.Text := EmptyStr;
  cmbCtaBan.Enabled := True;
  txtTasa.Text := FormatearNumero2d('1');
  txtTasa.Enabled := False;
  txtPago.Text := FormatearNumero2d('0');
  txtPago.Enabled := False;
  txtMontoPago.Text := FormatearNumero2d('0');
  txtMontoPago.Enabled := True;
  txtMontoPago.SetFocus;
  txtReferencia.Text := EmptyStr;
  txtReferencia.Enabled := True;
  FormaPago := enumFormaPago.Dolares;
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
procedure TfrmPrincipal.btnUsarPagoClick(Sender: TObject);
begin
  if not ExisteMovimiento then Abort;

  txtReferencia.Text := txtBuscarReferencia.Text;
  txtRecibo.Text := txtBuscarReferencia.Text;
  dtpFechaPago.Date := dtpFecha.Date;
  txtMontoPago.Text := FloatToStr(Monto);
  txtTasa.Text := FloatToStr(Tasa);
  cmbCtaBan.KeyValue := fxUbicarCodBanco(VarToStr(cmbBancos.KeyValue));
  if (Tasa <> 0) and (Tasa <> 1) then
    rbPagoDolares.Checked := True
    else
      rbPagoBolivares.Checked := True;
  btnCalcular.Click;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.btnCalcularClick(Sender: TObject);
begin
  dMontoCuota := StrToFloat(StringReplace(txtMontoCuota.Text, SeparadorMiles, '', [rfReplaceAll, rfIgnoreCase]));
  CalcularMontoCuota;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.ActualizarCuotas(NuevoSaldo: Double);
var
  SQL: string;
  Pagos: rTempPagos;
  dRestante: Double;
  OldSaldo: Double;
  sFecha: string;
begin
  dRestante := NuevoSaldo;

  // Recorremos el dataset asignado a DS (que alimenta al grid "Grid")
  DS.DataSet.First;
  while not DS.DataSet.Eof do
  begin
    // Asumimos que la tabla temporal tiene los campos 'Monto', 'Saldo' y 'Fecha'
    Pagos.Monto := DS.DataSet.FieldByName('Monto').AsFloat;

    // Extraemos el valor del campo "Fecha" y convertimos "yyyy-mm-dd" en "yyyymmdd"
    sFecha := DS.DataSet.FieldByName('Fecha').AsString;
    sFecha := StringReplace(sFecha, '-', '', [rfReplaceAll]);

    OldSaldo := DS.DataSet.FieldByName('Saldo').AsFloat;

    // Lógica para recalcular el nuevo Saldo del registro
    if dRestante < OldSaldo then
      Pagos.Saldo := OldSaldo - dRestante
    else
    begin
      Pagos.Saldo := 0;
      dRestante := dRestante - OldSaldo;
    end;

    // Actualizamos el registro en la tabla temporal usando la combinación única:
    // Monto, la fecha convertida y el saldo original
    SQL := 'UPDATE ' + TablaGeneral +
           ' SET Saldo = :NewSaldo ' +
           'WHERE Monto = :Monto AND CONVERT(char,Fecha,112) = :FechaStr AND Saldo = :OldSaldo';
    QueryFunciones.SQL.Clear;
    QueryFunciones.SQL.Text := SQL;
    QueryFunciones.Parameters.ParamByName('NewSaldo').Value := Pagos.Saldo;
    QueryFunciones.Parameters.ParamByName('Monto').Value    := Pagos.Monto;
    QueryFunciones.Parameters.ParamByName('FechaStr').Value := sFecha;
    QueryFunciones.Parameters.ParamByName('OldSaldo').Value := OldSaldo;

    QueryFunciones.ExecSQL;

    DS.DataSet.Next;
  end;
  Grid.Refresh;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.RecalcularCuotasDesde(ModifiedRow: Integer);
var
  total, acumulado, restante: Double;
  recIndex: Integer;
begin
  if not DS.DataSet.Active then Exit;

  // Obtenemos el total (MontoNeto) del primer registro (se supone que es el mismo en todos)
  DS.DataSet.First;
  total := DS.DataSet.FieldByName('MontoNeto').AsFloat;

  // Acumulamos los montos de las cuotas anteriores a la fila modificada
  acumulado := 0;
  recIndex := 1;
  DS.DataSet.First;
  while (not DS.DataSet.Eof) and (recIndex < ModifiedRow) do
  begin
    acumulado := acumulado + DS.DataSet.FieldByName('Monto').AsFloat;
    Inc(recIndex);
    DS.DataSet.Next;
  end;

  // La deuda restante es el total menos lo acumulado
  restante := total - acumulado;

  // Posicionamos el dataset en el registro modificado
  DS.DataSet.First;
  recIndex := 1;
  while (not DS.DataSet.Eof) and (recIndex < ModifiedRow) do
  begin
    Inc(recIndex);
    DS.DataSet.Next;
  end;

  // Recorremos desde la fila modificada hasta el final para recalcular el saldo
  while not DS.DataSet.Eof do
  begin
    DS.DataSet.Edit;
    // Si el Monto de la cuota es menor o igual al saldo restante
    if DS.DataSet.FieldByName('Monto').AsFloat <= restante then
    begin
      DS.DataSet.FieldByName('Saldo').AsFloat :=
        restante - DS.DataSet.FieldByName('Monto').AsFloat;
      restante := restante - DS.DataSet.FieldByName('Monto').AsFloat;
    end
    else
    begin
      // Si la cuota es mayor que el saldo restante,
      // ajustamos el valor de la cuota para que sea igual al saldo restante
      DS.DataSet.FieldByName('Monto').AsFloat := restante;
      DS.DataSet.FieldByName('Saldo').AsFloat := 0;
      restante := 0;
    end;
    DS.DataSet.Post;
    Inc(recIndex);
    DS.DataSet.Next;
  end;

  SincronizarArregloConDataset;

  Grid.Refresh;
end;

//------------------------------------------------------------------------------
procedure TfrmPrincipal.btnCalcularPagosClick(Sender: TObject);
var
  SQL       : string;
  Pagos     : rTempPagos;
  dRestante : Double;
  Tabla     : string;
  Valor     : Variant;
  Contador  : Integer;

begin
  GridDeudas.StartLoadingStatus('Calculando pagos de cuotas.');
  Tabla := '##_' + GenerarCadenaAleatoria(8);

  if ExisteTablaSQL(Tabla, strConexionPrincipal, True) then
    EliminarTablaSQL(Tabla, strConexionPrincipal);

  SQL := 'CREATE TABLE ' + Tabla + ' ([NroUnico] [INT] NOT NULL, ' +
                                     '[FechaV] [DATETIME] NOT NULL, ' +
                                     '[NumeroD] [VARCHAR](60) NOT NULL, ' +
                                     '[Preview] [NUMERIC](24, 2) NOT NULL, ' +
                                     '[Monto] [NUMERIC](24, 2) NOT NULL, ' +
                                     '[Saldo] [NUMERIC](24, 2) NOT NULL, ' +
                                     '[MontoNeto] [NUMERIC](24, 2) NOT NULL, ' +
                                     '[Notas1] [VARCHAR](60) NOT NULL ' +
                                     ') ON [PRIMARY]';
  QueryFunciones.ConnectionString := strConexionPrincipal;
  QueryFunciones.Close;
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.ExecSQL;
  ListarDeudas(txtClientePago.Text);

  QueryDeudas.First;
  dRestante := StrToFloat(StringReplace(txtPago.Text, SeparadorMiles, '', [rfReplaceAll, rfIgnoreCase]));
  dMontoSobrante := dRestante;
  SetLength(aPagos,0);
  Contador := 0;
  while (not QueryDeudas.Eof) do
  begin
    Pagos.NroUnico := QueryDeudas.FieldByName('NroUnico').Value;
    Pagos.FechaV := QueryDeudas.FieldByName('FechaV').Value;
    Pagos.NumeroD := QueryDeudas.FieldByName('NumeroD').Value;
    Pagos.Monto := QueryDeudas.FieldByName('Monto').Value;
    Pagos.Saldo := QueryDeudas.FieldByName('Saldo').Value;
    Pagos.MontoNeto := QueryDeudas.FieldByName('MontoNeto').Value;
    Valor := QueryDeudas.FieldByName('Notas1').Value;
    Pagos.Notas1 := VarToStrDef(Valor, '');

    if dRestante > 0 then
    begin
      if dRestante < Pagos.Saldo then
      begin
        Pagos.Preview := Pagos.Saldo - dRestante;
        dRestante := 0;
        dMontoSobrante := dRestante;
      end;

      if dRestante >= Pagos.Saldo then
      begin
        Pagos.Preview := 0;
        dRestante := dRestante - Pagos.Saldo;
        dMontoSobrante := dRestante;
      end;
    end
      else
        if dRestante = 0 then
          Pagos.Preview := QueryDeudas.FieldByName('Preview').Value;

    Application.ProcessMessages;
    SQL := 'INSERT INTO ' + Tabla + ' (NroUnico, FechaV, NumeroD, Preview, Monto, Saldo, MontoNeto, Notas1) ' +
	         'VALUES (:NroUnico, :FechaV, :NumeroD, :Preview, :Monto, :Saldo, :MontoNeto, :Notas1)';
    QueryFunciones.SQL.Clear;
    QueryFunciones.SQL.Text := SQL;
    QueryFunciones.Parameters.ParamByName('NroUnico').Value := Pagos.NroUnico;
    QueryFunciones.Parameters.ParamByName('FechaV').Value := Pagos.FechaV;
    QueryFunciones.Parameters.ParamByName('NumeroD').Value := Pagos.NumeroD;
    QueryFunciones.Parameters.ParamByName('Preview').Value := Pagos.Preview;
    QueryFunciones.Parameters.ParamByName('Monto').Value := Pagos.Monto;
    QueryFunciones.Parameters.ParamByName('Saldo').Value := Pagos.Saldo;
    QueryFunciones.Parameters.ParamByName('MontoNeto').Value := Pagos.MontoNeto;
    QueryFunciones.Parameters.ParamByName('Notas1').Value := Pagos.Notas1;
    QueryFunciones.ExecSQL;

    if Pagos.Preview <> Pagos.Saldo then
    begin
      Contador := Contador+1;
      SetLength(aPagos, Contador);
      aPagos[Contador-1].Rif := Pagos.Rif;
      aPagos[Contador-1].FechaCuota := Pagos.FechaV;
      aPagos[Contador-1].NumeroD := Pagos.NumeroD;
      aPagos[Contador-1].NumeroFactura := '';
      aPagos[Contador-1].CodOper := EmptyStr;
      if Pagos.Preview = 0 then
        aPagos[Contador-1].Descrip := 'PAGO GIRO: ' + Pagos.NumeroD
        else
          aPagos[Contador-1].Descrip := 'ABONO A GIRO: ' + Pagos.NumeroD;
      aPagos[Contador-1].Monto := Pagos.Monto;
      aPagos[Contador-1].Saldo := Pagos.Saldo;
      aPagos[Contador-1].MontoNeto := Pagos.MontoNeto;
      aPagos[Contador-1].NroUnico := Pagos.NroUnico;
      aPagos[Contador-1].Preview := Pagos.Preview;
    end;

    QueryDeudas.Next;
  end;

  SQL := 'SELECT * FROM ' + Tabla;
  QueryDeudas.Close;
  QueryDeudas.SQL.Clear;
  QueryDeudas.SQL.Text := SQL;
  QueryDeudas.Open;

  ShowMessage(FloatToStr(dMontoSobrante));

  GridDeudas.FinishLoadingStatus();
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.btnGuardarClick(Sender: TObject);
var
  SQL     : string;
  I       : Integer;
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

  if Trim(lstTipoCredito.Text) = EmptyStr then
  begin
    lstTipoCredito.SetFocus;
    ShowMessage('Debe ingresar un Tipo de documento');
    Abort;
  end;

  if trim(txtCodOper.Text) = EmptyStr then
  begin
    txtCodOper.SetFocus;
    ShowMessage('Debe indicar un codigo de operador');
    Abort;
  end;

  iNumero := fxBuscarProximoNumero(lstTipoCredito.Text);
  Control := fxCrearNumeroControl;

  SQL := 'INSERT INTO dbo.ENCABEZADO_GIROS (Notas1, Fecha, Monto, IDCliente, FechaRegistro, CantidadGiros, Control, Tipo, Numero) ' +
         'VALUES (:Notas1, :Fecha, :Monto, :IDCliente, GETDATE(), :CantidadGiros, :Control, :Tipo, :Numero)';
  QueryGiros.SQL.Clear;
  QueryGiros.SQL.Text := SQL;
  QueryGiros.Parameters.ParamByName('Notas1').Value := aGiros[0].NumeroFactura;
  QueryGiros.Parameters.ParamByName('Fecha').Value := Now;
  QueryGiros.Parameters.ParamByName('Monto').Value := aGiros[0].MontoNeto;
  QueryGiros.Parameters.ParamByName('IDCliente').Value := aGiros[0].Rif;
  QueryGiros.Parameters.ParamByName('CantidadGiros').Value := Grid.DataSource.DataSet.RecordCount;
  QueryGiros.Parameters.ParamByName('Control').Value := Control;
  QueryGiros.Parameters.ParamByName('Tipo').Value := lstTipoCredito.Text;
  QueryGiros.Parameters.ParamByName('Numero').Value := iNumero;
  QueryGiros.ExecSQL;
  {
  for I := 0 to Length(aGiros)-1 do
  Begin
    //aGiros[I].Rif ;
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
  End;
  }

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

  InicializarVariables;
  ShowMessage('Se ha insertado correctamente la informacion.');

end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.btnGuardarPagoClick(Sender: TObject);
var
  SQL       : string;
  Numero    : Integer;
  Registro  : integer;
  Control   : string;
  sRecibo   : string;
  I         : Integer;
  Respuesta : integer;
begin
  if not fxEsPagoValido then
  begin
    ShowMessage('Por favor verifique que todos los datos necesarios esten bien registrados.');
    exit;
  end;

  respuesta := MessageDlg('Ud esta registrando un pago de ' + txtPago.Text + 'USD.' , mtConfirmation, [mbOk, mbNo], 0);
  if respuesta = mrNo then
  begin
    Abort
  end;

  {
  if (txtRecibo.Text <> EmptyStr) then
  begin
    sRecibo := Derecha('000000'+txtRecibo.Text,6);
    if not fxEsReciboValido(sRecibo) then
    begin
      ShowMessage('Esta ingresando un numero de recibo ya ingresado anteriormente');
      Abort;
    end;
  end;
  }

  sRecibo := txtReferencia.Text;
  GridDeudas.StartLoadingStatus('Guardando informacion de pagos.');
  btnCalcularPagos.Click;
  Numero := fxBuscarProximoNumeroPago;
  Control := fxCrearNumeroControlPago;

  SQL := 'INSERT INTO dbo.ENCABEZADO_PAGOS (Descripcion, Fecha, Monto,  ' +
         'IDCliente, Control, TipoMoneda, Numero, Tasa, CodigoBanco, MontoBs, Recibo, FechaPago) ' +
         'VALUES (:Descripcion, :Fecha,  :Monto,  :IDCliente, ' +
         ':Control, :TipoMoneda, :Numero, :Tasa, :CodigoBanco, :MontoBs, :Recibo, :FechaPago)';
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.Parameters.ParamByName('Descripcion').Value := txtObservacion.text;
  QueryFunciones.Parameters.ParamByName('Fecha').Value := Now;
  QueryFunciones.Parameters.ParamByName('Monto').Value := EditToFloat(txtPago.Text);
  QueryFunciones.Parameters.ParamByName('IDCliente').Value := txtClientePago.Text;
  QueryFunciones.Parameters.ParamByName('Control').Value := Control;
  QueryFunciones.Parameters.ParamByName('TipoMoneda').Value := Integer(FormaPago);
  QueryFunciones.Parameters.ParamByName('Numero').Value := Numero;
  QueryFunciones.Parameters.ParamByName('Tasa').Value := EditToFloat(txtTasa.Text);
  QueryFunciones.Parameters.ParamByName('CodigoBanco').Value := cmbCtaBan.KeyValue;
  QueryFunciones.Parameters.ParamByName('MontoBs').Value := EditToFloat(txtMontoPago.Text);
  QueryFunciones.Parameters.ParamByName('Recibo').Value := sRecibo;
  QueryFunciones.Parameters.ParamByName('FechaPago').Value := dtpFechaPago.DateTime;

  QueryFunciones.ExecSQL;

  SQL := 'INSERT INTO SAACXC (CodSucu, CodClie, FechaV, NumeroD, NumeroF, Monto,' +
                              ' Saldo, MontoNeto, TipoCXC, CodEsta, CodUsua, FechaI, FechaE, ' +
                              ' FechaT, FechaR, Notas1, Notas2, Notas3, CodOper, Document) ' +
           'VALUES (:CodSucu, :Rif, :FechaV, :NumeroD, :NumeroF, :Monto, :Saldo, :MontoNeto, ' +
                   ':TipoCXC, :CodEsta, :CodUsua, :FechaI, :FechaE, :FechaT, :FechaR, ' +
                   ':Notas1, :Notas2, :Notas3, :CodOper, :Document)';
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.Parameters.ParamByName('CodSucu').Value := '00000';
  QueryFunciones.Parameters.ParamByName('Rif').Value := txtClientePago.Text;
  QueryFunciones.Parameters.ParamByName('FechaV').Value := Now;
  QueryFunciones.Parameters.ParamByName('NumeroD').Value := sRecibo;
  QueryFunciones.Parameters.ParamByName('NumeroF').Value := EmptyStr;
  QueryFunciones.Parameters.ParamByName('Monto').Value := EditToFloat(txtPago.Text);
  QueryFunciones.Parameters.ParamByName('Saldo').Value := 0;
  QueryFunciones.Parameters.ParamByName('MontoNeto').Value := EditToFloat(txtPago.Text);
  QueryFunciones.Parameters.ParamByName('TipoCXC').Value := 41;
  QueryFunciones.Parameters.ParamByName('CodEsta').Value := 'PCAGUIT';
  QueryFunciones.Parameters.ParamByName('CodUsua').Value := '001';
  QueryFunciones.Parameters.ParamByName('FechaI').Value := Now;
  QueryFunciones.Parameters.ParamByName('FechaE').Value := Now;
  QueryFunciones.Parameters.ParamByName('FechaT').Value := Now;
  QueryFunciones.Parameters.ParamByName('FechaR').Value := Now;
  QueryFunciones.Parameters.ParamByName('Notas1').Value := Control;
  QueryFunciones.Parameters.ParamByName('Notas2').Value := EmptyStr;
  QueryFunciones.Parameters.ParamByName('Notas3').Value := EmptyStr;
  QueryFunciones.Parameters.ParamByName('CodOper').Value := EmptyStr;
  QueryFunciones.Parameters.ParamByName('Document').Value := txtReferencia.Text;
  QueryFunciones.ExecSQL;

  dMontoSobrante := StrToFloat(StringReplace(txtPago.Text, SeparadorMiles, '', [rfReplaceAll, rfIgnoreCase]));
  Registro := fxNumeroUnicoPAGO(Control);

  for I := 0 to Length(aPagos)-1 do
  begin
    SQL := 'INSERT INTO dbo.SAPAGCXC (CodSucu, NroPpal, NroRegi, TipoCxc, MontoDocA, ' +
           'Monto, Comision, NumeroD, Descrip, FechaE, FechaO, EsReten, BaseReten, ' +
           'CodOper, CodRete, BaseImpo, TExento, MtoTax, RetenIVA) ' +
           'VALUES (:CodSucu, :NroPpal, :NroRegi, :TipoCxc, :MontoDocA, :Monto, :Comision, ' +
           ':NumeroD, :Descrip, :FechaE, :FechaO, :EsReten, :BaseReten, :CodOper, :CodRete, ' +
           ':BaseImpo, :TExento, :MtoTax, :RetenIVA)';
    QueryFunciones.SQL.Clear;
    QueryFunciones.SQL.Text := SQL;
    QueryFunciones.Parameters.ParamByName('CodSucu').Value :=  '00000';
    QueryFunciones.Parameters.ParamByName('NroPpal').Value :=  Registro;
    QueryFunciones.Parameters.ParamByName('NroRegi').Value :=  aPagos[I].NroUnico;
    QueryFunciones.Parameters.ParamByName('TipoCxc').Value :=  aPagos[I].TipoCXC;
    QueryFunciones.Parameters.ParamByName('MontoDocA').Value :=  aPagos[I].Saldo;
    QueryFunciones.Parameters.ParamByName('Monto').Value :=  aPagos[I].Saldo-aPagos[I].Preview;
    QueryFunciones.Parameters.ParamByName('Comision').Value := 0;
    QueryFunciones.Parameters.ParamByName('NumeroD').Value := aPagos[I].NumeroD;
    QueryFunciones.Parameters.ParamByName('Descrip').Value := aPagos[I].Descrip;
    QueryFunciones.Parameters.ParamByName('FechaE').Value := Now;
    QueryFunciones.Parameters.ParamByName('FechaO').Value := aPagos[I].FechaCuota;
    QueryFunciones.Parameters.ParamByName('EsReten').Value := 0;
    QueryFunciones.Parameters.ParamByName('BaseReten').Value := 0;
    QueryFunciones.Parameters.ParamByName('CodOper').Value := Null;
    QueryFunciones.Parameters.ParamByName('CodRete').Value := Null;
    QueryFunciones.Parameters.ParamByName('BaseImpo').Value := 0;
    QueryFunciones.Parameters.ParamByName('TExento').Value := 0;
    QueryFunciones.Parameters.ParamByName('MtoTax').Value := 0;
    QueryFunciones.Parameters.ParamByName('RetenIVA').Value := 0;
    QueryFunciones.ExecSQL;
    dMontoSobrante := dMontoSobrante - aPagos[I].Preview;

    SQL := 'UPDATE dbo.SAACXC SET Saldo = :Saldo WHERE NroUnico = :NroUnico';
    QueryFunciones.SQL.Clear;
    QueryFunciones.SQL.Text := SQL;
    QueryFunciones.Parameters.ParamByName('Saldo').Value :=  aPagos[I].Preview;
    QueryFunciones.Parameters.ParamByName('NroUnico').Value :=  aPagos[I].NroUnico;
    QueryFunciones.ExecSQL;
  end;

  if dMontoSobrante > 0 then
  begin
    SQL := 'INSERT INTO dbo.SAPAGCXC (CodSucu, NroPpal, NroRegi, TipoCxc, MontoDocA, ' +
           'Monto, Comision, NumeroD, Descrip, FechaE, FechaO, EsReten, BaseReten, ' +
           'CodOper, CodRete, BaseImpo, TExento, MtoTax, RetenIVA) ' +
           'VALUES (:CodSucu, :NroPpal, :NroRegi, :TipoCxc, :MontoDocA, :Monto, :Comision, ' +
           ':NumeroD, :Descrip, :FechaE, :FechaO, :EsReten, :BaseReten, :CodOper, :CodRete, ' +
           ':BaseImpo, :TExento, :MtoTax, :RetenIVA)';
    QueryFunciones.SQL.Clear;
    QueryFunciones.SQL.Text := SQL;
    QueryFunciones.Parameters.ParamByName('CodSucu').Value :=  '00000';
    QueryFunciones.Parameters.ParamByName('NroPpal').Value :=  Registro;
    QueryFunciones.Parameters.ParamByName('NroRegi').Value :=  aPagos[I].NroUnico;
    QueryFunciones.Parameters.ParamByName('TipoCxc').Value :=  30;
    QueryFunciones.Parameters.ParamByName('MontoDocA').Value :=  aPagos[I].Saldo;
    QueryFunciones.Parameters.ParamByName('Monto').Value :=  dMontoSobrante;
    QueryFunciones.Parameters.ParamByName('Comision').Value := 0;
    QueryFunciones.Parameters.ParamByName('NumeroD').Value := '';
    QueryFunciones.Parameters.ParamByName('Descrip').Value := aPagos[I].Descrip;
    QueryFunciones.Parameters.ParamByName('FechaE').Value := Now;
    QueryFunciones.Parameters.ParamByName('FechaO').Value := aPagos[I].FechaCuota;
    QueryFunciones.Parameters.ParamByName('EsReten').Value := 0;
    QueryFunciones.Parameters.ParamByName('BaseReten').Value := 0;
    QueryFunciones.Parameters.ParamByName('CodOper').Value := Null;
    QueryFunciones.Parameters.ParamByName('CodRete').Value := Null;
    QueryFunciones.Parameters.ParamByName('BaseImpo').Value := 0;
    QueryFunciones.Parameters.ParamByName('TExento').Value := 0;
    QueryFunciones.Parameters.ParamByName('MtoTax').Value := 0;
    QueryFunciones.Parameters.ParamByName('RetenIVA').Value := 0;
    QueryFunciones.ExecSQL;
  end;

  MarcarPago;

  InicializarVariables;
  GridDeudas.FinishLoadingStatus();
  ShowMessage('Se ha registrado el pago de manera exitosa bajo el numero de control ' + Control);
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.btnImprimirClick(Sender: TObject);
begin
  frmCatalogo.ShowModal;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.Button1Click(Sender: TObject);
begin
  frmReportePagos.ShowModal;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.CalcularCuotas;
Var
  iCantCuotas : integer;
  UltimaFecha : TDate;
  SQL         : String;
  Tabla       : string;
  I           : Integer;

begin
  if dMontoCuota = 0 then
    Abort;

  Tabla := '##_' + GenerarCadenaAleatoria(6);
  TablaGeneral := Tabla;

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

    if Assigned(Grid) and  tData.Active then
  begin
    Grid.Options := Grid.Options + [dgEditing];
    Grid.ReadOnly := False;
    DS.AutoEdit := True;
    Grid.Columns
  end
  else
    ShowMessage('El dataset no está activo. Verifica la consulta SQL.');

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
  Dia1 := 14;
  Dia2 := 28;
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
procedure TfrmPrincipal.dtpFechaChange(Sender: TObject);
begin
  ActualizarEstado;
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
procedure TfrmPrincipal.cmbBancosChange(Sender: TObject);
begin
  ActualizarEstado;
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
function  TfrmPrincipal.fxCrearNumeroControl: string;
var
  iNumero : Integer;
  sNumero : String;
  iAno    : Word;
  iMes    : Word;
  iDia    : Word;
begin
  DecodeDate(Now, iAno, iMes, iDia);

  iNumero := fxBuscarProximoNumero(lstTipoCredito.Text);
  sNumero := Format('%.4D',[iNumero]);

  Result := lstTipoCredito.Text+IntToStr(iAno)+Format('%.2D',[iMes])+'-'+sNumero;
end;
//------------------------------------------------------------------------------
function tfrmprincipal.fxSaldoPendiente(Codigo: string): Boolean;
var
  SQL     : String;
  Valor   : Double;
begin
  Valor := 0;
  SQL := 'SELECT ISNULL(SUM(Saldo),0) AS Saldo ' +
         'FROM dbo.SAACXC WHERE CodClie = :CodClie';
  QueryFunciones.Close;
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.Parameters.ParamByName('CodClie').Value := Codigo;
  QueryFunciones.Open;
  if (not QueryFunciones.Eof) then
    Valor := QueryFunciones.FieldByName('Saldo').Value;
  QueryFunciones.Close;

  Result := (Valor <> 0);
end;
//------------------------------------------------------------------------------
procedure tfrmPrincipal.ListarDeudas(Cliente: string);
var
  SQL : string;
begin
  SQL := 'SELECT NroUnico, FechaV, NumeroD, Monto, Saldo, Saldo AS Preview, MontoNeto, Notas1, CodClie  ' +
         'FROM [SAACXC] WHERE TipoCxc IN (60,10) AND Saldo <> 0 AND CodClie = :CodClie ' +
         'ORDER BY FechaV ASC';
  QueryDeudas.Close;
  QueryDeudas.ConnectionString := strConexionPrincipal;
  QueryDeudas.SQL.Clear;
  QueryDeudas.SQL.Text := SQL;
  QueryDeudas.Parameters.ParamByName('CodClie').Value := txtClientePago.Text;
  QueryDeudas.Open;

  DSDeudas.DataSet := QueryDeudas;
  GridDeudas.DataSource := DSDeudas;
end;
//------------------------------------------------------------------------------
function TfrmPrincipal.fxCalcularMontoPago;
var
  Valor : Double;
  Tasa  : Double;
  Total : Double;
begin
  Valor := StrToFloatDef(StringReplace(txtMontoPago.Text, SeparadorMiles, '', [rfReplaceAll, rfIgnoreCase]),0);
  Tasa := StrToFloatDef(StringReplace(txtTasa.Text, SeparadorMiles, '', [rfReplaceAll, rfIgnoreCase]),1);
  if Tasa = 0 then Tasa := 1;
  Total := Valor/Tasa;
  Result := FormatearNumero2d(FloatToStr(Total));
end;
//------------------------------------------------------------------------------
function tfrmprincipal.fxBuscarProximoNumeroPago: Integer;
var
  SQL : String;
  Numero : Integer;
begin
  Numero := 0;
  SQL := 'SELECT ISNULL(MAX(Numero),0) AS Numero ' +
         'FROM dbo.ENCABEZADO_PAGOS ' +
         'WHERE MONTH(Fecha) = MONTH(GETDATE()) AND YEAR(Fecha) = YEAR(GETDATE())';
  QueryFunciones.Close;
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.Open;
  if not QueryFunciones.Eof then
    Numero := QueryFunciones.FieldByName('Numero').Value;
  QueryFunciones.Close;

  Numero := Numero + 1;
  Result := Numero;
end;
//------------------------------------------------------------------------------
function  TfrmPrincipal.fxCrearNumeroControlPago: string;
var
  iNumero : Integer;
  sNumero : String;
  iAno    : Word;
  iMes    : Word;
  iDia    : Word;
begin
  DecodeDate(Now, iAno, iMes, iDia);

  iNumero := fxBuscarProximoNumeroPago;
  sNumero := Format('%.4D',[iNumero]);

  Result := IntToStr(iAno)+Format('%.2D',[iMes])+'-'+sNumero;
end;
//------------------------------------------------------------------------------
function TfrmPrincipal.fxEsReciboValido(Recibo: string): Boolean;
var
  SQL : string;
begin
  SQL := 'SELECT COUNT(*) AS Cont FROM dbo.ENCABEZADO_PAGOS WHERE Recibo = :Recibo ';
  QueryFunciones.Close;
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.Parameters.ParamByName('Recibo').Value := Recibo;
  QueryFunciones.Open;
  Result := (QueryFunciones.FieldByName('Cont').Value = 0);
  QueryFunciones.Close;
end;
//------------------------------------------------------------------------------
function TfrmPrincipal.fxNumeroUnicoPAGO(Control: string): Integer;
var
  SQL : string;
begin
  SQL := 'SELECT NroUnico FROM dbo.SAACXC WHERE Notas1 = :Valor ';
  QueryFunciones.Close;
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.Parameters.ParamByName('Valor').Value := Control;
  QueryFunciones.Open;
  Result := QueryFunciones.FieldByName('NroUnico').Value;
  QueryFunciones.Close;
end;
//------------------------------------------------------------------------------
function TfrmPrincipal.fxEsPagoValido;
begin
  Result := False;
  if txtClientePago.Text = EmptyStr then exit;
  if txtNombreClientePago.Text = EmptyStr then exit;
  if EditToFloat(txtMontoPago.Text) = 0 then exit;
  if EditToFloat(txtTasa.Text) = 0 then exit;
  if EditToFloat(txtPago.Text) = 0 then exit;
  if cmbCtaBan.KeyValue = Null then exit;
  Result := True;
end;
//------------------------------------------------------------------------------
Procedure TfrmPrincipal.ListarBancos;
var
  SQL : string;
begin
  QueryBancos.ConnectionString := strConexionPrincipal;
  SQL := 'SELECT ''Efectivo'' AS Nombre,''' + BanEfectivo + ''' AS Codigo' +
         ' UNION ' +
         'SELECT ''100% Banco'' AS Nombre,''' + Ban100Banco + ''' AS Codigo' +
         ' UNION ' +
         'SELECT ''Banco Activo'', ''' + BanActivo + '''' +
         ' UNION ' +
         'SELECT ''Banesco'', ''' + BanBanesco + '''' +
         ' UNION ' +
         'SELECT ''BFC'', ''' + BanBFC + '''' +
         ' UNION ' +
         'SELECT ''BNC'', ''' + BanBNC + '''' +
         ' UNION ' +
         'SELECT ''BOD'', ''' + BanBOD + '''' +
         ' UNION ' +
         'SELECT ''Bicentenario'', ''' + BanBicentenario + '''' +
         ' UNION ' +
         'SELECT ''BanPlus'', ''' + BanBanPlus + '''' +
         ' UNION ' +
         'SELECT ''Caroni'', ''' + BanCaroni + '''' +
         ' UNION ' +
         'SELECT ''Bancaribe'', ''' + BanCaribe + '''' +
         ' UNION ' +
         'SELECT ''Casa Propia'', ''' + BanCasaPropia + '''' +
         ' UNION ' +
         'SELECT ''Banco Exterior'', ''' + BanExterior + '''' +
         ' UNION ' +
         'SELECT ''Mercantil'', ''' + BanMercantil + '''' +
         ' UNION ' +
         'SELECT ''Provincial'', ''' + BanProvincial + '''' +
         ' UNION ' +
         'SELECT ''Sofitasa'', ''' + BanSofitasa + '''' +
         ' UNION ' +
         'SELECT ''Banco de Venezuela'', ''' + BanVenezuela + '''' +
         ' UNION ' +
         'SELECT ''Banco Venezolano de Credito'', ''' + BanVenCredito + '''' +
         ' UNION ' +
         'SELECT ''Del Sur'', ''' + BanDelSur + '''' +
         ' UNION ' +
         'SELECT ''Banco del Tesoro'', ''' + BanTesoro + '''' +
         ' UNION ' +
         'SELECT ''Bancamiga'', ''' + BanBancamiga + '''' +
         ' UNION ' +
         'SELECT ''Banco Plaza'', ''' + BanPlaza + '''' +
         ' UNION ' +
         'SELECT ''Agricola'', ''' + BanAgricola + '''' +
         ' UNION ' +
         'SELECT ''Banesco Panama'', ''' + BanBanescoPanama + '''' +
         ' UNION ' +
         'SELECT ''Chase Bank'', ''' + BanChaseBank + '''' +
         ' UNION ' +
         'SELECT ''Bank Of America'', ''' + BanBankOfAmerica + '''' +
         ' UNION ' +
         'SELECT ''US Bank'', ''' + BanUSBank + '''' +
         ' UNION ' +
         'SELECT ''Ameran'', ''' + BanAmerant + '''' +
         ' UNION ' +
         'SELECT ''Banesco USA'', ''' + BanBanescoUSA + '''' +
         ' UNION ' +
         'SELECT ''Mercantil Panama'', ''' + BanMercantilPan + '''' +
         ' UNION ' +
         'SELECT ''Banesco Dolar'', ''' + BanDBanesco + '''' +
         ' UNION ' +
         'SELECT ''BNC Dolar'', ''' + BanDBNC + '''' +
         ' UNION ' +
         'SELECT ''Mercantil Dolar'', ''' + BanDMercantil + '''' +
         ' UNION ' +
         'SELECT ''Provincial Dolar'', ''' + BanDProvincial + '''' +
         ' UNION ' +
         'SELECT ''Banco de Venezuela Dolar'', ''' + BanDVenezuela + '''' +
         ' UNION ' +
         'SELECT ''Provincial TDC'', ''' + BanProvincialTDC + '''' +
         ' UNION ' +
         'SELECT ''Banesco TDC'', ''' + BanBanescoTDC + '''' +
         ' UNION ' +
         'SELECT ''Provincial TDC Bs'', ''' + BanProvinTDC_Bs + '''' +
         ' UNION ' +
         'SELECT ''Mercantil (EXCEL)'', ''' + BanMercantilXLS + '''' +
         ' ORDER BY 1 '  ;
  QueryBancos.Close;
  QueryBancos.SQL.Clear;
  QueryBancos.SQL.Text := SQL;
  QueryBancos.Open;
  DSBancos.DataSet := QueryBancos;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.ActualizarEstado;
begin
  Banco := VarToStr(cmbBancos.KeyValue);

  if ExisteMovimiento then
  begin
    lblEstado.Caption := 'ENCONTRADO';
    //cmbClientes.Enabled := True;
    txtTasa.Enabled := True;
    //btnMarcar.Enabled := True;
    //lblMonto.Caption := FormatearNumero2d(FloatToStr(Monto));
  end
    else
    begin
      lblEstado.Caption := 'NO ENCONTRADO';
     // cmbClientes.Enabled := False;
      txtTasa.Enabled := False;
     // btnMarcar.Enabled := False;
     // lblMonto.Caption := EmptyStr;
    end;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.MarcarPago;
var
  Fecha       : string;
  Referencia  : string;
  SQL         : string;
begin
  if txtTasa.Text = EmptyStr then Abort;
  if txtClientePago.Text = EmptyStr then Abort;

  Fecha := FormatDateTime('yyyymmdd', dtpFechaPago.Date);;
  Referencia := trim(txtReferencia.Text);
  Referencia := QuotedStr(Referencia);
  Fecha := QuotedStr(Fecha);

  SQL := 'UPDATE dbo.MOV SET Cliente = '+ QuotedStr(txtClientePago.Text) + ', ' +
         'Nombre = ' + QuotedStr(txtNombreClientePago.Text)  + ', ' +
         'Tasa = ' + QuotedStr(NumeroASQL(txtTasa.Text)) +
         'WHERE Referencia = ' + Referencia + ' AND CONVERT(CHAR,Fecha,112) = CONVERT(CHAR,' + Fecha + ',112)' +
         'AND (Cliente IS NULL) AND CodigoBanco = ' + QuotedStr(Banco);
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.ExecSQL;

  SQL := 'UPDATE dbo.MOV_Particion SET Cliente = '+ QuotedStr(txtClientePago.Text) + ', ' +
         'Nombre = ' + QuotedStr(txtNombreClientePago.Text)  + ', ' +
         'Tasa = ' + QuotedStr(NumeroASQL(txtTasa.Text)) +
         'WHERE Referencia = ' + Referencia + ' AND CONVERT(CHAR,Fecha,112) = CONVERT(CHAR,' + Fecha + ',112)' +
         'AND (Cliente IS NULL) AND CodigoBanco = ' + QuotedStr(Banco);
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.ExecSQL;
  //ShowMessage('Registro marcado con exito');

end;
procedure TfrmPrincipal.PageControl1Change(Sender: TObject);
begin

end;

//------------------------------------------------------------------------------
function TfrmPrincipal.fxUbicarCodBanco(Codigo: string): String;
var
  SQL : string;
begin
  SQL := 'SELECT CodBanc FROM dbo.SBBANC WHERE NoCuenta = :Codigo ';
  QueryFunciones.Close;
  QueryFunciones.SQL.Clear;
  QueryFunciones.SQL.Text := SQL;
  QueryFunciones.Parameters.ParamByName('Codigo').Value := Codigo;
  QueryFunciones.Open;
  Result := VarToStr(QueryFunciones.FieldByName('CodBanc').Value);
  QueryFunciones.Close;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.GridColumns4UpdateData(Sender: TObject;
  var Text: string; var Value: Variant; var UseText, Handled: Boolean);
var
  NuevoMonto: Double;
  ModifiedRow: Integer;
begin
  // Valor nuevo ingresado en la celda (por ejemplo, 500)
  NuevoMonto := Value;

  // Forzamos el post del registro editado, si estuviera en estado dsEdit o dsInsert
  if DS.DataSet.State in [dsEdit, dsInsert] then
    DS.DataSet.Post;

  // Actualizamos el campo "Monto" del registro actual en la base de datos
  // (Si es necesario, podrías actualizar mediante una sentencia SQL similar a lo que estamos haciendo en el recálculo)
  DS.DataSet.Edit;
  DS.DataSet.FieldByName('Monto').AsFloat := NuevoMonto;
  DS.DataSet.Post;

  // Obtenemos el número de registro actual (suponiendo que RecNo es fiable)
  ModifiedRow := DS.DataSet.RecNo;

  // Llamamos al procedimiento que recalcula los saldos a partir del registro modificado
  RecalcularCuotasDesde(ModifiedRow);

  Handled := True;
end;
//------------------------------------------------------------------------------
procedure TfrmPrincipal.SincronizarArregloConDataset;
var
  i: Integer;
  sFecha: string;
begin
  SetLength(aGiros, DS.DataSet.RecordCount);
  DS.DataSet.First;
  i := 0;
  while not DS.DataSet.Eof do
  begin
    aGiros[i].Rif := DS.DataSet.FieldByName('Rif').AsString;
    sFecha := DS.DataSet.FieldByName('Fecha').AsString;
    // Convertimos la cadena ISO a TDateTime usando la función auxiliar
    aGiros[i].FechaCuota := ISOStringToDate(sFecha);
    aGiros[i].NumeroD := DS.DataSet.FieldByName('NumeroD').AsString;
    aGiros[i].NumeroFactura := DS.DataSet.FieldByName('NumeroFactura').AsString;
    // Asignamos el valor de CodOper desde el tEdit txtCodOper
    aGiros[i].CodOper := txtCodOper.Text;
    aGiros[i].Monto := DS.DataSet.FieldByName('Monto').AsFloat;
    aGiros[i].Saldo := DS.DataSet.FieldByName('Saldo').AsFloat;
    aGiros[i].MontoNeto := DS.DataSet.FieldByName('MontoNeto').AsFloat;
    Inc(i);
    DS.DataSet.Next;
  end;
end;

//------------------------------------------------------------------------------
function TfrmPrincipal.ISOStringToDate(const ADateStr: string): TDateTime;
var
  FS: TFormatSettings;
begin
  // Se crea un TFormatSettings específico para el formato ISO
  FS := TFormatSettings.Create;
  FS.DateSeparator := '-';
  FS.ShortDateFormat := 'yyyy-mm-dd';
  Result := StrToDate(ADateStr, FS); // Se convierte la cadena usando el formato definido
end;
//------------------------------------------------------------------------------

end.
