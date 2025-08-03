object frmReportePagos: TfrmReportePagos
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Reporte Pagos'
  ClientHeight = 269
  ClientWidth = 377
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 209
    Top = 178
    Width = 28
    Height = 13
    Caption = 'Hasta'
  end
  object Label2: TLabel
    Left = 10
    Top = 178
    Width = 30
    Height = 13
    Caption = 'Desde'
  end
  object Label3: TLabel
    Left = 10
    Top = 145
    Width = 37
    Height = 13
    Caption = 'Nombre'
  end
  object Label4: TLabel
    Left = 10
    Top = 211
    Width = 32
    Height = 13
    Caption = 'Recibo'
  end
  object dtpDesde: TDateTimePicker
    Left = 74
    Top = 175
    Width = 97
    Height = 21
    Date = 45047.641976805560000000
    Time = 45047.641976805560000000
    TabOrder = 0
  end
  object dtpHasta: TDateTimePicker
    Left = 266
    Top = 175
    Width = 103
    Height = 21
    Date = 45047.641976805560000000
    Time = 45047.641976805560000000
    TabOrder = 1
  end
  object rgTipoFiltro: TRadioGroup
    Left = 8
    Top = 71
    Width = 361
    Height = 57
    Caption = 'Filtros de Pagos'
    Columns = 3
    ItemIndex = 0
    Items.Strings = (
      'Nombre'
      'Fecha'
      'Nombre y Fecha')
    TabOrder = 2
    OnClick = rgTipoFiltroClick
    OnExit = rgTipoFiltroClick
  end
  object btnConsultar: TBitBtn
    Left = 248
    Top = 211
    Width = 121
    Height = 45
    Caption = 'Consultar'
    TabOrder = 3
    OnClick = btnConsultarClick
  end
  object cmbCliente: TDBLookupComboboxEh
    Left = 74
    Top = 142
    Width = 295
    Height = 21
    Alignment = taLeftJustify
    DynProps = <>
    DataField = ''
    DropDownBox.Columns = <
      item
      end
      item
      end>
    EditButtons = <>
    TabOrder = 4
    Visible = True
  end
  object rgTipoReportePago: TRadioGroup
    Left = 8
    Top = 8
    Width = 359
    Height = 57
    Caption = 'Tipo Reporte'
    Columns = 2
    Items.Strings = (
      'Detalle Recibo'
      'Fecha y Nombre')
    TabOrder = 5
    OnClick = rgTipoReportePagoClick
  end
  object txtRecibo: TEdit
    Left = 74
    Top = 208
    Width = 121
    Height = 21
    Alignment = taCenter
    TabOrder = 6
    OnExit = txtReciboExit
    OnKeyPress = txtReciboKeyPress
  end
  object DSCliente: TDataSource
    Left = 151
    Top = 155
  end
  object QueryCliente: TADOQuery
    Parameters = <>
    Left = 191
    Top = 155
  end
  object tReporte: TADOTable
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=Aguti;Data Source=LAPTOPSIDNEY\SQL2016'
    CursorType = ctStatic
    TableName = 'VW_PAGOS_RECIBO'
    Left = 82
    Top = 223
  end
  object FR: TfrxReport
    Version = '5.3.14'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45049.804967997700000000
    ReportOptions.LastChange = 45872.575083275460000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnBeginDoc = FRBeginDoc
    Left = 98
    Top = 65527
    Datasets = <
      item
        DataSet = frDataset
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <
      item
        Name = ' TipoMoneda'
        Value = Null
      end
      item
        Name = 'TipoMoneda'
        Value = 'if <frxDBDataset1."TipoMoneda"> = 0 then '#39'$'#39' ELSE '#39'Bs'#39';  '
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 97.031540000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          Top = 0.269016670000000000
          Width = 538.904453340000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[<frxDBDataset1."Empresa">+'#39' '#39'+<frxDBDataset1."Rif_Empresa">]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Top = 43.392393340000000000
          Width = 539.816636670000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDataset1."Direccion_1">+Chr(13)+<frxDBDataset1."Direccion' +
              '_2">]')
          ParentFont = False
        end
        object Date: TfrxMemoView
          Left = 659.751083330000000000
          Top = 19.671923340000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 150.283550000000000000
        Top = 177.637910000000000000
        Width = 740.409927000000000000
        object Memo3: TfrxMemoView
          Align = baCenter
          Left = 288.945068500000000000
          Top = 9.559060000000000000
          Width = 162.519790000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'REPORTE DE PAGOS')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 8.480318500000000000
          Top = 59.354360000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 7.559060000000000000
          Top = 78.252010000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'R.I.F.')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 79.370130000000000000
          Top = 78.252010000000000000
          Width = 15.118120000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            ':')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 79.370130000000000000
          Top = 59.354360000000000000
          Width = 15.118120000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            ':')
          ParentFont = False
        end
        object frxDBDataset1NombreCliente: TfrxMemoView
          Left = 94.488250000000000000
          Top = 59.354360000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'NombreCliente'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."NombreCliente"]')
          ParentFont = False
        end
        object frxDBDataset1IDCliente: TfrxMemoView
          Left = 94.488250000000000000
          Top = 78.252010000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'IDCliente'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."IDCliente"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Left = -3.779530000000000000
          Top = 146.283550000000000000
          Width = 737.008350000000000000
          Color = clBlack
          Diagonal = True
        end
        object Memo8: TfrxMemoView
          Left = 3.779530000000000000
          Top = 127.385900000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Fecha')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 423.307360000000000000
          Top = 127.385900000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Moneda')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 487.559370000000000000
          Top = 127.385900000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Monto Bs.')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 566.929500000000000000
          Top = 127.385900000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tasa')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 665.197280000000000000
          Top = 127.385900000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 79.370130000000000000
          Top = 127.385900000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Recibo')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 181.417440000000000000
          Top = 127.385900000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Banco')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 6.677180000000000000
        Top = 351.496290000000000000
        Width = 740.409927000000000000
        DataSet = frDataset
        DataSetName = 'frxDBDataset1'
        RowCount = 0
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        Height = 26.456710000000000000
        Top = 381.732530000000000000
        Width = 740.409927000000000000
        AllowSplit = True
        DataSet = frDataset
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object frxDBDataset1Fecha: TfrxMemoView
          Left = 3.779530000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'Fecha'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."Fecha"]')
          ParentFont = False
        end
        object TipoMoneda: TfrxMemoView
          Left = 423.307360000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataField = 'Moneda'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Moneda"]')
          ParentFont = False
        end
        object frxDBDataset1MontoBs: TfrxMemoView
          Left = 487.559370000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataField = 'MontoBs'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."MontoBs"]')
          ParentFont = False
        end
        object frxDBDataset1Recibo: TfrxMemoView
          Left = 79.370130000000000000
          Width = 97.703463330000000000
          Height = 18.897650000000000000
          DataField = 'Recibo'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."Recibo"]')
          ParentFont = False
        end
        object frxDBDataset1Tasa: TfrxMemoView
          Left = 566.929500000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'Tasa'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."Tasa"]')
          ParentFont = False
        end
        object frxDBDataset1Monto: TfrxMemoView
          Left = 665.197280000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataField = 'Monto'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."Monto"]')
          ParentFont = False
        end
        object frxDBDataset1NombreBanco: TfrxMemoView
          Left = 185.196970000000000000
          Width = 220.761286670000000000
          Height = 18.897650000000000000
          DataField = 'NombreBanco'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."NombreBanco"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 44.677180000000000000
        Top = 468.661720000000000000
        Width = 740.409927000000000000
        object Memo15: TfrxMemoView
          Left = 630.000000000000000000
          Top = 21.354050000000000000
          Width = 103.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."Monto">,DetailData1)]')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Left = 4.000000000000000000
          Top = 4.354050000000000000
          Width = 732.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo16: TfrxMemoView
          Left = 355.945068500000000000
          Top = 21.354050000000000000
          Width = 75.519790000000000000
          Height = 19.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Totales:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 453.000000000000000000
          Top = 21.354050000000000000
          Width = 103.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."MontoBs">,DetailData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frDataset: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Descripcion=Descripcion'
      'Fecha=Fecha'
      'Monto=Monto'
      'IDCliente=IDCliente'
      'NombreCliente=NombreCliente'
      'Tasa=Tasa'
      'Recibo=Recibo'
      'Moneda=Moneda'
      'MontoBs=MontoBs'
      'NumeroD=NumeroD'
      'NombreBanco=NombreBanco'
      'DescripcionCuota=DescripcionCuota'
      'TipoMoneda=TipoMoneda'
      'FechaV=FechaV'
      'Notas1=Notas1'
      'MontoCuota=MontoCuota'
      'FechaPago=FechaPago'
      'Referencia=Referencia'
      'Empresa=Empresa'
      'Direccion_1=Direccion_1'
      'Direccion_2=Direccion_2'
      'Rif_Empresa=Rif_Empresa')
    DataSet = tReporte
    BCDToCurrency = False
    Left = 138
    Top = 223
  end
  object QueryP: TADOQuery
    Parameters = <>
    Left = 26
    Top = 223
  end
  object FR_Fecha: TfrxReport
    Version = '5.3.14'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45049.804967997700000000
    ReportOptions.LastChange = 45872.577257708330000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 160
    Top = 65528
    Datasets = <
      item
        DataSet = frDataset
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <
      item
        Name = ' TipoMoneda'
        Value = Null
      end
      item
        Name = 'TipoMoneda'
        Value = 'if <frxDBDataset1."TipoMoneda"> = 0 then '#39'$'#39' ELSE '#39'Bs'#39';  '
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 93.031540000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo2: TfrxMemoView
          Left = 0.833333330000000000
          Top = 41.725726660000000000
          Width = 539.816636670000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDataset1."Direccion_1">+Chr(13)+<frxDBDataset1."Direccion' +
              '_2">]')
          ParentFont = False
        end
        object Date: TfrxMemoView
          Left = 660.584416660000000000
          Top = 18.838590000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 95.283550000000000000
        Top = 173.858380000000000000
        Width = 740.409927000000000000
        object Memo3: TfrxMemoView
          Align = baCenter
          Left = 238.445068500000000000
          Top = 9.559060000000000000
          Width = 263.519790000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'REPORTE DE PAGOS POR FECHA')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Left = -3.779530000000000000
          Top = 88.283550000000000000
          Width = 737.008350000000000000
          Color = clBlack
          Diagonal = True
        end
        object Memo8: TfrxMemoView
          Left = 3.779530000000000000
          Top = 69.385900000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Fecha')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 423.307360000000000000
          Top = 69.385900000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Moneda')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 487.559370000000000000
          Top = 69.385900000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Monto Bs.')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 566.929500000000000000
          Top = 69.385900000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Tasa')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 665.197280000000000000
          Top = 69.385900000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 79.370130000000000000
          Top = 69.385900000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Recibo')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 181.417440000000000000
          Top = 69.385900000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Banco')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 6.677180000000000000
        Top = 291.023810000000000000
        Width = 740.409927000000000000
        DataSet = frDataset
        DataSetName = 'frxDBDataset1'
        RowCount = 0
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        Height = 26.456710000000000000
        Top = 321.260050000000000000
        Width = 740.409927000000000000
        AllowSplit = True
        DataSet = frDataset
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object frxDBDataset1Fecha: TfrxMemoView
          Left = 3.779530000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'Fecha'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."Fecha"]')
          ParentFont = False
        end
        object TipoMoneda: TfrxMemoView
          Left = 423.307360000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataField = 'Moneda'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Moneda"]')
          ParentFont = False
        end
        object frxDBDataset1MontoBs: TfrxMemoView
          Left = 487.559370000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataField = 'MontoBs'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."MontoBs"]')
          ParentFont = False
        end
        object frxDBDataset1Recibo: TfrxMemoView
          Left = 79.370130000000000000
          Width = 97.703463330000000000
          Height = 18.897650000000000000
          DataField = 'Recibo'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."Recibo"]')
          ParentFont = False
        end
        object frxDBDataset1Tasa: TfrxMemoView
          Left = 566.929500000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'Tasa'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."Tasa"]')
          ParentFont = False
        end
        object frxDBDataset1Monto: TfrxMemoView
          Left = 665.197280000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DataField = 'Monto'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."Monto"]')
          ParentFont = False
        end
        object frxDBDataset1NombreBanco: TfrxMemoView
          Left = 185.196970000000000000
          Width = 224.927953330000000000
          Height = 18.897650000000000000
          DataField = 'NombreBanco'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."NombreBanco"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 44.677180000000000000
        Top = 408.189240000000000000
        Width = 740.409927000000000000
        object Memo15: TfrxMemoView
          Left = 630.000000000000000000
          Top = 21.354050000000000000
          Width = 103.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."Monto">,DetailData1)]')
          ParentFont = False
        end
        object Line2: TfrxLineView
          Left = 4.000000000000000000
          Top = 4.354050000000000000
          Width = 732.000000000000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object Memo16: TfrxMemoView
          Left = 355.945068500000000000
          Top = 21.354050000000000000
          Width = 75.519790000000000000
          Height = 19.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Totales:')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 453.000000000000000000
          Top = 21.354050000000000000
          Width = 103.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<frxDBDataset1."MontoBs">,DetailData1)]')
          ParentFont = False
        end
      end
      object Memo1: TfrxMemoView
        Left = 0.833333330000000000
        Top = 18.333333330000000000
        Width = 538.904453340000000000
        Height = 26.456710000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        Memo.UTF8W = (
          '[<frxDBDataset1."Empresa">+'#39' '#39'+<frxDBDataset1."Rif_Empresa">]')
        ParentFont = False
      end
    end
  end
  object FR_Pagos_Recibo: TfrxReport
    Version = '5.3.14'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45049.804967997700000000
    ReportOptions.LastChange = 45596.476198587960000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 224
    Top = 65528
    Datasets = <
      item
        DataSet = frDataset
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <
      item
        Name = ' TipoMoneda'
        Value = Null
      end
      item
        Name = 'TipoMoneda'
        Value = 'if <frxDBDataset1."TipoMoneda"> = 0 then '#39'$'#39' ELSE '#39'Bs'#39';  '
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Height = 86.031540000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo2: TfrxMemoView
          Top = 33.392393330000000000
          Width = 539.816636670000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<frxDBDataset1."Direccion_1">+Chr(13)+<frxDBDataset1."Direccion' +
              '_2">]')
          ParentFont = False
        end
        object Date: TfrxMemoView
          Left = 660.584416660000000000
          Top = 18.838590000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 223.116883330000000000
        Top = 166.299320000000000000
        Width = 740.409927000000000000
        object Line1: TfrxLineView
          Left = -0.779530000000000000
          Top = 219.283550000000000000
          Width = 737.008350000000000000
          Color = clBlack
          Diagonal = True
        end
        object Memo9: TfrxMemoView
          Left = 341.307360000000000000
          Top = 137.385900000000000000
          Width = 71.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Moneda:')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 341.226036670000000000
          Top = 158.552566670000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Monto Bs.:')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 547.596166670000000000
          Top = 137.385900000000000000
          Width = 42.923933330000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Tasa:')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 547.363946670000000000
          Top = 156.885900000000000000
          Width = 41.144403330000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 10.750773330000000000
          Top = 138.385900000000000000
          Width = 54.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Banco:')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Align = baCenter
          Left = 171.445068500000000000
          Top = 3.141619999999990000
          Width = 397.519790000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'RECIBO DE PAGO')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 11.445068500000000000
          Top = 45.141620000000000000
          Width = 70.519790000000000000
          Height = 18.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Cliente')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 11.000000000000000000
          Top = 64.141620000000000000
          Width = 70.519790000000000000
          Height = 18.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Rif')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 11.000000000000000000
          Top = 83.141620000000000000
          Width = 70.519790000000000000
          Height = 18.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Recibo')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 10.500000000000000000
          Top = 102.141620000000000000
          Width = 70.519790000000000000
          Height = 18.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fecha')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 82.500000000000000000
          Top = 45.141620000000000000
          Width = 9.519790000000000000
          Height = 18.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            ':')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 82.000000000000000000
          Top = 64.141620000000000000
          Width = 9.519790000000000000
          Height = 18.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            ':')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 82.000000000000000000
          Top = 83.141620000000000000
          Width = 9.519790000000000000
          Height = 18.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            ':')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 82.000000000000000000
          Top = 102.141620000000000000
          Width = 9.519790000000000000
          Height = 18.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            ':')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 112.333333330000000000
          Top = 197.474953330000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Descripcion')
          ParentFont = False
        end
        object frxDBDataset1NombreCliente: TfrxMemoView
          Left = 92.666666670000000000
          Top = 45.474953330000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'NombreCliente'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."NombreCliente"]')
          ParentFont = False
        end
        object frxDBDataset1IDCliente: TfrxMemoView
          Left = 92.666666670000000000
          Top = 63.808286670000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'IDCliente'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."IDCliente"]')
          ParentFont = False
        end
        object frxDBDataset1Recibo: TfrxMemoView
          Left = 92.000000000000000000
          Top = 83.141620000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'Recibo'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."Recibo"]')
          ParentFont = False
        end
        object frxDBDataset1Fecha: TfrxMemoView
          Left = 92.000000000000000000
          Top = 102.141620000000000000
          Width = 103.288806670000000000
          Height = 18.897650000000000000
          DataField = 'Fecha'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."Fecha"]')
          ParentFont = False
        end
        object TipoMoneda: TfrxMemoView
          Left = 413.974026660000000000
          Top = 137.722016670000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataField = 'Moneda'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."Moneda"]')
          ParentFont = False
        end
        object frxDBDataset1MontoBs: TfrxMemoView
          Left = 413.059370000000000000
          Top = 158.555350000000000000
          Width = 71.031540000000000000
          Height = 18.897650000000000000
          DataField = 'MontoBs'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."MontoBs"]')
          ParentFont = False
        end
        object frxDBDataset1Tasa: TfrxMemoView
          Left = 591.262833330000000000
          Top = 137.722016670000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataField = 'Tasa'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."Tasa"]')
          ParentFont = False
        end
        object frxDBDataset1NombreBanco: TfrxMemoView
          Left = 67.196970000000000000
          Top = 138.055350000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          DataField = 'NombreBanco'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."NombreBanco"]')
          ParentFont = False
        end
        object frxDBDataset1Monto: TfrxMemoView
          Left = 588.197280000000000000
          Top = 157.222016660000000000
          Width = 73.311070000000000000
          Height = 18.897650000000000000
          DataField = 'Monto'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."Monto"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 1.578947370000000000
          Top = 197.384890530000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Documento')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 432.666666670000000000
          Top = 198.367346670000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vencimiento')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 654.666666670000000000
          Top = 198.367346670000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'Total')
          ParentFont = False
        end
        object frxDBDataset1FechaPago: TfrxMemoView
          Left = 68.333333330000000000
          Top = 157.867346670000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          DataField = 'FechaPago'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."FechaPago"]')
        end
        object Memo21: TfrxMemoView
          Left = 10.833333330000000000
          Top = 157.867346670000000000
          Width = 54.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Fecha:')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 1.010513330000000000
        Top = 411.968770000000000000
        Width = 740.409927000000000000
        DataSet = frDataset
        DataSetName = 'frxDBDataset1'
        RowCount = 0
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        Height = 22.290043330000000000
        Top = 434.645950000000000000
        Width = 740.409927000000000000
        AllowSplit = True
        DataSet = frDataset
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object frxDBDataset1DescripcionCuota: TfrxMemoView
          Left = 113.789473680000000000
          Top = 0.767502449999995000
          Width = 191.926716670000000000
          Height = 18.564316670000000000
          DataField = 'DescripcionCuota'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."DescripcionCuota"]')
          ParentFont = False
        end
        object frxDBDataset1Notas1: TfrxMemoView
          Left = 3.157894740000000000
          Top = 0.617207890000000000
          Width = 96.945969470000000000
          Height = 18.897650000000000000
          DataField = 'Referencia'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."Referencia"]')
          ParentFont = False
        end
        object frxDBDataset1FechaV: TfrxMemoView
          Left = 427.894736840000000000
          Top = 0.617207889999975000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          DataField = 'FechaV'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = 'dd/mm/yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."FechaV"]')
          ParentFont = False
        end
        object frxDBDataset1MontoCuota: TfrxMemoView
          Left = 619.824561410000000000
          Top = 0.617207889999975000
          Width = 118.972382630000000000
          Height = 18.897650000000000000
          DataField = 'MontoCuota'
          DataSet = frDataset
          DataSetName = 'frxDBDataset1'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."MontoCuota"]')
          ParentFont = False
        end
      end
      object Memo1: TfrxMemoView
        Left = 0.833333330000000000
        Top = 18.333333330000000000
        Width = 538.904453340000000000
        Height = 26.456710000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        Memo.UTF8W = (
          '[<frxDBDataset1."Empresa">+'#39' '#39'+<frxDBDataset1."Rif_Empresa">]')
        ParentFont = False
      end
    end
  end
end
