unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TfrmPrincipal = class(TForm)
    txtRif: TEdit;

    function fxExisteCliente(Codigo: string): Boolean;
    function fxNombreCliente(Codigo: string): String;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrincipal: TfrmPrincipal;

implementation

{$R *.dfm}

function tfrmprincipal.fxExisteCliente(Codigo: string)
var
  SQL : string;
begin
  SQL := 'SELECT * FROM SACLIE WHERE CodClie = :Codigo';
end;

end.
