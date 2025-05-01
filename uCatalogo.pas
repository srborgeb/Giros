unit uCatalogo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, DBGridEhGrouping, ToolCtrlsEh,
  DBGridEhToolCtrls, DynVarsEh, Data.DB, Data.Win.ADODB, EhLibVCL, GridsEh,
  DBAxisGridsEh, DBGridEh, frxClass, frxDBSet;

type
  TfrmCatalogo = class(TForm)
    Grid: TDBGridEh;
    Query: TADOQuery;
    DS: TDataSource;
    frxDBDataset1: TfrxDBDataset;
    tReporte: TADOTable;
    FR: TfrxReport;
    procedure FormShow(Sender: TObject);
    procedure GridCellClick(Column: TColumnEh);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCatalogo : TfrmCatalogo;
  ID          : Integer;

implementation
  uses uPrincipal, UComun;

{$R *.dfm}
//------------------------------------------------------------------------------
procedure TfrmCatalogo.FormCreate(Sender: TObject);
begin
  CentrarFormulario(Self);
end;
//------------------------------------------------------------------------------
procedure TfrmCatalogo.FormShow(Sender: TObject);
var
  SQL   : string;
begin
  Query.ConnectionString := strConexionPrincipal;
  SQL := 'SELECT DISTINCT E.ID, E.Notas1 AS Documento, C.Descrip AS Cliente, E.Monto, E.CantidadGiros ' +
         'FROM dbo.ENCABEZADO_GIROS E ' +
         'INNER JOIN dbo.SAACXC G ON G.Notas1 = E.Notas1 ' +
         'INNER JOIN dbo.SACLIE C ON C.CodClie = G.CodClie';
  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Text := SQL;
  Query.Open;

  Grid.Columns[0].Title.Caption := 'ID';
  Grid.Columns[0].FieldName := 'ID';
  Grid.Columns[0].Width := 15;
  Grid.Columns[0].Title.Alignment := taCenter;
  Grid.Columns[0].Title.Font.Style := [fsBold];
  Grid.Columns[0].ReadOnly := True;
  Grid.Columns[0].AutoFitColWidth := True;

  Grid.Columns[1].Width := 60;
  Grid.Columns[1].Title.Caption := 'Documento';
  Grid.Columns[1].FieldName := 'Documento';
  Grid.Columns[1].Title.Alignment := taLeftJustify;
//  Grid.Columns[1].DisplayFormat := 'dd/mm/yyyy';

  Grid.Columns[1].Title.Font.Style := [fsBold];
  Grid.Columns[1].ReadOnly := True;

  Grid.Columns[2].Title.Caption := 'Cliente';
  Grid.Columns[2].FieldName := 'Cliente';
  Grid.Columns[2].Title.Alignment := taLeftJustify;
  Grid.Columns[2].Title.Font.Style := [fsBold];
  Grid.Columns[2].ReadOnly := True;
  Grid.Columns[2].AutoFitColWidth := True;

  Grid.Columns[3].Title.Caption := 'Monto';
  Grid.Columns[3].FieldName := 'Monto';
  Grid.Columns[3].Title.Alignment := taRightJustify;
  Grid.Columns[3].DisplayFormat := fmNumero2d;
  Grid.Columns[3].Title.Font.Style := [fsBold];
  Grid.Columns[3].ReadOnly := True;
  Grid.Columns[3].AutoFitColWidth := True;

  Grid.Columns[4].Title.Caption := 'Cantidad Giros';
  Grid.Columns[4].FieldName := 'CantidadGiros';
  Grid.Columns[4].Title.Alignment := taCenter;
  Grid.Columns[4].Title.Font.Style := [fsBold];
  Grid.Columns[4].Color := clInactiveCaption;
  Grid.Columns[4].ReadOnly := true;
  Grid.Columns[4].AutoFitColWidth := True;
  Grid.AutoFitColWidths := True;
  Grid.DataSource := DS;
  DS.DataSet := Query;
end;
//------------------------------------------------------------------------------
procedure TfrmCatalogo.GridCellClick(Column: TColumnEh);
begin
  if DS.DataSet.RecordCount = 0 then
    Abort;

  With Grid.DataSource.DataSet do
  begin
    ID := Fields.FieldByName('ID').Value;
  end;

  tReporte.Close;
  tReporte.ConnectionString := strConexionPrincipal;
  tReporte.TableName := 'VW_GIROS';
  tReporte.Active := True;
  tReporte.Sort := 'Vencimiento ASC';
  tReporte.Filter := 'ID = ' + IntToStr(ID);
  tReporte.Filtered := True;

  FR.ShowReport();
end;
//------------------------------------------------------------------------------
end.
