object fCadastroItensMovimento: TfCadastroItensMovimento
  Left = 532
  Top = 223
  Width = 776
  Height = 435
  Caption = ' [00032] -  Cadastro de Itens do Movimento'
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 768
    Height = 358
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    object PageControl1: TPageControl
      Left = 2
      Top = 2
      Width = 764
      Height = 354
      ActivePage = tsIdentificacao
      Align = alClient
      TabOrder = 0
      object tsIdentificacao: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object Label1: TLabel
          Left = 8
          Top = 16
          Width = 101
          Height = 16
          Caption = 'Id. Movimento:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dbIDMov: TDBText
          Left = 112
          Top = 16
          Width = 65
          Height = 17
          DataField = 'IDMOV'
        end
        object dbSeq: TDBText
          Left = 456
          Top = 16
          Width = 65
          Height = 17
          DataField = 'NSEQITMMOV'
        end
        object Label3: TLabel
          Left = 8
          Top = 40
          Width = 51
          Height = 16
          Caption = 'C'#243'digo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 8
          Top = 87
          Width = 23
          Height = 16
          Caption = 'UN'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 144
          Top = 40
          Width = 72
          Height = 16
          Caption = 'Descri'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 336
          Top = 16
          Width = 111
          Height = 16
          Caption = 'No. Sequencial:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object sbPeso: TSpeedButton
          Left = 717
          Top = 60
          Width = 23
          Height = 22
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
            FFFFFFCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4F80C44A77B9466DAF4165A43F
            5F9D3F58933D528C3A4A8435427AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFF5384C66D9BDB90B5EF608ECD4178B92A6DAB215892FFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF41
            62A0FFFFFFFFFFFFD9D9D9CCCCCCCCCCCCD5D5D5FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4562A0FFFFFFD5D5D550B3F220A6FD20A4
            FB3FACF1D4D4D4FFFFFFFFFFFFD9D9D9CCCCCCCCCCCCD5D5D5FFFFFFFFFFFF47
            629FFFFFFF40ACF211B0FC99ECFE67D9FE35BAFB3EAAF2FFFFFFD4D4D44DAEED
            20A2F920A3F93FACF2D5D5D5FFFFFF48619EFFFFFF45B7FCD7FAFFD1F9FFA6E9
            FFD3F8FF48B6FCFFFFFF3EABF211AFFB99ECFD67D9FD35BBFB40ADF3FFFFFF48
            5F9CFFFFFF32AEFA1BA4FB1AA2FA1BA2FB1DA6FE31B1FCFFFFFF45B5FBD7FAFF
            D1F9FFA6E9FFD3F8FF49B8FDFFFFFF48619DFFFFFF819DCBEDEDEDFFFFFFFFFF
            FFEDEDED6A6A91FFFFFF30ACFA1BA4FB1AA2FA1BA2FB1DA6FD34B1FBFFFFFF47
            64A1FFFFFFD3DEEEABB8CEFFFFFFFFFFFFA4A8BCCACEDDFFFFFF7F9BCAEDEDED
            FFFFFFFFFFFFEDEDED6C6C91FFFFFF4668A6FFFFFFFFFFFF7F9DC9E5E5E5E5E5
            E57585ADFFFFFFFFFFFFD0DCEDABB8CEFFFFFFFFFFFFA4A8BCCDD0DEFFFFFF45
            6AA9FFFFFFFFFFFFEDF1F797ABCA95A2C0ECEFF4FFFFFFFFFFFFFFFFFF7F9DC9
            E6E6E6E6E6E77887AFFFFFFFFFFFFF456CABF7F7F7ECECECE3E3E394A3C08D9C
            B8D9D9D9FFFFFFFFFFFFFFFFFFEEF2F895A7C58F9BB7DCDDE0D3D3D3CCCCCC46
            6CABB5B9C39BA5BB8794B352639436457E66709AFFFFFFFFFFFFFFFFFFD9D9D9
            728DB95E7DB294AACB5C7FB64568A742619F415E9A576EA293A0C1B2BAD1CFD3
            E1FFFFFFFFFFFFFFFFFFFFFFFF7BA1D54E7EC1658CC59DB3D5B8C7DFDCE2EE46
            6CABFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          OnClick = sbPesoClick
        end
        object Label10: TLabel
          Left = 149
          Top = 87
          Width = 91
          Height = 16
          Caption = 'Peso Pedido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label11: TLabel
          Left = 629
          Top = 87
          Width = 100
          Height = 16
          Caption = 'Pre'#231'o Unit'#225'rio'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Visible = False
        end
        object Label14: TLabel
          Left = 399
          Top = 86
          Width = 82
          Height = 16
          Caption = 'Pre'#231'o Total'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label16: TLabel
          Left = 7
          Top = 133
          Width = 182
          Height = 20
          Caption = 'Natureza da Opera'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label17: TLabel
          Left = 300
          Top = 130
          Width = 141
          Height = 20
          Caption = 'Local de Estoque'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label18: TLabel
          Left = 288
          Top = 87
          Width = 100
          Height = 16
          Caption = 'Pre'#231'o Unit'#225'rio'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label19: TLabel
          Left = 523
          Top = 87
          Width = 30
          Height = 16
          Caption = 'AD2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Visible = False
        end
        object lcbNomeProduto: TJvDBLookupCombo
          Left = 142
          Top = 61
          Width = 571
          Height = 23
          DropDownWidth = 500
          Color = clInfoBk
          DataField = 'IDPRD2'
          DataSource = DM.dsItens
          FieldsDelimiter = '|'
          LookupField = 'IDPRD2'
          LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
          LookupDisplayIndex = 1
          LookupSource = dsProduto
          TabOrder = 1
          OnChange = lcbProdutoChange
          OnEnter = lcbNomeProdutoEnter
        end
        object lcbProduto: TJvDBLookupCombo
          Left = 8
          Top = 61
          Width = 129
          Height = 23
          DropDownWidth = 500
          Color = clInfoBk
          DataField = 'IDPRD2'
          DataSource = DM.dsItens
          FieldsDelimiter = '|'
          LookupField = 'IDPRD2'
          LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
          LookupSource = dsProduto
          TabOrder = 0
          TabStop = False
          OnChange = lcbProdutoChange
          OnEnter = lcbProdutoEnter
        end
        object gbPesagens: TGroupBox
          Left = 0
          Top = 262
          Width = 756
          Height = 64
          Align = alBottom
          Caption = 'Pesagens'
          TabOrder = 3
          object Label5: TLabel
            Left = 8
            Top = 16
            Width = 85
            Height = 16
            Caption = '1'#170' Pesagem'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label12: TLabel
            Left = 144
            Top = 16
            Width = 85
            Height = 16
            Caption = '2'#170' Pesagem'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label13: TLabel
            Left = 280
            Top = 16
            Width = 77
            Height = 16
            Caption = 'Peso Bruto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label15: TLabel
            Left = 416
            Top = 16
            Width = 117
            Height = 16
            Caption = 'Peso Calibra'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Panel3: TPanel
            Left = 195
            Top = -17
            Width = 333
            Height = 6
            BevelInner = bvLowered
            TabOrder = 0
            Visible = False
            object Label21: TLabel
              Left = 8
              Top = 5
              Width = 95
              Height = 13
              Caption = 'Pre'#231'o de Tabela'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label22: TLabel
              Left = 114
              Top = 5
              Width = 50
              Height = 13
              Caption = 'Dif em %'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label23: TLabel
              Left = 231
              Top = 5
              Width = 74
              Height = 13
              Caption = 'Dif. em Valor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object vePrecoTabela: TJvValidateEdit
              Left = 8
              Top = 28
              Width = 95
              Height = 21
              TabStop = False
              BorderStyle = bsNone
              Color = clBtnFace
              CriticalPoints.MaxValueIncluded = False
              CriticalPoints.MinValueIncluded = False
              DisplayFormat = dfFloat
              DecimalPlaces = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 0
            end
            object veDifPerc: TJvValidateEdit
              Left = 114
              Top = 28
              Width = 89
              Height = 21
              TabStop = False
              BorderStyle = bsNone
              Color = clBtnFace
              CriticalPoints.MaxValueIncluded = False
              CriticalPoints.MinValueIncluded = False
              DisplayFormat = dfFloat
              DecimalPlaces = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 1
            end
            object veDifValor: TJvValidateEdit
              Left = 231
              Top = 28
              Width = 89
              Height = 21
              TabStop = False
              BorderStyle = bsNone
              Color = clBtnFace
              CriticalPoints.MaxValueIncluded = False
              CriticalPoints.MinValueIncluded = False
              DisplayFormat = dfFloat
              DecimalPlaces = 2
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              ReadOnly = True
              TabOrder = 2
            end
          end
          object dbpPeso: TDBEdit
            Left = 8
            Top = 35
            Width = 129
            Height = 21
            TabStop = False
            Color = clBtnFace
            DataField = 'PESO1'
            DataSource = DM.dsItens
            ReadOnly = True
            TabOrder = 1
            OnEnter = dbQtdeRealEnter
          end
          object dbSPeso: TDBEdit
            Left = 144
            Top = 35
            Width = 129
            Height = 21
            TabStop = False
            Color = clBtnFace
            DataField = 'PESO2'
            DataSource = DM.dsItens
            ReadOnly = True
            TabOrder = 2
            OnEnter = dbQtdeRealEnter
          end
          object dbPesoBruto: TDBEdit
            Left = 280
            Top = 35
            Width = 129
            Height = 21
            TabStop = False
            Color = clBtnFace
            DataField = 'PESOBRUTO'
            DataSource = DM.dsItens
            ReadOnly = True
            TabOrder = 3
            OnEnter = dbQtdeRealEnter
          end
          object dbPesoCalibre: TDBEdit
            Left = 416
            Top = 35
            Width = 129
            Height = 21
            TabStop = False
            Color = clBtnFace
            DataField = 'PESOCALIBRACAO'
            DataSource = DM.dsItens
            ReadOnly = True
            TabOrder = 4
            OnEnter = dbQtdeRealEnter
          end
        end
        object codUnd: TDBEdit
          Left = 8
          Top = 108
          Width = 137
          Height = 21
          Color = clBtnFace
          DataField = 'CODUND'
          DataSource = DM.dsItens
          ReadOnly = True
          TabOrder = 2
        end
        object GroupBox3: TGroupBox
          Left = 0
          Top = 213
          Width = 756
          Height = 49
          Align = alBottom
          Caption = 'Valores em Real'
          TabOrder = 4
          object Label7: TLabel
            Left = 16
            Top = 19
            Width = 97
            Height = 13
            Caption = 'Base de C'#225'lculo:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label8: TLabel
            Left = 186
            Top = 19
            Width = 73
            Height = 13
            Caption = 'Al'#237'quota IPI:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label9: TLabel
            Left = 480
            Top = 19
            Width = 42
            Height = 16
            Caption = 'Valor:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object dbBaseCalculo: TDBText
            Left = 115
            Top = 19
            Width = 65
            Height = 17
            DataField = 'BASECALCULOIPI'
            DataSource = DM.dsItens
          end
          object dbValorIPI: TDBText
            Left = 528
            Top = 19
            Width = 65
            Height = 17
            DataField = 'VALORIPI'
            DataSource = DM.dsItens
          end
          object dbAliquota: TDBEdit
            Left = 272
            Top = 17
            Width = 121
            Height = 21
            TabStop = False
            Color = clBtnFace
            DataField = 'ALIQUOTA'
            DataSource = DM.dsItens
            ReadOnly = True
            TabOrder = 0
            OnChange = dbAliquotaChange
          end
        end
        object dbQtdeReal: TDBEdit
          Left = 149
          Top = 108
          Width = 129
          Height = 21
          Color = clInfoBk
          DataField = 'QUANTIDADE'
          DataSource = DM.dsItens
          TabOrder = 5
          OnEnter = dbQtdeRealEnter
        end
        object dbPUReal: TDBEdit
          Left = 629
          Top = 108
          Width = 97
          Height = 21
          Color = clBtnFace
          DataField = 'PRECOUNITARIO'
          DataSource = DM.dsItens
          TabOrder = 7
          Visible = False
        end
        object dbPTReal: TDBEdit
          Left = 396
          Top = 108
          Width = 121
          Height = 21
          Color = clBtnFace
          DataField = 'VALORTOTALITEM'
          DataSource = DM.dsItens
          ReadOnly = True
          TabOrder = 8
        end
        object JvDBLookupCombo2: TJvDBLookupCombo
          Left = 9
          Top = 154
          Width = 110
          Height = 23
          DropDownWidth = 500
          Color = clBtnFace
          DataField = 'IDNAT'
          DataSource = DM.dsItens
          Enabled = False
          FieldsDelimiter = '|'
          LookupField = 'IDNAT'
          LookupDisplay = 'CODNAT;NOME'
          LookupSource = dsNat
          TabOrder = 9
          OnEnter = JvDBLookupCombo2Enter
        end
        object JvDBLookupCombo1: TJvDBLookupCombo
          Left = 132
          Top = 154
          Width = 165
          Height = 23
          DropDownWidth = 500
          Color = clBtnFace
          DataField = 'IDNAT'
          DataSource = DM.dsItens
          Enabled = False
          FieldsDelimiter = '|'
          LookupField = 'IDNAT'
          LookupDisplay = 'CODNAT;NOME'
          LookupDisplayIndex = 1
          LookupSource = dsNat
          TabOrder = 10
          OnEnter = JvDBLookupCombo1Enter
        end
        object JvDBLookupCombo3: TJvDBLookupCombo
          Left = 301
          Top = 154
          Width = 129
          Height = 23
          DropDownWidth = 500
          Color = clInfoBk
          DataField = 'CODLOC'
          DataSource = DM.dsItens
          FieldsDelimiter = '|'
          LookupField = 'CODLOC'
          LookupDisplay = 'CODLOC;NOME'
          LookupSource = dtsTprdLoc
          TabOrder = 11
          Visible = False
          OnEnter = JvDBLookupCombo3Enter
        end
        object JvDBLookupCombo4: TJvDBLookupCombo
          Left = 432
          Top = 154
          Width = 273
          Height = 23
          DropDownWidth = 500
          Color = clInfoBk
          DataField = 'CODLOC'
          DataSource = DM.dsItens
          FieldsDelimiter = '|'
          LookupField = 'CODLOC'
          LookupDisplay = 'CODLOC;NOME'
          LookupDisplayIndex = 1
          LookupSource = dtsTprdLoc
          TabOrder = 12
          Visible = False
          OnEnter = JvDBLookupCombo4Enter
        end
        object lcbnomecalc: TJvDBLookupCombo
          Left = 142
          Top = 53
          Width = 571
          Height = 23
          DropDownWidth = 500
          Color = clInfoBk
          DataField = 'IDPRD'
          DataSource = DM.dsItens
          FieldsDelimiter = '|'
          LookupField = 'IDPRD'
          LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
          LookupDisplayIndex = 1
          LookupSource = dscalc
          TabOrder = 13
          Visible = False
          OnChange = lcbnomecalcChange
          OnEnter = lcbnomecalcEnter
        end
        object lcbCalcrio: TJvDBLookupCombo
          Left = 8
          Top = 53
          Width = 129
          Height = 23
          DropDownWidth = 500
          Color = clInfoBk
          DataField = 'IDPRD'
          DataSource = DM.dsItens
          FieldsDelimiter = '|'
          LookupField = 'IDPRD'
          LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
          LookupSource = dscalc
          TabOrder = 14
          TabStop = False
          Visible = False
          OnChange = lcbCalcrioChange
          OnEnter = lcbCalcrioEnter
        end
        object DBEdit1: TDBEdit
          Left = 288
          Top = 108
          Width = 97
          Height = 21
          Color = clBtnFace
          DataField = 'VROP1'
          DataSource = DM.dsItens
          TabOrder = 6
          OnChange = DBEdit1Change
        end
        object DBEdit2: TDBEdit
          Left = 523
          Top = 108
          Width = 97
          Height = 21
          Color = clBtnFace
          DataField = 'VROP2'
          DataSource = DM.dsItens
          TabOrder = 15
          Visible = False
        end
      end
      object tsHistorico: TTabSheet
        Caption = 'Hist'#243'rico'
        ImageIndex = 1
        TabVisible = False
        object dbHistorico: TDBMemo
          Left = 0
          Top = 0
          Width = 704
          Height = 265
          Align = alClient
          DataField = 'HISTORICO'
          TabOrder = 0
        end
      end
    end
  end
  object Panel1: TAdvDockPanel
    Left = 0
    Top = 358
    Width = 768
    Height = 43
    Align = daBottom
    MinimumSize = 3
    LockHeight = False
    Persistence.Location = plRegistry
    Persistence.Enabled = False
    ToolBarStyler = fMain.AdvToolBarOfficeStyler1
    UseRunTimeHeight = False
    Version = '3.1.9.0'
    object AdvToolBar2: TAdvToolBar
      Left = 124
      Top = 1
      Width = 429
      Height = 27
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
        Width = 81
        Height = 23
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
        Left = 83
        Top = 2
        Width = 83
        Height = 23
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
        TabStop = True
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
        Left = 249
        Top = 2
        Width = 82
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
        OnClick = btokClick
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
        Left = 166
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
        Left = 331
        Top = 2
        Width = 84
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
  end
  object dsProduto: TDataSource
    DataSet = qProduto
    Left = 520
    Top = 72
  end
  object qProduto: TQuery
    AfterOpen = qProdutoAfterOpen
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT DISTINCT * FROM( SELECT TP.IDPRD, TP.CODIGOPRD, TP.NOMEFA' +
        'NTASIA + '#39' - '#39' + TP2.NOMEFANTASIA + '#39' - '#39' + cast( IDX1.UNITARIO ' +
        'as varchar ) NOMEFANTASIA  , IDX1.IDPRD2 + '#39'-'#39' + cast( IDX1.UNIT' +
        'ARIO as varchar ) IDPRD2, IDX1.UNITARIO PRECO1, TP.CODUNDCONTROL' +
        'E,'
      'TP.CODMOEPRECO1'
      
        'FROM CRMCLIENTEDEPARAPRODUTO CP, CRMDEPARAPRODUTO PP, TPRD TP, T' +
        'PRD TP2, CRMINDEX IDX, CRMITMINDEX IDX1'
      'WHERE CP.CODCOLIGADA = PP.CODCOLIGADA'
      'AND CP.IDCLIENTEDEPARA = PP.IDCLIENTEDEPARA'
      'AND TP.CODCOLIGADA = PP.CODCOLIGADA'
      'AND TP.CODIGOPRD = PP.CODIGOPRDPARA'
      'AND TP2.CODCOLIGADA = PP.CODCOLIGADA'
      'AND TP2.CODIGOPRD = PP.CODIGOPRDDE'
      'AND IDX.CODCOLIGADA = IDX1.CODCOLIGADA'
      
        'AND IDX1.IDPRD2 = cast(TP.IDPRD as Varchar ) + '#39'-'#39'+ cast( TP2.ID' +
        'PRD as varchar )'
      'AND IDX.IDINDEX = IDX1.IDINDEX'
      'AND TP.CODCOLIGADA = :CODCOLIGADA'
      'AND IDX.CODCFO = CP.CODCFO'
      'AND CP.CODCFO = :CODCFO ) X'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 552
    Top = 80
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptUnknown
        Value = ''
      end>
    object qProdutoIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object qProdutoCODIGOPRD: TStringField
      DisplayWidth = 10
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qProdutoNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 203
    end
    object qProdutoIDPRD2: TStringField
      FieldName = 'IDPRD2'
      FixedChar = True
      Size = 30
    end
    object qProdutoPRECO1: TFloatField
      FieldName = 'PRECO1'
    end
    object qProdutoCODUNDCONTROLE: TStringField
      FieldName = 'CODUNDCONTROLE'
      FixedChar = True
      Size = 5
    end
    object qProdutoCODMOEPRECO1: TStringField
      FieldName = 'CODMOEPRECO1'
      FixedChar = True
      Size = 10
    end
  end
  object qNat: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDNAT, CODNAT, NOME FROM DNATUREZA'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      'AND ATIVO = 1'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 576
    Top = 69
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qNatCODNAT: TStringField
      DisplayWidth = 9
      FieldName = 'CODNAT'
      Origin = 'BD.DNATUREZA.CODNAT'
      FixedChar = True
    end
    object qNatNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.DNATUREZA.NOME'
      FixedChar = True
      Size = 50
    end
    object qNatIDNAT: TIntegerField
      FieldName = 'IDNAT'
      Origin = 'BD.DNATUREZA.IDNAT'
    end
  end
  object dsNat: TDataSource
    DataSet = qNat
    Left = 472
    Top = 53
  end
  object qryTprdLoc: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODLOC, NOME'
      'FROM TLOC'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      'AND CODFILIAL = :CODFILIAL'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 624
    Top = 32
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftString
        Name = 'CODFILIAL'
        ParamType = ptUnknown
        Value = ''
      end>
    object qryTprdLocCODLOC: TStringField
      FieldName = 'CODLOC'
      Origin = 'BD.TLOC.CODLOC'
      FixedChar = True
      Size = 15
    end
    object qryTprdLocNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.TLOC.NOME'
      FixedChar = True
      Size = 40
    end
  end
  object dtsTprdLoc: TDataSource
    DataSet = qryTprdLoc
    Left = 592
    Top = 32
  end
  object qIndice: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODINDICE, DESCRICAO'
      'FROM CRMINDICE'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 560
    Top = 32
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qIndiceCODINDICE: TStringField
      FieldName = 'CODINDICE'
      Origin = 'BD.CRMINDICE.CODINDICE'
      FixedChar = True
      Size = 10
    end
    object qIndiceDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMINDICE.DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
  object dsIndice: TDataSource
    DataSet = qIndice
    Left = 528
    Top = 32
  end
  object qcalc: TQuery
    AfterOpen = qProdutoAfterOpen
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT CODCOLIGADA, CONTROLADOPORLOTE, IDPRD,CODIGOPRD,CODIGOAUX' +
        'ILIAR CODIGOREDUZIDO, NOMEFANTASIA, PRECO1, NUMEROCCF, CODTB3FAT' +
        ','
      
        '(SELECT ALIQUOTA FROM TTRBPRD A WHERE A.CODCOLIGADA = TPRD.CODCO' +
        'LIGADA AND A.IDPRD = TPRD.IDPRD AND CODTRB = '#39'IPI'#39') ALIQUOTA,'
      'CODMOEPRECO1, CODUNDCONTROLE, CODTB1FAT'
      'FROM TPRD'
      'WHERE CODCOLIGADA = :P_CODCOLIGADA'
      '      AND INATIVO <> 1'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 616
    Top = 152
    ParamData = <
      item
        DataType = ftString
        Name = 'P_CODCOLIGADA'
        ParamType = ptUnknown
        Value = ''
      end>
    object qcalcCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object qcalcCONTROLADOPORLOTE: TIntegerField
      FieldName = 'CONTROLADOPORLOTE'
    end
    object qcalcIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object qcalcCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qcalcCODIGOREDUZIDO: TStringField
      FieldName = 'CODIGOREDUZIDO'
      FixedChar = True
    end
    object qcalcNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
    object qcalcPRECO1: TFloatField
      FieldName = 'PRECO1'
    end
    object qcalcNUMEROCCF: TStringField
      FieldName = 'NUMEROCCF'
      FixedChar = True
      Size = 14
    end
    object qcalcCODTB3FAT: TStringField
      FieldName = 'CODTB3FAT'
      FixedChar = True
      Size = 10
    end
    object qcalcALIQUOTA: TFloatField
      FieldName = 'ALIQUOTA'
    end
    object qcalcCODMOEPRECO1: TStringField
      FieldName = 'CODMOEPRECO1'
      FixedChar = True
      Size = 10
    end
    object qcalcCODUNDCONTROLE: TStringField
      FieldName = 'CODUNDCONTROLE'
      FixedChar = True
      Size = 5
    end
    object qcalcCODTB1FAT: TStringField
      FieldName = 'CODTB1FAT'
      FixedChar = True
      Size = 10
    end
  end
  object dscalc: TDataSource
    DataSet = qcalc
    Left = 584
    Top = 144
  end
end
