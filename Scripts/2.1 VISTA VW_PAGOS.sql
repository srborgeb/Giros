/****** Object:  View [dbo].[VW_PAGOS]    Script Date: 07/05/2023 08:06:30 a. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[VW_PAGOS]
AS
SELECT        P.IDCliente, C.Descrip AS NombreCliente, P.CodigoBanco, B.Descripcion AS NombreBanco, B.NoCuenta, P.Descripcion, P.Fecha, P.Monto, P.Control, P.Numero, P.Tasa, 
                         CASE WHEN P.TipoMoneda = 0 THEN 'USD' ELSE 'Bs' END AS Moneda, CASE WHEN P.TipoMoneda = 0 THEN 0 ELSE P.MontoBs END AS MontoBs, P.Recibo
FROM            dbo.ENCABEZADO_PAGOS AS P INNER JOIN
                         dbo.SACLIE AS C ON P.IDCliente = C.CodClie LEFT OUTER JOIN
                         dbo.SBBANC AS B ON P.CodigoBanco = B.CodBanc
GO