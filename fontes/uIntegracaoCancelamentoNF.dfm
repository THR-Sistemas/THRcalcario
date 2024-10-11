object fVisaoIntegracaoCancelamentoNF: TfVisaoIntegracaoCancelamentoNF
  Left = 125
  Top = 88
  Width = 1088
  Height = 563
  Caption = '[F00040] - Integra'#231#227'o de Notas Fiscais Canceladas'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 14
  object Panel1: TPanel
    Left = 0
    Top = 506
    Width = 1080
    Height = 23
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    object lbTotalNota: TLabel
      Left = 7
      Top = 5
      Width = 258
      Height = 14
      AutoSize = False
      Caption = '0 Nota(s) listada(s)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 4934475
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
  end
  object AdvDockPanel1: TAdvDockPanel
    Left = 0
    Top = 0
    Width = 1080
    Height = 80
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
      Width = 1041
      Height = 65
      AllowFloating = False
      AutoArrangeButtons = False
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
      object AdvToolBarContainer2: TAdvToolBarContainer
        Left = 2
        Top = 2
        Width = 857
        Height = 61
        Color.Color = clWhite
        Color.ColorTo = clBtnFace
        Color.Direction = gdHorizontal
        LineColor = clSilver
        Line3D = True
        object Label3: TLabel
          Left = 10
          Top = 11
          Width = 43
          Height = 14
          Caption = 'Per'#237'odo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label4: TLabel
          Left = 93
          Top = 29
          Width = 6
          Height = 14
          Caption = #224
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          Transparent = True
        end
        object Label6: TLabel
          Left = 188
          Top = 11
          Width = 24
          Height = 14
          Caption = 'Filial'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label1: TLabel
          Left = 417
          Top = 11
          Width = 89
          Height = 14
          Caption = 'Tipo Movimento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label2: TLabel
          Left = 705
          Top = 11
          Width = 29
          Height = 14
          Caption = 'S'#233'rie'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object dtInicio: TJvDateEdit
          Left = 10
          Top = 25
          Width = 81
          Height = 22
          TabOrder = 0
        end
        object dtFim: TJvDateEdit
          Left = 101
          Top = 25
          Width = 81
          Height = 22
          TabOrder = 1
        end
        object btPesquisar: TAdvGlowButton
          Left = 766
          Top = 23
          Width = 83
          Height = 25
          Hint = 'Pesquisar Clientes'
          Caption = 'Pesquisar'
          FocusType = ftHot
          NotesFont.Charset = DEFAULT_CHARSET
          NotesFont.Color = clWindowText
          NotesFont.Height = -11
          NotesFont.Name = 'Tahoma'
          NotesFont.Style = []
          Picture.Data = {
            424D360300000000000036000000280000001000000010000000010018000000
            000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFC8C1D2C7BCD0C7BFA47F
            5AAD7135AD7135AD7135AD7135AD7135A6815DFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFE7D3BEEDD8B8F6DFB4FEEEC8B07437FDBC28FCB81DFCB81DFDC033B07437
            DBC0A5FFFFFFFFFFFFFFFFFFFFFFFFE0C5A6FCE2A8FBDD9EFCDEA0FDECC9B579
            3BF8B62AF6AC14F8BA35B5793BCEA77FFFFFFFFFFFFFFFFFFFFFFFFFD8B690F8
            D795F6D087F1CE8DE1C096EEDFCFB97D3EF1B339F3B943EEA824F1B339C2894C
            FFFFFFFFFFFFFFFFFFE7D0B8DEB37AEFC275ECC27DD4AC82EFE0D1FFFFFFBF83
            43F0BD5CBF8343ECB148E8A83BD29A4ADDBD9BFFFFFFFFFFFFD7AE81E5B872E8
            B66AD8A76BEAD4BCFFFFFFFFFFFFC58947C58947D5A97AD09750E3A84EE1AB58
            CF9F69FFFFFFFFFFFFCE9555E8B86EE6B46ACE9555FFFFFFFFFFFFFFFFFFD7AA
            78E7CCAEFFFFFFCB8F4CE5B061E7B466CB8F4CFFFFFFFFFFFFD19551E9B86FE6
            B46CD19551FFFFFFEACFB1DDB07DFFFFFFFFFFFFFFFFFFD39A5AE7B874EABC77
            D39A5AFFFFFFFFFFFFDEAE74E9B972E8B570DFA961E2B683D79B55D79B55FFFF
            FFFFFFFFF1DBC1E4B679ECC187ECC488E4BA8AFFFFFFFFFFFFEDCDA7E7B36BED
            BC76F1C67EDDA159F7D38ADDA159FFFFFFF7E8D7E8C091F3D39FF2D09EEDC792
            F2DBC0FFFFFFFFFFFFFFFFFFE6AF6BF7CE84F2C27AF9D48AF7CE84E2A65DF8E9
            D6F2D5ACF8DFB3F9DEB6FBE6BCEFCDA2FFFFFFFFFFFFFFFFFFFFFFFFEFC898E7
            AB61FDD88EF9CC82FCD58AE7AB61FEF4E1FDEBCCFDEACAFEEECFF5DBB9FFFFFF
            FFFFFFFFFFFFFFFFFFF6DBB9EAAE64FFE094FED98DFED98DFFDD91EAAE64FFF6
            E3FDEED4FAE9CEF9E6CDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2C58CEDB166ED
            B166EDB166EDB166EDB166F2C58CFCF3E7FCF1E3FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          TabOrder = 6
          OnClick = btPesquisarClick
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
        object edSerie: TEdit
          Left = 705
          Top = 25
          Width = 55
          Height = 22
          CharCase = ecUpperCase
          TabOrder = 5
        end
        object lcbFilial: TJvDBLookupCombo
          Left = 188
          Top = 25
          Width = 224
          Height = 22
          LookupField = 'CODFILIAL'
          LookupDisplay = 'NOME'
          LookupSource = dsFilial
          TabOrder = 2
        end
        object lcbTMV: TJvDBLookupCombo
          Left = 417
          Top = 25
          Width = 97
          Height = 23
          DropDownWidth = 500
          FieldsDelimiter = '|'
          LookupField = 'CODTMV'
          LookupDisplay = 'CODTMV;NOME'
          LookupSource = dsTTmv
          TabOrder = 3
          OnChange = lcbTMVChange
        end
        object lcbTMV2: TJvDBLookupCombo
          Left = 517
          Top = 25
          Width = 182
          Height = 23
          DropDownWidth = 500
          FieldsDelimiter = '|'
          LookupField = 'CODTMV'
          LookupDisplay = 'CODTMV;NOME'
          LookupDisplayIndex = 1
          LookupSource = dsTTmv
          TabOrder = 4
          OnChange = lcbTMV2Change
        end
      end
      object AdvToolBarContainer3: TAdvToolBarContainer
        Left = 859
        Top = 2
        Width = 168
        Height = 61
        Color.Color = clWhite
        Color.ColorTo = clBtnFace
        Color.Direction = gdHorizontal
        LineColor = clSilver
        Line3D = True
        object btIntegrar: TAdvGlowButton
          Left = 6
          Top = 23
          Width = 156
          Height = 25
          Caption = 'Integrar Cancelamento'
          FocusType = ftHot
          NotesFont.Charset = DEFAULT_CHARSET
          NotesFont.Color = clWindowText
          NotesFont.Height = -11
          NotesFont.Name = 'Tahoma'
          NotesFont.Style = []
          Picture.Data = {
            424D360300000000000036000000280000001000000010000000010018000000
            000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFC2C2BFA8A8A2A3A39BA3A39BA3A39BA3A39CA3A39CA3A3
            9CA3A39DA3A39DA4A49DA4A49DA9A9A3C4C4C1FFFFFF9B9B9594948A95958B95
            958B95958B95958B95958B95958B95958B95958B95958B95958B95958B95958B
            95958B9E9E9869695FB0B0A6BABAB0BCBCB2BCBCB2C4C4BBC2C2B9BCBCB2BCBC
            B2C2C2B9C4C4BBBCBCB2BCBCB2BABAB0B0B0A66D6D6364645ABFBFB5C0C0B6C0
            C0B6C7C7BF8D8D86969690C5C5BCC5C5BC9696908D8D86C7C7BFC0C0B6C0C0B6
            BFBFB567675D636359C3C3B9C3C3B9C7C7BE83837D3232283232288D8D868D8D
            8632322832322883837DC7C7BEC3C3B9C3C3B967675D64645AC7C7BDC7C7BDC4
            C4BC73736B38382E38382E38382E38382E38382E38382E73736BC4C4BCC7C7BD
            C7C7BD67675D64645ACBCBC1CBCBC1CBCBC1C9C9BF77776F3D3D333D3D333D3D
            333D3D3377776FC9C9BFCBCBC1CBCBC1CBCBC168685E64645ACECEC4CECEC4CE
            CEC4CECEC67A7A734242384242384242384242387A7A73CECEC6CECEC4CECEC4
            CECEC468685E65655BD2D2C8D2D2C8CECEC676766E48483E48483E48483E4848
            3E48483E48483E76766ECECEC6D2D2C8D2D2C869695F65655BD6D6CCD6D6CCD2
            D2C87A7A734D4D434D4D437F7F787F7F784D4D434D4D437A7A73D2D2C8D6D6CC
            D6D6CC69695F68685EDADAD0D9D9CFD9D9CFD5D5CB7D7D7584847CD5D5CDD5D5
            CD84847C7D7D75D5D5CBD9D9CFD9D9CFDADAD06C6C62626258E6E6E0E3E3DAE1
            E1D8E1E1D8DDDDD4DDDDD4E1E1D8E1E1D8DDDDD4DDDDD4E1E1D8E1E1D8E3E3DA
            E7E7E164645A7B7B73BFBFB8F4F4F1F6F6F4F6F6F4F6F6F4F6F6F4F6F6F4F6F6
            F4F6F6F4F6F6F4F6F6F4F6F6F4F4F4F1BFBFB97B7B73FFFFFF7E7E7666665D74
            746B74746B74746B74746B74746B74746B74746B74746B74746B74746B66665D
            7E7E76FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          TabOrder = 0
          OnClick = btIntegrarClick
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
  object Panel2: TPanel
    Left = 0
    Top = 80
    Width = 1080
    Height = 426
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object dbgNotas: TJvDBGrid
      Tag = 10
      Left = 0
      Top = 23
      Width = 1080
      Height = 403
      Align = alClient
      DataSource = dsNotas
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = [fsBold]
      MultiSelect = True
      AlternateRowColor = 16776176
      AlternateRowFontColor = clInfoText
      SelectColumnsDialogStrings.Caption = 'Select columns'
      SelectColumnsDialogStrings.OK = '&OK'
      SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
      EditControls = <>
      RowsHeight = 18
      TitleRowHeight = 18
      Columns = <
        item
          Expanded = False
          FieldName = 'NUMEROMOV'
          Width = 104
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DATAEMISSAO'
          Width = 83
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CODCFO'
          Width = 89
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NOMEFANTASIA'
          Width = 467
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALORBRUTO'
          Width = 154
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CODTMV'
          Width = 120
          Visible = True
        end>
    end
    object Panel3: TPanel
      Left = 0
      Top = 0
      Width = 1080
      Height = 23
      Align = alTop
      BevelOuter = bvNone
      BorderWidth = 2
      TabOrder = 1
      object Shape2: TShape
        Left = 2
        Top = 2
        Width = 1076
        Height = 19
        Align = alClient
        Brush.Color = 14218734
        Pen.Color = 6974058
        Shape = stRoundRect
      end
      object Label9: TLabel
        Left = 2
        Top = 2
        Width = 1076
        Height = 19
        Align = alClient
        Alignment = taCenter
        AutoSize = False
        Caption = 'Nota(s) Cancelada(s)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 5855577
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
      end
    end
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODFILIAL,'
      '          CAST(CODFILIAL AS VARCHAR) + '#39' - '#39' +'
      '          NOMEFANTASIA NOME'
      'FROM'
      '          GFILIAL'
      'WHERE'
      '          CODCOLIGADA = :P_COLIGADA')
    Left = 328
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'P_COLIGADA'
        ParamType = ptInput
      end>
    object qFilialCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object qFilialNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 133
    end
  end
  object dsFilial: TDataSource
    DataSet = qFilial
    Left = 296
    Top = 24
  end
  object qTTmv: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT A.CODTMVMAE CODTMV, B.NOME FROM CRMPARAMETROS A, TTMV B W' +
        'HERE A.CODCOLIGADA = B.CODCOLIGADA AND A.CODTMVMAE = B.CODTMV AN' +
        'D A.CODTMVMAE IS NOT NULL AND A.CODCOLIGADA = :P_CODCOLIGADA'
      'UNION'
      
        'SELECT A.CODTMVREMESSA CODTMV, B.NOME FROM CRMPARAMETROS A, TTMV' +
        ' B WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.CODTMVREMESSA = B.C' +
        'ODTMV AND A.CODTMVREMESSA IS NOT NULL AND A.CODCOLIGADA = :P_COD' +
        'COLIGADA'
      'UNION'
      
        'SELECT A.CODTMVVENDAORDEM CODTMV, B.NOME FROM CRMPARAMETROS A, T' +
        'TMV B WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.CODTMVVENDAORDEM' +
        ' = B.CODTMV AND A.CODTMVVENDAORDEM IS NOT NULL AND A.CODCOLIGADA' +
        ' = :P_CODCOLIGADA'
      'UNION'
      
        'SELECT A.CODTMVSIMPLESREMESSAVO CODTMV, B.NOME FROM CRMPARAMETRO' +
        'S A, TTMV B WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.CODTMVSIMP' +
        'LESREMESSAVO = B.CODTMV AND A.CODTMVSIMPLESREMESSAVO IS NOT NULL' +
        ' AND A.CODCOLIGADA = :P_CODCOLIGADA')
    Left = 625
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTTmvCODTMV: TStringField
      FieldName = 'CODTMV'
      FixedChar = True
      Size = 10
    end
    object qTTmvNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsTTmv: TDataSource
    DataSet = qTTmv
    Left = 593
    Top = 24
  end
  object dsNotas: TDataSource
    DataSet = qNotas
    Left = 9
    Top = 468
  end
  object qNotas: TQuery
    AfterOpen = qNotasAfterOpen
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.IDMOV,'
      '       A.STATUS,'
      '       C.IDMOV IDMOVNUCLEUS,'
      '       A.SERIE,'
      '       A.CODCOLIGADA,'
      '       A.CODFILIAL, '
      '       A.NUMEROMOV, '
      '       A.DATAEMISSAO,'
      '       A.VALORBRUTO,'
      '       A.CODCFO,'
      '       B.NOMEFANTASIA,'
      '       A.CODTMV,'
      '       E.QUANTIDADE'
      '  FROM TMOV A, FCFO B, CRMMOVIMENTO C, CRMRELAC D, TITMMOV E'
      ' WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '   AND A.CODCOLIGADA = B.CODCOLIGADA'
      '   AND A.CODCFO = B.CODCFO'
      '   AND A.IDMOV = D.IDMOVDESTINO'
      '   AND A.CODCOLIGADA = D.CODCOLDESTINO'
      '   AND C.IDMOV = D.IDMOVORIGEM'
      '   AND C.CODCOLIGADA = D.CODCOLORIGEM'
      '   AND A.IDMOV = E.IDMOV'
      '   AND A.CODCOLIGADA = E.CODCOLIGADA'
      '   AND A.STATUS = '#39'C'#39)
    Left = 41
    Top = 468
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qNotasNUMEROMOV: TStringField
      DisplayLabel = 'N'#186' Nota'
      FieldName = 'NUMEROMOV'
      Origin = 'BD.TMOV.NUMEROMOV'
      FixedChar = True
      Size = 35
    end
    object qNotasDATAEMISSAO: TDateTimeField
      DisplayLabel = 'Data'
      FieldName = 'DATAEMISSAO'
      Origin = 'BD.TMOV.DATAEMISSAO'
    end
    object qNotasVALORBRUTO: TFloatField
      DisplayLabel = 'Valor'
      FieldName = 'VALORBRUTO'
      Origin = 'BD.TMOV.VALORBRUTO'
    end
    object qNotasCODCFO: TStringField
      DisplayLabel = 'C'#243'digo Cliente'
      FieldName = 'CODCFO'
      Origin = 'BD.TMOV.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qNotasNOMEFANTASIA: TStringField
      DisplayLabel = 'Cliente'
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.FCFO.NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qNotasCODTMV: TStringField
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'CODTMV'
      Origin = 'BD.TMOV.CODTMV'
      FixedChar = True
      Size = 10
    end
    object qNotasIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Origin = 'BD.TMOV.IDMOV'
    end
    object qNotasCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.TMOV.CODCOLIGADA'
    end
    object qNotasCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
      Origin = 'BD.TMOV.CODFILIAL'
    end
    object qNotasQUANTIDADE: TFloatField
      FieldName = 'QUANTIDADE'
      Origin = 'BD.TITMMOV.QUANTIDADE'
    end
    object qNotasIDMOVNUCLEUS: TIntegerField
      FieldName = 'IDMOVNUCLEUS'
      Origin = 'BD.CRMMOVIMENTO.IDMOV'
    end
    object qNotasSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'BD.TMOV.SERIE'
      FixedChar = True
      Size = 8
    end
    object qNotasSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'BD.TMOV.STATUS'
      FixedChar = True
      Size = 1
    end
  end
  object qAux: TQuery
    AfterOpen = qNotasAfterOpen
    DatabaseName = 'BD'
    Left = 105
    Top = 468
  end
  object qAuxIB: TQuery
    AfterOpen = qNotasAfterOpen
    DatabaseName = 'DBSGA'
    Left = 106
    Top = 435
  end
end
