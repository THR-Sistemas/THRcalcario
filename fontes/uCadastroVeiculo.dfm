object fCadastroVeiculo: TfCadastroVeiculo
  Left = 362
  Top = 274
  Width = 603
  Height = 251
  AutoSize = True
  BorderIcons = []
  Caption = ' [00025] - Cadastro de Ve'#237'culo'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pCheque: TPanel
    Left = 0
    Top = 0
    Width = 595
    Height = 174
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 10
      Width = 45
      Height = 13
      Caption = '&1. C'#243'digo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
    end
    object Label10: TLabel
      Left = 112
      Top = 10
      Width = 60
      Height = 13
      Caption = '&2. Descri'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
    end
    object Label2: TLabel
      Left = 256
      Top = 61
      Width = 75
      Height = 13
      Caption = '&6. Peso L'#237'quido'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
    end
    object Label5: TLabel
      Left = 381
      Top = 8
      Width = 33
      Height = 13
      Caption = '&3. Tipo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
    end
    object Label6: TLabel
      Left = 8
      Top = 60
      Width = 39
      Height = 13
      Caption = '&4. Placa'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
    end
    object Label8: TLabel
      Left = 152
      Top = 60
      Width = 34
      Height = 13
      Caption = '&5. Tara'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
    end
    object Label3: TLabel
      Left = 373
      Top = 59
      Width = 26
      Height = 13
      Caption = '&7. UF'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
    end
    object dbIdentificador: TDBEdit
      Left = 8
      Top = 25
      Width = 97
      Height = 21
      Hint = 'C'#243'digo'
      TabStop = False
      Color = clBtnFace
      DataField = 'IDVEICULO'
      DataSource = dmVeiculo.dsCadastro
      ReadOnly = True
      TabOrder = 0
      OnChange = dbIdentificadorChange
      OnMouseMove = dbIdentificadorMouseMove
    end
    object dbNome: TDBEdit
      Left = 112
      Top = 25
      Width = 261
      Height = 21
      Hint = 'Observa'#231#227'o'
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'DESCRICAO'
      DataSource = dmVeiculo.dsCadastro
      TabOrder = 1
      OnChange = dbIdentificadorChange
      OnMouseMove = dbIdentificadorMouseMove
    end
    object dbPesoLiquido: TDBEdit
      Left = 256
      Top = 76
      Width = 109
      Height = 21
      Hint = 'Observa'#231#227'o'
      Color = clWhite
      DataField = 'PESOLIQUIDO'
      DataSource = dmVeiculo.dsCadastro
      TabOrder = 6
      OnChange = dbIdentificadorChange
      OnMouseMove = dbIdentificadorMouseMove
    end
    object dbPlaca: TDBEdit
      Left = 8
      Top = 75
      Width = 136
      Height = 21
      Hint = 'Observa'#231#227'o'
      CharCase = ecUpperCase
      Color = clWhite
      DataField = 'PLACA'
      DataSource = dmVeiculo.dsCadastro
      TabOrder = 4
      OnChange = dbIdentificadorChange
      OnMouseMove = dbIdentificadorMouseMove
    end
    object dbTara: TDBEdit
      Left = 152
      Top = 75
      Width = 96
      Height = 21
      Hint = 'Observa'#231#227'o'
      Color = clWhite
      DataField = 'TARA'
      DataSource = dmVeiculo.dsCadastro
      TabOrder = 5
      OnChange = dbIdentificadorChange
      OnMouseMove = dbIdentificadorMouseMove
    end
    object Panel1: TPanel
      Left = 2
      Top = 116
      Width = 591
      Height = 56
      Align = alBottom
      BevelInner = bvRaised
      BevelOuter = bvLowered
      TabOrder = 7
      object Label13: TLabel
        Left = 16
        Top = 8
        Width = 91
        Height = 15
        Caption = 'Usu'#225'rio Cria'#231#227'o'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label14: TLabel
        Left = 160
        Top = 8
        Width = 73
        Height = 15
        Caption = 'Data Cria'#231#227'o'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label15: TLabel
        Left = 304
        Top = 8
        Width = 102
        Height = 15
        Caption = 'Usu'#225'rio Altera'#231#227'o'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label16: TLabel
        Left = 472
        Top = 8
        Width = 84
        Height = 15
        Caption = 'Data Altera'#231#227'o'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText1: TDBText
        Left = 16
        Top = 32
        Width = 114
        Height = 17
        DataField = 'USUARIOCRIACAO'
        DataSource = dmVeiculo.dsCadastro
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText2: TDBText
        Left = 160
        Top = 32
        Width = 69
        Height = 17
        DataField = 'DATACRIACAO'
        DataSource = dmVeiculo.dsCadastro
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText3: TDBText
        Left = 306
        Top = 32
        Width = 110
        Height = 17
        DataField = 'USUARIOALTERACAO'
        DataSource = dmVeiculo.dsCadastro
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText4: TDBText
        Left = 475
        Top = 32
        Width = 70
        Height = 17
        DataField = 'DATAALTERACAO'
        DataSource = dmVeiculo.dsCadastro
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object cbTipo: TJvDBComboBox
      Left = 380
      Top = 25
      Width = 202
      Height = 21
      DataField = 'TIPO'
      DataSource = dmVeiculo.dsCadastro
      ItemHeight = 13
      Items.Strings = (
        'Rodotrem'
        'BItrem'
        'Truck'
        'Toco'
        '3/4'
        'Carreta')
      TabOrder = 3
      Values.Strings = (
        'RT'
        'IT'
        'TR'
        'TO'
        '34'
        'CA')
      Visible = False
      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
      ListSettings.OutfilteredValueFont.Color = clRed
      ListSettings.OutfilteredValueFont.Height = -13
      ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
      ListSettings.OutfilteredValueFont.Style = []
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 381
      Top = 25
      Width = 201
      Height = 21
      Color = clInfoBk
      DataField = 'IDTIPOVEICULO'
      DataSource = dmVeiculo.dsCadastro
      KeyField = 'IDTIPOVEICULO'
      ListField = 'DESCRICAO'
      ListSource = dmVeiculo.dsTipoVeiculo
      TabOrder = 2
    end
    object DBComboBox1: TDBComboBox
      Left = 373
      Top = 75
      Width = 84
      Height = 21
      Style = csDropDownList
      Color = clInfoBk
      DataField = 'CODETD'
      DataSource = dmVeiculo.dsCadastro
      ItemHeight = 13
      Items.Strings = (
        'AC'
        'AL'
        'AP'
        'AM'
        'BA'
        'CE'
        'DF'
        'ES'
        'GO'
        'MA'
        'MT'
        'MS'
        'MG'
        'PA'
        'PB'
        'PR'
        'PE'
        'PI'
        'RJ'
        'RN'
        'RS'
        'RO'
        'RR'
        'SC'
        'SP'
        'SE'
        'TO')
      TabOrder = 8
    end
  end
  object Panel2: TAdvDockPanel
    Left = 0
    Top = 174
    Width = 595
    Height = 43
    Align = daBottom
    MinimumSize = 3
    LockHeight = False
    Persistence.Location = plRegistry
    Persistence.Enabled = False
    ToolBarStyler = fMain.AdvToolBarOfficeStyler1
    UseRunTimeHeight = False
    Version = '3.1.9.0'
    object AdvToolBar1: TAdvToolBar
      Left = 3
      Top = 1
      Width = 112
      Height = 28
      AllowFloating = True
      Caption = 'Untitled'
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWindowText
      CaptionFont.Height = -11
      CaptionFont.Name = 'MS Sans Serif'
      CaptionFont.Style = []
      CompactImageIndex = -1
      TextAutoOptionMenu = 'Add or Remove Buttons'
      TextOptionMenu = 'Options'
      ToolBarStyler = fMain.AdvToolBarOfficeStyler1
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object sbPrimeiro: TAdvToolBarButton
        Left = 2
        Top = 2
        Width = 24
        Height = 24
        Appearance.CaptionFont.Charset = DEFAULT_CHARSET
        Appearance.CaptionFont.Color = clWindowText
        Appearance.CaptionFont.Height = -11
        Appearance.CaptionFont.Name = 'Segoe UI'
        Appearance.CaptionFont.Style = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        Picture.Data = {
          07544269746D617036050000424D360500000000000036040000280000001000
          000010000000010008000000000000010000120B0000120B0000000100000300
          00000000FF00CC99990000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000002000000000000020000000000000000020000000000020200000000
          0000000002000000000201020000000000000000020000000201010202020202
          0000000002000002010101010101010200000000020002010101010101010102
          0000000002000002010101010101010200000000020000000201010202020202
          0000000002000000000201020000000000000000020000000000020200000000
          0000000002000000000000020000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
        ParentFont = False
        Position = daBottom
        Version = '3.1.9.0'
        OnClick = sbPrimeiroClick
      end
      object sbAnterior: TAdvToolBarButton
        Left = 26
        Top = 2
        Width = 24
        Height = 24
        Appearance.CaptionFont.Charset = DEFAULT_CHARSET
        Appearance.CaptionFont.Color = clWindowText
        Appearance.CaptionFont.Height = -11
        Appearance.CaptionFont.Name = 'Segoe UI'
        Appearance.CaptionFont.Style = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        Picture.Data = {
          07544269746D617036050000424D360500000000000036040000280000001000
          000010000000010008000000000000010000120B0000120B0000000100000300
          00000000FF00CC99990000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000002000000000000000000000000000002020000000000
          0000000000000000020102000000000000000000000000020101020202020200
          0000000000000201010101010101020000000000000201010101010101010200
          0000000000000201010101010101020000000000000000020101020202020200
          0000000000000000020102000000000000000000000000000002020000000000
          0000000000000000000002000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
        ParentFont = False
        Position = daBottom
        Version = '3.1.9.0'
        OnClick = sbAnteriorClick
      end
      object sbProximo: TAdvToolBarButton
        Left = 50
        Top = 2
        Width = 24
        Height = 24
        Appearance.CaptionFont.Charset = DEFAULT_CHARSET
        Appearance.CaptionFont.Color = clWindowText
        Appearance.CaptionFont.Height = -11
        Appearance.CaptionFont.Name = 'Segoe UI'
        Appearance.CaptionFont.Style = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        Picture.Data = {
          07544269746D617036050000424D360500000000000036040000280000001000
          000010000000010008000000000000010000120B0000120B0000000100000300
          00000000FF00CC99990000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000200000000000000000000000000000002020000000000
          0000000000000000000201020000000000000000000202020202010102000000
          0000000000020101010101010102000000000000000201010101010101010200
          0000000000020101010101010102000000000000000202020202010102000000
          0000000000000000000201020000000000000000000000000002020000000000
          0000000000000000000200000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
        ParentFont = False
        Position = daBottom
        Version = '3.1.9.0'
        OnClick = sbProximoClick
      end
      object sbUltimo: TAdvToolBarButton
        Left = 74
        Top = 2
        Width = 24
        Height = 24
        Appearance.CaptionFont.Charset = DEFAULT_CHARSET
        Appearance.CaptionFont.Color = clWindowText
        Appearance.CaptionFont.Height = -11
        Appearance.CaptionFont.Name = 'Segoe UI'
        Appearance.CaptionFont.Style = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        Picture.Data = {
          07544269746D617036050000424D360500000000000036040000280000001000
          000010000000010008000000000000010000120B0000120B0000000100000300
          00000000FF00CC99990000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000020000000000000200000000000000000202000000000002
          0000000000000000020102000000000200000000020202020201010200000002
          0000000002010101010101010200000200000000020101010101010101020002
          0000000002010101010101010200000200000000020202020201010200000002
          0000000000000000020102000000000200000000000000000202000000000002
          0000000000000000020000000000000200000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000}
        ParentFont = False
        Position = daBottom
        Version = '3.1.9.0'
        OnClick = sbUltimoClick
      end
    end
    object AdvToolBar2: TAdvToolBar
      Left = 124
      Top = 1
      Width = 431
      Height = 26
      AllowFloating = True
      Caption = 'Untitled'
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWindowText
      CaptionFont.Height = -11
      CaptionFont.Name = 'MS Sans Serif'
      CaptionFont.Style = []
      CaptionAlignment = taCenter
      CompactImageIndex = -1
      TextAutoOptionMenu = 'Add or Remove Buttons'
      TextOptionMenu = 'Options'
      ToolBarStyler = fMain.AdvToolBarOfficeStyler1
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object btNovo: TAdvGlowButton
        Left = 2
        Top = 2
        Width = 83
        Height = 22
        Caption = '&Novo'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        Picture.Data = {
          424D620300000000000042000000280000001400000014000000010010000300
          000020030000120B0000120B00000000000000000000007C0000E00300001F00
          0000FF7FFF7FFF7FFF7FDE7BDE7BDE7BDE7BDE7BDE7BDE7BDE7BDE7BDE7BDE7B
          DE7BFF7FFF7FFF7FFF7FFF7FFF7F7B6B9552734E534A534A534A534A534A534A
          534A534A534A534A534AD75ABD77FF7FFF7FFF7FFF7F554AFB5AFA5EFA5AFA5A
          FA5AFA5AFA5AFA5AFA5AFA5AFA5AFA5E1B5F34423A67FF7FFF7FFF7FFF7F5546
          BE77DE7BBE77BE77BE77BE77BE77BE77BE77BE77BE77DE7BFF7F764AF85EFF7F
          FF7FFF7FFF7F54469D73BD779D739D739D739D739D739D739D739D739D739D73
          BE77554A1863FF7FFF7FFF7FFF7F554A9E735B6B3B675C6B5B6B7C6B7C6F7C6B
          5C6B9D6FBD77BD77DF7B554A1863FF7FFF7FFF7FFF7F554ABE737C6F5B675B67
          3B677C6B7D6F7C6B3B677C6FDE77BE77DF7B764A1863FF7FFF7FFF7FFF7F554A
          BE739D737C6B9D739D73BE77DE7BDE7BDE7BDE7BDE7BDE7BFF7F764A1863FF7F
          FF7FFF7FFF7F554ABE77BD737C6B9D737D6FDE77FF7FFF7FFF7FFF7FFF7BFF7F
          FF7F764E1863FF7FFF7FFF7FFF7F554ABE77DE7B9D739D73BD77BE77BE739D73
          BD73BE77DE77BE77FF7F764E1863FF7FFF7FFF7FFF7F554ABE739D735C6B7C6F
          BE777C6F7D6F7C6B7C6F9D739D737D6FFF7F964E1863FF7FFF7FFF7FFF7F554A
          BE77BD779C739D73BD779D73BD73DE7BBE77DF7BBE73BE77FF7F764E1863FF7F
          FF7FFF7FFF7F554ABD737C6B3B677B6B9C6F7C6F7C6B9D737C6B9D735B6B5B6B
          BE77764AF85EFF7FFF7FFF7FFF7F544A9D73BD779D73BD77BD77DE7BDE7BDE7B
          9C73F75E95529552F75E1342F75EFF7FFF7FFF7FFF7F544A9D73BD7BBD77BD77
          BD77BD77DE7BBD77F85E554A764A55465646B1311863FF7FFF7FFF7FFF7F544A
          9D73BC779C739C73BD77BD77BD779C739552F95ABE777C6B5646F13DBD77FF7F
          FF7FFF7FFF7F554ABD73DD7BBC77BD77BD77DD7BDE7BBC77B656D8565C6B3542
          12429C73FF7FFF7FFF7FFF7FFF7F554A7D6B7C6F7C6F7C6F7C6F7D6F9D6F7C6F
          D856774AF339534ADE7BFF7FFF7FFF7FFF7FFF7FFF7F3967754A754A754A754A
          754A754A754A754A544633461863FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
          FF7F}
        TabOrder = 0
        OnClick = btNovoClick
        Appearance.BorderColor = 14727579
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 15653832
        Appearance.ColorTo = 16178633
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 15586496
        Appearance.ColorMirrorTo = 16245200
        Appearance.ColorMirrorHot = 5888767
        Appearance.ColorMirrorHotTo = 10807807
        Appearance.ColorMirrorDown = 946929
        Appearance.ColorMirrorDownTo = 5021693
        Appearance.ColorMirrorChecked = 10480637
        Appearance.ColorMirrorCheckedTo = 5682430
        Appearance.ColorMirrorDisabled = 11974326
        Appearance.ColorMirrorDisabledTo = 15921906
        Appearance.GradientHot = ggVertical
        Appearance.GradientMirrorHot = ggVertical
        Appearance.GradientDown = ggVertical
        Appearance.GradientMirrorDown = ggVertical
        Appearance.GradientChecked = ggVertical
      end
      object btSalvar: TAdvGlowButton
        Left = 85
        Top = 2
        Width = 83
        Height = 22
        Caption = '&Salvar'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        Picture.Data = {
          424DA60200000000000042000000280000001100000011000000010010000300
          000064020000120B0000120B00000000000000000000007C0000E00300001F00
          00003D63BB3EFC42FC46BB465A3A5A3A7A3E5A3E5A3E5A3E7A3EFC4EFC4EFC4E
          FC429B420000DC3AFF4FFF4BFF5B9B465A46593EF50CF60CF60CF50C771DDF77
          FF7FFF77FF571C3B00001D37BF3B7F37BF479B3EBF737E671701170117011701
          780DBE6FFF7FDF6FBF43DC2E0000DC2E7F333E2B7F3FFD3EBE6F7E63DB01BB01
          DB05BB011B12DF6FFF7FDF6F9F3BBC2A0000BC2A3E2B1E275E3B1E43BF739F63
          3D0A3D063D0A3D067D16DF6FFF7FDF6F5F379C2600009C261E27DE1E1E2F7E53
          9F637E5BFE36FE361E37FE323E3FDF73FF7BBF6B1E2B7C2200007C22DE1ABD1E
          DE263E3F3E433E433E473E473E473E473E433E433E43FE2EDE1A5B1E00003B1E
          7D0EDE2EBF6FBF6BBF67BF67BF67BF67BF67BF67BF63BF67BF63DE2E7D0E3B1A
          00001B163D06DD2EFF7BFF7FFF7FFF7FFF7BFF7BFF7BFF7BFF7BFF7BFF7BDE32
          5D061B160000FB11FC019D26DF7BFF7FFF77FF77FF77FF77FF77FF77FF73FF77
          FF77BD2A1D02DB110000DA11BB017C26DF7BFF7FFF7BFF7BFF77FF77FF77FF77
          FF77FF77FF779C2ABB01BA0D0000B9117A013B26DF7BFF7FFF7BFF7BFF7BFF7B
          FF77FF77FF77FF7BFF777C2A7A01990D0000781138011A26FF7FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7BFF7BFF7FFF7F3B2A3801780D00005711F600D919BF57DF5B
          BF57BF57BF57BF57BF57BF57BF57DF57DF571A1EF600370D00005719F9359815
          5D0E7D0E5D0E5D0E5D0E5D0E5D0E5D0E5D0E7D0E7D0E9811D82D571500001611
          9729F50CD600D600D600D600D600D600D600D600D600D600D600D508D8311611
          0000B82D9408B40CB40CB40CB40CB40CB40CB40CB40CB40CB40CB40CB40CB40C
          B408B82D0000}
        TabOrder = 1
        OnClick = btSalvarClick
        Appearance.BorderColor = 14727579
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 15653832
        Appearance.ColorTo = 16178633
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 15586496
        Appearance.ColorMirrorTo = 16245200
        Appearance.ColorMirrorHot = 5888767
        Appearance.ColorMirrorHotTo = 10807807
        Appearance.ColorMirrorDown = 946929
        Appearance.ColorMirrorDownTo = 5021693
        Appearance.ColorMirrorChecked = 10480637
        Appearance.ColorMirrorCheckedTo = 5682430
        Appearance.ColorMirrorDisabled = 11974326
        Appearance.ColorMirrorDisabledTo = 15921906
        Appearance.GradientHot = ggVertical
        Appearance.GradientMirrorHot = ggVertical
        Appearance.GradientDown = ggVertical
        Appearance.GradientMirrorDown = ggVertical
        Appearance.GradientChecked = ggVertical
      end
      object btok: TAdvGlowButton
        Left = 168
        Top = 2
        Width = 83
        Height = 22
        Caption = '&OK'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        Picture.Data = {
          424DA60200000000000042000000280000001100000011000000010010000300
          000064020000120B0000120B00000000000000000000007C0000E00300001F00
          0000FF7FFF7FFF7FFF7F9C73F4528C2E8922891E8A268D32F4529C73FF7FFF7F
          FF7FFF7F0000FF7FFF7FDE7B3557A71AE40E2D334C2B651385138513240FA71E
          3557DE7BFF7FFF7F0000FF7FDE7BF24A20038107503FBF7F9B6F461BA003A103
          C103E0030107F24ADE7BFF7F0000FF7F1557000381072E3BBF7FFF7FFF7F7147
          6107A00380038003E00301071557FF7F0000BC73881E41070D37BE7BFF7FFF7F
          FF7FBB6F081F400340034003400380038516BC7300001453C91E0D379D77FF7F
          DE777A67FE7BFF7F534BE1060003000300032003E002F34E00008D32EE329E7B
          FF7FDF7F1147871E7963FF7FBD77C926A002E102C102C102E0026A2A0000A81E
          4923775F9A6BF146620A6002EF3EFF7FFF7F5557820A8002A106A106A1024616
          0000E412C003630F671FC20A4002400244127967FF7FDE7BAC2E400261066206
          620604120000E516E107C107E20BC413E412410600028C32DE7BFF7F79634512
          200242064206261A0000CB2EE413C517C61BE71FC823461B820A2106144FFF7F
          FF7FF0424102610281064A2A00001453861BE823C823C927EB2FEC33AA2F0413
          A71A7A67FF7FBC73C926E002A102F34E0000BC73C926EA2FEB2FCB33ED37EE3B
          EF43EF436A2F3147BE7BFF7F534F21078516BC730000FF7F35574A2BEE3FEE3F
          EF3FF043F147F24FF353914B55577A6B724BC30E1557FF7F0000FF7FDE7BF34E
          2C33F24BF24FF24FF353F453F55BF65FB763B8630E3BF34EDE7BFF7F0000FF7F
          FF7FDE7B365BCD3A914BF65BF763F867F96BFA6B965BCF42365BDE7BFF7FFF7F
          0000FF7FFF7FFF7FFF7F9C731453D042F042F042F042D04215579B6FFF7FFF7F
          FF7FFF7F0000}
        TabOrder = 2
        OnClick = btOKClick
        Appearance.BorderColor = 14727579
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 15653832
        Appearance.ColorTo = 16178633
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 15586496
        Appearance.ColorMirrorTo = 16245200
        Appearance.ColorMirrorHot = 5888767
        Appearance.ColorMirrorHotTo = 10807807
        Appearance.ColorMirrorDown = 946929
        Appearance.ColorMirrorDownTo = 5021693
        Appearance.ColorMirrorChecked = 10480637
        Appearance.ColorMirrorCheckedTo = 5682430
        Appearance.ColorMirrorDisabled = 11974326
        Appearance.ColorMirrorDisabledTo = 15921906
        Appearance.GradientHot = ggVertical
        Appearance.GradientMirrorHot = ggVertical
        Appearance.GradientDown = ggVertical
        Appearance.GradientMirrorDown = ggVertical
        Appearance.GradientChecked = ggVertical
      end
      object btCancelar: TAdvGlowButton
        Left = 251
        Top = 2
        Width = 83
        Height = 22
        Caption = '&Cancelar'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        Picture.Data = {
          424D620300000000000042000000280000001400000014000000010010000300
          000020030000120B0000120B00000000000000000000007C0000E00300001F00
          0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FDE7BDE7BDE7BDE7BDE7BDE7B
          DE7BDE7BDE7BDE7BFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FDE7B9C737B6F7B6F
          7B6F7B6F7B6F7B6F7B6F7B6F7B6F7B6F9C73DE7BFF7FFF7FFF7FFF7FFF7FBD77
          7B6F5A6BD65E29592959295529552955295529592959D65E5A6B7B6FBD77FF7F
          FF7FFF7FFF7FBD777B6F5A6B4A5D427842744274427442744274427442784A5D
          5A6B7B6FBD77FF7FFF7FFF7FFF7FFF7FFF7FF7666374426C426C426C426C426C
          426C426C426C6374F766FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F296D4270426C
          426C426C426C426C426C426C426C4270296DFF7FFF7FFF7FFF7FFF7FFF7FFF7F
          B57A4270426C426C636C426C216C216C426C636C426C426C4270B57AFF7FFF7F
          FF7FFF7FFF7FDE7FC670426C426C216CCE75187B0871E770187B1076216C426C
          426CC670DE7FFF7FFF7FFF7FFF7F73768470426C426C216C8470D67A397B187B
          397BA570216C426C426C84707376FF7FFF7FFF7FFF7FCE75E770426C426C636C
          216C08719C7FBD7F4A71216C636C426C426CE770CE75FF7FFF7FFF7FFF7F5A7B
          2971E770A570C670E770D67A7B7F7B7FF77A0871A570A570E77029715A7BFF7F
          FF7FFF7FFF7FFF7F73766B750871087152769C7F3176EF757B7F947A29710871
          6B757376FF7FFF7FFF7FFF7FFF7FFF7FBD7FEF75AD758C75CE75CE75CE75CE75
          CE75CE758C75AD75EF75BD7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F187B10763176
          52765276737673765276527631761076187BFF7FFF7FFF7FFF7FFF7FFF7FFF7F
          FF7FFF7F947A7376947A947AB57AB57A947A947A7376947AFF7FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7FFF7FFF7F7B7F947A947AB57AB57AB57AB57A947A947A7B7F
          FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FBD7FF77AF77A187B187B187B
          187BF77AF77ABD7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
          FF7F}
        TabOrder = 3
        OnClick = btCancelarClick
        Appearance.BorderColor = 14727579
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 15653832
        Appearance.ColorTo = 16178633
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 15586496
        Appearance.ColorMirrorTo = 16245200
        Appearance.ColorMirrorHot = 5888767
        Appearance.ColorMirrorHotTo = 10807807
        Appearance.ColorMirrorDown = 946929
        Appearance.ColorMirrorDownTo = 5021693
        Appearance.ColorMirrorChecked = 10480637
        Appearance.ColorMirrorCheckedTo = 5682430
        Appearance.ColorMirrorDisabled = 11974326
        Appearance.ColorMirrorDisabledTo = 15921906
        Appearance.GradientHot = ggVertical
        Appearance.GradientMirrorHot = ggVertical
        Appearance.GradientDown = ggVertical
        Appearance.GradientMirrorDown = ggVertical
        Appearance.GradientChecked = ggVertical
      end
      object btSair: TAdvGlowButton
        Left = 334
        Top = 2
        Width = 83
        Height = 22
        Caption = 'Sai&r'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        Picture.Data = {
          424D360500000000000036040000280000001000000010000000010008000000
          000000010000120B0000120B00000001000008000000000000006699CC0066CC
          CC007F7F7F00FFFFFF000000FF0000FFFF00BFBFBF0000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000003050000000305030503
          0503050305030700000100070307030703070307030500000101000604040000
          0000000000000001010100040406000505050505050500010101000404040005
          0505050505050001000100060404000500000505050500010000000404060000
          0200050505050001000100040404000202000000000000010101000604000202
          0202020202000001010100040002020202020202020000010101000404000202
          0202020202000001010000040406000202000000000000010000040604040000
          0200050505050000000004040404000500000505050500000404060404060005
          05050505050500000000000000000005050505050505}
        TabOrder = 4
        OnClick = btSairClick
        Appearance.BorderColor = 14727579
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 15653832
        Appearance.ColorTo = 16178633
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 15586496
        Appearance.ColorMirrorTo = 16245200
        Appearance.ColorMirrorHot = 5888767
        Appearance.ColorMirrorHotTo = 10807807
        Appearance.ColorMirrorDown = 946929
        Appearance.ColorMirrorDownTo = 5021693
        Appearance.ColorMirrorChecked = 10480637
        Appearance.ColorMirrorCheckedTo = 5682430
        Appearance.ColorMirrorDisabled = 11974326
        Appearance.ColorMirrorDisabledTo = 15921906
        Appearance.GradientHot = ggVertical
        Appearance.GradientMirrorHot = ggVertical
        Appearance.GradientDown = ggVertical
        Appearance.GradientMirrorDown = ggVertical
        Appearance.GradientChecked = ggVertical
      end
    end
  end
end
