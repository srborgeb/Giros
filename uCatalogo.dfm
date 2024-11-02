object frmCatalogo: TfrmCatalogo
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Catalogo'
  ClientHeight = 341
  ClientWidth = 872
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Grid: TDBGridEh
    Left = 8
    Top = 8
    Width = 856
    Height = 325
    DynProps = <>
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    SearchPanel.Enabled = True
    SearchPanel.FilterOnTyping = True
    TabOrder = 0
    OnCellClick = GridCellClick
    Columns = <
      item
        CellButtons = <>
        DynProps = <>
        EditButtons = <>
        Footers = <>
      end
      item
        CellButtons = <>
        DynProps = <>
        EditButtons = <>
        Footers = <>
      end
      item
        CellButtons = <>
        DynProps = <>
        EditButtons = <>
        Footers = <>
      end
      item
        CellButtons = <>
        DynProps = <>
        EditButtons = <>
        Footers = <>
      end
      item
        CellButtons = <>
        DynProps = <>
        EditButtons = <>
        Footers = <>
      end>
    object RowDetailData: TRowDetailPanelControlEh
    end
  end
  object Query: TADOQuery
    Parameters = <>
    Left = 472
    Top = 280
  end
  object DS: TDataSource
    Left = 504
    Top = 280
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ID=ID'
      'NumeroDocumento=NumeroDocumento'
      'Fecha=Fecha'
      'Monto=Monto'
      'Rif=Rif'
      'Registro=Registro'
      'NombreCliente=NombreCliente'
      'Vencimiento=Vencimiento'
      'CodOper=CodOper'
      'Movimiento=Movimiento'
      'MontoResta=MontoResta'
      'ValorCuota=ValorCuota'
      'CantidadGiros=CantidadGiros'
      'Control=Control'
      'Empresa=Empresa'
      'Direccion_1=Direccion_1'
      'Direccion_2=Direccion_2'
      'Rif_Empresa=Rif_Empresa')
    DataSet = tReporte
    BCDToCurrency = False
    Left = 520
    Top = 145
  end
  object tReporte: TADOTable
    Active = True
    AutoCalcFields = False
    ConnectionString = 
      'Provider=SQLOLEDB.1;Integrated Security=SSPI;Persist Security In' +
      'fo=False;Initial Catalog=Aguti;Data Source=LAPTOPSIDNEY\SQL2016'
    CursorType = ctStatic
    TableDirect = True
    TableName = 'VW_GIROS'
    Left = 456
    Top = 145
  end
  object FR: TfrxReport
    Version = '5.3.14'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Microsoft Print to PDF'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45000.861297743100000000
    ReportOptions.LastChange = 45402.365560185190000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 584
    Top = 145
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <
      item
        Name = ' Personal'
        Value = Null
      end
      item
        Name = 'Contador'
        Value = ''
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
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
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
          Top = 26.456710000000000000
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
          Top = 19.402906670000000000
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
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 188.976500000000000000
        Top = 521.575140000000000000
        Width = 740.409927000000000000
        PrintOnFirstPage = False
        object Line2: TfrxLineView
          Left = 7.559060000000000000
          Width = 725.669760000000000000
          Color = clBlack
          Diagonal = True
        end
        object Line3: TfrxLineView
          Left = 30.236240000000000000
          Top = 124.724490000000000000
          Width = 162.519790000000000000
          Color = clBlack
          Diagonal = True
        end
        object Line4: TfrxLineView
          Left = 529.134200000000000000
          Top = 128.504020000000000000
          Width = 162.519790000000000000
          Color = clBlack
          Diagonal = True
        end
        object Memo16: TfrxMemoView
          Left = 26.456710000000000000
          Top = 132.283550000000000000
          Width = 162.519790000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Firma y Sello del Cliente')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 525.354670000000000000
          Top = 132.283550000000000000
          Width = 166.299320000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Inversiones AGUTI, C.A.')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 226.771800000000000000
        Top = 147.401670000000000000
        Width = 740.409927000000000000
        object Memo3: TfrxMemoView
          Left = -7.559060000000000000
          Width = 740.787880000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'GIROS POR PAGAR')
          ParentFont = False
        end
        object frxDBDataset1NombreCliente: TfrxMemoView
          Left = 109.606370000000000000
          Top = 75.590600000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'NombreCliente'
          DataSet = frxDBDataset1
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
        object frxDBDataset1Rif: TfrxMemoView
          Left = 109.606370000000000000
          Top = 94.488250000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'Rif'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."Rif"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 15.118120000000000000
          Top = 26.456710000000000000
          Width = 676.535870000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            
              'A continuacion se detalla los giros emitidos como pendientes por' +
              ' cancelar correspondiente a la factura'
            'generada y aceptada a nombre de')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 15.118120000000000000
          Top = 75.590600000000000000
          Width = 79.370130000000000000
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
        object Memo7: TfrxMemoView
          Left = 15.118120000000000000
          Top = 94.488250000000000000
          Width = 79.370130000000000000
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
        object Memo8: TfrxMemoView
          Left = 15.118120000000000000
          Top = 113.385900000000000000
          Width = 79.370130000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '# de factura')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 94.488250000000000000
          Top = 75.590600000000000000
          Width = 7.559060000000000000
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
        object Memo10: TfrxMemoView
          Left = 94.488250000000000000
          Top = 94.488250000000000000
          Width = 7.559060000000000000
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
        object Memo11: TfrxMemoView
          Left = 94.488250000000000000
          Top = 113.385900000000000000
          Width = 7.559060000000000000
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
        object Memo12: TfrxMemoView
          Left = 15.118120000000000000
          Top = 143.622140000000000000
          Width = 691.653990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            
              'el monto total de la deuda es de [frxDBDataset1."Monto"]$ pagade' +
              'ros en [frxDBDataset1."CantidadGiros"] giros      ')
          ParentFont = False
          Formats = <
            item
              DecimalSeparator = ','
              FormatStr = '%2.2n'
              Kind = fkNumeric
            end
            item
            end>
        end
        object Memo5: TfrxMemoView
          Left = 11.338590000000000000
          Top = 204.094620000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '# De Giro')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 170.078850000000000000
          Top = 204.094620000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Monto De Giro')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 393.071120000000000000
          Top = 204.094620000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Vencimiento Del Giro')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 593.386210000000000000
          Top = 204.094620000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Saldo')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Left = 7.559060000000000000
          Top = 222.992270000000000000
          Width = 725.669760000000000000
          Color = clBlack
          Diagonal = True
        end
        object frxDBDataset1Control: TfrxMemoView
          Left = 109.606370000000000000
          Top = 113.385900000000000000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          DataField = 'Control'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'segoe UI'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDataset1."Control"]')
          ParentFont = False
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 442.205010000000000000
        Width = 740.409927000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object frxDBDataset1Vencimiento: TfrxMemoView
          Left = 393.071120000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          DataField = 'Vencimiento'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."Vencimiento"]')
          ParentFont = False
        end
        object frxDBDataset1Movimiento: TfrxMemoView
          Left = 11.338590000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataField = 'Movimiento'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Memo.UTF8W = (
            '[frxDBDataset1."Movimiento"]')
        end
        object frxDBDataset1ValorCuota: TfrxMemoView
          Left = 170.078850000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          DataField = 'ValorCuota'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."ValorCuota"]')
          ParentFont = False
        end
        object frxDBDataset1MontoResta: TfrxMemoView
          Left = 593.386210000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          DataField = 'MontoResta'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[frxDBDataset1."MontoResta"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 396.850650000000000000
        Width = 740.409927000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        Stretched = True
      end
    end
  end
end
