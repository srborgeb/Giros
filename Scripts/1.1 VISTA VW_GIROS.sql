
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE VIEW [dbo].[VW_GIROS]
AS
SELECT        dbo.ENCABEZADO_GIROS.ID, dbo.ENCABEZADO_GIROS.Notas1 AS NumeroDocumento, dbo.ENCABEZADO_GIROS.Fecha, dbo.ENCABEZADO_GIROS.Monto, dbo.ENCABEZADO_GIROS.IDCliente AS Rif, 
                         dbo.ENCABEZADO_GIROS.FechaRegistro AS Registro, dbo.SACLIE.Descrip AS NombreCliente, dbo.SAACXC.FechaV AS Vencimiento, dbo.SAACXC.CodOper, dbo.SAACXC.NumeroD AS Movimiento, 
                         dbo.SAACXC.MontoNeto AS MontoResta, dbo.SAACXC.Saldo AS ValorCuota, dbo.ENCABEZADO_GIROS.CantidadGiros, dbo.ENCABEZADO_GIROS.Control
FROM            dbo.SACLIE INNER JOIN
                         dbo.SAACXC ON dbo.SACLIE.CodClie = dbo.SAACXC.CodClie INNER JOIN
                         dbo.ENCABEZADO_GIROS ON dbo.SAACXC.Notas1 = dbo.ENCABEZADO_GIROS.Notas1
GO

