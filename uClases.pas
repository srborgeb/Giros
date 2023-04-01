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

  cEncabezadoGiros  = Class
    ID                : Integer;
    CodCLie           : string;
    CodSucu           : string;
    Fecha             : TDate;
    FechaV            : TDate;
  End;

implementation

end.
