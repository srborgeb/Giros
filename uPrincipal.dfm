object frmPrincipal: TfrmPrincipal
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Calculo de Giros '
  ClientHeight = 540
  ClientWidth = 908
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object lblGiroInvalido: TLabel
    Left = 136
    Top = 497
    Width = 218
    Height = 33
    AutoSize = False
    Caption = 'lblGiroInvalido'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -27
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object gbCliente: TGroupBox
    Left = 8
    Top = 8
    Width = 893
    Height = 65
    Caption = 'Cliente'
    TabOrder = 0
    object Label1: TLabel
      Left = 17
      Top = 27
      Width = 58
      Height = 13
      Caption = 'Rif/Cedula:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 305
      Top = 27
      Width = 41
      Height = 13
      Caption = 'Nombre:'
    end
    object txtRif: TSearchBox
      Left = 80
      Top = 24
      Width = 137
      Height = 21
      TabOrder = 0
      OnChange = txtRifChange
    end
  end
  object txtNombrecliente: TEdit
    Left = 360
    Top = 32
    Width = 521
    Height = 21
    Enabled = False
    TabOrder = 1
  end
  object gbFactura: TGroupBox
    Left = 8
    Top = 79
    Width = 893
    Height = 96
    Caption = 'Datos de factura/Giros'
    TabOrder = 2
    object Label3: TLabel
      Left = 17
      Top = 27
      Width = 41
      Height = 13
      Caption = 'Numero:'
    end
    object Label4: TLabel
      Left = 17
      Top = 63
      Width = 34
      Height = 13
      Caption = 'Monto:'
    end
    object Label5: TLabel
      Left = 241
      Top = 63
      Width = 38
      Height = 13
      Caption = 'Cuotas:'
    end
    object Label6: TLabel
      Left = 417
      Top = 63
      Width = 63
      Height = 13
      Caption = 'Fecha Inicial:'
    end
    object Label7: TLabel
      Left = 656
      Top = 63
      Width = 50
      Height = 13
      Caption = 'Valor Giro:'
    end
    object Label8: TLabel
      Left = 785
      Top = 27
      Width = 43
      Height = 13
      Caption = 'CodOper'
    end
    object Label9: TLabel
      Left = 417
      Top = 27
      Width = 62
      Height = 13
      Caption = 'Tipo Credito:'
    end
    object txtFactura: TEdit
      Left = 64
      Top = 24
      Width = 137
      Height = 21
      MaxLength = 20
      TabOrder = 0
    end
    object spinGiros: TSpinEdit
      Left = 285
      Top = 60
      Width = 45
      Height = 22
      AutoSize = False
      MaxLength = 3
      MaxValue = 999
      MinValue = 1
      TabOrder = 4
      Value = 1
      OnChange = spinGirosChange
    end
    object dtpVencimiento: TDateTimePicker
      Left = 486
      Top = 60
      Width = 81
      Height = 21
      Date = 44962.351485775460000000
      Time = 44962.351485775460000000
      TabOrder = 5
      OnChange = dtpVencimientoChange
    end
    object txtMonto: TEdit
      Left = 64
      Top = 60
      Width = 87
      Height = 21
      TabOrder = 3
      OnExit = txtMontoExit
      OnKeyPress = txtMontoKeyPress
    end
    object txtMontoCuota: TEdit
      Left = 712
      Top = 60
      Width = 81
      Height = 21
      TabOrder = 6
      OnChange = txtMontoCuotaChange
      OnExit = txtMontoCuotaExit
      OnKeyPress = txtMontoCuotaKeyPress
    end
    object txtCodOper: TEdit
      Left = 832
      Top = 24
      Width = 33
      Height = 21
      Alignment = taCenter
      MaxLength = 1
      TabOrder = 2
    end
    object btnCalcular: TBitBtn
      Left = 807
      Top = 60
      Width = 75
      Height = 21
      Caption = 'Calcular'
      TabOrder = 7
      OnClick = btnCalcularClick
    end
    object lstTipoCredito: TComboBox
      Left = 486
      Top = 24
      Width = 41
      Height = 21
      AutoComplete = False
      AutoDropDown = True
      Style = csDropDownList
      MaxLength = 1
      TabOrder = 1
      Items.Strings = (
        'E'
        'F'
        'M')
    end
  end
  object Grid: TDBGridEh
    Left = 8
    Top = 181
    Width = 893
    Height = 304
    DataSource = DS
    DynProps = <>
    TabOrder = 3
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
  object btnGuardar: TButton
    Left = 756
    Top = 491
    Width = 145
    Height = 42
    Caption = 'Guardar'
    TabOrder = 4
    OnClick = btnGuardarClick
  end
  object btnImprimir: TButton
    Left = 523
    Top = 491
    Width = 145
    Height = 42
    Caption = 'Imprimir'
    TabOrder = 5
    OnClick = btnImprimirClick
  end
  object QueryFunciones: TADOQuery
    Parameters = <>
    Left = 328
    Top = 268
  end
  object DS: TDataSource
    DataSet = tData
    Left = 720
    Top = 364
  end
  object tData: TADOTable
    Left = 760
    Top = 364
  end
  object QueryGiros: TADOQuery
    Parameters = <>
    Left = 640
    Top = 364
  end
end
