unit uClases;

interface

type
  rGiros = record
    Rif               : string;
    FechaCuota        : TDate;
    NumeroD           : string;
    NumeroFactura     : string;
    CodOper           : string;
    Monto             : Double;
    Saldo             : Double;
    MontoNeto         : Double;
    const TipoCXC     = 60;
    const CodEsta     = 'PCAGUIT';
    const CodUsua     = '001';
  End;

  rPagos = record
    Rif               : string;
    FechaCuota        : TDate;
    NumeroD           : string;
    NumeroFactura     : string;
    CodOper           : string;
    Descrip           : string;
    Monto             : Double;
    Saldo             : Double;
    MontoNeto         : Double;
    NroUnico          : Integer;
    Preview           : Double;
    const TipoCXC     = 60;
    const CodEsta     = 'PCAGUIT';
    const CodUsua     = '001';
  End;

  rTempPagos  = Record
    Rif       : string;
    NroUnico  : Integer;
    FechaV    : TDateTime;
    NumeroD   : string;
    Monto     : Double;
    Saldo     : Double;
    Preview   : Double;
    MontoNeto : Double;
    Notas1    : string;
  End;

  cEncabezadoGiros  = Class
    ID                : Integer;
    CodCLie           : string;
    CodSucu           : string;
    Fecha             : TDate;
    FechaV            : TDate;
  End;

  enumFormaPago = (Dolares, Bolivares);
  enumFiltroPago  = (Nombre, Fecha, NombreYFecha);
  enumTipoReportePagos = (Recibo, FechaNombre);

implementation

end.
