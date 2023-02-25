object frmPrincipal: TfrmPrincipal
  Left = 0
  Top = 0
  BorderStyle = bsSizeToolWin
  Caption = 'Calculo de Giros '
  ClientHeight = 502
  ClientWidth = 909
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
    Top = 461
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
    Height = 65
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
      Left = 225
      Top = 27
      Width = 34
      Height = 13
      Caption = 'Monto:'
    end
    object Label5: TLabel
      Left = 369
      Top = 27
      Width = 38
      Height = 13
      Caption = 'Cuotas:'
    end
    object Label6: TLabel
      Left = 491
      Top = 27
      Width = 63
      Height = 13
      Caption = 'Fecha Inicial:'
    end
    object Label7: TLabel
      Left = 736
      Top = 27
      Width = 50
      Height = 13
      Caption = 'Valor Giro:'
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
      Left = 413
      Top = 24
      Width = 65
      Height = 22
      AutoSize = False
      MaxLength = 3
      MaxValue = 999
      MinValue = 1
      TabOrder = 2
      Value = 1
      OnChange = spinGirosChange
    end
    object dtpVencimiento: TDateTimePicker
      Left = 560
      Top = 24
      Width = 81
      Height = 21
      Date = 44962.351485775460000000
      Time = 44962.351485775460000000
      TabOrder = 3
      OnChange = dtpVencimientoChange
    end
    object txtMonto: TEdit
      Left = 265
      Top = 24
      Width = 87
      Height = 21
      TabOrder = 1
      OnChange = txtMontoChange
      OnExit = txtMontoExit
      OnKeyPress = txtMontoKeyPress
    end
    object txtMontoCuota: TEdit
      Left = 792
      Top = 24
      Width = 81
      Height = 21
      TabOrder = 4
      OnChange = txtMontoCuotaChange
    end
  end
  object Grid: TDBGridEh
    Left = 8
    Top = 151
    Width = 893
    Height = 298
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
    Top = 455
    Width = 145
    Height = 42
    Caption = 'Guardar'
    TabOrder = 4
    OnClick = btnGuardarClick
  end
  object QueryFunciones: TADOQuery
    Parameters = <>
    Left = 328
    Top = 232
  end
  object DS: TDataSource
    DataSet = tData
    Left = 720
    Top = 328
  end
  object tData: TADOTable
    Left = 760
    Top = 328
  end
  object QueryGiros: TADOQuery
    Parameters = <>
    Left = 640
    Top = 328
  end
end
