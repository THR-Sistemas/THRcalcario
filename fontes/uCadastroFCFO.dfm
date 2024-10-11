object fCadastroFCFO: TfCadastroFCFO
  Left = 186
  Top = 96
  Width = 721
  Height = 490
  BorderIcons = []
  Caption = ' [F00042] - Cadastro de Clientes / Fornecedores'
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
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pCheque: TPanel
    Left = 0
    Top = 0
    Width = 713
    Height = 413
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    object PageControl1: TPageControl
      Left = 2
      Top = 2
      Width = 709
      Height = 409
      ActivePage = tsIdentificacao
      Align = alClient
      MultiLine = True
      ScrollOpposite = True
      TabOrder = 0
      OnChange = PageControl1Change
      object tsIdentificacao: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object Label1: TLabel
          Left = 8
          Top = 10
          Width = 33
          Height = 13
          Caption = 'C'#243'digo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object Label10: TLabel
          Left = 8
          Top = 95
          Width = 71
          Height = 13
          Caption = 'Nome Fantasia'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object Label4: TLabel
          Left = 8
          Top = 330
          Width = 136
          Height = 13
          Caption = 'Tipo de Cliente / Fornecedor'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object Label12: TLabel
          Left = 8
          Top = 135
          Width = 28
          Height = 13
          Caption = 'Nome'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object Label13: TLabel
          Left = 8
          Top = 52
          Width = 58
          Height = 13
          Caption = 'CPF / CNPJ'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object Label14: TLabel
          Left = 137
          Top = 233
          Width = 17
          Height = 13
          Caption = 'CEI'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object Label15: TLabel
          Left = 137
          Top = 185
          Width = 87
          Height = 13
          Caption = 'Inscri'#231#227'o Estadual'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object Label16: TLabel
          Left = 279
          Top = 233
          Width = 91
          Height = 13
          Caption = 'Inscri'#231#227'o Municipal'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object lbultimo: TLabel
          Left = 453
          Top = 8
          Width = 89
          Height = 13
          Alignment = taRightJustify
          Caption = #218'ltimo Fornecedor:'
        end
        object lbcliente: TLabel
          Left = 475
          Top = 27
          Width = 67
          Height = 13
          Alignment = taRightJustify
          Caption = #218'ltimo Cliente:'
        end
        object lbNumUltiF: TLabel
          Left = 560
          Top = 8
          Width = 62
          Height = 13
          Caption = 'lbNumUltiF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbUltinCl: TLabel
          Left = 560
          Top = 27
          Width = 48
          Height = 13
          Caption = 'lbUltinCl'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label66: TLabel
          Left = 220
          Top = 330
          Width = 95
          Height = 13
          Caption = 'Classifica'#231#227'o Delphi'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object Label67: TLabel
          Left = 137
          Top = 280
          Width = 80
          Height = 13
          Caption = 'Tipo Contribuinte'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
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
          Color = clInfoBk
          DataField = 'CODCFO'
          DataSource = DM.dsFCFO
          TabOrder = 0
          OnChange = dbIdentificadorChange
          OnMouseMove = dbIdentificadorMouseMove
        end
        object dbNomeFantasia: TDBEdit
          Left = 8
          Top = 110
          Width = 412
          Height = 21
          Hint = 'Observa'#231#227'o'
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NOMEFANTASIA'
          DataSource = DM.dsFCFO
          TabOrder = 2
          OnChange = dbIdentificadorChange
          OnExit = dbNomeFantasiaExit
          OnMouseMove = dbIdentificadorMouseMove
        end
        object lcbTipo: TJvDBLookupCombo
          Left = 8
          Top = 344
          Width = 54
          Height = 21
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clInfoBk
          DataField = 'CODTCF'
          DataSource = DM.dsFCFO
          FieldsDelimiter = '|'
          LookupField = 'CODTCF'
          LookupDisplay = 'CODTCF;DESCRICAO'
          LookupSource = dsTra
          TabOrder = 11
          OnChange = dbIdentificadorChange
          OnMouseMove = lcbTipoMouseMove
        end
        object lcbTipoDesc: TJvDBLookupCombo
          Left = 63
          Top = 344
          Width = 151
          Height = 21
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clInfoBk
          DataField = 'CODTCF'
          DataSource = DM.dsFCFO
          FieldsDelimiter = '|'
          LookupField = 'CODTCF'
          LookupDisplay = 'CODTCF;DESCRICAO'
          LookupDisplayIndex = 1
          LookupSource = dsTra
          TabOrder = 12
          OnChange = dbIdentificadorChange
          OnEnter = lcbTipoDescEnter
          OnMouseMove = lcbTipoMouseMove
        end
        object cbGlobal: TDBCheckBox
          Left = 617
          Top = 349
          Width = 67
          Height = 17
          Caption = 'Global'
          DataField = 'CODCOLIGADA'
          DataSource = DM.dsFCFO
          ReadOnly = True
          TabOrder = 1
          ValueChecked = '0'
          ValueUnchecked = '1'
        end
        object dbNome: TDBEdit
          Left = 8
          Top = 150
          Width = 412
          Height = 21
          Hint = 'Observa'#231#227'o'
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'NOME'
          DataSource = DM.dsFCFO
          TabOrder = 3
          OnChange = dbIdentificadorChange
          OnMouseMove = dbIdentificadorMouseMove
        end
        object rgClassificacao: TDBRadioGroup
          Left = 8
          Top = 181
          Width = 113
          Height = 140
          Caption = 'Classifica'#231#227'o'
          DataField = 'PAGREC'
          DataSource = DM.dsFCFO
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Items.Strings = (
            'Cliente '
            'Fornecedor'
            'Ambos')
          ParentFont = False
          TabOrder = 4
          Values.Strings = (
            '1'
            '2'
            '3')
          OnChange = rgClassificacaoChange
        end
        object rgCategoria: TDBRadioGroup
          Left = 114
          Top = 14
          Width = 185
          Height = 36
          Caption = 'Tipo Pessoa'
          Columns = 2
          DataField = 'PESSOAFISOUJUR'
          DataSource = DM.dsFCFO
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Items.Strings = (
            'F'#237'sica'
            'Jur'#237'dica')
          ParentFont = False
          TabOrder = 5
          Values.Strings = (
            'F'
            'J')
          OnClick = rgCategoriaClick
        end
        object dbCPFCGC: TDBEdit
          Left = 8
          Top = 67
          Width = 193
          Height = 21
          Hint = 'Observa'#231#227'o'
          CharCase = ecUpperCase
          Color = clInfoBk
          DataField = 'CGCCFO'
          DataSource = DM.dsFCFO
          TabOrder = 6
          OnChange = dbIdentificadorChange
          OnExit = dbCPFCGCExit
          OnMouseMove = dbIdentificadorMouseMove
        end
        object dbCEI: TDBEdit
          Left = 137
          Top = 248
          Width = 137
          Height = 21
          Hint = 'Observa'#231#227'o'
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'CEI'
          DataSource = DM.dsFCFO
          TabOrder = 7
          OnChange = dbIdentificadorChange
          OnMouseMove = dbIdentificadorMouseMove
        end
        object dbIE: TDBEdit
          Left = 137
          Top = 200
          Width = 280
          Height = 21
          Hint = 'Observa'#231#227'o'
          CharCase = ecUpperCase
          DataField = 'INSCRESTADUAL'
          DataSource = DM.dsFCFO
          TabOrder = 8
          OnChange = dbIdentificadorChange
          OnMouseMove = dbIdentificadorMouseMove
        end
        object dbIM: TDBEdit
          Left = 279
          Top = 248
          Width = 136
          Height = 21
          Hint = 'Observa'#231#227'o'
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'INSCRMUNICIPAL'
          DataSource = DM.dsFCFO
          TabOrder = 9
          OnChange = dbIdentificadorChange
          OnMouseMove = dbIdentificadorMouseMove
        end
        object Panel1: TPanel
          Left = 416
          Top = 48
          Width = 265
          Height = 293
          BevelOuter = bvNone
          TabOrder = 15
          Visible = False
          object Label76: TLabel
            Left = 16
            Top = -1
            Width = 97
            Height = 13
            Caption = 'Data de Nascimento'
          end
          object Label77: TLabel
            Left = 16
            Top = 39
            Width = 55
            Height = 13
            Caption = 'Estado Civil'
          end
          object Label85: TLabel
            Left = 16
            Top = 199
            Width = 104
            Height = 13
            Caption = 'N'#250'mero Dependentes'
          end
          object dbDataNascv: TJvDBDateEdit
            Left = 16
            Top = 15
            Width = 121
            Height = 21
            DataField = 'DTNASCIMENTO'
            DataSource = DM.dsFCFO
            TabOrder = 0
          end
          object DBLookupComboBox1: TDBLookupComboBox
            Left = 16
            Top = 58
            Width = 145
            Height = 21
            DataField = 'ESTADOCIVIL'
            DataSource = DM.dsFCFO
            KeyField = 'CODINTERNO'
            ListField = 'DESCRICAO'
            ListSource = dsEstadoCivil
            TabOrder = 1
          end
          object GroupBox7: TGroupBox
            Left = 16
            Top = 87
            Width = 233
            Height = 105
            Caption = 'Identidade'
            TabOrder = 2
            object Label82: TLabel
              Left = 8
              Top = 16
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
            end
            object Label83: TLabel
              Left = 128
              Top = 16
              Width = 68
              Height = 13
              Caption = 'Org'#227'o Emissor'
            end
            object Label84: TLabel
              Left = 8
              Top = 56
              Width = 72
              Height = 13
              Caption = 'Estado Emissor'
            end
            object dbCedIdent: TDBEdit
              Left = 8
              Top = 32
              Width = 113
              Height = 21
              DataField = 'CIDENTIDADE'
              DataSource = DM.dsFCFO
              TabOrder = 0
            end
            object dbOEmiss: TDBEdit
              Left = 128
              Top = 32
              Width = 91
              Height = 21
              DataField = 'CI_ORGAO'
              DataSource = DM.dsFCFO
              TabOrder = 1
            end
            object dbEsEmi: TDBEdit
              Left = 8
              Top = 72
              Width = 49
              Height = 21
              DataField = 'CI_UF'
              DataSource = DM.dsFCFO
              TabOrder = 2
            end
            object lcbEmissor: TDBLookupComboBox
              Left = 64
              Top = 72
              Width = 155
              Height = 21
              DataField = 'CI_UF'
              DataSource = DM.dsFCFO
              KeyField = 'CODETD'
              ListField = 'NOME'
              ListSource = dsETD
              TabOrder = 3
            end
          end
          object dbNumDep: TDBEdit
            Left = 16
            Top = 215
            Width = 49
            Height = 21
            DataField = 'NUMDEPENDENTES'
            DataSource = DM.dsFCFO
            TabOrder = 3
          end
          object DBRadioGroup1: TDBRadioGroup
            Left = 16
            Top = 245
            Width = 233
            Height = 43
            Caption = 'Nacionalidade'
            Columns = 2
            DataField = 'NACIONALIDADE'
            DataSource = DM.dsFCFO
            Items.Strings = (
              'Brasileira'
              'Estrangeira')
            TabOrder = 4
            Values.Strings = (
              '0'
              '1')
          end
        end
        object lcbCLC1: TJvDBLookupCombo
          Left = 220
          Top = 344
          Width = 44
          Height = 21
          DropDownWidth = 500
          Color = clInfoBk
          DataField = 'CLICLC'
          DataSource = dsfcfoCompl
          FieldsDelimiter = '|'
          LookupField = 'CODCLIENTE'
          LookupDisplay = 'CODCLIENTE'
          LookupSource = dsCLC
          TabOrder = 13
          OnChange = lcbCLC1Change
        end
        object lcbCLC2: TJvDBLookupCombo
          Left = 264
          Top = 344
          Width = 154
          Height = 21
          DropDownWidth = 500
          Color = clInfoBk
          DataField = 'CLICLC'
          DataSource = dsfcfoCompl
          FieldsDelimiter = '|'
          LookupField = 'CODCLIENTE'
          LookupDisplay = 'DESCRICAO'
          LookupSource = dsCLC
          TabOrder = 14
          OnChange = lcbCLC2Change
        end
        object cbAtivo: TDBCheckBox
          Left = 448
          Top = 349
          Width = 53
          Height = 17
          Caption = 'Ativo'
          DataField = 'ATIVO'
          DataSource = DM.dsFCFO
          TabOrder = 16
          ValueChecked = '1'
          ValueUnchecked = '0'
        end
        object cbBloqueado: TDBCheckBox
          Left = 521
          Top = 349
          Width = 80
          Height = 17
          Caption = 'Bloqueado'
          DataField = 'CFOIMOB'
          DataSource = DM.dsFCFO
          TabOrder = 17
          ValueChecked = '1'
          ValueUnchecked = '0'
        end
        object dbcContribuinte: TJvDBComboBox
          Left = 137
          Top = 295
          Width = 280
          Height = 21
          DataField = 'CONTRIBUINTE'
          DataSource = DM.dsFCFO
          ItemHeight = 13
          Items.Strings = (
            'N'#195'O CONTRIBUINTE'
            'CONTRIBUINTE'
            'ISENTO')
          TabOrder = 10
          Values.Strings = (
            '0'
            '1'
            '2')
          ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
          ListSettings.OutfilteredValueFont.Color = clRed
          ListSettings.OutfilteredValueFont.Height = -11
          ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
          ListSettings.OutfilteredValueFont.Style = []
        end
      end
      object tsEndereco: TTabSheet
        Caption = 'Endere'#231'o'
        ImageIndex = 1
        object PageControl2: TPageControl
          Left = 0
          Top = 0
          Width = 701
          Height = 381
          ActivePage = tsPrincipal
          Align = alClient
          MultiLine = True
          TabOrder = 0
          TabPosition = tpBottom
          object tsPrincipal: TTabSheet
            Caption = 'Principal'
            object Label5: TLabel
              Left = 0
              Top = 8
              Width = 33
              Height = 13
              Caption = '&1. CEP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label18: TLabel
              Left = 0
              Top = 48
              Width = 76
              Height = 13
              Caption = '&5. Complemento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label17: TLabel
              Left = 96
              Top = 9
              Width = 56
              Height = 13
              Caption = '&2. Tipo Rua'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label6: TLabel
              Left = 190
              Top = 8
              Width = 32
              Height = 13
              Caption = '&3. Rua'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label19: TLabel
              Left = 192
              Top = 49
              Width = 63
              Height = 13
              Caption = '&6. Tipo Bairro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label20: TLabel
              Left = 286
              Top = 48
              Width = 39
              Height = 13
              Caption = '&7. Bairro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label22: TLabel
              Left = 486
              Top = 48
              Width = 34
              Height = 13
              Caption = '&8. Pa'#237's'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label8: TLabel
              Left = 534
              Top = 8
              Width = 49
              Height = 13
              Caption = '&4. N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object sbCopia: TSpeedButton
              Left = 632
              Top = 24
              Width = 23
              Height = 22
              Flat = True
              Glyph.Data = {
                02030000424D0203000000000000360100002800000013000000170000000100
                080000000000CC010000C30E0000C30E000040000000000000001C3404002434
                1C00242424001C3C0400243C0C00244404002C5C04003C5C240044543C005C5C
                54005C5C5C00646464006C6C6C0054743C007474740044840400747C74007C7C
                7C0084848400449404006C8C540054AC0400000000008C8C8C008C948C009494
                94009C9C9C00A4A4A400ACACAC00B4B4B4006CD404006CDC040074F404007CFC
                040084FC0C0084FC14007CDC24008CFC1C008CFC240094FC240094EC3C0094FC
                2C009CFC3C0094D45C009CF44C009CFC4400A4FC4C00A4FC5400ACFC6400B4FC
                6C00B4F47400BCF48400BCFC7C00B4C4A400ACCC9400BCCCAC00BCC4B400BCCC
                B400B4E48C00BCE49400BCDCA400C4F49400C4FC8C00C0C0C0003F3F3F3F3F3F
                191717193F3F3F3F3F3F3F3F3F003F3F3F3F3F1712111112193F3F3F3F3F3F3F
                3F003F3F3F3F19120E0C0C0E123F3F3F3F3F3F3F3F003F3F3F3F120E0C0B0B0C
                11173F3F3F3F3F3F3F003F3F3F17110C0B0A0A0B0E123F3F3F3F3F3F3F003F3F
                3F12140702010B0B0C11173F3F3F3F3F3F003F3F3F181E1E0F03100C0C0E1219
                3F3F3F3F3F003F3F3F2422231F06080C0C0C11173F3F3F3F3F003F3F2B212223
                221305170C0C0E11173F3F3F3F003F3521222323231E06090E0C0C0E12193F3F
                3F003F2B2223272726221304180E0C0C0E123F3F3F003F2926252A2F2F261F06
                08110E0C0E11173F3F0038302D232C39332E23150311110E0C0E11173F003F39
                2E28383F37312A220F0117110E0E0E1219003F3F373F3F3F3F3A30261E060917
                110E0E1117003F3F3F3F3F3F3F3F322E2315030C1712111217003F3F3F3F3F3F
                3F3F37342D2313001819171719003F3F3F3F3F3F3F3F3F3B342E231300193F3F
                3F003F3F3F3F3F3F3F3F3F3F3C3330230F011D3F3F003F3F3F3F3F3F3F3F3F3F
                3F393E31250F0D3F3F003F3F3F3F3F3F3F3F3F3F3F3F383D312320353F003F3F
                3F3F3F3F3F3F3F3F3F3F3F3F3C2A23363F003F3F3F3F3F3F3F3F3F3F3F3F3F3F
                3F3F373F3F00}
              Transparent = False
              OnClick = sbCopiaClick
            end
            object Label2: TLabel
              Left = 1
              Top = 88
              Width = 45
              Height = 13
              Caption = '&9. Estado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label3: TLabel
              Left = 193
              Top = 88
              Width = 90
              Height = 13
              Caption = '&10. C'#243'd. Munic'#237'pio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label7: TLabel
              Left = 384
              Top = 88
              Width = 76
              Height = 13
              Caption = '&11. Caixa Postal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label9: TLabel
              Left = 472
              Top = 88
              Width = 82
              Height = 13
              Caption = '&12. Cep C. Postal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object dbCEP: TDBEdit
              Left = 0
              Top = 23
              Width = 89
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'CEP'
              DataSource = DM.dsFCFO
              TabOrder = 0
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object dbComplemento: TDBEdit
              Left = 0
              Top = 63
              Width = 185
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clWhite
              DataField = 'COMPLEMENTO'
              DataSource = DM.dsFCFO
              TabOrder = 4
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object lcbTipoRua: TJvDBLookupCombo
              Left = 96
              Top = 23
              Width = 89
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clInfoBk
              DataField = 'TIPORUA'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODIGO'
              LookupDisplay = 'DESCRICAO'
              LookupSource = dsRua
              TabOrder = 1
              OnMouseMove = lcbTipoMouseMove
            end
            object dbRua: TDBEdit
              Left = 190
              Top = 23
              Width = 339
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'RUA'
              DataSource = DM.dsFCFO
              TabOrder = 2
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object lcbTipoBairro: TJvDBLookupCombo
              Left = 192
              Top = 63
              Width = 89
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clInfoBk
              DataField = 'TIPOBAIRRO'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODIGO'
              LookupDisplay = 'DESCRICAO'
              LookupSource = dsBairro
              TabOrder = 5
              OnMouseMove = lcbTipoMouseMove
            end
            object dbBairro: TDBEdit
              Left = 286
              Top = 63
              Width = 195
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'BAIRRO'
              DataSource = DM.dsFCFO
              TabOrder = 6
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object dbPais: TDBEdit
              Left = 486
              Top = 63
              Width = 43
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clInfoBk
              DataField = 'IDPAIS'
              DataSource = DM.dsFCFO
              TabOrder = 7
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object dbNum: TDBEdit
              Left = 534
              Top = 23
              Width = 59
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clInfoBk
              DataField = 'NUMERO'
              DataSource = DM.dsFCFO
              TabOrder = 3
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object dbEtd: TDBEdit
              Left = 1
              Top = 103
              Width = 43
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'CODETD'
              DataSource = DM.dsFCFO
              TabOrder = 9
              OnEnter = dbEtdEnter
              OnExit = dbEtdExit
              OnMouseMove = dbIdentificadorMouseMove
            end
            object lcbEtd: TJvDBLookupCombo
              Left = 48
              Top = 103
              Width = 137
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clInfoBk
              DataField = 'CODETD'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODETD'
              LookupDisplay = 'NOME'
              LookupSource = dsETD
              TabOrder = 10
              OnChange = lcbEtdChange
              OnEnter = lcbEtdEnter
              OnExit = lcbEtdExit
              OnMouseMove = lcbTipoMouseMove
            end
            object dbCodMun: TDBEdit
              Left = 193
              Top = 103
              Width = 43
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clInfoBk
              DataField = 'CODMUNICIPIO'
              DataSource = DM.dsFCFO
              TabOrder = 11
              OnEnter = dbCodMunEnter
              OnMouseMove = dbIdentificadorMouseMove
            end
            object LcbCodMun: TJvDBLookupCombo
              Left = 240
              Top = 103
              Width = 137
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clInfoBk
              DataField = 'CODMUNICIPIO'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODMUNICIPIO'
              LookupDisplay = 'NOMEMUNICIPIO;CODETDMUNICIPIO'
              LookupSource = dsCidade
              TabOrder = 12
              OnChange = LcbCodMunChange
              OnEnter = LcbCodMunEnter
              OnMouseMove = lcbTipoMouseMove
            end
            object dbCP: TDBEdit
              Left = 384
              Top = 103
              Width = 81
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clWhite
              DataField = 'CAIXAPOSTAL'
              DataSource = DM.dsFCFO
              TabOrder = 13
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object dbCEPCP: TDBEdit
              Left = 472
              Top = 103
              Width = 81
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clWhite
              DataField = 'CEPCAIXAPOSTAL'
              DataSource = DM.dsFCFO
              TabOrder = 14
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object Fones: TGroupBox
              Left = 0
              Top = 144
              Width = 337
              Height = 177
              Caption = ' &13. Telefones'
              TabOrder = 15
              object Label11: TLabel
                Left = 8
                Top = 24
                Width = 54
                Height = 13
                Caption = '&1. Telefone'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object Label21: TLabel
                Left = 152
                Top = 24
                Width = 44
                Height = 13
                Caption = '&2. Celular'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object Label23: TLabel
                Left = 8
                Top = 88
                Width = 29
                Height = 13
                Caption = '&3. Fax'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object dbTelefone: TDBEdit
                Left = 8
                Top = 39
                Width = 137
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'TELEFONE'
                DataSource = DM.dsFCFO
                TabOrder = 0
                OnChange = dbIdentificadorChange
                OnEnter = dbTelefoneEnter
                OnMouseMove = dbIdentificadorMouseMove
              end
              object dbCelular: TDBEdit
                Left = 152
                Top = 39
                Width = 137
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'TELEX'
                DataSource = DM.dsFCFO
                TabOrder = 1
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
              object bdFax: TDBEdit
                Left = 8
                Top = 103
                Width = 137
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'FAX'
                DataSource = DM.dsFCFO
                TabOrder = 2
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
              object DBCheckBox1: TDBCheckBox
                Left = 152
                Top = 104
                Width = 97
                Height = 17
                Caption = '&4. Fax Dedicado'
                DataField = 'FAXDEDICADO'
                DataSource = DM.dsFCFO
                TabOrder = 3
                ValueChecked = '1'
                ValueUnchecked = '0'
              end
            end
            object eletronico: TGroupBox
              Left = 344
              Top = 144
              Width = 337
              Height = 177
              TabOrder = 16
              object Label24: TLabel
                Left = 8
                Top = 24
                Width = 134
                Height = 13
                Caption = '&5. E-mail para envio da NF-e'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object Label25: TLabel
                Left = 8
                Top = 72
                Width = 49
                Height = 13
                Caption = '&6. Contato'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object dbEmail: TDBEdit
                Left = 8
                Top = 39
                Width = 313
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecLowerCase
                Color = clInfoBk
                DataField = 'EMAIL'
                DataSource = DM.dsFCFO
                TabOrder = 0
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
              object dbContato: TDBEdit
                Left = 8
                Top = 87
                Width = 313
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecUpperCase
                Color = clWhite
                DataField = 'CONTATO'
                DataSource = DM.dsFCFO
                TabOrder = 1
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
            end
            object lcbPais: TJvDBLookupCombo
              Left = 536
              Top = 63
              Width = 137
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clInfoBk
              DataField = 'IDPAIS'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'IDPAIS'
              LookupDisplay = 'DESCRICAO'
              LookupSource = dsPais
              TabOrder = 8
              OnChange = lcbPaisChange
              OnMouseMove = lcbTipoMouseMove
            end
          end
          object tsPagamento: TTabSheet
            Caption = 'Pagamento'
            ImageIndex = 1
            object Label26: TLabel
              Left = 0
              Top = 8
              Width = 33
              Height = 13
              Caption = '&1. CEP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label27: TLabel
              Left = 96
              Top = 9
              Width = 56
              Height = 13
              Caption = '&2. Tipo Rua'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label28: TLabel
              Left = 190
              Top = 8
              Width = 32
              Height = 13
              Caption = '&3. Rua'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label29: TLabel
              Left = 534
              Top = 8
              Width = 49
              Height = 13
              Caption = '&4. N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label30: TLabel
              Left = 486
              Top = 48
              Width = 106
              Height = 13
              Caption = '&8. Pa'#237's de Pagamento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label31: TLabel
              Left = 286
              Top = 48
              Width = 39
              Height = 13
              Caption = '&7. Bairro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label32: TLabel
              Left = 192
              Top = 49
              Width = 63
              Height = 13
              Caption = '&6. Tipo Bairro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label33: TLabel
              Left = 0
              Top = 48
              Width = 76
              Height = 13
              Caption = '&5. Complemento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label34: TLabel
              Left = 1
              Top = 88
              Width = 45
              Height = 13
              Caption = '&9. Estado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label35: TLabel
              Left = 193
              Top = 88
              Width = 90
              Height = 13
              Caption = '&10. C'#243'd. Munic'#237'pio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label36: TLabel
              Left = 384
              Top = 88
              Width = 76
              Height = 13
              Caption = '&11. Caixa Postal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object dbCepPag: TDBEdit
              Left = 0
              Top = 23
              Width = 89
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'CEPPGTO'
              DataSource = DM.dsFCFO
              TabOrder = 0
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object cbTipoRuaPag: TJvDBLookupCombo
              Left = 96
              Top = 23
              Width = 89
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'TIPORUAPGTO'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODIGO'
              LookupDisplay = 'DESCRICAO'
              LookupSource = dsRua
              TabOrder = 1
              OnMouseMove = lcbTipoMouseMove
            end
            object dbRuaPag: TDBEdit
              Left = 190
              Top = 23
              Width = 339
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clWhite
              DataField = 'RUAPGTO'
              DataSource = DM.dsFCFO
              TabOrder = 2
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object dbNumPag: TDBEdit
              Left = 534
              Top = 23
              Width = 59
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clWhite
              DataField = 'NUMEROPGTO'
              DataSource = DM.dsFCFO
              TabOrder = 3
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object lcbPaisPag: TJvDBLookupCombo
              Left = 536
              Top = 63
              Width = 137
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'IDPAISPGTO'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'IDPAIS'
              LookupDisplay = 'DESCRICAO'
              LookupSource = dsPais
              TabOrder = 8
              OnChange = lcbPaisPagChange
              OnMouseMove = lcbTipoMouseMove
            end
            object dbPaisPag: TDBEdit
              Left = 486
              Top = 63
              Width = 43
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'IDPAISPGTO'
              DataSource = DM.dsFCFO
              TabOrder = 7
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object dbBairroPag: TDBEdit
              Left = 286
              Top = 63
              Width = 195
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clWhite
              DataField = 'BAIRROPGTO'
              DataSource = DM.dsFCFO
              TabOrder = 6
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object cbTipoBairPag: TJvDBLookupCombo
              Left = 192
              Top = 63
              Width = 89
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'TIPOBAIRROPGTO'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODIGO'
              LookupDisplay = 'DESCRICAO'
              LookupSource = dsBairro
              TabOrder = 5
              OnChange = lcbCodCidadeChange
              OnMouseMove = lcbTipoMouseMove
            end
            object dbComplPag: TDBEdit
              Left = 0
              Top = 63
              Width = 185
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clWhite
              DataField = 'COMPLEMENTOPGTO'
              DataSource = DM.dsFCFO
              TabOrder = 4
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object dbEstPag: TDBEdit
              Left = 1
              Top = 103
              Width = 43
              Height = 21
              Hint = 'Observa'#231#227'o'
              CharCase = ecUpperCase
              Color = clWhite
              DataField = 'CODETDPGTO'
              DataSource = DM.dsFCFO
              TabOrder = 9
              OnEnter = dbEstPagEnter
              OnExit = dbEstPagExit
              OnMouseMove = dbIdentificadorMouseMove
            end
            object lcbEstPag: TJvDBLookupCombo
              Left = 48
              Top = 103
              Width = 137
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'CODETDPGTO'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODETD'
              LookupDisplay = 'NOME'
              LookupSource = dsETD
              TabOrder = 10
              OnChange = lcbEstPagChange
              OnEnter = lcbEstPagEnter
              OnExit = lcbEstPagExit
              OnMouseMove = lcbTipoMouseMove
            end
            object dbCodMunPag: TDBEdit
              Left = 193
              Top = 103
              Width = 43
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'CODMUNICIPIOPGTO'
              DataSource = DM.dsFCFO
              TabOrder = 11
              OnEnter = dbCodMunPagEnter
              OnMouseMove = dbIdentificadorMouseMove
            end
            object lcbMunPag: TJvDBLookupCombo
              Left = 240
              Top = 103
              Width = 137
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'CODMUNICIPIOPGTO'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODMUNICIPIO'
              LookupDisplay = 'NOMEMUNICIPIO;CODETDMUNICIPIO'
              LookupSource = dsCidade2
              TabOrder = 12
              OnChange = lcbCodCidadeChange
              OnEnter = lcbMunPagEnter
              OnMouseMove = lcbTipoMouseMove
            end
            object dbCPPag: TDBEdit
              Left = 384
              Top = 103
              Width = 81
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'CAIXAPOSTALPAGAMENTO'
              DataSource = DM.dsFCFO
              TabOrder = 13
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object GroupBox1: TGroupBox
              Left = 344
              Top = 144
              Width = 337
              Height = 177
              TabOrder = 15
              object Label38: TLabel
                Left = 8
                Top = 24
                Width = 40
                Height = 13
                Caption = '&3. E-mail'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object Label39: TLabel
                Left = 8
                Top = 72
                Width = 49
                Height = 13
                Caption = '&4. Contato'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object dbEmailPag: TDBEdit
                Left = 8
                Top = 39
                Width = 313
                Height = 21
                Hint = 'Observa'#231#227'o'
                CharCase = ecLowerCase
                DataField = 'EMAILPGTO'
                DataSource = DM.dsFCFO
                TabOrder = 0
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
              object dbContatoPag: TDBEdit
                Left = 8
                Top = 87
                Width = 313
                Height = 21
                Hint = 'Observa'#231#227'o'
                Color = clWhite
                DataField = 'CONTATOPGTO'
                DataSource = DM.dsFCFO
                TabOrder = 1
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
            end
            object GroupBox2: TGroupBox
              Left = 0
              Top = 144
              Width = 337
              Height = 177
              Caption = ' &12. Telefones'
              TabOrder = 14
              object Label40: TLabel
                Left = 8
                Top = 24
                Width = 54
                Height = 13
                Caption = '&1. Telefone'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object Label42: TLabel
                Left = 8
                Top = 88
                Width = 29
                Height = 13
                Caption = '&2. Fax'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object dbTelPag: TDBEdit
                Left = 8
                Top = 39
                Width = 137
                Height = 21
                Hint = 'Observa'#231#227'o'
                Color = clWhite
                DataField = 'TELEFONEPGTO'
                DataSource = DM.dsFCFO
                TabOrder = 0
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
              object dbFaxPag: TDBEdit
                Left = 8
                Top = 103
                Width = 137
                Height = 21
                Hint = 'Observa'#231#227'o'
                Color = clWhite
                DataField = 'FAXPGTO'
                DataSource = DM.dsFCFO
                TabOrder = 1
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
            end
          end
          object tsEntrega: TTabSheet
            Caption = 'Entrega'
            ImageIndex = 2
            object Label43: TLabel
              Left = 0
              Top = 8
              Width = 33
              Height = 13
              Caption = '&1. CEP'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label44: TLabel
              Left = 96
              Top = 9
              Width = 56
              Height = 13
              Caption = '&2. Tipo Rua'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label45: TLabel
              Left = 190
              Top = 8
              Width = 32
              Height = 13
              Caption = '&3. Rua'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label46: TLabel
              Left = 534
              Top = 8
              Width = 49
              Height = 13
              Caption = '&4. N'#250'mero'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label47: TLabel
              Left = 486
              Top = 48
              Width = 89
              Height = 13
              Caption = '&8. Pa'#237's de Entrega'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label48: TLabel
              Left = 286
              Top = 48
              Width = 39
              Height = 13
              Caption = '&7. Bairro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label49: TLabel
              Left = 192
              Top = 49
              Width = 63
              Height = 13
              Caption = '&6. Tipo Bairro'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label50: TLabel
              Left = 0
              Top = 48
              Width = 76
              Height = 13
              Caption = '&5. Complemento'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label51: TLabel
              Left = 1
              Top = 88
              Width = 45
              Height = 13
              Caption = '&9. Estado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label52: TLabel
              Left = 193
              Top = 88
              Width = 90
              Height = 13
              Caption = '&10. C'#243'd. Munic'#237'pio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object Label53: TLabel
              Left = 384
              Top = 88
              Width = 76
              Height = 13
              Caption = '&11. Caixa Postal'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              Transparent = False
            end
            object dbCepEntrega: TDBEdit
              Left = 0
              Top = 23
              Width = 89
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'CEPENTREGA'
              DataSource = DM.dsFCFO
              TabOrder = 0
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object cbTipoRuaEntrega: TJvDBLookupCombo
              Left = 96
              Top = 23
              Width = 89
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'TIPORUAENTREGA'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODIGO'
              LookupDisplay = 'DESCRICAO'
              LookupSource = dsRua
              TabOrder = 1
              OnMouseMove = lcbTipoMouseMove
            end
            object dbRuaentrega: TDBEdit
              Left = 190
              Top = 23
              Width = 339
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'RUAENTREGA'
              DataSource = DM.dsFCFO
              TabOrder = 2
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object dbNumEntrega: TDBEdit
              Left = 534
              Top = 23
              Width = 59
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'NUMEROENTREGA'
              DataSource = DM.dsFCFO
              TabOrder = 3
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object lcbPaisEntrega: TJvDBLookupCombo
              Left = 536
              Top = 63
              Width = 137
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'IDPAISENTREGA'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'IDPAIS'
              LookupDisplay = 'DESCRICAO'
              LookupSource = dsPais
              TabOrder = 8
              OnChange = lcbPaisEntregaChange
              OnMouseMove = lcbTipoMouseMove
            end
            object dbPaisEntrega: TDBEdit
              Left = 486
              Top = 63
              Width = 43
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'IDPAISENTREGA'
              DataSource = DM.dsFCFO
              TabOrder = 7
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object dbBairroEntrega: TDBEdit
              Left = 286
              Top = 63
              Width = 195
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'BAIRROENTREGA'
              DataSource = DM.dsFCFO
              TabOrder = 6
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object cbTipoBairroEntrega: TJvDBLookupCombo
              Left = 192
              Top = 63
              Width = 89
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'TIPOBAIRROENTREGA'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODIGO'
              LookupDisplay = 'DESCRICAO'
              LookupSource = dsBairro
              TabOrder = 5
              OnMouseMove = lcbTipoMouseMove
            end
            object dbComplEntrega: TDBEdit
              Left = 0
              Top = 63
              Width = 185
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'COMPLEMENTREGA'
              DataSource = DM.dsFCFO
              TabOrder = 4
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object dbEtdEntrega: TDBEdit
              Left = 1
              Top = 103
              Width = 43
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'CODETDENTREGA'
              DataSource = DM.dsFCFO
              TabOrder = 9
              OnEnter = dbEtdEntregaEnter
              OnExit = dbEtdEntregaExit
              OnMouseMove = dbIdentificadorMouseMove
            end
            object lcbEtdEntrega: TJvDBLookupCombo
              Left = 48
              Top = 103
              Width = 137
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'CODETDENTREGA'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODETD'
              LookupDisplay = 'NOME'
              LookupSource = dsETD
              TabOrder = 10
              OnChange = lcbEtdEntregaChange
              OnEnter = lcbEtdEntregaEnter
              OnExit = lcbEtdEntregaExit
              OnMouseMove = lcbTipoMouseMove
            end
            object dbMunEntrega: TDBEdit
              Left = 193
              Top = 103
              Width = 43
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'CODMUNICIPIOENTREGA'
              DataSource = DM.dsFCFO
              TabOrder = 11
              OnEnter = dbMunEntregaEnter
              OnMouseMove = dbIdentificadorMouseMove
            end
            object lcbMunEntrega: TJvDBLookupCombo
              Left = 240
              Top = 103
              Width = 137
              Height = 21
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'CODMUNICIPIOENTREGA'
              DataSource = DM.dsFCFO
              FieldsDelimiter = '|'
              LookupField = 'CODMUNICIPIO'
              LookupDisplay = 'NOMEMUNICIPIO;CODETDMUNICIPIO'
              LookupSource = dsCidade3
              TabOrder = 12
              OnChange = lcbMunEntregaChange
              OnEnter = lcbMunEntregaEnter
              OnMouseMove = lcbTipoMouseMove
            end
            object dbCPEntrega: TDBEdit
              Left = 384
              Top = 103
              Width = 81
              Height = 21
              Hint = 'Observa'#231#227'o'
              Color = clWhite
              DataField = 'CAIXAPOSTALENTREGA'
              DataSource = DM.dsFCFO
              TabOrder = 13
              OnChange = dbIdentificadorChange
              OnMouseMove = dbIdentificadorMouseMove
            end
            object GroupBox3: TGroupBox
              Left = 0
              Top = 144
              Width = 337
              Height = 177
              Caption = ' &12. Telefones'
              TabOrder = 14
              object Label37: TLabel
                Left = 8
                Top = 24
                Width = 54
                Height = 13
                Caption = '&1. Telefone'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object Label41: TLabel
                Left = 8
                Top = 88
                Width = 29
                Height = 13
                Caption = '&2. Fax'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object dbFoneEntrega: TDBEdit
                Left = 8
                Top = 39
                Width = 137
                Height = 21
                Hint = 'Observa'#231#227'o'
                Color = clWhite
                DataField = 'TELEFONEENTREGA'
                DataSource = DM.dsFCFO
                TabOrder = 0
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
              object dbFaxEntrega: TDBEdit
                Left = 8
                Top = 103
                Width = 137
                Height = 21
                Hint = 'Observa'#231#227'o'
                Color = clWhite
                DataField = 'FAXENTREGA'
                DataSource = DM.dsFCFO
                TabOrder = 1
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
            end
            object GroupBox4: TGroupBox
              Left = 344
              Top = 144
              Width = 337
              Height = 177
              TabOrder = 15
              object Label54: TLabel
                Left = 8
                Top = 24
                Width = 40
                Height = 13
                Caption = '&3. E-mail'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object Label55: TLabel
                Left = 8
                Top = 72
                Width = 49
                Height = 13
                Caption = '&4. Contato'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ParentShowHint = False
                ShowHint = True
                Transparent = False
              end
              object dbEmailEntrega: TDBEdit
                Left = 8
                Top = 39
                Width = 313
                Height = 21
                Hint = 'Observa'#231#227'o'
                DataField = 'EMAILENTREGA'
                DataSource = DM.dsFCFO
                TabOrder = 0
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
              object dbContadoEntrega: TDBEdit
                Left = 8
                Top = 87
                Width = 313
                Height = 21
                Hint = 'Observa'#231#227'o'
                Color = clWhite
                DataField = 'CONTATOENTREGA'
                DataSource = DM.dsFCFO
                TabOrder = 1
                OnChange = dbIdentificadorChange
                OnMouseMove = dbIdentificadorMouseMove
              end
            end
          end
        end
      end
      object tsDados: TTabSheet
        Caption = 'Dados Adicionais  '
        ImageIndex = 2
        object Label78: TLabel
          Left = 16
          Top = 176
          Width = 79
          Height = 13
          Caption = '&1. Mensagem 01'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object Label79: TLabel
          Left = 16
          Top = 216
          Width = 79
          Height = 13
          Caption = '&2. Mensagem 02'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object Label80: TLabel
          Left = 16
          Top = 256
          Width = 79
          Height = 13
          Caption = '&3. Mensagem 03'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object Label81: TLabel
          Left = 16
          Top = 296
          Width = 93
          Height = 13
          Caption = '&4. Classe do Cliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          Transparent = False
        end
        object GroupBox5: TGroupBox
          Left = 16
          Top = 16
          Width = 313
          Height = 153
          Caption = '  &1. Informa'#231#245'es'
          TabOrder = 0
          object Label56: TLabel
            Left = 8
            Top = 24
            Width = 71
            Height = 13
            Caption = '&1. Campo Livre'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object Label57: TLabel
            Left = 160
            Top = 24
            Width = 127
            Height = 13
            Caption = '&2. N'#250'mero de Funcion'#225'rios'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object Label58: TLabel
            Left = 8
            Top = 64
            Width = 78
            Height = 13
            Caption = '&3. Valor do Frete'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object Label59: TLabel
            Left = 160
            Top = 64
            Width = 61
            Height = 13
            Caption = '&4. Patrim'#244'nio'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object Label60: TLabel
            Left = 8
            Top = 104
            Width = 90
            Height = 13
            Caption = '&5. Limite de Cr'#233'dito'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object Label72: TLabel
            Left = 152
            Top = 118
            Width = 46
            Height = 13
            Caption = 'Label72'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label73: TLabel
            Left = 233
            Top = 118
            Width = 38
            Height = 13
            Caption = 'Label73'
          end
          object dbCampoLivre: TDBEdit
            Left = 8
            Top = 39
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'CAMPOLIVRE'
            DataSource = DM.dsFCFO
            TabOrder = 0
            OnChange = dbIdentificadorChange
            OnMouseMove = dbIdentificadorMouseMove
          end
          object dbFunc: TDBEdit
            Left = 160
            Top = 39
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'NUMFUNCIONARIOS'
            DataSource = DM.dsFCFO
            TabOrder = 1
            OnChange = dbIdentificadorChange
            OnMouseMove = dbIdentificadorMouseMove
          end
          object dbValorFrete: TDBEdit
            Left = 8
            Top = 79
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'VALFRETE'
            DataSource = DM.dsFCFO
            TabOrder = 2
            OnChange = dbIdentificadorChange
            OnMouseMove = dbIdentificadorMouseMove
          end
          object dbPatrimonio: TDBEdit
            Left = 160
            Top = 79
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'PATRIMONIO'
            DataSource = DM.dsFCFO
            TabOrder = 3
            OnChange = dbIdentificadorChange
            OnMouseMove = dbIdentificadorMouseMove
          end
          object dbLimCredito: TDBEdit
            Left = 8
            Top = 119
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'LIMITECREDITO'
            DataSource = DM.dsFCFO
            TabOrder = 4
            OnChange = dbIdentificadorChange
            OnMouseMove = dbIdentificadorMouseMove
          end
        end
        object GroupBox6: TGroupBox
          Left = 344
          Top = 17
          Width = 313
          Height = 112
          Caption = '  &2. Datas'
          TabOrder = 1
          object Label61: TLabel
            Left = 8
            Top = 24
            Width = 89
            Height = 13
            Caption = '&1. Data de Cria'#231#227'o'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object Label62: TLabel
            Left = 160
            Top = 24
            Width = 137
            Height = 13
            Caption = '&2. Data do '#218'ltimo Movimento'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object Label63: TLabel
            Left = 8
            Top = 64
            Width = 98
            Height = 13
            Caption = '&3. Data de Altera'#231#227'o'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object Label64: TLabel
            Left = 160
            Top = 64
            Width = 132
            Height = 13
            Caption = '&4. Data de In'#237'cio Atividades'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            Transparent = False
          end
          object dbDataCriacao: TDBEdit
            Left = 8
            Top = 39
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clBtnFace
            DataField = 'DATACRIACAO'
            DataSource = DM.dsFCFO
            Enabled = False
            TabOrder = 0
            OnChange = dbIdentificadorChange
            OnMouseMove = dbIdentificadorMouseMove
          end
          object dbUltMovimento: TDBEdit
            Left = 160
            Top = 39
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clBtnFace
            DataField = 'DATAULTMOVIMENTO'
            DataSource = DM.dsFCFO
            Enabled = False
            TabOrder = 1
            OnChange = dbIdentificadorChange
            OnMouseMove = dbIdentificadorMouseMove
          end
          object dbDataAlteracao: TDBEdit
            Left = 8
            Top = 79
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clBtnFace
            DataField = 'DATAULTALTERACAO'
            DataSource = DM.dsFCFO
            Enabled = False
            TabOrder = 2
            OnChange = dbIdentificadorChange
            OnMouseMove = dbIdentificadorMouseMove
          end
          object dbInicioAtividades: TDBEdit
            Left = 160
            Top = 79
            Width = 137
            Height = 21
            Hint = 'Observa'#231#227'o'
            Color = clWhite
            DataField = 'DTINICATIVIDADES'
            DataSource = DM.dsFCFO
            TabOrder = 3
            OnChange = dbIdentificadorChange
            OnMouseMove = dbIdentificadorMouseMove
          end
        end
        object dbCampoAlfaOP01: TDBEdit
          Left = 16
          Top = 191
          Width = 313
          Height = 21
          Hint = 'Observa'#231#227'o'
          Color = clWhite
          DataField = 'CAMPOALFAOP1'
          DataSource = DM.dsFCFO
          TabOrder = 2
          OnChange = dbIdentificadorChange
          OnMouseMove = dbIdentificadorMouseMove
        end
        object dbCampoAlfaOP02: TDBEdit
          Left = 16
          Top = 231
          Width = 313
          Height = 21
          Hint = 'Observa'#231#227'o'
          Color = clWhite
          DataField = 'CAMPOALFAOP2'
          DataSource = DM.dsFCFO
          TabOrder = 3
          OnChange = dbIdentificadorChange
          OnMouseMove = dbIdentificadorMouseMove
        end
        object dbCampoAlfaOP03: TDBEdit
          Left = 16
          Top = 271
          Width = 313
          Height = 21
          Hint = 'Observa'#231#227'o'
          Color = clWhite
          DataField = 'CAMPOALFAOP3'
          DataSource = DM.dsFCFO
          TabOrder = 4
          OnChange = dbIdentificadorChange
          OnMouseMove = dbIdentificadorMouseMove
        end
        object dbValorOP1: TDBEdit
          Left = 16
          Top = 311
          Width = 313
          Height = 21
          Hint = 'Observa'#231#227'o'
          Color = clWhite
          DataField = 'VALOROP1'
          DataSource = DM.dsFCFO
          TabOrder = 5
          OnChange = dbIdentificadorChange
          OnMouseMove = dbIdentificadorMouseMove
        end
      end
      object TabSheet1: TTabSheet
        Caption = 'Campos Complementares'
        ImageIndex = 3
        object Label65: TLabel
          Left = 0
          Top = 8
          Width = 42
          Height = 13
          Caption = '&1. Pe'#231'as'
        end
        object Label74: TLabel
          Left = 0
          Top = 48
          Width = 123
          Height = 13
          Caption = '&2. Mensagem de Bloqueio'
        end
        object dbMSGBLOQUEIO: TDBMemo
          Left = 1
          Top = 68
          Width = 686
          Height = 67
          DataField = 'MSGBLOQUEIO'
          DataSource = dsfcfoCompl
          ScrollBars = ssVertical
          TabOrder = 0
        end
        object dbPecas: TDBEdit
          Left = 0
          Top = 24
          Width = 147
          Height = 21
          DataField = 'FPECAS'
          DataSource = dsfcfoCompl
          TabOrder = 1
        end
      end
    end
  end
  object Panel2: TAdvDockPanel
    Left = 0
    Top = 413
    Width = 713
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
      Width = 119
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
        Left = 9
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
        Font.Height = -11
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
        Left = 33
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
        Font.Height = -11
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
        Left = 57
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
        Font.Height = -11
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
        Left = 81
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
        Font.Height = -11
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
      Width = 438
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
        Left = 9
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
        Left = 92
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
        Left = 175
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
        Left = 258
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
        Left = 341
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
  object qTra: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCOLIGADA, CODTCF, DESCRICAO'
      'FROM FTCF'
      'WHERE ( CODCOLIGADA =:P_CODCOLIGADA OR CODCOLIGADA = 0 )'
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
    Left = 344
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTraCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FTCF.CODCOLIGADA'
    end
    object qTraCODTCF: TStringField
      FieldName = 'CODTCF'
      Origin = 'BD.FTCF.CODTCF'
      FixedChar = True
      Size = 25
    end
    object qTraDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.FTCF.DESCRICAO'
      FixedChar = True
      Size = 40
    end
  end
  object dsTra: TDataSource
    DataSet = qTra
    Left = 312
    Top = 16
  end
  object dsCidade: TDataSource
    DataSet = qCidade
    Left = 312
    Top = 56
  end
  object qCidade: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODMUNICIPIO, NOMEMUNICIPIO, CODETDMUNICIPIO'
      'FROM GMUNICIPIO'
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
      'ORDER BY NOMEMUNICIPIO')
    Left = 344
    Top = 56
    object qCidadeCODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
      Origin = 'BD.GMUNICIPIO.CODMUNICIPIO'
      FixedChar = True
    end
    object qCidadeNOMEMUNICIPIO: TStringField
      FieldName = 'NOMEMUNICIPIO'
      Origin = 'BD.GMUNICIPIO.NOMEMUNICIPIO'
      FixedChar = True
      Size = 32
    end
    object qCidadeCODETDMUNICIPIO: TStringField
      FieldName = 'CODETDMUNICIPIO'
      Origin = 'BD.GMUNICIPIO.CODETDMUNICIPIO'
      FixedChar = True
      Size = 2
    end
  end
  object qRua: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT *'
      'FROM DTIPORUA'
      'ORDER BY DESCRICAO'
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
    Left = 352
    Top = 168
    object qRuaCODIGO: TSmallintField
      FieldName = 'CODIGO'
      Origin = 'BD.DTIPORUA.CODIGO'
    end
    object qRuaDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.DTIPORUA.DESCRICAO'
      FixedChar = True
    end
    object qRuaRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Origin = 'BD.DTIPORUA.RECCREATEDBY'
      FixedChar = True
      Size = 50
    end
    object qRuaRECCREATEDON: TDateTimeField
      FieldName = 'RECCREATEDON'
      Origin = 'BD.DTIPORUA.RECCREATEDON'
    end
    object qRuaRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Origin = 'BD.DTIPORUA.RECMODIFIEDBY'
      FixedChar = True
      Size = 50
    end
    object qRuaRECMODIFIEDON: TDateTimeField
      FieldName = 'RECMODIFIEDON'
      Origin = 'BD.DTIPORUA.RECMODIFIEDON'
    end
  end
  object dsRua: TDataSource
    DataSet = qRua
    Left = 320
    Top = 168
  end
  object qBairro: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT *'
      'FROM DTIPOBAIRRO'
      'ORDER BY DESCRICAO'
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
    Left = 352
    Top = 208
    object qBairroCODIGO: TSmallintField
      FieldName = 'CODIGO'
      Origin = 'BD.DTIPOBAIRRO.CODIGO'
    end
    object qBairroDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.DTIPOBAIRRO.DESCRICAO'
      FixedChar = True
    end
    object qBairroRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Origin = 'BD.DTIPOBAIRRO.RECCREATEDBY'
      FixedChar = True
      Size = 50
    end
    object qBairroRECCREATEDON: TDateTimeField
      FieldName = 'RECCREATEDON'
      Origin = 'BD.DTIPOBAIRRO.RECCREATEDON'
    end
    object qBairroRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Origin = 'BD.DTIPOBAIRRO.RECMODIFIEDBY'
      FixedChar = True
      Size = 50
    end
    object qBairroRECMODIFIEDON: TDateTimeField
      FieldName = 'RECMODIFIEDON'
      Origin = 'BD.DTIPOBAIRRO.RECMODIFIEDON'
    end
  end
  object dsBairro: TDataSource
    DataSet = qBairro
    Left = 320
    Top = 208
  end
  object qPais: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDPAIS, DESCRICAO'
      'FROM GPAIS'
      'ORDER BY DESCRICAO'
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
    Left = 344
    Top = 88
    object qPaisIDPAIS: TSmallintField
      FieldName = 'IDPAIS'
      Origin = 'BD.GPAIS.IDPAIS'
    end
    object qPaisDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.GPAIS.DESCRICAO'
      FixedChar = True
      Size = 60
    end
  end
  object dsPais: TDataSource
    DataSet = qPais
    Left = 312
    Top = 88
  end
  object qETD: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODETD, NOME'
      'FROM GETD'
      'ORDER BY NOME'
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
    Left = 344
    Top = 120
    object qETDCODETD: TStringField
      FieldName = 'CODETD'
      Origin = 'BD.GETD.CODETD'
      FixedChar = True
      Size = 2
    end
    object qETDNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.GETD.NOME'
      FixedChar = True
      Size = 40
    end
  end
  object dsETD: TDataSource
    DataSet = qETD
    Left = 312
    Top = 120
  end
  object FCFOCOMPL: TQuery
    AfterInsert = FCFOCOMPLAfterInsert
    AfterEdit = FCFOCOMPLAfterEdit
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM FCFOCOMPL'
      'WHERE CODCFO = :CODCFO'
      '      AND CODCOLIGADA = :CODCOLIGADA'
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
    Left = 360
    Top = 240
    ParamData = <
      item
        DataType = ftFixedChar
        Name = 'CODCFO'
        ParamType = ptUnknown
        Size = 26
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Size = 2
      end>
    object FCFOCOMPLCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCFOCOMPL.CODCOLIGADA'
    end
    object FCFOCOMPLCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.FCFOCOMPL.CODCFO'
      FixedChar = True
      Size = 25
    end
    object FCFOCOMPLFPECAS: TStringField
      FieldName = 'FPECAS'
      Origin = 'BD.FCFOCOMPL.FPECAS'
      FixedChar = True
      Size = 10
    end
    object FCFOCOMPLMSGBLOQUEIO: TMemoField
      FieldName = 'MSGBLOQUEIO'
      Origin = 'BD.FCFOCOMPL.MSGBLOQUEIO'
      BlobType = ftMemo
    end
    object FCFOCOMPLRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Origin = 'BD.FCFOCOMPL.RECCREATEDBY'
      FixedChar = True
      Size = 50
    end
    object FCFOCOMPLRECCREATEDON: TDateTimeField
      FieldName = 'RECCREATEDON'
      Origin = 'BD.FCFOCOMPL.RECCREATEDON'
    end
    object FCFOCOMPLRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Origin = 'BD.FCFOCOMPL.RECMODIFIEDBY'
      FixedChar = True
      Size = 50
    end
    object FCFOCOMPLRECMODIFIEDON: TDateTimeField
      FieldName = 'RECMODIFIEDON'
      Origin = 'BD.FCFOCOMPL.RECMODIFIEDON'
    end
    object FCFOCOMPLINDNATRET: TStringField
      FieldName = 'INDNATRET'
      Origin = 'BD.FCFOCOMPL.INDNATRET'
      FixedChar = True
      Size = 2
    end
    object FCFOCOMPLTCF_BKP: TIntegerField
      FieldName = 'TCF_BKP'
      Origin = 'BD.FCFOCOMPL.TCF_BKP'
    end
    object FCFOCOMPLTCFBKP: TIntegerField
      FieldName = 'TCFBKP'
      Origin = 'BD.FCFOCOMPL.TCFBKP'
    end
    object FCFOCOMPLIDINTEGRACAO: TIntegerField
      FieldName = 'IDINTEGRACAO'
      Origin = 'BD.FCFOCOMPL.IDINTEGRACAO'
    end
    object FCFOCOMPLCLICLC: TStringField
      FieldName = 'CLICLC'
      Origin = 'BD.FCFOCOMPL.CLICLC'
      FixedChar = True
      Size = 10
    end
  end
  object dsfcfoCompl: TDataSource
    DataSet = FCFOCOMPL
    Left = 328
    Top = 240
  end
  object dsMotivo: TDataSource
    DataSet = qMotivo
    Left = 328
    Top = 272
  end
  object qMotivo: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCLIENTE, DESCRICAO'
      'FROM GCONSIST'
      'WHERE CODTABELA = '#39'MOTVENDAS'#39
      '      AND CODCOLIGADA = :CODCOLIGADA'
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
    Left = 360
    Top = 272
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qMotivoCODCLIENTE: TStringField
      FieldName = 'CODCLIENTE'
      Origin = 'BD.GCONSIST.CODCLIENTE'
      FixedChar = True
      Size = 10
    end
    object qMotivoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.GCONSIST.DESCRICAO'
      FixedChar = True
      Size = 70
    end
  end
  object qTPCF: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCLIENTE, DESCRICAO'
      'FROM GCONSIST'
      'WHERE CODTABELA = '#39'TPCF'#39
      '      AND CODCOLIGADA = :CODCOLIGADA'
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
    Left = 360
    Top = 312
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qTPCFCODCLIENTE: TStringField
      FieldName = 'CODCLIENTE'
      Origin = 'BD.GCONSIST.CODCLIENTE'
      FixedChar = True
      Size = 10
    end
    object qTPCFDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.GCONSIST.DESCRICAO'
      FixedChar = True
      Size = 70
    end
  end
  object dsTPCF: TDataSource
    DataSet = qTPCF
    Left = 328
    Top = 312
  end
  object qAcordo: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCLIENTE, DESCRICAO'
      'FROM GCONSIST'
      'WHERE CODTABELA = '#39'ACORDO'#39
      '      AND CODCOLIGADA = :CODCOLIGADA'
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
    Left = 432
    Top = 304
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qAcordoCODCLIENTE: TStringField
      FieldName = 'CODCLIENTE'
      Origin = 'BD.GCONSIST.CODCLIENTE'
      FixedChar = True
      Size = 10
    end
    object qAcordoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.GCONSIST.DESCRICAO'
      FixedChar = True
      Size = 70
    end
  end
  object dsAcordo: TDataSource
    DataSet = qAcordo
    Left = 400
    Top = 304
  end
  object Qrpr: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODRPR, NOME, ISNULL( PERCENTCOMISSAO ,0 ) PERCENTUAL'
      'FROM TRPR'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '      AND INATIVO = 0'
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
    Left = 256
    Top = 173
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object QrprCODRPR: TStringField
      FieldName = 'CODRPR'
      FixedChar = True
      Size = 15
    end
    object QrprNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 40
    end
    object QrprPERCENTUAL: TFloatField
      FieldName = 'PERCENTUAL'
    end
  end
  object DSrpr: TDataSource
    DataSet = Qrpr
    Left = 224
    Top = 173
  end
  object FCFODEF: TQuery
    AfterInsert = FCFODEFAfterInsert
    AfterEdit = FCFODEFAfterEdit
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM FCFODEF'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '      AND CODCFO =:CODCFO'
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
    Left = 432
    Top = 344
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftFixedChar
        Name = 'CODCFO'
        ParamType = ptUnknown
        Size = 26
      end>
    object FCFODEFCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCFODEF.CODCOLIGADA'
    end
    object FCFODEFCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.FCFODEF.CODCFO'
      FixedChar = True
      Size = 25
    end
    object FCFODEFCODTB1FLX: TStringField
      FieldName = 'CODTB1FLX'
      Origin = 'BD.FCFODEF.CODTB1FLX'
      FixedChar = True
      Size = 25
    end
    object FCFODEFCODTB2FLX: TStringField
      FieldName = 'CODTB2FLX'
      Origin = 'BD.FCFODEF.CODTB2FLX'
      FixedChar = True
      Size = 25
    end
    object FCFODEFCODTB3FLX: TStringField
      FieldName = 'CODTB3FLX'
      Origin = 'BD.FCFODEF.CODTB3FLX'
      FixedChar = True
      Size = 25
    end
    object FCFODEFCODTB4FLX: TStringField
      FieldName = 'CODTB4FLX'
      Origin = 'BD.FCFODEF.CODTB4FLX'
      FixedChar = True
      Size = 25
    end
    object FCFODEFCODTB5FLX: TStringField
      FieldName = 'CODTB5FLX'
      Origin = 'BD.FCFODEF.CODTB5FLX'
      FixedChar = True
      Size = 25
    end
    object FCFODEFCODDEPARTAMENTO: TStringField
      FieldName = 'CODDEPARTAMENTO'
      Origin = 'BD.FCFODEF.CODDEPARTAMENTO'
      FixedChar = True
      Size = 25
    end
    object FCFODEFCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Origin = 'BD.FCFODEF.CODCCUSTO'
      FixedChar = True
      Size = 25
    end
    object FCFODEFCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
      Origin = 'BD.FCFODEF.CODFILIAL'
    end
    object FCFODEFCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
      Origin = 'BD.FCFODEF.CODCOLCFO'
    end
    object FCFODEFCODBANCOCOBRANCA: TStringField
      FieldName = 'CODBANCOCOBRANCA'
      Origin = 'BD.FCFODEF.CODBANCOCOBRANCA'
      FixedChar = True
      Size = 3
    end
    object FCFODEFCNABCARTEIRA: TSmallintField
      FieldName = 'CNABCARTEIRA'
      Origin = 'BD.FCFODEF.CNABCARTEIRA'
    end
    object FCFODEFCODCPG: TStringField
      FieldName = 'CODCPG'
      Origin = 'BD.FCFODEF.CODCPG'
      FixedChar = True
      Size = 5
    end
    object FCFODEFCODVEN: TStringField
      FieldName = 'CODVEN'
      Origin = 'BD.FCFODEF.CODVEN'
      FixedChar = True
      Size = 16
    end
    object FCFODEFPERCENTUALDESC: TFloatField
      FieldName = 'PERCENTUALDESC'
      Origin = 'BD.FCFODEF.PERCENTUALDESC'
    end
    object FCFODEFCODRPR: TStringField
      FieldName = 'CODRPR'
      Origin = 'BD.FCFODEF.CODRPR'
      FixedChar = True
      Size = 15
    end
    object FCFODEFCODTDO: TStringField
      FieldName = 'CODTDO'
      Origin = 'BD.FCFODEF.CODTDO'
      FixedChar = True
      Size = 10
    end
    object FCFODEFCODCOLCXA: TSmallintField
      FieldName = 'CODCOLCXA'
      Origin = 'BD.FCFODEF.CODCOLCXA'
    end
    object FCFODEFCODCXA: TStringField
      FieldName = 'CODCXA'
      Origin = 'BD.FCFODEF.CODCXA'
      FixedChar = True
      Size = 10
    end
    object FCFODEFCODTRA: TStringField
      FieldName = 'CODTRA'
      Origin = 'BD.FCFODEF.CODTRA'
      FixedChar = True
      Size = 5
    end
    object FCFODEFTIPOCONTABILLAN: TSmallintField
      FieldName = 'TIPOCONTABILLAN'
      Origin = 'BD.FCFODEF.TIPOCONTABILLAN'
    end
    object FCFODEFCODCPGVENDA: TStringField
      FieldName = 'CODCPGVENDA'
      Origin = 'BD.FCFODEF.CODCPGVENDA'
      FixedChar = True
      Size = 5
    end
    object FCFODEFCIFFOB: TSmallintField
      FieldName = 'CIFFOB'
      Origin = 'BD.FCFODEF.CIFFOB'
    end
    object FCFODEFCODTRA2: TStringField
      FieldName = 'CODTRA2'
      Origin = 'BD.FCFODEF.CODTRA2'
      FixedChar = True
      Size = 5
    end
    object FCFODEFDIASVENCSEMANA: TIntegerField
      FieldName = 'DIASVENCSEMANA'
      Origin = 'BD.FCFODEF.DIASVENCSEMANA'
    end
    object FCFODEFPERCDESCCOMPRA: TFloatField
      FieldName = 'PERCDESCCOMPRA'
      Origin = 'BD.FCFODEF.PERCDESCCOMPRA'
    end
    object FCFODEFCODIGOINSS: TStringField
      FieldName = 'CODIGOINSS'
      Origin = 'BD.FCFODEF.CODIGOINSS'
      FixedChar = True
      Size = 10
    end
    object FCFODEFRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Origin = 'BD.FCFODEF.RECCREATEDBY'
      FixedChar = True
      Size = 50
    end
    object FCFODEFRECCREATEDON: TDateTimeField
      FieldName = 'RECCREATEDON'
      Origin = 'BD.FCFODEF.RECCREATEDON'
    end
    object FCFODEFRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Origin = 'BD.FCFODEF.RECMODIFIEDBY'
      FixedChar = True
      Size = 50
    end
    object FCFODEFRECMODIFIEDON: TDateTimeField
      FieldName = 'RECMODIFIEDON'
      Origin = 'BD.FCFODEF.RECMODIFIEDON'
    end
  end
  object DSFCFODEF: TDataSource
    DataSet = FCFODEF
    Left = 400
    Top = 344
  end
  object qEstadoCivil: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODINTERNO, DESCRICAO '
      'FROM PCODESTCIVIL'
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
      'ORDER BY DESCRICAO')
    Left = 582
    Top = 138
    object qEstadoCivilCODINTERNO: TStringField
      FieldName = 'CODINTERNO'
      Origin = 'BD.PCODESTCIVIL.CODINTERNO'
      FixedChar = True
      Size = 1
    end
    object qEstadoCivilDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.PCODESTCIVIL.DESCRICAO'
      FixedChar = True
      Size = 50
    end
  end
  object dsEstadoCivil: TDataSource
    DataSet = qEstadoCivil
    Left = 614
    Top = 138
  end
  object qCodColigada: TQuery
    AfterInsert = FCFODEFAfterInsert
    AfterEdit = FCFODEFAfterEdit
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCOLIGADA, NOMEFANTASIA'
      'FROM GCOLIGADA '
      'WHERE CODCOLIGADA <> 0 AND CODCOLIGADA <> 3'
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
    Left = 432
    Top = 200
    object qCodColigadaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.GCOLIGADA.CODCOLIGADA'
    end
    object qCodColigadaNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.GCOLIGADA.NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
  end
  object dsCodColigada: TDataSource
    DataSet = qCodColigada
    Left = 494
    Top = 207
  end
  object dsCLC: TDataSource
    DataSet = qCLC
    Left = 520
    Top = 304
  end
  object qCLC: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM GCONSIST WHERE CODTABELA = '#39'001'#39
      '      AND CODCOLIGADA = :CODCOLIGADA'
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
    Top = 304
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qCLCCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.GCONSIST.CODCOLIGADA'
    end
    object qCLCAPLICACAO: TStringField
      FieldName = 'APLICACAO'
      Origin = 'BD.GCONSIST.APLICACAO'
      FixedChar = True
      Size = 1
    end
    object qCLCCODTABELA: TStringField
      FieldName = 'CODTABELA'
      Origin = 'BD.GCONSIST.CODTABELA'
      FixedChar = True
      Size = 10
    end
    object qCLCCODCLIENTE: TStringField
      FieldName = 'CODCLIENTE'
      Origin = 'BD.GCONSIST.CODCLIENTE'
      FixedChar = True
      Size = 10
    end
    object qCLCCODINTERNO: TStringField
      FieldName = 'CODINTERNO'
      Origin = 'BD.GCONSIST.CODINTERNO'
      FixedChar = True
      Size = 10
    end
    object qCLCDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.GCONSIST.DESCRICAO'
      FixedChar = True
      Size = 70
    end
    object qCLCPODEALTERAR: TSmallintField
      FieldName = 'PODEALTERAR'
      Origin = 'BD.GCONSIST.PODEALTERAR'
    end
    object qCLCRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Origin = 'BD.GCONSIST.RECCREATEDBY'
      FixedChar = True
      Size = 50
    end
    object qCLCRECCREATEDON: TDateTimeField
      FieldName = 'RECCREATEDON'
      Origin = 'BD.GCONSIST.RECCREATEDON'
    end
    object qCLCRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Origin = 'BD.GCONSIST.RECMODIFIEDBY'
      FixedChar = True
      Size = 50
    end
    object qCLCRECMODIFIEDON: TDateTimeField
      FieldName = 'RECMODIFIEDON'
      Origin = 'BD.GCONSIST.RECMODIFIEDON'
    end
  end
  object qCidade2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODMUNICIPIO, NOMEMUNICIPIO, CODETDMUNICIPIO'
      'FROM GMUNICIPIO'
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
      'ORDER BY NOMEMUNICIPIO')
    Left = 424
    Top = 56
    object qCidade2CODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
      Origin = 'BD.GMUNICIPIO.CODMUNICIPIO'
      FixedChar = True
    end
    object qCidade2NOMEMUNICIPIO: TStringField
      FieldName = 'NOMEMUNICIPIO'
      Origin = 'BD.GMUNICIPIO.NOMEMUNICIPIO'
      FixedChar = True
      Size = 32
    end
    object qCidade2CODETDMUNICIPIO: TStringField
      FieldName = 'CODETDMUNICIPIO'
      Origin = 'BD.GMUNICIPIO.CODETDMUNICIPIO'
      FixedChar = True
      Size = 2
    end
  end
  object dsCidade2: TDataSource
    DataSet = qCidade2
    Left = 392
    Top = 56
  end
  object qCidade3: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODMUNICIPIO, NOMEMUNICIPIO, CODETDMUNICIPIO'
      'FROM GMUNICIPIO'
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
      'ORDER BY NOMEMUNICIPIO')
    Left = 504
    Top = 56
    object qCidade3CODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
      Origin = 'BD.GMUNICIPIO.CODMUNICIPIO'
      FixedChar = True
    end
    object qCidade3NOMEMUNICIPIO: TStringField
      FieldName = 'NOMEMUNICIPIO'
      Origin = 'BD.GMUNICIPIO.NOMEMUNICIPIO'
      FixedChar = True
      Size = 32
    end
    object qCidade3CODETDMUNICIPIO: TStringField
      FieldName = 'CODETDMUNICIPIO'
      Origin = 'BD.GMUNICIPIO.CODETDMUNICIPIO'
      FixedChar = True
      Size = 2
    end
  end
  object dsCidade3: TDataSource
    DataSet = qCidade3
    Left = 472
    Top = 56
  end
end
