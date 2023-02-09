unit uClases;

interface

type
  rGiros = record
    Rif               : string;
    FechaVencimiento  : TDateTime;
    FechaEmision      : TDateTime;
    NumeroD           : string;
    NumeroFactura     : string;
    Monto             : Double;
    Saldo             : Double;
    MontoNeto         : Double;
    const TipoCXC     = 60;
    const CodEsta     = 'PCAGUIT';
    const CodUsua     = '001';
  End;

implementation

end.
