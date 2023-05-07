unit uReportePagos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.ComCtrls, DBGridEh, Vcl.Mask, DBCtrlsEh,
  DBLookupEh,

  uClases, frxClass, frxDBSet;

type
  TfrmReportePagos = class(TForm)
    dtpDesde: TDateTimePicker;
    dtpHasta: TDateTimePicker;
    rgTipoFiltro: TRadioGroup;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    btnConsultar: TBitBtn;
    DSCliente: TDataSource;
    QueryCliente: TADOQuery;
    cmbCliente: TDBLookupComboboxEh;
    tReporte: TADOTable;
    FR: TfrxReport;
    frDataset: TfrxDBDataset;
    QueryP: TADOQuery;
    function fxDatosValidos: Boolean;
    procedure InicializarVariables;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure rgTipoFiltroClick(Sender: TObject);
    procedure rgTipoFiltroExit(Sender: TObject);
    procedure btnConsultarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmReportePagos: TfrmReportePagos;
  FiltroPago: enumFiltroPago;

implementation

uses
  uPrincipal, UComun;


{$R *.dfm}
//------------------------------------------------------------------------------
procedure TfrmReportePagos.btnConsultarClick(Sender: TObject);
var
  Filtro  : string;
  SQL     : string;
  Desde   : string;
  Hasta   : string;
begin
  if Not fxDatosValidos then
    exit;

  SQL := 'SELECT * FROM dbo.VW_PAGOS WHERE 1 = 1 ';
  QueryP.Close;
  QueryP.SQL.Clear;

  DateTimeToString (Desde, 'yyyymmdd', dtpDesde.Date);
  DateTimeToString (Hasta, 'yyyymmdd', dtpHasta.Date);

  if FiltroPago = enumFiltroPago.Nombre then
  begin
    Filtro := ' AND IDCliente = ' + QuotedStr(cmbCliente.KeyValue);
    SQL := SQL + Filtro;
  end;

  if FiltroPago = enumFiltroPago.Fecha then
  begin
    Filtro := 'AND CONVERT(CHAR,Fecha,112) BETWEEN ' + QuotedStr(Desde) + ' AND ' + QuotedStr(Hasta);
    SQL := SQL + Filtro;
  end;

  if FiltroPago = enumFiltroPago.NombreYFecha then
  begin
    Filtro := ' AND IDCliente = ' + QuotedStr(cmbCliente.KeyValue) + ' AND CONVERT(CHAR,Fecha,112) BETWEEN ' + QuotedStr(Desde) + ' AND ' + QuotedStr(Hasta);
    SQL := SQL + Filtro;
  end;

  QueryP.SQL.Text := SQL;
  Queryp.Open;
  if QueryP.RecordCount = 0 then
  begin
    ShowMessage('No existe informacion segun los criterios seleccionados.');
    exit;
  end;
  frDataset.DataSet := QueryP;

  FR.ShowReport();
end;
//------------------------------------------------------------------------------
procedure TfrmReportePagos.FormCreate(Sender: TObject);
begin
  CentrarFormulario(Self);
end;
//------------------------------------------------------------------------------
procedure TfrmReportePagos.FormShow(Sender: TObject);
begin
  InicializarVariables;
end;
//------------------------------------------------------------------------------
procedure TfrmReportePagos.InicializarVariables;
var
  SQL   : string;
begin
  QueryP.close;
  QueryCliente.ConnectionString := strConexionPrincipal;
  tReporte.ConnectionString := strConexionPrincipal;
  QueryP.ConnectionString := strConexionPrincipal;

  SQL := 'SELECT CodClie AS RIF, Descrip AS Nombre FROM dbo.SACLIE ';
  QueryCliente.Close;
  QueryCliente.SQL.Clear;
  QueryCliente.SQL.Text := SQL;
  QueryCliente.Open;

  DSCliente.DataSet := QueryCliente;

  cmbCliente.DropDownBox.ListSource := DSCliente;
  cmbCliente.DropDownBox.ListSourceAutoFilter := True;
  cmbCliente.DropDownBox.Rows := 10;
  cmbCliente.KeyField := 'RIF' ;
  cmbCliente.ListField := 'Nombre';
  cmbCliente.ListSource := DSCliente;
  cmbCliente.DropDownBox.Columns[0].Title.Caption  :='RIF';
  cmbCliente.DropDownBox.Columns[0].FieldName := 'RIF';
  cmbCliente.DropDownBox.Columns[0].Width := 50;
  cmbCliente.DropDownBox.Columns[1].Title.Caption :='Nombre';
  cmbCliente.DropDownBox.Columns[1].FieldName := 'Nombre';
  cmbCliente.DropDownBox.Columns[1].Width := 200;
  cmbCliente.DropDownBox.AutoFitColWidths := True;
  cmbCliente.AutoSize := False;
  cmbCliente.DropDownBox.Width := 300;
  cmbCliente.DropDownBox.ShowTitles := True;

  dtpDesde.DateTime := Now;
  dtpHasta.DateTime := Now;

  rgTipoFiltro.ItemIndex := 0;
  FiltroPago := enumFiltroPago.Nombre;
  rgTipoFiltroClick(nil);
end;
//------------------------------------------------------------------------------
procedure TfrmReportePagos.rgTipoFiltroClick(Sender: TObject);
begin
  case rgTipoFiltro.ItemIndex of
    0 : FiltroPago := enumFiltroPago.Nombre;
    1 : FiltroPago := enumFiltroPago.Fecha;
    2 : FiltroPago := enumFiltroPago.NombreYFecha;
  end;

  if FiltroPago = enumFiltroPago.Nombre then
  begin
    dtpDesde.Enabled := False;
    dtpHasta.Enabled := False;
    cmbCliente.Enabled := True;
  end;

  if FiltroPago = enumFiltroPago.Fecha then
  begin
    dtpDesde.Enabled := True;
    dtpHasta.Enabled := True;
    cmbCliente.Enabled := False;
  end;

  if FiltroPago = enumFiltroPago.NombreYFecha then
  begin
    dtpDesde.Enabled := True;
    dtpHasta.Enabled := True;
    cmbCliente.Enabled := True;
  end;
end;
//------------------------------------------------------------------------------
procedure TfrmReportePagos.rgTipoFiltroExit(Sender: TObject);
begin

end;
//------------------------------------------------------------------------------
function TfrmReportePagos.fxDatosValidos: Boolean;
begin
  Result := False;
  if FiltroPago = enumFiltroPago.Nombre then
  begin
    if cmbCliente.KeyValue = Null then
    begin
      ShowMessage('Por favor vericar que tenga un cliente seleccionado');
      exit;
    end;
  end;

  if FiltroPago = enumFiltroPago.Fecha then
  begin
    if dtpDesde.Date > dtpHasta.Date then
    begin
      ShowMessage('La fecha de inicio no puede ser mayor a la fecha hasta');
      exit;
    end;
  end;

  if FiltroPago = enumFiltroPago.NombreYFecha then
  begin
    if cmbCliente.KeyValue = EmptyParam then
    begin
      ShowMessage('Por favor vericar que tenga un cliente seleccionado');
      exit;
    end;
    if dtpDesde.Date > dtpHasta.Date then
    begin
      ShowMessage('La fecha de inicio no puede ser mayor a la fecha hasta');
      exit;
    end;
  end;
  Result := True;
end;
//------------------------------------------------------------------------------
end.
