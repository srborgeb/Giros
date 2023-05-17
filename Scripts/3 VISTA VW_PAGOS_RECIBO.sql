/****** Object:  View [dbo].[VW_PAGOS_RECIBO]    Script Date: 16/05/2023 08:30:58 p. m. ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[VW_PAGOS_RECIBO]
AS
SELECT        dbo.ENCABEZADO_PAGOS.Descripcion, dbo.ENCABEZADO_PAGOS.Fecha, dbo.ENCABEZADO_PAGOS.Monto, dbo.ENCABEZADO_PAGOS.IDCliente, dbo.SACLIE.Descrip AS NombreCliente, dbo.ENCABEZADO_PAGOS.Tasa, 
                         dbo.ENCABEZADO_PAGOS.Recibo, CASE WHEN ENCABEZADO_PAGOS.TipoMoneda = 0 THEN 'USD' ELSE 'Bs' END AS Moneda, 
                         CASE WHEN ENCABEZADO_PAGOS.TipoMoneda = 0 THEN 0 ELSE ENCABEZADO_PAGOS.MontoBs END AS MontoBs, dbo.SAACXC.NumeroD, dbo.SBBANC.Descripcion AS NombreBanco, 
                         dbo.SAPAGCXC.Descrip AS DescripcionCuota, dbo.ENCABEZADO_PAGOS.TipoMoneda, SAACXC_1.FechaV, SAACXC_1.Notas1, dbo.SAPAGCXC.Monto AS MontoCuota, dbo.ENCABEZADO_PAGOS.FechaPago, 
                         dbo.SAACXC.[Document] AS Referencia
FROM            dbo.SACLIE INNER JOIN
                         dbo.ENCABEZADO_PAGOS ON dbo.SACLIE.CodClie = dbo.ENCABEZADO_PAGOS.IDCliente INNER JOIN
                         dbo.SAACXC ON dbo.ENCABEZADO_PAGOS.Control = dbo.SAACXC.Notas1 INNER JOIN
                         dbo.SAPAGCXC ON dbo.SAACXC.NroUnico = dbo.SAPAGCXC.NroPpal INNER JOIN
                         dbo.SAACXC AS SAACXC_1 ON dbo.SAPAGCXC.NroRegi = SAACXC_1.NroUnico LEFT OUTER JOIN
                         dbo.SBBANC ON dbo.ENCABEZADO_PAGOS.CodigoBanco = dbo.SBBANC.CodBanc
WHERE        (dbo.SAACXC.TipoCxc = 41)
GO
