object frmPrincipal: TfrmPrincipal
  Left = 0
  Top = 0
  BorderStyle = bsToolWindow
  Caption = 'Calculo de Giros '
  ClientHeight = 584
  ClientWidth = 937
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
  object PageControl1: TPageControl
    Left = 8
    Top = 8
    Width = 921
    Height = 569
    ActivePage = TabSheet2
    TabOrder = 0
    OnChange = PageControl1Change
    object TabSheet1: TTabSheet
      Caption = 'Registro de Giros'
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
          CharCase = ecUpperCase
          TabOrder = 0
          OnChange = txtRifChange
        end
        object txtNombrecliente: TEdit
          Left = 361
          Top = 24
          Width = 521
          Height = 21
          Enabled = False
          TabOrder = 1
        end
      end
      object gbFactura: TGroupBox
        Left = 8
        Top = 79
        Width = 893
        Height = 96
        Caption = 'Datos de factura/Giros'
        TabOrder = 1
        object Label3: TLabel
          Left = 690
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
          Left = 409
          Top = 63
          Width = 63
          Height = 13
          Caption = 'Fecha Inicial:'
        end
        object Label7: TLabel
          Left = 648
          Top = 63
          Width = 50
          Height = 13
          Caption = 'Valor Giro:'
        end
        object Label8: TLabel
          Left = 377
          Top = 27
          Width = 43
          Height = 13
          Caption = 'CodOper'
        end
        object Label9: TLabel
          Left = 11
          Top = 27
          Width = 62
          Height = 13
          Caption = 'Tipo Credito:'
        end
        object txtFactura: TEdit
          Left = 745
          Top = 24
          Width = 137
          Height = 21
          Alignment = taCenter
          Enabled = False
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
          Width = 91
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
          Left = 426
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
          Left = 80
          Top = 24
          Width = 41
          Height = 21
          AutoComplete = False
          AutoDropDown = True
          Style = csDropDownList
          MaxLength = 1
          TabOrder = 1
          OnChange = lstTipoCreditoChange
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
        TabOrder = 2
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
        TabOrder = 3
        OnClick = btnGuardarClick
      end
      object btnImprimir: TButton
        Left = 523
        Top = 491
        Width = 145
        Height = 42
        Caption = 'Imprimir'
        TabOrder = 4
        OnClick = btnImprimirClick
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Registro de Pagos'
      ImageIndex = 1
      OnContextPopup = TabSheet2ContextPopup
      object GroupBox1: TGroupBox
        Left = 9
        Top = 5
        Width = 893
        Height = 65
        Caption = 'Cliente'
        TabOrder = 0
        object Label10: TLabel
          Left = 17
          Top = 27
          Width = 57
          Height = 13
          Caption = 'Rif/Cedula:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object Label11: TLabel
          Left = 305
          Top = 27
          Width = 41
          Height = 13
          Caption = 'Nombre:'
        end
        object txtClientePago: TSearchBox
          Left = 80
          Top = 24
          Width = 137
          Height = 21
          CharCase = ecUpperCase
          TabOrder = 0
          OnChange = txtClientePagoChange
        end
        object txtNombreClientePago: TEdit
          Left = 359
          Top = 24
          Width = 521
          Height = 21
          Enabled = False
          TabOrder = 1
        end
      end
      object GridDeudas: TDBGridEh
        Left = 9
        Top = 175
        Width = 893
        Height = 313
        DynProps = <>
        TabOrder = 1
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
          end>
        object RowDetailData: TRowDetailPanelControlEh
        end
      end
      object btnGuardarPago: TButton
        Left = 757
        Top = 496
        Width = 145
        Height = 42
        Caption = 'Guardar'
        TabOrder = 2
        OnClick = btnGuardarPagoClick
      end
      object gbPagos: TGroupBox
        Left = 9
        Top = 76
        Width = 893
        Height = 93
        Caption = 'Pagos'
        Enabled = False
        TabOrder = 3
        object Label13: TLabel
          Left = 17
          Top = 58
          Width = 27
          Height = 13
          Caption = 'Nota:'
        end
        object Label12: TLabel
          Left = 627
          Top = 26
          Width = 30
          Height = 13
          Caption = 'Monto'
        end
        object Label14: TLabel
          Left = 771
          Top = 26
          Width = 23
          Height = 13
          Caption = 'Tasa'
        end
        object Label15: TLabel
          Left = 683
          Top = 58
          Width = 24
          Height = 13
          Caption = 'Total'
        end
        object Label16: TLabel
          Left = 168
          Top = 24
          Width = 6
          Height = 19
          Caption = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label17: TLabel
          Left = 199
          Top = 26
          Width = 29
          Height = 13
          Caption = 'Banco'
        end
        object Label18: TLabel
          Left = 445
          Top = 26
          Width = 52
          Height = 13
          Caption = 'Referencia'
        end
        object Label19: TLabel
          Left = 546
          Top = 58
          Width = 32
          Height = 13
          Caption = 'Recibo'
        end
        object Label20: TLabel
          Left = 369
          Top = 58
          Width = 56
          Height = 13
          Caption = 'Fecha Pago'
        end
        object txtPago: TEdit
          Left = 717
          Top = 55
          Width = 73
          Height = 21
          Alignment = taRightJustify
          TabOrder = 0
          Text = '0'
        end
        object txtObservacion: TEdit
          Left = 50
          Top = 55
          Width = 296
          Height = 21
          MaxLength = 180
          TabOrder = 1
        end
        object btnCalcularPagos: TBitBtn
          Left = 805
          Top = 55
          Width = 75
          Height = 21
          Caption = 'Calcular'
          TabOrder = 2
          OnClick = btnCalcularPagosClick
        end
        object cmbCtaBan: TDBLookupComboboxEh
          Left = 235
          Top = 23
          Width = 177
          Height = 21
          DynProps = <>
          DataField = ''
          DropDownBox.Columns = <
            item
            end
            item
            end>
          EditButtons = <>
          TabOrder = 3
          Visible = True
        end
        object rbPagoDolares: TRadioButton
          Left = 17
          Top = 25
          Width = 58
          Height = 17
          Caption = 'Dolares'
          TabOrder = 4
          OnClick = rbPagoDolaresClick
        end
        object rbPagoBolivares: TRadioButton
          Left = 95
          Top = 25
          Width = 67
          Height = 17
          Caption = 'Bolivares'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 5
          OnClick = rbPagoBolivaresClick
        end
        object txtMontoPago: TEdit
          Left = 677
          Top = 23
          Width = 76
          Height = 21
          Alignment = taRightJustify
          TabOrder = 6
          Text = '0'
          OnChange = txtMontoPagoChange
          OnKeyPress = txtMontoPagoKeyPress
        end
        object txtTasa: TEdit
          Left = 805
          Top = 23
          Width = 75
          Height = 21
          Alignment = taRightJustify
          TabOrder = 7
          Text = '0'
          OnChange = txtTasaChange
          OnKeyPress = txtTasaKeyPress
        end
        object txtReferencia: TEdit
          Left = 510
          Top = 23
          Width = 87
          Height = 21
          Alignment = taRightJustify
          TabOrder = 8
          OnChange = txtMontoPagoChange
        end
        object txtRecibo: TEdit
          Left = 596
          Top = 55
          Width = 68
          Height = 21
          Alignment = taRightJustify
          TabOrder = 9
          OnExit = txtReciboExit
          OnKeyPress = txtReciboKeyPress
        end
        object dtpFechaPago: TDateTimePicker
          Left = 441
          Top = 58
          Width = 87
          Height = 18
          Date = 45057.812031805560000000
          Time = 45057.812031805560000000
          TabOrder = 10
        end
      end
      object Button1: TButton
        Left = 521
        Top = 496
        Width = 145
        Height = 42
        Caption = 'Imprimir'
        TabOrder = 4
        OnClick = Button1Click
      end
    end
  end
  object QueryFunciones: TADOQuery
    Parameters = <>
    Left = 48
    Top = 516
  end
  object DS: TDataSource
    DataSet = tData
    Left = 176
    Top = 516
  end
  object tData: TADOTable
    Left = 256
    Top = 516
  end
  object QueryGiros: TADOQuery
    Parameters = <>
    Left = 120
    Top = 516
  end
  object DSDeudas: TDataSource
    Left = 52
    Top = 432
  end
  object QueryDeudas: TADOQuery
    Parameters = <>
    Left = 124
    Top = 432
  end
  object QueryCtaBan: TADOQuery
    Parameters = <>
    Left = 389
    Top = 196
  end
  object DSCtaBan: TDataSource
    Left = 309
    Top = 196
  end
end
