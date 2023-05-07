object frmReportePagos: TfrmReportePagos
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Reporte Pagos'
  ClientHeight = 192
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
    Left = 207
    Top = 115
    Width = 28
    Height = 13
    Caption = 'Hasta'
  end
  object Label2: TLabel
    Left = 8
    Top = 115
    Width = 30
    Height = 13
    Caption = 'Desde'
  end
  object Label3: TLabel
    Left = 8
    Top = 82
    Width = 37
    Height = 13
    Caption = 'Nombre'
  end
  object dtpDesde: TDateTimePicker
    Left = 72
    Top = 112
    Width = 97
    Height = 21
    Date = 45047.641976805560000000
    Time = 45047.641976805560000000
    TabOrder = 0
  end
  object dtpHasta: TDateTimePicker
    Left = 264
    Top = 112
    Width = 103
    Height = 21
    Date = 45047.641976805560000000
    Time = 45047.641976805560000000
    TabOrder = 1
  end
  object rgTipoFiltro: TRadioGroup
    Left = 6
    Top = 8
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
    Top = 139
    Width = 121
    Height = 45
    Caption = 'Consultar'
    TabOrder = 3
    OnClick = btnConsultarClick
  end
  object cmbCliente: TDBLookupComboboxEh
    Left = 72
    Top = 79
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
  object DSCliente: TDataSource
    Left = 141
    Top = 76
  end
  object QueryCliente: TADOQuery
    Parameters = <>
    Left = 181
    Top = 76
  end
  object tReporte: TADOTable
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=Aguti;Data Source=LAPTOPSIDNEY\SQL2016'
    CursorType = ctStatic
    Filter = 'Fecha BETWEEN '#39'2023/05/04'#39' AND '#39'2023/05/04'#39
    TableName = 'VW_PAGOS'
    Left = 72
    Top = 144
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
    ReportOptions.LastChange = 45052.776903263890000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 184
    Top = 144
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
          Width = 393.071120000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'INVERSIONES AGUTI, C.A.   J-50056133-4')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Top = 26.456710000000000000
          Width = 563.149970000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            'CALLE 26 ENTRE 17 Y 18, EDIF CENTRO PROFESIONAL BARQUISIMETO'
            'PISO 2-8, SECTOR CENTRO BARQUISIMETO LARA')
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
    DataSet = tReporte
    BCDToCurrency = False
    Left = 128
    Top = 144
  end
  object QueryP: TADOQuery
    Parameters = <>
    Left = 16
    Top = 144
  end
end
