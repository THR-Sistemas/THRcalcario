object fParametrosGerais: TfParametrosGerais
  Left = 200
  Top = 144
  Width = 691
  Height = 551
  Caption = ' [00009] -  Par'#226'metros Gerais'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 683
    Height = 473
    ActivePage = tsGerais
    Align = alClient
    TabOrder = 0
    object tsGerais: TTabSheet
      Caption = 'Gerais'
      ImageIndex = 2
      object Label4: TLabel
        Left = 16
        Top = 69
        Width = 112
        Height = 13
        Caption = 'Relat'#243'rio de Or'#231'amento'
      end
      object Label5: TLabel
        Left = 310
        Top = 69
        Width = 64
        Height = 13
        Caption = 'Produto Frete'
      end
      object Label11: TLabel
        Left = 16
        Top = 115
        Width = 148
        Height = 13
        Caption = 'Cond. de Pagamento Data Fixa'
      end
      object Label13: TLabel
        Left = 16
        Top = 163
        Width = 22
        Height = 13
        Caption = 'Host'
      end
      object Label14: TLabel
        Left = 308
        Top = 162
        Width = 59
        Height = 13
        Caption = 'Usu'#225'rio FTP'
      end
      object Label15: TLabel
        Left = 16
        Top = 208
        Width = 54
        Height = 13
        Caption = 'Senha FTP'
      end
      object Label16: TLabel
        Left = 16
        Top = 254
        Width = 48
        Height = 13
        Caption = 'Porta FTP'
      end
      object Label17: TLabel
        Left = 96
        Top = 254
        Width = 112
        Height = 13
        Caption = 'Intervalo Backup (Seg.)'
      end
      object Label20: TLabel
        Left = 15
        Top = 305
        Width = 92
        Height = 13
        Caption = 'Filial de Integra'#231#227'o '
      end
      object Label21: TLabel
        Left = 279
        Top = 305
        Width = 107
        Height = 13
        Caption = 'Data Inicial Integra'#231#227'o'
      end
      object Label22: TLabel
        Left = 416
        Top = 305
        Width = 57
        Height = 13
        Caption = 'C'#243'digo CFO'
      end
      object Label25: TLabel
        Left = 307
        Top = 115
        Width = 94
        Height = 13
        Caption = 'N'#186' C'#243'pias Pesagem'
      end
      object Label36: TLabel
        Left = 15
        Top = 385
        Width = 95
        Height = 13
        Caption = 'Usu'#225'rio Emerg'#234'ncia'
      end
      object cbEnterComoTab: TDBCheckBox
        Left = 16
        Top = 17
        Width = 209
        Height = 17
        Hint = 'Utiliza Enter como TAB'
        Caption = 'Utilizar Enter como TAB'
        DataField = 'ENTERCOMOTAB'
        DataSource = DM.dsParametro
        TabOrder = 0
        ValueChecked = '1'
        ValueUnchecked = '0'
        OnClick = cbEnterComoTabClick
        OnMouseMove = cbEnterComoTabMouseMove
      end
      object DBCheckBox1: TDBCheckBox
        Left = 16
        Top = 41
        Width = 209
        Height = 17
        Hint = 'Utiliza Enter como TAB'
        Caption = 'Utilizar Filtro na Tela de Vis'#227'o'
        DataField = 'USARFILTROANTES'
        DataSource = DM.dsParametro
        TabOrder = 1
        ValueChecked = '1'
        ValueUnchecked = '0'
        OnClick = cbEnterComoTabClick
        OnMouseMove = cbEnterComoTabMouseMove
      end
      object JvDBLookupCombo9: TJvDBLookupCombo
        Left = 16
        Top = 86
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'RELORCAMENTO'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'ITEM_ID'
        LookupDisplay = 'ITEM_ID;ITEM_NAME'
        LookupSource = dsRel
        TabOrder = 2
      end
      object JvDBLookupCombo12: TJvDBLookupCombo
        Left = 116
        Top = 86
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'RELORCAMENTO'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'ITEM_ID'
        LookupDisplay = 'ITEM_ID;ITEM_NAME'
        LookupDisplayIndex = 1
        LookupSource = dsRel
        TabOrder = 3
      end
      object JvDBLookupCombo13: TJvDBLookupCombo
        Left = 310
        Top = 86
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'IDPRD_FRETE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'IDPRD'
        LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
        LookupSource = dsProduto
        TabOrder = 4
      end
      object JvDBLookupCombo14: TJvDBLookupCombo
        Left = 410
        Top = 86
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'IDPRD_FRETE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'IDPRD'
        LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
        LookupDisplayIndex = 1
        LookupSource = dsProduto
        TabOrder = 5
      end
      object JvDBLookupCombo19: TJvDBLookupCombo
        Left = 16
        Top = 132
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTCPGDATAFIXA'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODCPG'
        LookupDisplay = 'CODCPG;NOME'
        LookupSource = dsTcPg
        TabOrder = 6
        OnEnter = JvDBLookupCombo19Enter
      end
      object JvDBLookupCombo20: TJvDBLookupCombo
        Left = 116
        Top = 132
        Width = 175
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTCPGDATAFIXA'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODCPG'
        LookupDisplay = 'CODCPG;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsTcPg
        TabOrder = 7
        OnEnter = JvDBLookupCombo20Enter
      end
      object dbHost: TDBEdit
        Left = 16
        Top = 179
        Width = 286
        Height = 21
        DataField = 'HOSTFTP'
        DataSource = DM.dsParametro
        TabOrder = 8
      end
      object dbUsuarioFTP: TDBEdit
        Left = 308
        Top = 179
        Width = 286
        Height = 21
        DataField = 'USUARIOFTP'
        DataSource = DM.dsParametro
        TabOrder = 9
      end
      object dbSenhaFTP: TDBEdit
        Left = 144
        Top = 223
        Width = 393
        Height = 21
        DataField = 'PASSWORDFTP'
        DataSource = DM.dsParametro
        TabOrder = 10
        Visible = False
      end
      object dbPortaFTP: TDBEdit
        Left = 16
        Top = 271
        Width = 73
        Height = 21
        DataField = 'PORTAFTP'
        DataSource = DM.dsParametro
        TabOrder = 12
      end
      object edSenhaFTP: TEdit
        Left = 16
        Top = 224
        Width = 121
        Height = 21
        PasswordChar = '*'
        TabOrder = 11
      end
      object dbCbSincronizaInt: TDBCheckBox
        Left = 248
        Top = 273
        Width = 117
        Height = 17
        Caption = 'Sincron. Externa'
        DataField = 'SINCRONIZA'
        DataSource = DM.dsParametro
        TabOrder = 13
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object dbCbSincronizaExt: TDBCheckBox
        Left = 370
        Top = 273
        Width = 117
        Height = 17
        Caption = 'Sincron. Interna'
        DataField = 'SINCRONIZA1'
        DataSource = DM.dsParametro
        TabOrder = 14
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object dbIntervalo: TDBEdit
        Left = 96
        Top = 271
        Width = 131
        Height = 21
        DataField = 'INTERVALO'
        DataSource = DM.dsParametro
        TabOrder = 15
      end
      object JvDBLookupCombo21: TJvDBLookupCombo
        Left = 15
        Top = 322
        Width = 61
        Height = 23
        DropDownWidth = 500
        DataField = 'CODFILIALINTEGRACAO'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODFILIAL'
        LookupDisplay = 'CODFILIAL'
        LookupSource = dsFilial
        TabOrder = 16
      end
      object JvDBLookupCombo22: TJvDBLookupCombo
        Left = 77
        Top = 322
        Width = 195
        Height = 23
        DropDownWidth = 500
        DataField = 'CODFILIALINTEGRACAO'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODFILIAL'
        LookupDisplay = 'NOME'
        LookupDisplayIndex = 1
        LookupSource = dsFilial
        TabOrder = 17
      end
      object DBCheckBox2: TDBCheckBox
        Left = 15
        Top = 359
        Width = 99
        Height = 17
        Caption = 'Filial Central'
        DataField = 'FILIALCENTRALIZACAO'
        DataSource = DM.dsParametro
        TabOrder = 20
        ValueChecked = 'S'
        ValueUnchecked = 'N'
      end
      object dtDataInicioIntegracao: TJvDBDateEdit
        Left = 277
        Top = 322
        Width = 131
        Height = 21
        DataField = 'DATAINICIALINTEGRACAO'
        DataSource = DM.dsParametro
        Glyph.Data = {
          76050000424D760500000000000036000000280000001C0000000C0000000100
          2000000000004005000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF008080800080808000808080008080800080808000808080008080
          800080808000808080008080800080808000FF00FF00FF00FF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FF00FF00FF00FF000000000000000000800000000000
          0000800000008000000000000000800000000000000000000000800000008080
          8000FF00FF008080800080808000808080008080800080808000808080008080
          80008080800080808000808080008080800080808000FFFFFF00FF00FF00FF00
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF008000000080808000FF00FF0080808000FFFFFF00FF00
          FF00FFFFFF00FFFFFF00FFFFFF00FF00FF00FFFFFF00FFFFFF00FFFFFF00FF00
          FF0080808000FFFFFF00FF00FF00FF00FF00FFFFFF0000000000000000000000
          0000FFFFFF00000000000000000000000000C0C0C000FFFFFF00800000008080
          8000FF00FF0080808000FFFFFF00808080008080800080808000FF00FF008080
          80008080800080808000FF00FF00FFFFFF0080808000FFFFFF00FF00FF00FF00
          FF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF00C0C0C000FFFFFF00C0C0
          C00000000000FFFFFF008000000080808000FF00FF0080808000FFFFFF00FF00
          FF0080808000FFFFFF00FF00FF00FF00FF00FF00FF00FF00FF0080808000FFFF
          FF0080808000FFFFFF00FF00FF00FF00FF00FFFFFF00FFFFFF0000000000FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00800000008080
          8000FF00FF0080808000FFFFFF00FF00FF0080808000FFFFFF00FF00FF00FF00
          FF00FFFFFF00FFFFFF0080808000FF00FF0080808000FFFFFF00FF00FF00FF00
          FF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF0000000000000000000000
          0000C0C0C000FFFFFF008000000080808000FF00FF0080808000FFFFFF00FF00
          FF0080808000FFFFFF00FF00FF00808080008080800080808000FF00FF00FF00
          FF0080808000FFFFFF00FF00FF00FF00FF00FFFFFF000000000000000000FFFF
          FF00FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00800000008080
          8000FF00FF0080808000FFFFFF008080800080808000FFFFFF00FF00FF008080
          8000FFFFFF00FFFFFF00FFFFFF00FFFFFF0080808000FFFFFF00FF00FF00FF00
          FF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF0000000000000000000000
          000000000000FFFFFF008000000080808000FF00FF0080808000FFFFFF00FF00
          FF0080808000FF00FF00FF00FF0080808000808080008080800080808000FF00
          FF0080808000FFFFFF00FF00FF00FF00FF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00800000008080
          8000FF00FF0080808000FFFFFF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF0080808000FFFFFF00FF00FF00FF00
          FF00FFFFFF00C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0
          C000C0C0C000FFFFFF008000000080808000FF00FF0080808000FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF0080808000FFFFFF00FF00FF00FF00FF000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF008080800080808000808080008080800080808000808080008080
          80008080800080808000808080008080800080808000FF00FF00}
        ImageKind = ikCustom
        NumGlyphs = 2
        ButtonWidth = 26
        PopupColor = clBtnFace
        TabOrder = 18
      end
      object dbCodigoCFO: TDBEdit
        Left = 416
        Top = 322
        Width = 85
        Height = 21
        DataField = 'CODIGOCFOINTEGRACAO'
        DataSource = DM.dsParametro
        TabOrder = 19
      end
      object DBCheckBox3: TDBCheckBox
        Left = 107
        Top = 359
        Width = 144
        Height = 17
        Caption = 'Utiliza Integra'#231#227'o Delphi'
        DataField = 'INTEGRADELPHI'
        DataSource = DM.dsParametro
        TabOrder = 21
        ValueChecked = 'S'
        ValueUnchecked = 'N'
      end
      object DBEdit2: TDBEdit
        Left = 307
        Top = 132
        Width = 100
        Height = 21
        DataField = 'NUMEROCOPIASPESAGEM'
        DataSource = DM.dsParametro
        TabOrder = 22
      end
      object DBCheckBox4: TDBCheckBox
        Left = 415
        Top = 134
        Width = 201
        Height = 17
        Hint = 'Utiliza Enter como TAB'
        Caption = '"Utiliza Transportadora" como padr'#227'o'
        DataField = 'FLAGUTILIZATRANSPORTADORA'
        DataSource = DM.dsParametro
        TabOrder = 23
        ValueChecked = 'S'
        ValueUnchecked = 'N'
        OnClick = cbEnterComoTabClick
        OnMouseMove = cbEnterComoTabMouseMove
      end
      object JvDBLookupCombo43: TJvDBLookupCombo
        Left = 15
        Top = 402
        Width = 187
        Height = 23
        DropDownWidth = 500
        DataField = 'USUARIOEMERGENCIA'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODUSUARIO'
        LookupDisplay = 'CODUSUARIO'
        LookupSource = dsUsuario
        TabOrder = 24
      end
      object DBCheckBox5: TDBCheckBox
        Left = 213
        Top = 404
        Width = 121
        Height = 17
        Caption = 'Integra'#231#227'o Pesagem'
        DataField = 'TABELAPESAGEM'
        DataSource = DM.dsParametro
        TabOrder = 25
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object DBCheckBox6: TDBCheckBox
        Left = 251
        Top = 359
        Width = 195
        Height = 17
        Caption = 'Envio Autom'#225'tico de Arquivos - FTP'
        DataField = 'ENVIAARQUIVOSFTP'
        DataSource = DM.dsParametro
        TabOrder = 26
        ValueChecked = 'S'
        ValueUnchecked = 'N'
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Fechamento Gerencial'
      ImageIndex = 2
      object Label23: TLabel
        Left = 15
        Top = 11
        Width = 70
        Height = 13
        Caption = 'Alias Gerencial'
      end
      object Label24: TLabel
        Left = 15
        Top = 60
        Width = 167
        Height = 13
        Caption = 'Tipo Documento Padr'#227'o - Produtos'
      end
      object Label26: TLabel
        Left = 15
        Top = 108
        Width = 161
        Height = 13
        Caption = 'Tipo Documento Padr'#227'o - Compra'
      end
      object Label27: TLabel
        Left = 15
        Top = 156
        Width = 149
        Height = 13
        Caption = 'Tipo Documento Padr'#227'o - Frete'
      end
      object Label28: TLabel
        Left = 15
        Top = 268
        Width = 124
        Height = 13
        Caption = 'Plano Financeiro - Compra'
      end
      object Label29: TLabel
        Left = 15
        Top = 316
        Width = 112
        Height = 13
        Caption = 'Plano Financeiro - Frete'
      end
      object Label30: TLabel
        Left = 15
        Top = 380
        Width = 130
        Height = 13
        Caption = 'Conta Caixa - Frete '#224' Pagar'
      end
      object Label31: TLabel
        Left = 15
        Top = 204
        Width = 189
        Height = 13
        Caption = 'Tipo Documento Padr'#227'o - Frete '#224' Pagar'
      end
      object dbcAlias: TDBComboBox
        Left = 15
        Top = 28
        Width = 116
        Height = 21
        Style = csDropDownList
        DataField = 'ALIASGERENCIAL'
        DataSource = DM.dsParametro
        ItemHeight = 13
        TabOrder = 0
      end
      object lcbTDO: TJvDBLookupCombo
        Left = 15
        Top = 77
        Width = 104
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTDOGERENCIAL'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTDO'
        LookupDisplay = 'CODTDO'
        LookupSource = dsTdo
        TabOrder = 1
      end
      object lcbTDO2: TJvDBLookupCombo
        Left = 122
        Top = 77
        Width = 289
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTDOGERENCIAL'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTDO'
        LookupDisplay = 'DESCRICAO'
        LookupDisplayIndex = 1
        LookupSource = dsTdo
        TabOrder = 2
      end
      object JvDBLookupCombo23: TJvDBLookupCombo
        Left = 15
        Top = 125
        Width = 104
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTDOGERENCIALCOMPRA'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTDO'
        LookupDisplay = 'CODTDO'
        LookupSource = dsTdo
        TabOrder = 3
      end
      object JvDBLookupCombo24: TJvDBLookupCombo
        Left = 122
        Top = 125
        Width = 289
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTDOGERENCIALCOMPRA'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTDO'
        LookupDisplay = 'DESCRICAO'
        LookupDisplayIndex = 1
        LookupSource = dsTdo
        TabOrder = 4
      end
      object JvDBLookupCombo25: TJvDBLookupCombo
        Left = 15
        Top = 173
        Width = 104
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTDOGERENCIALFRETE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTDO'
        LookupDisplay = 'CODTDO'
        LookupSource = dsTdo
        TabOrder = 5
      end
      object JvDBLookupCombo26: TJvDBLookupCombo
        Left = 122
        Top = 173
        Width = 289
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTDOGERENCIALFRETE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTDO'
        LookupDisplay = 'DESCRICAO'
        LookupDisplayIndex = 1
        LookupSource = dsTdo
        TabOrder = 6
      end
      object JvDBLookupCombo27: TJvDBLookupCombo
        Left = 15
        Top = 285
        Width = 104
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTB1FLXGERENCIALCOMPRA'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTB1FLX'
        LookupDisplay = 'CODTB1FLX'
        LookupSource = dsFTB1
        TabOrder = 7
      end
      object JvDBLookupCombo28: TJvDBLookupCombo
        Left = 122
        Top = 285
        Width = 289
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTB1FLXGERENCIALCOMPRA'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTB1FLX'
        LookupDisplay = 'DESCRICAO'
        LookupDisplayIndex = 1
        LookupSource = dsFTB1
        TabOrder = 8
      end
      object JvDBLookupCombo29: TJvDBLookupCombo
        Left = 15
        Top = 333
        Width = 104
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTB1FLXGERENCIALFRETE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTB1FLX'
        LookupDisplay = 'CODTB1FLX'
        LookupSource = dsFTB1
        TabOrder = 9
      end
      object JvDBLookupCombo30: TJvDBLookupCombo
        Left = 122
        Top = 333
        Width = 289
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTB1FLXGERENCIALFRETE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTB1FLX'
        LookupDisplay = 'DESCRICAO'
        LookupDisplayIndex = 1
        LookupSource = dsFTB1
        TabOrder = 10
      end
      object JvDBLookupCombo33: TJvDBLookupCombo
        Left = 16
        Top = 397
        Width = 104
        Height = 21
        DataField = 'CODCXAFRETEPAGAR'
        DataSource = DM.dsParametro
        LookupField = 'CODCXA'
        LookupDisplay = 'CODCXA'
        LookupSource = dsFCXA
        TabOrder = 11
      end
      object JvDBLookupCombo34: TJvDBLookupCombo
        Left = 122
        Top = 397
        Width = 289
        Height = 21
        DataField = 'CODCXAFRETEPAGAR'
        DataSource = DM.dsParametro
        LookupField = 'CODCXA'
        LookupDisplay = 'DESCRICAO'
        LookupSource = dsFCXA
        TabOrder = 12
      end
      object JvDBLookupCombo31: TJvDBLookupCombo
        Left = 15
        Top = 221
        Width = 104
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTDOGERENCIALFRETEPAGAR'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTDO'
        LookupDisplay = 'CODTDO'
        LookupSource = dsTdo
        TabOrder = 13
      end
      object JvDBLookupCombo32: TJvDBLookupCombo
        Left = 122
        Top = 221
        Width = 289
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTDOGERENCIALFRETEPAGAR'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTDO'
        LookupDisplay = 'DESCRICAO'
        LookupDisplayIndex = 1
        LookupSource = dsTdo
        TabOrder = 14
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Fechamento Gerencial II'
      ImageIndex = 3
      object GroupBox1: TGroupBox
        Left = 16
        Top = 11
        Width = 428
        Height = 138
        Caption = #192' Pagar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object Label32: TLabel
          Left = 15
          Top = 27
          Width = 100
          Height = 13
          Caption = 'Evento - Apropria'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label33: TLabel
          Left = 15
          Top = 75
          Width = 69
          Height = 13
          Caption = 'Evento - Baixa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object JvDBLookupCombo35: TJvDBLookupCombo
          Left = 15
          Top = 44
          Width = 104
          Height = 23
          DropDownWidth = 500
          DataField = 'CODEVENTOAPROPPAGAR'
          DataSource = DM.dsParametro
          FieldsDelimiter = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          LookupField = 'CODEVENTO'
          LookupDisplay = 'CODEVENTO'
          LookupSource = dsEvento
          ParentFont = False
          TabOrder = 0
        end
        object JvDBLookupCombo36: TJvDBLookupCombo
          Left = 122
          Top = 44
          Width = 289
          Height = 23
          DropDownWidth = 500
          DataField = 'CODEVENTOAPROPPAGAR'
          DataSource = DM.dsParametro
          FieldsDelimiter = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          LookupField = 'CODEVENTO'
          LookupDisplay = 'NOME'
          LookupDisplayIndex = 1
          LookupSource = dsEvento
          ParentFont = False
          TabOrder = 1
        end
        object JvDBLookupCombo37: TJvDBLookupCombo
          Left = 15
          Top = 92
          Width = 104
          Height = 23
          DropDownWidth = 500
          DataField = 'CODEVENTOBAIXAPAGAR'
          DataSource = DM.dsParametro
          FieldsDelimiter = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          LookupField = 'CODEVENTO'
          LookupDisplay = 'CODEVENTO'
          LookupSource = dsEvento
          ParentFont = False
          TabOrder = 2
        end
        object JvDBLookupCombo38: TJvDBLookupCombo
          Left = 122
          Top = 92
          Width = 289
          Height = 23
          DropDownWidth = 500
          DataField = 'CODEVENTOBAIXAPAGAR'
          DataSource = DM.dsParametro
          FieldsDelimiter = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          LookupField = 'CODEVENTO'
          LookupDisplay = 'NOME'
          LookupDisplayIndex = 1
          LookupSource = dsEvento
          ParentFont = False
          TabOrder = 3
        end
      end
      object GroupBox2: TGroupBox
        Left = 16
        Top = 156
        Width = 428
        Height = 138
        Caption = #192' Receber'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        object Label34: TLabel
          Left = 15
          Top = 27
          Width = 100
          Height = 13
          Caption = 'Evento - Apropria'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label35: TLabel
          Left = 15
          Top = 75
          Width = 69
          Height = 13
          Caption = 'Evento - Baixa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object JvDBLookupCombo39: TJvDBLookupCombo
          Left = 15
          Top = 44
          Width = 104
          Height = 23
          DropDownWidth = 500
          DataField = 'CODEVENTOAPROPRECEBER'
          DataSource = DM.dsParametro
          FieldsDelimiter = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          LookupField = 'CODEVENTO'
          LookupDisplay = 'CODEVENTO'
          LookupSource = dsEvento
          ParentFont = False
          TabOrder = 0
        end
        object JvDBLookupCombo40: TJvDBLookupCombo
          Left = 122
          Top = 44
          Width = 289
          Height = 23
          DropDownWidth = 500
          DataField = 'CODEVENTOAPROPRECEBER'
          DataSource = DM.dsParametro
          FieldsDelimiter = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          LookupField = 'CODEVENTO'
          LookupDisplay = 'NOME'
          LookupDisplayIndex = 1
          LookupSource = dsEvento
          ParentFont = False
          TabOrder = 1
        end
        object JvDBLookupCombo41: TJvDBLookupCombo
          Left = 15
          Top = 92
          Width = 104
          Height = 23
          DropDownWidth = 500
          DataField = 'CODEVENTOBAIXARECEBER'
          DataSource = DM.dsParametro
          FieldsDelimiter = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          LookupField = 'CODEVENTO'
          LookupDisplay = 'CODEVENTO'
          LookupSource = dsEvento
          ParentFont = False
          TabOrder = 2
        end
        object JvDBLookupCombo42: TJvDBLookupCombo
          Left = 122
          Top = 92
          Width = 289
          Height = 23
          DropDownWidth = 500
          DataField = 'CODEVENTOBAIXARECEBER'
          DataSource = DM.dsParametro
          FieldsDelimiter = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          LookupField = 'CODEVENTO'
          LookupDisplay = 'NOME'
          LookupDisplayIndex = 1
          LookupSource = dsEvento
          ParentFont = False
          TabOrder = 3
        end
      end
    end
    object TabSheet1: TTabSheet
      Caption = 'Movimentos'
      ImageIndex = 1
      object Label3: TLabel
        Left = 8
        Top = 8
        Width = 145
        Height = 13
        Caption = '&1. Tipo de Movimento Estoque'
      end
      object Label7: TLabel
        Left = 8
        Top = 54
        Width = 130
        Height = 13
        Caption = '&2. Tipo de Movimento Frete'
      end
      object Label8: TLabel
        Left = 8
        Top = 99
        Width = 172
        Height = 13
        Caption = '&3. Tipo de Movimento Nota Principal'
      end
      object Label9: TLabel
        Left = 8
        Top = 145
        Width = 150
        Height = 13
        Caption = '&4. Tipo de Movimento Remessa'
      end
      object Label2: TLabel
        Left = 8
        Top = 190
        Width = 137
        Height = 13
        Caption = '&5. Tipo de Movimento Classe'
      end
      object Label1: TLabel
        Left = 8
        Top = 238
        Width = 147
        Height = 13
        Caption = '&6. Tipo de Movimento Compras'
      end
      object Label6: TLabel
        Left = 8
        Top = 286
        Width = 171
        Height = 13
        Caption = '&7. Tipo de Movimento Venda Ordem'
      end
      object Label10: TLabel
        Left = 8
        Top = 329
        Width = 174
        Height = 13
        Caption = '&8. Tipo de Movimento Remessa (VO)'
      end
      object Label18: TLabel
        Left = 7
        Top = 376
        Width = 179
        Height = 13
        Caption = '9&.Toler'#226'ncia Excesso Pesagem (V.O.)'
      end
      object Label19: TLabel
        Left = 133
        Top = 397
        Width = 13
        Height = 13
        Caption = 'Kg'
      end
      object Label37: TLabel
        Left = 311
        Top = 238
        Width = 272
        Height = 13
        Caption = '&10. Tipo de Movimento Simples Remessa (VO) - Terceiros'
      end
      object Label38: TLabel
        Left = 311
        Top = 286
        Width = 202
        Height = 13
        Caption = '&11. Tipo de Movimento Entrega - Terceiros'
      end
      object lcbCodTmv: TJvDBLookupCombo
        Left = 8
        Top = 25
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVESTOQUE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupSource = dsTTmv
        TabOrder = 0
      end
      object lcbDescTmv: TJvDBLookupCombo
        Left = 108
        Top = 25
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVESTOQUE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsTTmv
        TabOrder = 1
      end
      object JvDBLookupCombo4: TJvDBLookupCombo
        Left = 8
        Top = 71
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVFRETE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupSource = dsTTmv
        TabOrder = 2
      end
      object JvDBLookupCombo5: TJvDBLookupCombo
        Left = 108
        Top = 71
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVFRETE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsTTmv
        TabOrder = 3
      end
      object JvDBLookupCombo7: TJvDBLookupCombo
        Left = 8
        Top = 116
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVMAE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupSource = dsTTmv
        TabOrder = 4
      end
      object JvDBLookupCombo8: TJvDBLookupCombo
        Left = 108
        Top = 116
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVMAE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsTTmv
        TabOrder = 5
      end
      object JvDBLookupCombo10: TJvDBLookupCombo
        Left = 8
        Top = 162
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVREMESSA'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupSource = dsTTmv
        TabOrder = 6
      end
      object JvDBLookupCombo11: TJvDBLookupCombo
        Left = 108
        Top = 162
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVREMESSA'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsTTmv
        TabOrder = 7
      end
      object JvDBLookupCombo1: TJvDBLookupCombo
        Left = 8
        Top = 207
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVCLASSE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupSource = dsTTmv
        TabOrder = 8
      end
      object JvDBLookupCombo2: TJvDBLookupCombo
        Left = 108
        Top = 207
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVCLASSE'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsTTmv
        TabOrder = 9
      end
      object JvDBLookupCombo3: TJvDBLookupCombo
        Left = 8
        Top = 255
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVCOMPRA'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupSource = dsTTmv
        TabOrder = 10
      end
      object JvDBLookupCombo6: TJvDBLookupCombo
        Left = 108
        Top = 255
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVCOMPRA'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsTTmv
        TabOrder = 11
      end
      object JvDBLookupCombo15: TJvDBLookupCombo
        Left = 8
        Top = 303
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVVENDAORDEM'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupSource = dsTTmv
        TabOrder = 12
      end
      object JvDBLookupCombo16: TJvDBLookupCombo
        Left = 108
        Top = 303
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVVENDAORDEM'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsTTmv
        TabOrder = 13
      end
      object JvDBLookupCombo17: TJvDBLookupCombo
        Left = 8
        Top = 346
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVSIMPLESREMESSAVO'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupSource = dsTTmv
        TabOrder = 14
      end
      object JvDBLookupCombo18: TJvDBLookupCombo
        Left = 108
        Top = 346
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVSIMPLESREMESSAVO'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsTTmv
        TabOrder = 15
      end
      object Panel1: TPanel
        Left = 312
        Top = 24
        Width = 353
        Height = 193
        Caption = 'Panel1'
        TabOrder = 16
        object DBGridEh1: TDBGridEh
          Left = 1
          Top = 57
          Width = 351
          Height = 135
          Align = alClient
          DataSource = dsSerieFilial
          Flat = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          FooterColor = clWindow
          FooterFont.Charset = DEFAULT_CHARSET
          FooterFont.Color = clWindowText
          FooterFont.Height = -11
          FooterFont.Name = 'MS Sans Serif'
          FooterFont.Style = []
          ParentFont = False
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clNavy
          TitleFont.Height = -11
          TitleFont.Name = 'Arial'
          TitleFont.Style = [fsBold]
          Columns = <
            item
              EditButtons = <>
              FieldName = 'CODFILIAL'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'NOME'
              Footers = <>
              Width = 224
            end
            item
              EditButtons = <>
              FieldName = 'SERIE'
              Footers = <>
            end>
        end
        object Panel2: TPanel
          Left = 1
          Top = 1
          Width = 351
          Height = 56
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object Label12: TLabel
            Left = 8
            Top = 8
            Width = 36
            Height = 13
            Caption = '&1. S'#233'rie'
          end
          object BitBtn1: TBitBtn
            Left = 136
            Top = 24
            Width = 75
            Height = 25
            Caption = 'OK'
            Default = True
            TabOrder = 0
            OnClick = BitBtn1Click
            Glyph.Data = {
              DE010000424DDE01000000000000760000002800000024000000120000000100
              0400000000006801000000000000000000001000000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              3333333333333333333333330000333333333333333333333333F33333333333
              00003333344333333333333333388F3333333333000033334224333333333333
              338338F3333333330000333422224333333333333833338F3333333300003342
              222224333333333383333338F3333333000034222A22224333333338F338F333
              8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
              33333338F83338F338F33333000033A33333A222433333338333338F338F3333
              0000333333333A222433333333333338F338F33300003333333333A222433333
              333333338F338F33000033333333333A222433333333333338F338F300003333
              33333333A222433333333333338F338F00003333333333333A22433333333333
              3338F38F000033333333333333A223333333333333338F830000333333333333
              333A333333333333333338330000333333333333333333333333333333333333
              0000}
            NumGlyphs = 2
          end
          object dbSerie: TEdit
            Left = 8
            Top = 24
            Width = 121
            Height = 21
            TabOrder = 1
          end
        end
      end
      object DBEdit1: TDBEdit
        Left = 7
        Top = 393
        Width = 123
        Height = 21
        DataField = 'TOLERANCIAEXCESSOPESAGEM'
        DataSource = DM.dsParametro
        TabOrder = 17
      end
      object JvDBLookupCombo44: TJvDBLookupCombo
        Left = 311
        Top = 255
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVSIMPLESREMESSAVOTERC'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupSource = dsTTmv
        TabOrder = 18
      end
      object JvDBLookupCombo45: TJvDBLookupCombo
        Left = 411
        Top = 255
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVSIMPLESREMESSAVOTERC'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'CODTMV'
        LookupDisplay = 'CODTMV;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsTTmv
        TabOrder = 19
      end
      object JvDBLookupCombo46: TJvDBLookupCombo
        Left = 311
        Top = 303
        Width = 97
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVSIMPLESREMESSAENTERC'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'IDTIPONF'
        LookupDisplay = 'IDTIPONF'
        LookupSource = dsTipoNF
        TabOrder = 20
      end
      object JvDBLookupCombo47: TJvDBLookupCombo
        Left = 411
        Top = 303
        Width = 182
        Height = 23
        DropDownWidth = 500
        DataField = 'CODTMVSIMPLESREMESSAENTERC'
        DataSource = DM.dsParametro
        FieldsDelimiter = '|'
        LookupField = 'IDTIPONF'
        LookupDisplay = 'DESCRICAO'
        LookupDisplayIndex = 1
        LookupSource = dsTipoNF
        TabOrder = 21
      end
    end
    object TabSheet4: TTabSheet
      Caption = 'Email'
      ImageIndex = 4
      object GroupBox3: TGroupBox
        Left = 8
        Top = 8
        Width = 449
        Height = 116
        Caption = 'Configura'#231#245'es de Envio'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object Label39: TLabel
          Left = 19
          Top = 21
          Width = 31
          Height = 13
          Caption = 'SMTP'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Verdana'
          Font.Style = []
          ParentFont = False
        end
        object Label40: TLabel
          Left = 323
          Top = 21
          Width = 30
          Height = 13
          Caption = 'Porta'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Verdana'
          Font.Style = []
          ParentFont = False
        end
        object Label41: TLabel
          Left = 19
          Top = 63
          Width = 43
          Height = 13
          Caption = 'Usu'#225'rio'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Verdana'
          Font.Style = []
          ParentFont = False
        end
        object Label42: TLabel
          Left = 193
          Top = 63
          Width = 36
          Height = 13
          Caption = 'Senha'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Verdana'
          Font.Style = []
          ParentFont = False
        end
        object edtHost: TDBEdit
          Left = 19
          Top = 35
          Width = 295
          Height = 22
          DataField = 'SERVIDORSMTP'
          DataSource = DM.dsParametro
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object edtUsuario: TDBEdit
          Left = 19
          Top = 77
          Width = 167
          Height = 22
          DataField = 'USUARIO'
          DataSource = DM.dsParametro
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object edtSenha: TDBEdit
          Left = 193
          Top = 77
          Width = 129
          Height = 22
          DataField = 'SENHA'
          DataSource = DM.dsParametro
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          PasswordChar = '*'
          TabOrder = 3
        end
        object edtPorta: TDBEdit
          Left = 323
          Top = 35
          Width = 102
          Height = 22
          DataField = 'PORTA'
          DataSource = DM.dsParametro
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object chkAutenticar: TDBCheckBox
          Left = 335
          Top = 79
          Width = 86
          Height = 17
          Caption = 'Autentica'#231#227'o'
          DataField = 'UTILIZAAUTENTICACAO'
          DataSource = DM.dsParametro
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          ValueChecked = 'S'
          ValueUnchecked = 'N'
        end
      end
      object GroupBox4: TGroupBox
        Left = 8
        Top = 129
        Width = 449
        Height = 75
        Caption = 'Configura'#231#245'es de Envio de Mensagens'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        object Label43: TLabel
          Left = 19
          Top = 22
          Width = 16
          Height = 13
          Caption = 'De'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Verdana'
          Font.Style = []
          ParentFont = False
        end
        object edtDe: TDBEdit
          Left = 19
          Top = 36
          Width = 334
          Height = 22
          DataField = 'DE'
          DataSource = DM.dsParametro
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object Button1: TButton
          Left = 362
          Top = 35
          Width = 75
          Height = 25
          Caption = 'Testar'
          TabOrder = 1
          OnClick = Button1Click
        end
      end
      object GroupBox5: TGroupBox
        Left = 8
        Top = 209
        Width = 449
        Height = 109
        Caption = 'Mensagem de Emerg'#234'ncia'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        object Label44: TLabel
          Left = 19
          Top = 19
          Width = 69
          Height = 13
          Caption = 'Destinat'#225'rio'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Verdana'
          Font.Style = []
          ParentFont = False
        end
        object Label46: TLabel
          Left = 19
          Top = 60
          Width = 33
          Height = 13
          Caption = 'C'#243'pia'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Verdana'
          Font.Style = []
          ParentFont = False
        end
        object DBEdit3: TDBEdit
          Left = 19
          Top = 33
          Width = 407
          Height = 22
          DataField = 'DESTINATARIOEMERGENCIA'
          DataSource = DM.dsParametro
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object DBEdit5: TDBEdit
          Left = 19
          Top = 74
          Width = 407
          Height = 22
          DataField = 'COPIA'
          DataSource = DM.dsParametro
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
      end
      object GroupBox6: TGroupBox
        Left = 8
        Top = 323
        Width = 449
        Height = 109
        Caption = 'Mensagem da Rotina de Seguran'#231'a (Inatividade)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
        object Label45: TLabel
          Left = 19
          Top = 19
          Width = 69
          Height = 13
          Caption = 'Destinat'#225'rio'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Verdana'
          Font.Style = []
          ParentFont = False
        end
        object Label47: TLabel
          Left = 19
          Top = 60
          Width = 33
          Height = 13
          Caption = 'C'#243'pia'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Verdana'
          Font.Style = []
          ParentFont = False
        end
        object DBEdit4: TDBEdit
          Left = 19
          Top = 33
          Width = 407
          Height = 22
          DataField = 'DESTINATARIOSEGURANCA'
          DataSource = DM.dsParametro
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object DBEdit6: TDBEdit
          Left = 19
          Top = 74
          Width = 407
          Height = 22
          DataField = 'COPIAOCULTA'
          DataSource = DM.dsParametro
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
      end
    end
  end
  object AdvDockPanel1: TAdvDockPanel
    Left = 0
    Top = 473
    Width = 683
    Height = 44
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
      Width = 226
      Height = 29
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
      object AdvToolBarSeparator1: TAdvToolBarSeparator
        Left = 101
        Top = 2
        Width = 10
        Height = 31
        LineColor = clBtnShadow
      end
      object btOK: TAdvGlowButton
        Left = 2
        Top = 2
        Width = 99
        Height = 25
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
        TabOrder = 0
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
      object btSair: TAdvGlowButton
        Left = 111
        Top = 2
        Width = 101
        Height = 25
        Caption = '&Sair'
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
        TabOrder = 1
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
  object qRel: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT ITEM_ID, ITEM_NAME'
      'FROM CRMITEM'
      'ORDER BY ITEM_NAME')
    Left = 496
    Top = 112
    object qRelITEM_ID: TAutoIncField
      FieldName = 'ITEM_ID'
      Origin = 'BD.RCITEM.ITEM_ID'
    end
    object qRelITEM_NAME: TStringField
      FieldName = 'ITEM_NAME'
      Origin = 'BD.RCITEM.ITEM_NAME'
      FixedChar = True
      Size = 60
    end
  end
  object dsRel: TDataSource
    DataSet = qRel
    Left = 464
    Top = 112
  end
  object qTTmv: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODTMV, NOME'
      'FROM TTMV'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA'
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
    Left = 496
    Top = 144
    ParamData = <
      item
        DataType = ftSmallint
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
    Left = 464
    Top = 144
  end
  object qSerie: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT SERIE'
      'FROM TSERIE'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA')
    Left = 496
    Top = 176
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qSerieSERIE: TStringField
      FieldName = 'SERIE'
      Origin = 'BD.TSERIE.SERIE'
      FixedChar = True
      Size = 4
    end
  end
  object dsSerie: TDataSource
    DataSet = qSerie
    Left = 464
    Top = 176
  end
  object qCxa: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCOLIGADA, CODCXA, DESCRICAO'
      'FROM FCXA'
      'WHERE (CODCOLIGADA =:P_CODCOLIGADA OR CODCOLIGADA = 0)'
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
    Left = 496
    Top = 40
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qCxaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCXA.CODCOLIGADA'
    end
    object qCxaCODCXA: TStringField
      FieldName = 'CODCXA'
      Origin = 'BD.FCXA.CODCXA'
      FixedChar = True
      Size = 10
    end
    object qCxaDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.FCXA.DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
  object dsCxa: TDataSource
    DataSet = qCxa
    Left = 464
    Top = 40
  end
  object qTdo: TQuery
    DatabaseName = 'BD2'
    SQL.Strings = (
      'SELECT CODTDO, DESCRICAO'
      'FROM FTDO'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA'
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
    Top = 40
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTdoCODTDO: TStringField
      FieldName = 'CODTDO'
      Origin = 'BD.FTDO.CODTDO'
      FixedChar = True
      Size = 10
    end
    object qTdoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.FTDO.DESCRICAO'
      FixedChar = True
      Size = 40
    end
  end
  object dsTdo: TDataSource
    DataSet = qTdo
    Left = 544
    Top = 40
  end
  object dsFornecedor: TDataSource
    DataSet = qFornecedor
    Left = 464
    Top = 216
  end
  object qFornecedor: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCOLIGADA, CODCFO, NOME'
      'FROM FCFO'
      'WHERE (CODCOLIGADA =:P_CODCOLIGADA OR CODCOLIGADA = 0) AND'
      '               ATIVO = 1 AND PAGREC <> 1'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 496
    Top = 216
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFornecedorCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCFO.CODCOLIGADA'
    end
    object qFornecedorCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.FCFO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qFornecedorNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.FCFO.NOME'
      FixedChar = True
      Size = 60
    end
  end
  object dsTTmvEntrada: TDataSource
    DataSet = qTTmvEntradaQuery
    Left = 552
    Top = 136
  end
  object qTTmvEntradaQuery: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODTMV, NOME'
      'FROM TTMV'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA AND'
      '              LEN(CODTMV) = 6 AND '
      '              CODTMV LIKE '#39'1%'#39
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
    Left = 584
    Top = 136
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTTmvEntradaQueryCODTMV: TStringField
      FieldName = 'CODTMV'
      FixedChar = True
      Size = 10
    end
    object qTTmvEntradaQueryNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsProduto: TDataSource
    DataSet = qProduto
    Left = 552
    Top = 168
  end
  object qProduto: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDPRD, CODIGOPRD, NOMEFANTASIA'
      'FROM TPRD'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA '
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
    Left = 584
    Top = 168
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qProdutoIDPRD: TIntegerField
      FieldName = 'IDPRD'
      Origin = 'BD.TPRD.IDPRD'
    end
    object qProdutoCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      Origin = 'BD.TPRD.CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qProdutoNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.TPRD.NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
  end
  object qSerieFilail: TQuery
    AfterOpen = qSerieFilailAfterOpen
    AfterEdit = qSerieFilailAfterEdit
    AfterPost = qSerieFilailAfterPost
    AfterScroll = qSerieFilailAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT B.CODFILIAL, B.NOMEFANTASIA NOME, A.SERIE'
      'FROM CRMSERIECALCFILIAL A'
      
        'RIGHT  JOIN GFILIAL B ON B.CODCOLIGADA = A.CODCOLIGADA AND A.COD' +
        'FILIAL = B.CODFILIAL'
      'WHERE B.CODCOLIGADA =:P_CODCOLIGADA'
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
    Left = 496
    Top = 256
    ParamData = <
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
        Value = 0
      end>
    object qSerieFilailCODFILIAL: TSmallintField
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
      Origin = 'BD.GFILIAL.CODFILIAL'
    end
    object qSerieFilailNOME: TStringField
      DisplayLabel = 'Nome Filial'
      FieldName = 'NOME'
      Origin = 'BD.GFILIAL.NOME'
      FixedChar = True
      Size = 100
    end
    object qSerieFilailSERIE: TStringField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'SERIE'
      Origin = 'BD.CRMSERIECALCFILIAL.SERIE'
      FixedChar = True
      Size = 3
    end
  end
  object dsSerieFilial: TDataSource
    DataSet = qSerieFilail
    Left = 464
    Top = 256
  end
  object qTcpg: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCPG, NOME'
      'FROM TCPG'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 496
    Top = 288
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTcpgCODCPG: TStringField
      FieldName = 'CODCPG'
      Origin = 'BD.TCPG.CODCPG'
      FixedChar = True
      Size = 5
    end
    object qTcpgNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.TCPG.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsTcPg: TDataSource
    DataSet = qTcpg
    Left = 464
    Top = 288
  end
  object Senha: TLbBlowfish
    CipherMode = cmECB
    Left = 340
    Top = 64
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT'
      '          CODFILIAL,'
      '          NOMEFANTASIA NOME'
      'FROM'
      '          GFILIAL'
      'WHERE'
      '          CODCOLIGADA = :P_COLIGADA')
    Left = 424
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'P_COLIGADA'
        ParamType = ptInput
      end>
    object qFilialCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
      Origin = 'BD.GFILIAL.CODFILIAL'
    end
    object qFilialNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.GFILIAL.NOME'
      FixedChar = True
      Size = 60
    end
  end
  object dsFilial: TDataSource
    DataSet = qFilial
    Left = 392
    Top = 32
  end
  object dsFTB1: TDataSource
    DataSet = qFTB1
    Left = 544
    Top = 80
  end
  object qFTB1: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODTB1FLX, DESCRICAO '
      '  FROM FTB1'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '   AND ATIVO = 1'
      'ORDER BY CODTB1FLX')
    Left = 576
    Top = 80
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFTB1CODTB1FLX: TStringField
      FieldName = 'CODTB1FLX'
      Origin = 'BD2.FTB1.CODTB1FLX'
      FixedChar = True
      Size = 25
    end
    object qFTB1DESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD2.FTB1.DESCRICAO'
      FixedChar = True
      Size = 40
    end
  end
  object dsFCXA: TDataSource
    DataSet = qFCXA
    Left = 552
    Top = 208
  end
  object qFCXA: TQuery
    DatabaseName = 'BD2'
    SQL.Strings = (
      'SELECT CODCXA,'
      '       DESCRICAO'
      '  FROM FCXA'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '   AND ATIVA = 1'
      'ORDER BY CODCXA')
    Left = 584
    Top = 208
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFCXACODCXA: TStringField
      FieldName = 'CODCXA'
      Origin = 'BD2.FCXA.CODCXA'
      FixedChar = True
      Size = 10
    end
    object qFCXADESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD2.FCXA.DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
  object dsEvento: TDataSource
    DataSet = qEvento
    Left = 544
    Top = 248
  end
  object qEvento: TQuery
    DatabaseName = 'BD2'
    SQL.Strings = (
      'SELECT CODEVENTO, NOME '
      '  FROM TEVENTOSCONT'
      ' WHERE INATIVO = 0'
      'AND CODCOLIGADA =:P_CODCOLIGADA'
      'ORDER BY CODEVENTO'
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
    Top = 248
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qEventoCODEVENTO: TSmallintField
      FieldName = 'CODEVENTO'
      Origin = 'BD2.TEVENTOSCONT.CODEVENTO'
    end
    object qEventoNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD2.TEVENTOSCONT.NOME'
      FixedChar = True
      Size = 80
    end
  end
  object dsUsuario: TDataSource
    DataSet = qUsuario
    Left = 464
    Top = 75
  end
  object qUsuario: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODUSUARIO, NOME'
      '  FROM CRMUSUARIO'
      ' ORDER BY CODUSUARIO ')
    Left = 496
    Top = 75
    object qUsuarioCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Origin = 'BD.CRMUSUARIO.CODUSUARIO'
      FixedChar = True
      Size = 30
    end
    object qUsuarioNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMUSUARIO.NOME'
      FixedChar = True
      Size = 50
    end
  end
  object qTipoNF: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT *'
      'FROM CRMTIPONF'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 496
    Top = 320
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTipoNFCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMTIPONF.CODCOLIGADA'
    end
    object qTipoNFIDTIPONF: TIntegerField
      FieldName = 'IDTIPONF'
      Origin = 'BD.CRMTIPONF.IDTIPONF'
    end
    object qTipoNFDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMTIPONF.DESCRICAO'
      FixedChar = True
      Size = 40
    end
  end
  object dsTipoNF: TDataSource
    DataSet = qTipoNF
    Left = 464
    Top = 320
  end
end
