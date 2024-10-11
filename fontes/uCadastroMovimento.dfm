object fCadastroMovimento: TfCadastroMovimento
  Left = 278
  Top = 46
  Width = 888
  Height = 570
  VertScrollBar.Style = ssFlat
  BorderIcons = []
  Caption = ' [00031] - Cadastro de Or'#231'amento'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poMainFormCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnPaint = FormPaint
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object qryTprdLocLabel: TLabel
    Left = 10
    Top = 98
    Width = 38
    Height = 20
    Caption = 'Filial'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 880
    Height = 493
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Identifica'#231#227'o'
      object Label6: TLabel
        Left = 0
        Top = 63
        Width = 160
        Height = 24
        AutoSize = False
        Caption = 'Data de Emiss'#227'o...:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 312
        Top = 6
        Width = 68
        Height = 20
        Caption = 'Usu'#225'rio:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dbUsuario: TDBText
        Left = 384
        Top = 8
        Width = 65
        Height = 17
        DataField = 'USUARIOCRIACAO'
      end
      object dbIDMov: TDBText
        Left = 768
        Top = 5
        Width = 139
        Height = 17
        DataField = 'IDMOV'
        DataSource = DM.dsMovimento
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 646
        Top = 6
        Width = 111
        Height = 20
        Caption = 'N. Or'#231'amento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label7: TLabel
        Left = 298
        Top = 63
        Width = 160
        Height = 24
        AutoSize = False
        Caption = 'Data de Sa'#237'da..:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbVencimento: TLabel
        Left = 516
        Top = 277
        Width = 181
        Height = 24
        AutoSize = False
        Caption = 'Data de Vencimento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object Label9: TLabel
        Left = 2
        Top = 138
        Width = 38
        Height = 20
        Caption = 'Filial'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 0
        Top = 192
        Width = 57
        Height = 20
        Caption = 'Cliente'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label11: TLabel
        Left = 0
        Top = 258
        Width = 42
        Height = 20
        Caption = 'Fone'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dbFoneCliente: TDBText
        Left = 48
        Top = 260
        Width = 88
        Height = 16
        AutoSize = True
        DataField = 'TELEFONE'
        DataSource = dsCliente
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 248
        Top = 258
        Width = 30
        Height = 20
        Caption = 'Fax'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dbFaxCliente: TDBText
        Left = 288
        Top = 260
        Width = 79
        Height = 16
        AutoSize = True
        DataField = 'FAX'
        DataSource = dsCliente
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label13: TLabel
        Left = 0
        Top = 241
        Width = 51
        Height = 20
        Caption = 'E-mail'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dbEmailCliente: TDBText
        Left = 56
        Top = 243
        Width = 91
        Height = 16
        AutoSize = True
        DataField = 'EMAIL'
        DataSource = dsCliente
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object dbCidade: TDBText
        Left = 528
        Top = 245
        Width = 60
        Height = 16
        AutoSize = True
        DataField = 'CIDADE'
        DataSource = dsCliente
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label33: TLabel
        Left = 456
        Top = 243
        Width = 57
        Height = 20
        Caption = 'Cidade'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label20: TLabel
        Left = 0
        Top = 275
        Width = 117
        Height = 20
        Caption = 'Pedido Cliente'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label25: TLabel
        Left = 183
        Top = 277
        Width = 197
        Height = 20
        Caption = 'Condi'#231#227'o de Pagamento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label21: TLabel
        Left = 315
        Top = 28
        Width = 54
        Height = 20
        Caption = 'Status'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object Label19: TLabel
        Left = 646
        Top = 30
        Width = 81
        Height = 20
        Caption = 'N. Auxiliar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText1: TDBText
        Left = 768
        Top = 31
        Width = 97
        Height = 17
        DataField = 'IDMOVGERADO'
        DataSource = DM.dsMovimento
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label24: TLabel
        Left = 0
        Top = 278
        Width = 124
        Height = 20
        Caption = 'Transportadora'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object Label14: TLabel
        Left = -1
        Top = 328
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
      object Label15: TLabel
        Left = 328
        Top = 349
        Width = 44
        Height = 20
        Caption = 'Frete'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object sbCliente: TSpeedButton
        Left = 816
        Top = 216
        Width = 23
        Height = 22
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          1800000000000003000074120000741200000000000000000000DCDCDCCCCCCC
          CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCDCDCDCFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFF84848463646463636364646465656565656564646463
          6363636464848485FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF666565706E6D
          7975747B77766665656969687B7776797674716E6E606266FFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFF707070A19F9D7C78776666665555555455556564647C
          7877A19F9E595D65CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCDCDCDC666665C4C2C1
          6565657474743131314141417979795B5B5BC0BEBE575756B67C08B67B06B47A
          07B47B09B67E0EBF9A50C6C6C66F6F6D81817FC3C2C18E8D8D8E8D8DC1C0C06C
          6C6B6B6C6BC8CACDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB67E0EFFFFFFF9F9F9
          706D6DE9EEF0312F2F2B2A29E3E9ED807F80E2E2E2F5F4F4FAFBFDFFFFFFFFFF
          FFFFFFFFFFFFFFB47B09FFFFFFFFFFFFFEFEFEB1CEDD6EAFD05392B683835FFF
          FFFFC2BEBDBEBBBBD5D4D5EDEDEEECEBEDEBEBEDFFFFFFB47B08FFFFFFFFFFFF
          D5D6D788CCEE80C1E46FAFD25B95B3FBFFFFDBDBE3D6D9E7D5D7E6D3D6E5D2D5
          E3D1D4DFFFFFFFB47B09FFFFFFFFFFFF3B5C81A8EFFF8FD2F17EBFDF6CAFD34C
          6B9CFFD408F8CE0EF6CC0FF6CC0EF6CB0CF5C902FFFFFFB47B0AFFFFFFFFFFFF
          0A3B6B6AAED274ADD188C6E575B4D7001656FCD841ECCD42E9CA42E9CA42E8CA
          41E8C939FFFFFFB47B0AFFFFFFFFFFFF1145742D79A94E8AB9517AA724427106
          295FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB47B09FFFFFFFFFFFF
          8399B0277AAD3F89BA3B7AAA123E708897B1C7C2BFBEBABAE1E1E3FFFFFFFEEF
          ACF9D944FFFFFFB47B0AFFFFFFFFFFFFFFFFFF7395B21B5E92115289555136FF
          FFFFC0BDBCBEBCBBBCBABAB9B7BDF5E180E3B700FFFFFFB47C0BFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFC88403FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFB67E0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD4AC5EB7
          7F0EB57C09B57B08B57B09B57B09B47B09B57C0AB67E0FCFAA60}
        OnClick = sbClienteClick
      end
      object Label16: TLabel
        Left = 474
        Top = 138
        Width = 75
        Height = 20
        Caption = 'Processo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label17: TLabel
        Left = 618
        Top = 138
        Width = 59
        Height = 20
        Caption = 'Cultura'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label18: TLabel
        Left = 568
        Top = 349
        Width = 139
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Valor Frete'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object sbNat: TSpeedButton
        Left = 288
        Top = 352
        Width = 23
        Height = 22
        Hint = 'Gera Financeiro'
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000C40E0000C40E00000000000000000000005DBE2B005D
          BE8E005DBEF2005DBEF2005DBEF2005DBEF2005DBEF2005DBEF2005DBEF2005D
          BEF2005DBEF2005DBEF2005DBEF2005DBEF2005DBE8E005DBE2B015EC08E308A
          E0FA4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7
          F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF308AE0FA015EC08E0361C3EF4EA6
          F4FF0682F1FFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8
          FEFFF0F8FEFF0582F1FF0582F1FF0682F1FF4EA6F4FF0361C3EF0563C6F24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF0381
          F1FF0381F1FF0381F1FF0381F1FF0582F1FF4FA7F5FF0563C6F20867CAF24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF0381
          F1FF88C4F8FF0381F1FF0381F1FF0582F1FF4FA7F5FF0867CAF20A6ACEF24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF85C2
          F8FFFFFFFFFF0381F1FF0381F1FF0582F1FF4FA7F5FF0A6ACEF20D6DD3F24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF82C1F8FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4FA7F5FF0D6DD3F21071D7F24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF91C8F9FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4FA7F5FF1071D7F21275DCF24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF94CA
          F9FFFFFFFFFF0381F1FF0381F1FF0582F1FF4FA7F5FF1275DCF21578E0F24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF0381
          F1FF97CBF9FF0381F1FF0381F1FF0582F1FF4FA7F5FF1578E0F2187CE5F24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF0381
          F1FF0381F1FF0381F1FF0381F1FF0582F1FF4FA7F5FF187CE5F21A7FE9F24FA7
          F5FF0582F1FFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8
          FEFFF0F8FEFF0381F1FF0381F1FF0582F1FF4FA7F5FF1A7FE9F21D82EDF24FA7
          F5FF0582F1FF0381F1FF0381F1FFF0F8FEFF8AC5F8FF8AC5F8FFF0F8FEFF0381
          F1FF0381F1FF0381F1FF0381F1FF0582F1FF4FA7F5FF1D82EDF21F85F0F24FA7
          F5FF0582F1FF0582F1FF0582F1FF0582F1FFF0F8FEFFF0F8FEFF0582F1FF0582
          F1FF0582F1FF0582F1FF0582F1FF0582F1FF4FA7F5FF1F85F0F22187F3943E9B
          F4FA4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7
          F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF3E9BF4FA2187F3942289F5302289
          F5942289F5F22289F5F22289F5F22289F5F22289F5F22289F5F22289F5F22289
          F5F22289F5F22289F5F22289F5F22289F5F22289F5942289F530}
        OnClick = sbNatClick
      end
      object Label34: TLabel
        Left = 0
        Top = 92
        Width = 130
        Height = 20
        Caption = 'Tipo Nota Fiscal'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object sbGeraFin: TSpeedButton
        Left = 480
        Top = 300
        Width = 23
        Height = 22
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000C40E0000C40E00000000000000000000005DBE2B005D
          BE8E005DBEF2005DBEF2005DBEF2005DBEF2005DBEF2005DBEF2005DBEF2005D
          BEF2005DBEF2005DBEF2005DBEF2005DBEF2005DBE8E005DBE2B015EC08E308A
          E0FA4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7
          F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF308AE0FA015EC08E0361C3EF4EA6
          F4FF0682F1FFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8
          FEFFF0F8FEFF0582F1FF0582F1FF0682F1FF4EA6F4FF0361C3EF0563C6F24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF0381
          F1FF0381F1FF0381F1FF0381F1FF0582F1FF4FA7F5FF0563C6F20867CAF24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF0381
          F1FF88C4F8FF0381F1FF0381F1FF0582F1FF4FA7F5FF0867CAF20A6ACEF24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF85C2
          F8FFFFFFFFFF0381F1FF0381F1FF0582F1FF4FA7F5FF0A6ACEF20D6DD3F24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF82C1F8FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4FA7F5FF0D6DD3F21071D7F24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF91C8F9FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4FA7F5FF1071D7F21275DCF24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF94CA
          F9FFFFFFFFFF0381F1FF0381F1FF0582F1FF4FA7F5FF1275DCF21578E0F24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF0381
          F1FF97CBF9FF0381F1FF0381F1FF0582F1FF4FA7F5FF1578E0F2187CE5F24FA7
          F5FF0582F1FFF0F8FEFF0381F1FF0381F1FF0381F1FF0381F1FF0381F1FF0381
          F1FF0381F1FF0381F1FF0381F1FF0582F1FF4FA7F5FF187CE5F21A7FE9F24FA7
          F5FF0582F1FFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8FEFFF0F8
          FEFFF0F8FEFF0381F1FF0381F1FF0582F1FF4FA7F5FF1A7FE9F21D82EDF24FA7
          F5FF0582F1FF0381F1FF0381F1FFF0F8FEFF8AC5F8FF8AC5F8FFF0F8FEFF0381
          F1FF0381F1FF0381F1FF0381F1FF0582F1FF4FA7F5FF1D82EDF21F85F0F24FA7
          F5FF0582F1FF0582F1FF0582F1FF0582F1FFF0F8FEFFF0F8FEFF0582F1FF0582
          F1FF0582F1FF0582F1FF0582F1FF0582F1FF4FA7F5FF1F85F0F22187F3943E9B
          F4FA4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7
          F5FF4FA7F5FF4FA7F5FF4FA7F5FF4FA7F5FF3E9BF4FA2187F3942289F5302289
          F5942289F5F22289F5F22289F5F22289F5F22289F5F22289F5F22289F5F22289
          F5F22289F5F22289F5F22289F5F22289F5F22289F5942289F530}
        OnClick = sbGeraFinClick
      end
      object Label35: TLabel
        Left = 578
        Top = 63
        Width = 160
        Height = 24
        AutoSize = False
        Caption = 'Data de Validade:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label38: TLabel
        Left = 389
        Top = 92
        Width = 163
        Height = 20
        Caption = 'Unidade Nota Fiscal'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label41: TLabel
        Left = 669
        Top = 90
        Width = 158
        Height = 20
        Caption = 'N'#186' Consulta Serasa'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dbDataEmissao: TJvDBDateEdit
        Left = 159
        Top = 63
        Width = 121
        Height = 21
        DataField = 'DATAEMISSAO'
        DataSource = DM.dsMovimento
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
        TabOrder = 1
      end
      object GroupBox1: TGroupBox
        Left = 1
        Top = 0
        Width = 306
        Height = 56
        Caption = 'Movimento Gerado Nucleus '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 24
        object Label1: TLabel
          Left = 8
          Top = 16
          Width = 81
          Height = 13
          Caption = 'Id. Movimento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 107
          Top = 18
          Width = 88
          Height = 13
          Caption = 'N'#186' Ped. Cliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 210
          Top = 16
          Width = 80
          Height = 13
          Caption = 'N'#186' Movimento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dbNPedClienteGerado: TDBText
          Left = 107
          Top = 33
          Width = 65
          Height = 17
          DataField = 'NORDEMGERADO'
          DataSource = DM.dsMovimento
        end
        object dbIdMovGerado: TDBText
          Left = 8
          Top = 35
          Width = 65
          Height = 17
          DataField = 'IDMOV'
          DataSource = DM.dsMovimento
        end
        object dbNumeroMovGerado: TDBText
          Left = 210
          Top = 33
          Width = 65
          Height = 17
          DataField = 'NUMEROMOVGERADO'
          DataSource = DM.dsMovimento
        end
      end
      object dbDataValidade: TJvDBDateEdit
        Left = 434
        Top = 63
        Width = 121
        Height = 21
        DataField = 'DATASAIDA'
        DataSource = DM.dsMovimento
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
        TabOrder = 2
      end
      object dbDataEntrega: TJvDBDateEdit
        Left = 517
        Top = 300
        Width = 131
        Height = 21
        DataField = 'DATAVENCIMENTO'
        DataSource = DM.dsMovimento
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
        TabOrder = 17
        Visible = False
      end
      object lcbFilial: TJvDBLookupCombo
        Left = 1
        Top = 159
        Width = 113
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'CODFILIAL'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'CODFILIAL'
        LookupDisplay = 'CODFILIAL;NOME'
        LookupSource = dsFilial
        TabOrder = 7
        OnChange = lcbFilialChange
      end
      object lcbNomeFilial: TJvDBLookupCombo
        Left = 121
        Top = 159
        Width = 352
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'CODFILIAL'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'CODFILIAL'
        LookupDisplay = 'CODFILIAL;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsFilial
        TabOrder = 8
      end
      object lcbCliente: TJvDBLookupCombo
        Left = 0
        Top = 216
        Width = 113
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'CODCFO'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'CODCFO'
        LookupDisplay = 'CODCFO;NOME;CGCCFO'
        LookupSource = dsCliente
        TabOrder = 11
        OnChange = lcbClienteChange
        OnEnter = lcbClienteEnter
      end
      object lcbNomeCliente: TJvDBLookupCombo
        Left = 529
        Top = 216
        Width = 288
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'CODCFO'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'CODCFO'
        LookupDisplay = 'CODCFO;NOME;CGCCFO'
        LookupDisplayIndex = 2
        LookupSource = dsCliente
        TabOrder = 13
        OnChange = lcbClienteChange
        OnEnter = lcbNomeClienteEnter
      end
      object dbCotacao: TDBEdit
        Left = 0
        Top = 301
        Width = 161
        Height = 21
        Color = clInfoBk
        DataField = 'NORDEM'
        DataSource = DM.dsMovimento
        TabOrder = 14
      end
      object lcbCondPagto: TJvDBLookupCombo
        Left = 185
        Top = 300
        Width = 113
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'CODCPG'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'CODCPG'
        LookupDisplay = 'CODCPG;NOME'
        LookupSource = dsCondPagto
        TabOrder = 15
        OnChange = lcbCondPagtoChange
        OnEnter = lcbCondPagtoEnter
      end
      object lcbNomeCondPagto: TJvDBLookupCombo
        Left = 305
        Top = 300
        Width = 168
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'CODCPG'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'CODCPG'
        LookupDisplay = 'CODCPG;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsCondPagto
        TabOrder = 16
        OnChange = lcbCondPagtoChange
        OnEnter = lcbNomeCondPagtoEnter
      end
      object Panel5: TPanel
        Left = 0
        Top = 420
        Width = 872
        Height = 45
        Align = alBottom
        BevelInner = bvLowered
        TabOrder = 25
        object sbCalcular: TJvSpeedButton
          Left = 8
          Top = 8
          Width = 25
          Height = 25
          Flat = True
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000120B0000120B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00337000000000
            73333337777777773F333308888888880333337F3F3F3FFF7F33330808089998
            0333337F737377737F333308888888880333337F3F3F3F3F7F33330808080808
            0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
            0333337F737373737F333308888888880333337F3F3F3F3F7F33330808080808
            0333337F737373737F333308888888880333337F3FFFFFFF7F33330800000008
            0333337F7777777F7F333308000E0E080333337F7FFFFF7F7F33330800000008
            0333337F777777737F333308888888880333337F333333337F33330888888888
            03333373FFFFFFFF733333700000000073333337777777773333}
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -11
          HotTrackFont.Name = 'MS Sans Serif'
          HotTrackFont.Style = []
          NumGlyphs = 2
          OnClick = sbCalcularClick
        end
        object Label27: TLabel
          Left = 41
          Top = 4
          Width = 136
          Height = 13
          Caption = 'Total dos Produtos (R$)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label28: TLabel
          Left = 194
          Top = 4
          Width = 50
          Height = 13
          Caption = 'Total IPI'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label29: TLabel
          Left = 356
          Top = 4
          Width = 77
          Height = 13
          Caption = 'Total L'#237'quido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label32: TLabel
          Left = 514
          Top = 4
          Width = 99
          Height = 13
          Caption = 'Quantidade Total'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dbValorBruto: TDBEdit
          Left = 40
          Top = 20
          Width = 153
          Height = 21
          TabStop = False
          Color = clBtnFace
          DataField = 'VALORBRUTO'
          DataSource = DM.dsMovimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
        end
        object dbTotalIPI: TDBEdit
          Left = 198
          Top = 20
          Width = 153
          Height = 21
          TabStop = False
          Color = clBtnFace
          DataField = 'VALORTOTALIPI'
          DataSource = DM.dsMovimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 1
        end
        object dbTotalOrcamento: TDBEdit
          Left = 356
          Top = 19
          Width = 153
          Height = 21
          TabStop = False
          Color = clBtnFace
          DataField = 'VALORLIQUIDO'
          DataSource = DM.dsMovimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 2
        end
        object dbQuantidade: TDBEdit
          Left = 514
          Top = 19
          Width = 153
          Height = 21
          TabStop = False
          Color = clBtnFace
          DataField = 'QUANTIDADETOTAL'
          DataSource = DM.dsMovimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 3
        end
      end
      object cbStatus: TJvDBComboBox
        Left = 381
        Top = 27
        Width = 145
        Height = 24
        Color = 16776176
        DataField = 'STATUS'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ItemHeight = 16
        Items.Strings = (
          'Pendente'
          'Cancelado'
          'Pre'#231'o M'#233'dio')
        ParentFont = False
        TabOrder = 0
        TabStop = False
        Values.Strings = (
          'A'
          'C'
          'M')
        Visible = False
        ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
        ListSettings.OutfilteredValueFont.Color = clRed
        ListSettings.OutfilteredValueFont.Height = -11
        ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
        ListSettings.OutfilteredValueFont.Style = []
      end
      object lcbCodTransp: TJvDBLookupCombo
        Left = 560
        Top = 439
        Width = 113
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'CODTRA'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'CODTRA'
        LookupDisplay = 'CODTRA;NOME'
        LookupSource = dsTransportadora
        TabOrder = 18
        Visible = False
        OnEnter = lcbCodTranspEnter
      end
      object lcbDescTrans: TJvDBLookupCombo
        Left = 680
        Top = 439
        Width = 177
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'CODTRA'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'CODTRA'
        LookupDisplay = 'CODTRA;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsTransportadora
        TabOrder = 19
        Visible = False
        OnEnter = lcbDescTransEnter
      end
      object JvDBLookupCombo5: TJvDBLookupCombo
        Left = 120
        Top = 216
        Width = 402
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'CODCFO'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'CODCFO'
        LookupDisplay = 'CODCFO;NOME;CGCCFO'
        LookupDisplayIndex = 1
        LookupSource = dsCliente
        TabOrder = 12
        OnChange = lcbClienteChange
        OnEnter = JvDBLookupCombo5Enter
      end
      object JvDBLookupCombo1: TJvDBLookupCombo
        Left = 121
        Top = 351
        Width = 165
        Height = 23
        DropDownWidth = 500
        Color = clBtnFace
        DataField = 'IDNAT'
        DataSource = DM.dsMovimento
        Enabled = False
        FieldsDelimiter = '|'
        LookupField = 'IDNAT'
        LookupDisplay = 'CODNAT;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsNat
        TabOrder = 20
        OnEnter = JvDBLookupCombo1Enter
      end
      object JvDBLookupCombo2: TJvDBLookupCombo
        Left = 1
        Top = 351
        Width = 110
        Height = 23
        DropDownWidth = 500
        Color = clBtnFace
        DataField = 'IDNAT'
        DataSource = DM.dsMovimento
        Enabled = False
        FieldsDelimiter = '|'
        LookupField = 'IDNAT'
        LookupDisplay = 'CODNAT;NOME'
        LookupSource = dsNat
        TabOrder = 21
        OnEnter = JvDBLookupCombo2Enter
      end
      object JvDBRadioPanel1: TJvDBRadioPanel
        Left = 377
        Top = 349
        Width = 199
        Height = 21
        BevelOuter = bvNone
        Columns = 2
        DataField = 'FRETECIFOUFOB'
        DataSource = DM.dsMovimento
        Items.Strings = (
          'CIF'
          'FOB')
        TabOrder = 22
        Values.Strings = (
          '1'
          '2')
        OnChange = JvDBRadioPanel1Change
        OnEnter = JvDBRadioPanel1Enter
      end
      object DBEdit6: TDBEdit
        Left = 477
        Top = 159
        Width = 132
        Height = 21
        Color = clInfoBk
        DataField = 'NUMPROCESSO'
        DataSource = DM.dsMovimento
        TabOrder = 9
      end
      object DBEdit7: TDBEdit
        Left = 712
        Top = 350
        Width = 121
        Height = 21
        DataField = 'VALORFRETE2'
        DataSource = DM.dsMovimento
        TabOrder = 23
      end
      object cbDestaca: TDBCheckBox
        Left = 4
        Top = 398
        Width = 185
        Height = 17
        Caption = 'Destaca Frete'
        DataField = 'DESTACAFRETE'
        DataSource = DM.dsMovimento
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 26
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object DBCheckBox1: TDBCheckBox
        Left = 156
        Top = 398
        Width = 185
        Height = 17
        Caption = 'Venda Ordem'
        DataField = 'NOTAMAE'
        DataSource = DM.dsMovimento
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 27
        ValueChecked = '1'
        ValueUnchecked = '0'
        Visible = False
      end
      object lcbTipoNf: TJvDBLookupCombo
        Left = 1
        Top = 111
        Width = 113
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'IDTIPONF'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'IDTIPONF'
        LookupDisplay = 'IDTIPONF;DESCRICAO'
        LookupSource = dtsTipoNF
        TabOrder = 28
        OnEnter = lcbTipoNfEnter
      end
      object lcbDescrTipoNf: TJvDBLookupCombo
        Left = 121
        Top = 111
        Width = 263
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'IDTIPONF'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'IDTIPONF'
        LookupDisplay = 'IDTIPONF;DESCRICAO'
        LookupDisplayIndex = 1
        LookupSource = dtsTipoNF
        TabOrder = 29
        OnEnter = lcbDescrTipoNfEnter
      end
      object DBCheckBox2: TDBCheckBox
        Left = 304
        Top = 398
        Width = 209
        Height = 17
        Caption = 'Utiliza Transportadora'
        DataField = 'CARREGATTRA'
        DataSource = DM.dsMovimento
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 30
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object lcbCultura: TDBLookupComboBox
        Left = 616
        Top = 160
        Width = 145
        Height = 21
        DataField = 'CULTURA'
        DataSource = DM.dsMovimento
        KeyField = 'CULTCOD'
        ListField = 'CULTNOME'
        ListSource = dmEmbracal.dsCultura
        TabOrder = 10
      end
      object dbValorFreteFOB: TDBEdit
        Left = 712
        Top = 350
        Width = 121
        Height = 21
        DataField = 'VALORFRETEFOB'
        DataSource = DM.dsMovimento
        TabOrder = 31
        Visible = False
      end
      object dtDataValidade: TJvDBDateEdit
        Left = 727
        Top = 63
        Width = 121
        Height = 21
        DataField = 'DATAVALIDADE'
        DataSource = DM.dsMovimento
        Color = clInfoBk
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
        TabOrder = 3
      end
      object dbcOperacaoTerceiro: TDBCheckBox
        Left = 520
        Top = 398
        Width = 209
        Height = 17
        Caption = 'Opera'#231#227'o de Terceiro'
        DataField = 'FLAGOPERACAOTERCEIRO'
        DataSource = DM.dsMovimento
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 32
        ValueChecked = 'S'
        ValueUnchecked = 'N'
      end
      object lcbCODUND: TJvDBLookupCombo
        Left = 390
        Top = 111
        Width = 70
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'CODUND'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'CODUND'
        LookupDisplay = 'CODUND'
        LookupSource = DM.dsTUND
        TabOrder = 4
        TabStop = False
        OnEnter = lcbCODUNDEnter
      end
      object lcbCODUND2: TJvDBLookupCombo
        Left = 462
        Top = 111
        Width = 205
        Height = 23
        DropDownWidth = 500
        Color = clInfoBk
        DataField = 'CODUND'
        DataSource = DM.dsMovimento
        FieldsDelimiter = '|'
        LookupField = 'CODUND'
        LookupDisplay = 'DESCRICAO'
        LookupDisplayIndex = 1
        LookupSource = DM.dsTUND
        TabOrder = 5
        TabStop = False
        OnEnter = lcbCODUND2Enter
      end
      object dbConsultaSerasa: TDBEdit
        Left = 672
        Top = 111
        Width = 174
        Height = 21
        DataField = 'NUMEROCONSULTASERASA'
        DataSource = DM.dsMovimento
        TabOrder = 6
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Itens'
      ImageIndex = 1
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 872
        Height = 33
        Align = alTop
        BevelInner = bvLowered
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -19
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        DesignSize = (
          872
          33)
        object btIncluirItem: TJvSpeedButton
          Left = 6
          Top = 5
          Width = 25
          Height = 25
          Hint = 'Incluir Item'
          Flat = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Glyph.Data = {
            62030000424D6203000000000000420000002800000014000000140000000100
            10000300000020030000120B0000120B00000000000000000000007C0000E003
            00001F000000FF7FFF7FFF7FFF7FDE7BDE7BDE7BDE7BDE7BDE7BDE7BDE7BDE7B
            DE7BDE7BDE7BFF7FFF7FFF7FFF7FFF7FFF7F7B6B9552734E534A534A534A534A
            534A534A534A534A534A534A534AD75ABD77FF7FFF7FFF7FFF7F554AFB5AFA5E
            FA5AFA5AFA5AFA5AFA5AFA5AFA5AFA5AFA5AFA5E1B5F34423A67FF7FFF7FFF7F
            FF7F5546BE77DE7BBE77BE77BE77BE77BE77BE77BE77BE77BE77DE7BFF7F764A
            F85EFF7FFF7FFF7FFF7F54469D73BD779D739D739D739D739D739D739D739D73
            9D739D73BE77554A1863FF7FFF7FFF7FFF7F554A9E735B6B3B675C6B5B6B7C6B
            7C6F7C6B5C6B9D6FBD77BD77DF7B554A1863FF7FFF7FFF7FFF7F554ABE737C6F
            5B675B673B677C6B7D6F7C6B3B677C6FDE77BE77DF7B764A1863FF7FFF7FFF7F
            FF7F554ABE739D737C6B9D739D73BE77DE7BDE7BDE7BDE7BDE7BDE7BFF7F764A
            1863FF7FFF7FFF7FFF7F554ABE77BD737C6B9D737D6FDE77FF7FFF7FFF7FFF7F
            FF7BFF7FFF7F764E1863FF7FFF7FFF7FFF7F554ABE77DE7B9D739D73BD77BE77
            BE739D73BD73BE77DE77BE77FF7F764E1863FF7FFF7FFF7FFF7F554ABE739D73
            5C6B7C6FBE777C6F7D6F7C6B7C6F9D739D737D6FFF7F964E1863FF7FFF7FFF7F
            FF7F554ABE77BD779C739D73BD779D73BD73DE7BBE77DF7BBE73BE77FF7F764E
            1863FF7FFF7FFF7FFF7F554ABD737C6B3B677B6B9C6F7C6F7C6B9D737C6B9D73
            5B6B5B6BBE77764AF85EFF7FFF7FFF7FFF7F544A9D73BD779D73BD77BD77DE7B
            DE7BDE7B9C73F75E95529552F75E1342F75EFF7FFF7FFF7FFF7F544A9D73BD7B
            BD77BD77BD77BD77DE7BBD77F85E554A764A55465646B1311863FF7FFF7FFF7F
            FF7F544A9D73BC779C739C73BD77BD77BD779C739552F95ABE777C6B5646F13D
            BD77FF7FFF7FFF7FFF7F554ABD73DD7BBC77BD77BD77DD7BDE7BBC77B656D856
            5C6B354212429C73FF7FFF7FFF7FFF7FFF7F554A7D6B7C6F7C6F7C6F7C6F7D6F
            9D6F7C6FD856774AF339534ADE7BFF7FFF7FFF7FFF7FFF7FFF7F3967754A754A
            754A754A754A754A754A754A544633461863FF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
            FF7FFF7FFF7F}
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -15
          HotTrackFont.Name = 'MS Sans Serif'
          HotTrackFont.Style = []
          ParentFont = False
          OnClick = btIncluirItemClick
        end
        object sbAlteraColunas: TJvSpeedButton
          Left = 89
          Top = 5
          Width = 25
          Height = 25
          Flat = True
          Glyph.Data = {
            36090000424D3609000000000000360000002800000018000000180000000100
            2000000000000009000000000000000000000000000000000000FFFFFF00F5F5
            F500D4D4D400BDBDBD00CCCCCC00E6E6E600F6F6F600FEFEFE00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DDDEDF00547B
            9300277CB100257FB6002E6B9000526D7C00848C9100B3B3B300D4D4D400EDED
            ED00F9FAFA00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00488AB3003996
            E0004DAEEF0058ADE8004BB5F80045ADEC003397D200297AAB00356886006073
            800094979A00BEBEBE00DDDDDD00F2F2F200FBFBFC00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003B85B6003D9A
            E7004AA7E900E6947600D19C8D00A0929B0074A3C8005AB9F30052BFFC0048B0
            EA002C7CA8002B678900416478006E7C8500A3A4A400CCCCCC00F3F3F300FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003B86B7003F9B
            E70047A3E600EDBCAB00FFFFFB00FFF3E900FBCDBD00E8A58F00C08C81009493
            A3005A89A8004D94BC004893BC003B85AB002A71980037607800A1A2A200F3F3
            F300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003B87B6003F9C
            E70045A0E400EDBEAB00E7E3EC009793CC00FFF9E400FEF2E500FFF5EB00FBE1
            D600B78C8100A36F6300876563006A748400558EAD004C9FC80037698500CFCF
            CF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003C88B800409D
            E800429DE300EEC0AE00FDFDF6005259CA007074CC00373EC300FFF1D800F2DC
            C800BCA99A00BCADA200BAADA600B89D9400BE6F59007EB0C9002F86B400C5C5
            C500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003D88B700419E
            E900409AE100EFC2B000F2F2F3004753D000081ED100D2CFD500FFDBC600D3A0
            8A0071676000C4B6AF00E6CDBA00F7D1B000FBD1C3007FA6BD003086B400C5C5
            C500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E89B900429E
            E9003E97E000EFC6B200F2F0F500A6A6DA00D9D4E5003B41BF00FFF8E500C9BE
            B100456A890072BEFF00978BA200D1533400E16745007BADC7002F86B400C6C6
            C600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003F8AB80042A0
            E9003B93DF00F0C7B500FFFDFB00E5F0DF008CCA8A00F5EEED00FFF2E700F3E9
            DD0072BBFD00B2909B00FD8D6500DE5E3B00D6492400B2766E002D85B600C5C5
            C500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00408BBA0043A2
            EA003790DD00F0CAB700FDFDFD006FCB7D0031CC5100EFEEE600FFF4EA00FEF7
            EB0093A2C300FC926900F8906D00F8926E00DE5F3C00D94A240092564F009D9D
            9D00F2F2F200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00408CB90044A2
            EA00358DDB00F0CDB900F6F9F600DBEADB0086D7950085D89500FFE4DB00FBB7
            9D00EBA98B00FECBA500F8947000F9916D00F8926E00DE5D3B00D94B2800A856
            4000A5A5A500F1F1F100FFFFFF00FFFFFF00FFFFFF00FFFFFF00418DBA0044A3
            EB003289DA00F1CFBC00FFFEFE00FFFDFB00FDFAFB0083D19000C7DFC600FFFA
            F500F4C8B500FAC29A00FEC9A200F8947000F9916D00F8926E00DE5D3A00D64D
            2900A6564200A6A6A600F0F0F000FFFFFF00FFFFFF00FFFFFF00418DBA0046A4
            EB002F86D800F2D2BE00FFFEFF00EAF2E9009DD19E00FFFEFF00E3EBDE00FFF8
            F200FFF8F000F3C5B100FAC29B00FEC8A200F8947000F9916D00F8926E00DD5C
            3900D64A27009A61510093939200E1E1E100FFFFFF00FFFFFF00428EBB0047A5
            EC002D82D700F2D4C100FFFFFF0077CD86002EC74D00F2F3EF00FFFAF700FFFC
            F800FFF8F200FFF7F000F3C3B000FAC29B00FEC8A100F8946F00FA916C00E88D
            6F00B39F9500828AB3005E649E0098989700F3F3F300FFFFFF00438FBA0048A6
            EC002980D400F4D7C300F6F9F700C9E4CC0077D68C0091DBA200FFE8E100FAB7
            9F00FBC5B000FCDED000FEF5ED00F3C6B200FAC39C00FEC8A100EA927200C5C1
            BF005363CF001C49FB000C3DFF0034409A00AAAAAA00F5F5F5004490BC0048A7
            EC00277BD200F4D8C500FFFFFF00FFFFFF00FAFAF90072CF8700D4E8D500FFFE
            FD00FEF3ED00FBD8C900FBBDA500FDDACA00F1C1B000FCC29700DDD4C800717D
            D7004C70FF003860FF00214EFF000639FF003E479700D3D3D3004491BD0048A8
            ED002478D000F9DFC700BCBBBB00CAC8C800E0DFDF00FCFBFB00D9E9D900FFFF
            FD00FFFBF800FFF9F500FFF9F400FFF7F100FCDDD1009F868800B6B5CA00708A
            F8006583FF00456AFF001442FF001140FF002E47C900E2E2E2004F93BA005DC1
            F9002077D300829EBF00B1ADAC00DBDBDB00CECDCC00C0BEBE00C1BFBE00D0CF
            CD00EBEAE900FEFCF900FFFCF600FFF7F100FFDCCE006D9EC5007C90BA008EA2
            FA007994FF003A61FF00355DFF003760FF008F90AF00FCFCFC00D0E0EA00318D
            BF0050B2ED002E8EE4007796B500E8E6E500D2D1D100D4D3D200E0DFDF00DEDD
            DD00CECDCC00C2C0BE00C5C2BF00DAD8D400FDDDCF0073A1CA00277DAB007877
            A700859DFB006786FF006A88FF007C82B800F8F8F800FFFFFF00FFFFFF00E8F0
            F5008BB5CD004E93BB003189BB008B9EA800CDCFCE00B9B7B600C4C2C200CCCB
            CA00D5D4D400DFDFDE00E8E8E800C5C5C500F2C4AE0071A1CA00287BAF00C7C7
            C700A7A8CE008D95DF00B2B2CA00FDFDFD00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00F4F8FA00BAD2E10097A5AD00B4B2B000A6A4A200B2B0
            AF00BBBAB900D0CFCF00EFEEEE00C5C4C4008D94A60061A6DD00287BB000D1D1
            D100FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E5E3E300C7C5C400D7D6D600C9C8
            C700B2B0AF009E9F9F007692A3006497BB00389BE5002483C1007598AD00F9F9
            F900FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F9F9F900D8D7D700BFBE
            BD00C3C3C200AAADAE00CAD0D50094BBD20090ACBC00E0E6EA00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -19
          HotTrackFont.Name = 'MS Sans Serif'
          HotTrackFont.Style = []
          OnClick = sbAlteraColunasClick
        end
        object btAlterarItem: TJvSpeedButton
          Left = 33
          Top = 5
          Width = 25
          Height = 25
          Flat = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Glyph.Data = {
            F6060000424DF606000000000000360000002800000018000000180000000100
            180000000000C0060000120B0000120B00000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFEAEAEACFCFCFE1E1E1F4F4F4FDFDFDFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFE1DFDEDCA88CCE9A7EA08778998F8AABABABCCCCCC
            E8E8E8F6F6F6FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEE3AD93F4B596F9D6C4F8C2A6F9
            B58EE8A985C299809B897D9C9793B5B5B5D3D3D3EDEDEDF9F9F9FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD1C5C0F2A27EFDF8
            F6FFFEFFFFFFFFFEFCFCFCEAE0FBD6C1FAC3A2FABA93E3B08EB68A7798847BA0
            9C9BBDBDBDDCDCDCF0F0F0FBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            E5A387F7D3C3FFFEFEFFFEFFFFFFFFFFFEFEFFFFFEFFFFFFFFFFFFFEF9F6FAC0
            A9FAA887FBA480F9A17DDA9679A98575988983A7A7A6E5E5E5FFFFFFFFFFFFFF
            FFFFFFFFFFE1DBD8ED9571FEFBF9FFFDFDFBC4B0FBBAA3FCDED3FEF8F5FFFFFF
            FFFFFFFBD1C2FBB69EFBB8A1FBB8A1FAB49BFAAF92FBAA88FDA57FE5AB8AB1B0
            B0FDFDFDFFFFFFFFFFFFFFFFFFD8AE9EF1B8A1FFFEFCFFFAF8FEFBF8FCE4DBFB
            C4B1F9A689F9A98DFAC4B1F9B097FBB79FFBB9A2FBB8A1FBB8A1FBB8A1FBB7A0
            FBBDA0F7C6A1D2D1D0FFFFFFFFFFFFFFFFFFFFFFFFE48E6FF8DFD6FFFAF5FFFB
            F8FFFEFBFFFDFAFFFEFCFFFEFEFEF7F5FDD7CAF89E7EF89876F89A7AF9A78AFB
            B7A0FAB59DFCD4C5FBC39EBCB3ADFDFDFDFFFFFFFFFFFFFFFFFFE9E4E3E7805B
            FDF9F7FFF8F3FBC4B0F9AD94FBCDBBFEEEE7FFFDFBFFFEFEFEECE6FAB49CFBB8
            A1F9B49BF9AB8FFAB39BFDD8CCFACEB4C2A18DF1F1F1FFFFFFFFFFFFFFFFFFFF
            FFFFCCBCB7EA9276FFFBF8FFF4EBFFF7F0FEEDE4FBCFBEFAAE92F9A284FAB69D
            FEC4AEFFB79DFCB99FFBB7A0FBBAA4FDD9CCFCF0E9F2AD85C0BDBBFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFDDA997EDA994FFF8F1FFF2E8FFF5ECFFF7F0FFF7F0FF
            FAF5FFF8F4FFE8DE937368544342BDA3ABE1C3BFFCFAF7FFFFFFF7CAB2C49983
            ECECECFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDE8F77F2C2B5FFF0E6FEE4D5F99F
            7FFAB197FBD1BEFEEEE3FFF9F2FFFBF59FA3A777B5ED66B3F62592EC238BECAC
            D2EFF8AD87A99B94FBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDB775AF5D5CB
            FFEBDBFFECDDFFEEE0FCDFCEFBC3ABF9A789F9A586FBBAA1CACDDC55A8F107B0
            F305B8FE258EF7238BF0C19889B6B3B2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFE88260F9C4B2FDD5BFFEE4D0FEEAD9FFEFDFFFEFE1FFF2E6FEEFE3FDDBCA
            CDB6B70FC6F500BCFF00BDFF0AB1FC278DF72A8BE47D848AE4E4E4FFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFE8A796F4AF8EFCBA94F7A07CF99775FBAD8FFCCAB2FE
            E0D0FFEFE1FFF1E4B9D5E10FE6FB11D9FF00BBFF00BDFF0FAAFB278DF82E83CF
            8F9295ECECECFFFFFFFFFFFFFFFFFFFFFFFFFBFAFAFFF9F4FEF6EFFCE0D0F1B4
            98E77E5BF28D69FAA17FF9A07FFAB194FED2BB68BFDC18F0FF0DD1FF00BBFF00
            BDFF16A1F9278EF8367BB8A4A4A4F6F6F6FFFFFFFFFFFFFFFFFFFFFFFFF0EFEE
            FFEBD9FFFCF9FFF4EAF9E2DAE8805DFECFB4FEE5D2FDD7C1FCBBA0F9A38444B3
            D219F0FF07C9FF00BBFF00BEFF1C9AF9238FFC45769EA9A9A9EDEDEDFFFFFFFF
            FFFFFFFFFFFFFFFFEEEBE8FFF0E3FFF4ECFDF4F0F09773FDC8ABFFE1C8FFE2CC
            FFE5D0FFEAD7EBDDD22ECAEC1BEFFF04C4FF00BDFF09B5F1779BBA9A9BA17E7A
            7EADADADFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFEDE4DDFFF8F0FEF8F3F7AB84FD
            C3A4FFDCC0FFDEC2FFDFC8FFE3CAFFE5D0DBD5D11CD3F119EBFF12B7EBB3B9BB
            6569BD1B3FE80E33EA61617DD4D4D4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE3D6
            CDFFFAF6FBBA93FDBF9DFFD4B3FFD8B8FFDABDFFDEC3FFE0C8FFE3C9B9D5E313
            DBF4BCCAC85B63CB476DFE325BFF1C4AFF1032DB787884E5E5E5FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFF6F2F4A27FF7C7B8FDF1E8FFECDBFFDEC2FFD7B8FFD9
            BBFFDBBEFFF4EDA1807A9A9CCE738FFB5F7FFF3D63FF0F40FF083BFF2C40BFDF
            DFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3B7A4E27355DA5936E3846B
            EFB9AAF8E3DDFEF5EAFFEAD7FBF0EBDA69437070A992AAFF6A88FF2F58FF2B55
            FF2A56FF8588AFFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFEBE3E1DCB7AEE38B73DB6140DE6B49E79883E3856ADC6542BDBABB747AD3
            728FFF6080FF5D7FFF7A81B7F8F8F8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEE2D7D4EDB5A5E28A70D9
            9682F4F4F4EAEAEC8189DA848FDEADAFC8FCFCFCFFFFFFFFFFFF}
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -15
          HotTrackFont.Name = 'MS Sans Serif'
          HotTrackFont.Style = []
          ParentFont = False
          OnClick = btAlterarItemClick
        end
        object btExluirItem: TJvSpeedButton
          Left = 62
          Top = 5
          Width = 25
          Height = 25
          Flat = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Glyph.Data = {
            36090000424D3609000000000000360000002800000018000000180000000100
            2000000000000009000000000000000000000000000000000000FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FDFDFD00EAEAEA00C8C8C800D3D3D300FAFA
            FA00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FEFEFE00EAEAEA009A99A900373EA600152AC60053527F00C3C3
            C300FDFDFD00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FBFBFB00B7B6BF003C43A700092FE4000439FF000439FF000A2DE1006564
            7D00D9D9D900FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F4F4
            F4007F7DA3002E4BD300144BFF000A3DFF000B3FFF000B3EFF00093FFF00172D
            C500807F8800E8E8E800FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F3F3
            F300CFCFCF00C9C9C900F1F1F100FFFFFF00FFFFFF00FFFFFF00FFFFFF006768
            B5003967EE00659FFE00346AFE000F43FF001146FF001046FF001144FF000F45
            FF002631A6009B9B9C00F2F2F200FFFFFF00FFFFFF00F5F5F500BBBBC0005354
            9700152AC40034399200A4A4A400F5F5F500FFFFFF00FFFFFF00FFFFFF00454D
            BC006FACFF007CB7FC0081BCFC002257FE00174BFF00184DFF00164CFF00154B
            FF001548F9003A3C8A00B3B3B300F9F9F900DCDCDD005D5E9B000F2BD1000134
            FC000033FF000130F7003C3E8500B8B8B800FBFBFB00FFFFFF00FFFFFF00D4D3
            E500597AD40088C6FE0087C3FD007AB5FC001F54FE001F53FF001E52FF001D52
            FF001C50FF001945EE004D4C7D0094939C002A36B6000C3FFB00083EFF000638
            FF000134FF000033FF00052CEC0057567C00CFCFCF00FFFFFF00FFFFFF00FFFF
            FF00AEADD000709EE80088C5FD0089C5FD0069A3FC002258FE00255BFD002458
            FD002156FD002056FE001D44E3001A37D300164CFF001347FF000D41FF00093E
            FF00063AFF000134FF000033FF000C27D00080808A00F9F9F900FFFFFF00FFFF
            FF00FFFFFF008182CD0081BAF60087C3FD0087C3FD00528BFC002A60FE002B61
            FE00295FFE00255BFE002359FE002056FE001C51FF00184BFF001448FF000F43
            FF00093EFF000638FF000134FF000034FF005A5C8B00F9F9F900FFFFFF00FFFF
            FF00FFFFFF00FCFCFC006168C40085C3FE007AB5FD006CA6FC003A71FE003168
            FE003065FE002D63FE002A60FE00265AFE002057FD001D52FF00174CFF001448
            FF000F41FF000A3DFF000438FD002033C500C0BFC900FEFEFE00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00E9E9EB005266CC00649FFF00457CFE002358FE003B71
            FE00366EFE003469FE003065FE002C62FE00275DFE002258FD001D53FF00184C
            FF001348FF000D3CF2004F54AD00E3E3E500FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00BCBBD5002D57E9001347FE00346BFE004279
            FE003D76FE003B72FE00356DFE003268FE002D63FE00265DFE002256FD001C52
            FF001A38D7008786AF00FAFAFA00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00F7F7F7008E8CAA001D47E9004880FE004B84FE004981
            FE00457DFE004077FE003D74FE00366EFE003267FE002C61FE00265DFE00213E
            D0009F9EAC00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00E6E6E60062639C00355FE500568FFE00548DFE00538AFE005089
            FE004C83FE00487FFE00437AFE003D74FE00376EFE003167FE002B61FE00243E
            CB008C8C9000EFEFEF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FDFD
            FD00C1C1C700373FAD00477DF7005C97FE005D95FE005D96FE005B94FE005891
            FE00538CFE004E86FE004880FE004279FE003A71FE00356BFE002E64FE00275C
            FC0032389400ACACAC00F7F7F700FFFFFF00FFFFFF00FFFFFF00FFFFFF00A09F
            BB002A44CB004B84FF00619AFD00629CFC00659FFC00659FFC00639CFC005F98
            FE005A93FE00548CFE004B83FE00447CFE003F77FE00386FFE003066FE002B61
            FE002252F40047478100BFBFBF00FCFCFC00FFFFFF00FFFFFF00FFFFFF004249
            BC005B98FF006FA9FC0079B4FD006BA5FD006EA8FD006DA7FD006AA4FD00659F
            FC005F9AFE005891FE006DA8FC0067A0FC004179FE003B72FE00346AFE002D63
            FE00265BFE001C43E4005F5E7C00D6D6D600FFFFFF00FFFFFF00FFFFFF00AAA9
            CC006290E80080BDFD0084C0FD0080BBFD0075B0FD0075B0FD0071ABFD006CA9
            FE004464D20074AAF4007EBAFD007AB5FD005E97FC003B73FE00366CFE002F63
            FE00265DFE002056FF001E36C7007D7C8500E4E4E400FFFFFF00FFFFFF00FFFF
            FF008181CC007FB9F60087C3FD0088C4FC0082BEFD007FBBFE006FA4F5004F57
            B300D6D6DB006A6DC40077B1FB006FABFD006AA4FC004981FE00356CFE002E66
            FE00285EFE002155FE001A50FF002430AA009F9FA000FCFCFC00FFFFFF00FFFF
            FF00FCFCFC006168C4008BCAFE008BC8FF0083BCF8005771CC008E8EB600F9F9
            F900FFFFFF00F3F3F400515EC60069A4FF005F97FE00568FFE003970FE002F65
            FE00295FFE002057FD001A4FFF001346FB005E5E8600F8F8F800FFFFFF00FFFF
            FF00FFFFFF00E9E9EB00606BC7005C75CE008C8CB600F1F1F200FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00DCDCE5004664D400538EFF004982FE003F76FE002E65
            FE00285EFE002155FE001A50FF00143AE3009898AF00FDFDFD00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00B0AFD1003964E5003C74FE003269FE00295F
            FE00275DFE002056FD00243BCB00A9A8BE00FDFDFD00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008283B9002B5EF5002258FE00154B
            FF00153BE4005B5FB700DDDDE000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006A6DC7001D3AD5005C62
            BB00CCCBD500FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -15
          HotTrackFont.Name = 'MS Sans Serif'
          HotTrackFont.Style = []
          ParentFont = False
          OnClick = btExluirItemClick
        end
        object JvSpeedButton1: TJvSpeedButton
          Left = 843
          Top = 4
          Width = 25
          Height = 25
          Action = fMain.A060015
          Anchors = [akTop, akRight]
          Flat = True
          Glyph.Data = {
            F6060000424DF606000000000000360000002800000018000000180000000100
            180000000000C0060000C30E0000C30E00000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8E8E8E3D3D3D0808080A0A0A0A0A0A0A
            0A0A0A0A0A090909080808080808070707060606060606060606050505040404
            0404040202022D2D2D717171FFFFFFFFFFFFFFFFFFFFFFFF4F4F4FB3B3B3D8D8
            D8E2E2E2DFDFDFDEDEDEDDDDDDDADADAD8D8D8D7D7D7D4D4D4D3D3D3D2D2D2D1
            D1D1D0D0D0D0D0D0D3D3D3DEDEDEA2A2A2333333FFFFFFFFFFFFFFFFFFFFFFFF
            0F0F0FD6D6D5B5A586A49043A08F419E8B3F9B853C91803A8E7B398B77388570
            328371327D6B327D692E78622D76602B715B2C8E7669DEDEDE020202FFFFFFFF
            FFFFFFFFFFFFFFFF161616DFDFDFAB9548A58B52A288519E854F9B824C977F4A
            92794590784389713E866F3D836C3A8067377D64347A6233775D3071592CD2D2
            D2040404FFFFFFFFFFFFFFFFFFFFFFFF1A1A1ADFDFDFAD974CA88E55A58B52A2
            88519E854F9A824D967D479279458C744189713E866F3D836C3A8067377D6434
            7A623376602BD0D0D0050505FFFFFFFFFFFFFFFFFFFFFFFF1B1B1BE0E0E0B19F
            4EAB9358A88E55A58B52A288519D844E98804B967D479078438C744189713E86
            6F3D836C3A8067377D643479652ED0D0D0050505FFFFFFFFFFFFFFFFFFFFFFFF
            1C1C1CE2E2E2B5A150AF965AAB9358A88E55A58B52A087519B824C98804B9279
            45BFB2948C744189713E866F3D836C3A8067377C692FD1D1D1060606FFFFFFFF
            FFFFFFFFFFFFFFFF1D1D1DE4E4E4B7A154B4985DB1985CAD955A9A824FDFD6C3
            A087519D844EB7A782FFFFFFC6BAA08D78468B7542887241856F3E816E34D2D2
            D2060606FFFFFFFFFFFFFFFFFFFFFFFF1F1F1FE7E7E7BDA75AB69B61B39B60B1
            965C837043FFFFFFD8CDB5B8A57BFFFFFFFFFFFFFFFFFFC1B2959078438C7441
            89713E867435D5D5D5070707FFFFFFFFFFFFFFFFFFFFFFFF1F1F1FE9E9E9C1AA
            5CBAA063B69B61B39B60857045FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA9956A96
            7D479279459078438C74418A7735D6D6D6070707FFFFFFFFFFFFFFFFFFFFFFFF
            202020EBEBEBC1A960BDA366BAA063B69B61867448FFFFFFFFFFFFFFFFFFFFFF
            FFB5A37A9B824C98804B967D479279459078438E7B37D8D8D8080808FFFFFFFF
            FFFFFFFFFFFFFFFF212121EDEDEDBDA35EC0A669BDA366BAA063897449FFFFFF
            FFFFFFFFFFFFFFFFFFDAD0BB9E854F9B824C98804B967D4792794591803AD9D9
            D9080808FFFFFFFFFFFFFFFFFFFFFFFF222222EFEFEFC0A961C2A76DBFA56CBC
            A2698C794CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD8CCB5A087519D844E9A824D
            977F4A94813FDADADA090909FFFFFFFFFFFFFFFFFFFFFFFF242424F2F2F2C5AA
            68CAAF6FC6AC6DC3A96A907C4F8C794C897449867448837043806E4298814DA5
            8B52A288519E854F9B824C9D8A3EDDDDDD0A0A0AFFFFFFFFFFFFFFFFFFFFFFFF
            242424F4F4F4C7AC6ACDB472CAAF6FC6AC6DC3A96ABCA269BAA063B69B61B196
            5CAF965AAB9358A88E55A58B52A288519E854F9F8D42DEDEDE0A0A0AFFFFFFFF
            FFFFFFFFFFFFFFFF252525F6F6F6CCB56DD0B573CDB472CAAF6FC6AC6DBFA56C
            BDA366BAA063B39B60B1965CAF965AAB9358A88E55A58B52A28851A39042E0E0
            E00B0B0BFFFFFFFFFFFFFFFFFFFFFFFF242424F8F8F8D3BA76D2B675D0B573CD
            B472CAAF6FC2A76DC0A669BDA366B69B61B39B60B1965CAF965AAB9358A88E55
            A58B52A59244E3E3E30B0B0BFFFFFFFFFFFFFFFFFFFFFFFF1E1E1EFBFBFBE0CA
            A7D3B876CCB56FC8AF6BC7AD66BFAD66BEA75FBEA95FBFA65ABCA557BAA655B6
            A053B29E51AF994EAD974AB8A785DDDDDD080808FFFFFFFFFFFFFFFFFFFFFFFF
            555555C3C3C3FBFBFBF8F8F8F6F6F6F4F4F4F3F3F3EFEFEFEEEEEEECECECE8E8
            E8E6E6E6E5E5E5E3E3E3E1E1E1E0E0E0E1E1E1E7E7E7B2B2B25A5A5AFFFFFFFF
            FFFFFFFFFFFFFFFFBCBCBC7B7B7B1D1D1D242424252525252525242424222222
            2121212121211F1F1F1E1E1E1D1D1D1C1C1C1C1C1C1A1A1A1717170F0F0F6F6F
            6FB1B1B1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -19
          HotTrackFont.Name = 'MS Sans Serif'
          HotTrackFont.Style = []
        end
        object JvSpeedButton2: TJvSpeedButton
          Left = 816
          Top = 4
          Width = 25
          Height = 25
          Action = fMain.A060016
          Anchors = [akTop, akRight]
          Flat = True
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
            4645452828282525252525252525252525252525252525252525252525252828
            28464545FFFFFFFFFFFFFFFFFF4F4E4E3D3D3C4A4A4942424240404040404040
            40404040404040404040404040404A4A493D3D3C4F4E4EFFFFFFFFFFFF2F2E2D
            4949492020200000000000000000000000000000000000000000000000002020
            204949492F2E2DFFFFFFFFFFFF2E2C2C40404000000092929292929200000092
            92929292920000009898989898980000004040402E2C2CFFFFFFFFFFFF313030
            4040400000000000000000000000000000000000000000009898989898980000
            00404040313030FFFFFFFFFFFF35343440404000000092929292929200000092
            92929292920000008D8D8D8D8D8D000000404040353434FFFFFFFFFFFF383737
            3F3F3F0000000000000000000000000000000000000000000000000000000000
            003F3F3F383737FFFFFFFFFFFF3D3C3B3F3F3F00000092929292929200000092
            92929292920000009292929292920000003F3F3F3D3C3BFFFFFFFFFFFF41403F
            4040400000000000000000000000000000000000000000000000000000000000
            0040404041403FFFFFFFFFFFFF45444440404000000000000000000000000000
            0000000000000000000000000000000000404040454444FFFFFFFFFFFF494847
            4141410707072E2E2E3535353535353535353535353535353535353232320707
            07424242494847FFFFFFFFFFFF4E4D4C4646461414140B0B0B0C0C0C0C0C0C0C
            0C0C2323236F6F6F8A8A8A3C3C3C1414144848484E4D4CFFFFFFFFFFFF51504F
            5353532020201212121111111212121212121212121212121111113939391F1F
            1F5555554F4E4EFFFFFFFFFFFF5857567676764444442E2E2E31313132323232
            32323232323232323131312C2C2C434343777777565555FFFFFFFFFFFF717171
            6D6D6C7F7F7F7F7F7F8181818181818282818282818181818080807F7F7F7E7E
            7E6D6D6C717171FFFFFFFFFFFFFFFFFF7271715A595855545355545355545355
            54535554535554535554535554535A5958727171FFFFFFFFFFFF}
          HotTrackFont.Charset = DEFAULT_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -19
          HotTrackFont.Name = 'MS Sans Serif'
          HotTrackFont.Style = []
        end
      end
      object dbgItens: TDBGridEh
        Tag = 15
        Left = 0
        Top = 33
        Width = 872
        Height = 432
        Align = alClient
        DataSource = fVisaoMovimento.dsVisaoItens
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -12
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        TabOrder = 1
        TitleFont.Charset = ANSI_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Arial'
        TitleFont.Style = [fsBold]
        OnDblClick = dbgItensDblClick
        Columns = <
          item
            EditButtons = <>
            FieldName = 'CODCOLIGADA'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'IDMOV'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'NSEQITMMOV'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'IDPRD'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'QUANTIDADE'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'PRECOUNITARIO'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'VALORTOTALUNITARIO'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'VALORDESC'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'CODUND'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'VALORTOTALITEM'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'CODINDICE'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'CODIGOPRD'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'NOMEFANTASIA'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'IDPESAGEM'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'JAPESADO'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'VROP1'
            Footers = <>
          end
          item
            EditButtons = <>
            FieldName = 'VROP2'
            Footers = <>
          end>
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Observa'#231#227'o'
      ImageIndex = 2
      object Label26: TLabel
        Left = 5
        Top = 41
        Width = 72
        Height = 20
        Caption = 'Hist'#243'rico'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label22: TLabel
        Left = 5
        Top = 9
        Width = 96
        Height = 20
        Caption = 'Observa'#231#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label23: TLabel
        Left = 13
        Top = 241
        Width = 93
        Height = 40
        Caption = 'Mensagem '#13#10'Pesagem'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label30: TLabel
        Left = 13
        Top = 297
        Width = 91
        Height = 40
        Caption = 'Mensagem'#13#10'Nota Fiscal'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbAspasSimples: TLabel
        Left = -24
        Top = 80
        Width = 2
        Height = 13
        Caption = #39
        Visible = False
      end
      object Label37: TLabel
        Left = 13
        Top = 357
        Width = 95
        Height = 43
        AutoSize = False
        Caption = 'Observa'#231#227'o Produto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        WordWrap = True
      end
      object dbHistorico: TDBMemo
        Left = 112
        Top = 45
        Width = 749
        Height = 180
        Color = clWhite
        DataField = 'HISTORICOLONGO'
        DataSource = DM.dsMovimento
        PopupMenu = pmMens
        TabOrder = 1
        OnKeyPress = dbHistoricoKeyPress
      end
      object Panel3: TPanel
        Left = 0
        Top = 415
        Width = 872
        Height = 50
        Align = alBottom
        BevelInner = bvLowered
        TabOrder = 2
        object Label31: TLabel
          Left = 41
          Top = 4
          Width = 75
          Height = 13
          Caption = 'Data Cria'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label36: TLabel
          Left = 194
          Top = 4
          Width = 95
          Height = 13
          Caption = ' Usu'#225'rio Cria'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label39: TLabel
          Left = 356
          Top = 4
          Width = 93
          Height = 13
          Caption = 'Data Aprova'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label40: TLabel
          Left = 514
          Top = 4
          Width = 109
          Height = 13
          Caption = 'Usu'#225'rio Aprova'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBEdit1: TDBEdit
          Left = 40
          Top = 20
          Width = 153
          Height = 21
          TabStop = False
          Color = clBtnFace
          DataField = 'DATACRIACAO'
          DataSource = DM.dsMovimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
        end
        object DBEdit2: TDBEdit
          Left = 198
          Top = 20
          Width = 153
          Height = 21
          TabStop = False
          Color = clBtnFace
          DataField = 'USUARIOCRIACAO'
          DataSource = DM.dsMovimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 1
        end
        object DBEdit3: TDBEdit
          Left = 356
          Top = 19
          Width = 153
          Height = 21
          TabStop = False
          Color = clBtnFace
          DataField = 'DATAAPROVACAO'
          DataSource = DM.dsMovimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 2
        end
        object DBEdit4: TDBEdit
          Left = 514
          Top = 19
          Width = 153
          Height = 21
          TabStop = False
          Color = clBtnFace
          DataField = 'CODUSUARIOAPROVACAO'
          DataSource = DM.dsMovimento
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 3
        end
      end
      object DBEdit5: TDBEdit
        Left = 112
        Top = 8
        Width = 749
        Height = 21
        DataField = 'OBSERVACAO'
        DataSource = DM.dsMovimento
        TabOrder = 0
        OnKeyPress = DBEdit5KeyPress
      end
      object dbmPeso: TDBMemo
        Left = 112
        Top = 237
        Width = 749
        Height = 44
        Color = clWhite
        DataField = 'MENSAGEMPESAGEM'
        DataSource = DM.dsMovimento
        PopupMenu = pmMens
        TabOrder = 3
      end
      object dbmNota: TDBMemo
        Left = 112
        Top = 293
        Width = 749
        Height = 52
        Color = clWhite
        DataField = 'MENSAGEMNOTA'
        DataSource = DM.dsMovimento
        PopupMenu = pmMens
        TabOrder = 4
      end
      object DBEdit8: TDBEdit
        Left = 112
        Top = 359
        Width = 750
        Height = 21
        DataField = 'OBSERVACAOPRODUTO'
        DataSource = DM.dsMovimento
        TabOrder = 5
        OnKeyPress = DBEdit5KeyPress
      end
    end
  end
  object Panel2: TAdvDockPanel
    Left = 0
    Top = 493
    Width = 880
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
      Left = 131
      Top = 1
      Width = 435
      Height = 27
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
      object btSalvar: TAdvGlowButton
        Left = 89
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
        TabOrder = 0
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
        Left = 172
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
        TabOrder = 1
        TabStop = True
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
        Left = 255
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
        TabOrder = 2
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
        Left = 338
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
        TabOrder = 3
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
      object btNovo: TAdvGlowButton
        Left = 9
        Top = 2
        Width = 80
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
        TabOrder = 4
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
    end
    object AdvToolBar3: TAdvToolBar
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
  object pnlAlteracaoSaldo: TJvCaptionPanel
    Left = 223
    Top = 111
    Width = 314
    Height = 138
    Buttons = []
    Caption = 'Altera'#231#227'o de Saldo'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'MS Sans Serif'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 2
    Visible = False
    object Label8: TLabel
      Left = 176
      Top = 38
      Width = 55
      Height = 13
      Caption = 'Quantidade'
    end
    object AdvDockPanel1: TAdvDockPanel
      Left = 1
      Top = 90
      Width = 306
      Height = 41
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
        Width = 189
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
        object AdvGlowButton2: TAdvGlowButton
          Left = 9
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
          TabOrder = 0
          TabStop = True
          OnClick = AdvGlowButton2Click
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
        object AdvGlowButton1: TAdvGlowButton
          Left = 92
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
            89504E470D0A1A0A0000000D494844520000001200000012080600000056CE8E
            570000000473424954080808087C086488000000097048597300000B1200000B
            1201D2DD7EFC0000001874455874536F6674776172650041646F626520466972
            65776F726B734FB31F4E0000024170725657789CEDD5CF6BD4401407F097759B
            64C64C76FF84E2D9B8DB0DF450704190FE051E0A15DAD5ED94626D96DD085B7F
            F4222288885E84DCFB7778F028B9FA1788E0AD672FC6570C5DED4526D16421DF
            076F6116663EF3E665924F3F3E9CD1842619479A664992699D11A5E7A3344D92
            54EB340C53A28443EB240C13221D869A88784A2549F76993DE5146EF39DF72BE
            E67C4ED9CEE94EB67BBA9BD1631E3FCDF319E709A7A6EF14D0F5AAF688FC4B0F
            0F68462FB92F6F385F71BEC8FBF4E4B7DE9DE4FDDBE71CD256A5FBAB38E0C3AF
            D3A7117DE47BF695F38CC6F4A56ABEEEFAE1C3870F1F3E7CF8F0E1C3870F1F3E
            7CF8F0E1C387BFF4BE65D7E8DBAEEA28E515DA4279DF76BACA751C5775BD5A7C
            AF2B1C8BC3117EA706DFF385EB0829847345F9E62750D6B77DF6A594BE94AE90
            5DE367A0AC7F95E145981F40595FF9C26ED9AD96E5F0AF92AA62DFEA48773112
            BE326D4049DF56FEC25F11B26A9F9414EE45B06F15F4EF3AB4FD6DFBB3B1EFF9
            6DD9CE43B6CD9FBFF9C6FCE1247E70F3DAAD71746F6F75CB74BEAD2E78DE806F
            7CFF0683603AD6C1ECF8281ECD83A399E9FC3F0EA0C0FB278EA677A2E870F8AB
            FCCD03E305CE3790872AF0FE3DBE3D8AF78683FE5A3FE8AF076BEBE62BF02B88
            7BC0BD5745BE3F713CD9E8F5268FA68737A2E97E6F5C60095A713DA59453E8FB
            BB7A298AACC1619BDEBB7FEC170EF8F097C5970DAFBFB1BE6C78FDF0E1C3875F
            AF2F1B5E7F637DD9F0FAE1C3870FBF5E5F36BCFEC6FAB2E1F5C387BF34BEBCFC
            C7FF0820408000010204C852213F01CFEC38300D3D5D4B000000486D6B4246FA
            DECAFE0000000400000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000029A433A1000037436D6B5453789CED7D5B77DBC6922E273B8E
            2D5996E36456E6615EB4D699B3CE53B27127F8288A22A598921892B265BF7881
            20117362CBDEBA25DE5CFCEFA7AABA716B3440002245298699A849346EFD55F5
            57D5D5D5C0D1CBE6CDEC557F309D35E6AFFA47D3993A6FF7F72245FFB7E3E94C
            3727A65ED7ECF95977CF9B29F337AC787DD8F266AA3D3F381C52D9DF1F78B3BA
            36EF0F4EA750DDECC0193CFA37EF75BB37B3660FFEECED0E2F67B58DDAA8E6D6
            DED57AB549ED1CBE4D6B1FE687C74750B30935E750A3D67E86DA69ED2FD8E3C3
            BCDF3A19E129778FE9CCBB70C3FAC49E375B877893CD23B8730F0AD8ECCC9B83
            7DDA69D0A6BAC10115CD2E6D6CBEA462EF989F60BF4DBFFB43DAA9DDA45FED3E
            15C76CE3A007E858F3E690550ED9D98703769123763E561CEEE25D1EE35D29F3
            D6893A9DD95068789AD6894E451B366A5068ACD0B198E742E6BF64C8D4766ABB
            B0F50A7EFF0CDF3E40E9D42EA1667C9798A9B7C44C5D15664F39669DDA05E0F2
            B9F61EEAAE6A934C6C0C86CD24031B458A8DEBC6B05132B0716D868DAE154647
            35183C0E83C761F0D80C1E9BC163CF07BDB77095D17C30E065EF0450331DD8C0
            BFE403F0050770AFF60994EB13C008AA054A17DD330A269C98D0D4CC2C349D1C
            680A9A9685A6A069CE727B27416859120807BD26AB19B0320AE9130E6993FAE3
            B4E672409F73400700A607BAB853EBC3B76BD8365ED86BA558AA9EB1DC7EABBB
            25FBAD53B4DFA661B4C5313A80ED17A46E5DA83D5F55BF2D60070A60A3AC069B
            E7096C6EA93F4BB694EB47682BD1C34A6B8FD8B78AE8CF9AFB964FE92D42E73D
            E906C3E77B8E4FA4867EA1168D80E4B371D2EE2907697784D3107ADD143C8987
            8A93BE749C9E4B710A7BE54344495D3A4ADB5294388B17C768ED762D0B219321
            643284CC5BE9D101944EEDA6F6E5417A466ADC6737194C2683C96130390C26B9
            479E84692380E91318B7AB3B741A335D70D72869D914068DC2A05118340A8346
            61D0283168B63834BBC02E1760DD9BF0F71A41E2003DE100E563209469041FCB
            600051FD42806C2303201ADB45201ADFD233D218421A43C86008190C21830DF8
            50ACB1111F3683862BB0A10886FEB87908EAF51728D9351BF865232925AA6C20
            D50687521B650D9E45280B0D9F4B83A935F281B9CDC1DC0385FB402198DF8370
            C3170EE8771CD0D700E3550CC6FA98E158F74333F20E9BE588E2A1B10EAB2DEE
            B0A53D51CDCE876093C71F9AA5F0DA8874E28FF0FD53ED5376408BA3A6EAB907
            37AA6214E7395361B0118122705E56B4A11C726F915978DC4157C785B1CB2640
            5FDF6C97213759927BA164B917DA4A95AD2C40BF01AF4D71AF184086C9005247
            826EF9D1528561E466111BAAC562DD220312C1C9E24694946A25BD52D4AD80D8
            CA76D03ED48EA8839E67AA99DA58AE9EAD83D4A2183D0D307A4F3EBC0B083841
            D8F4713C06918BBA3832A4560B5D345573393C680273C2634D3879E1C1081005
            4EF3D9CD9C0AD607BDD22613F8D24CEA553666BE46ED91AF81B49FEDF30BB851
            A324A652C0ADEE16572B83C7971DAE57FAD858366E928ED9F4A3CDDCDC1447B2
            4706E06AF10C9A80A467E4B09E9E5142017D7EE340921FB77C1C11BE81EFC121
            C13157CEFFD26BFABE9CFFA55F18E2320EB2DCB3A3999274985DADB8BE06EEB1
            A9319C5987CF07B43AC9EDDF05206A9E74F0BA4756E30BD986382FF661FB1F0B
            22683643ABC1D0225319514AE5B603578361C5A0C136D8DCE8D29804C1C2B92C
            444BCB40CBE4C357306F2C02D26078591C308B236671DD643D1ABF8C3C614609
            BDE5FE0119FF7C60161BE8C6C7B934DE2A19FECFD3C39368E6503D5D93A99EC5
            91E440A6E118F4711FC7DC4AF924E8CB383DECD6FE28D28B730199CF1B942349
            9D198DCE68E9C69AC892FAB00F643FCA9A8C47D311F519B24D890838D132C4D0
            B824E079019D7DA776C4BF4D6A17793A7E118055739227242337EB4BF216ADC4
            147CD38FC824C7C0F9B03B20D7FB3D77C1DF9329BF90CEB7939D20F55462B4C9
            AC4B8236A59E3699F4BCE36067A5D8E587CA8F1A770388D2154D0CB5B8D28095
            96312609DDEE12EEE3CAF42C6A4542DF11FB33F98EF6A4009E8F636478BEDCF9
            E49CE13E6539794405BA6900969819F31D07EB449213834153F40971127E4053
            820E8FC867F39B231DEFE530C438B0CA0826B80EC34DE39E8DAB09C3BD31F702
            9983BFC08600EC0C3D9BC36733FC5C9E6AE472045D5BB4C8F8A5EF7F4926CDF4
            832FBE0BD9EB73ABD3EFFB0EF920397A9489E247B91BCE23DA531AFD2C9AA9AD
            97CC8AC8A5C3DCCBF41C216CC8B5D818C55C4C43A6C696211784C927494C3E4B
            02653C6ECD0C799FECF660D0E7769CFF467BAE7A0C69D55B08F46644E7F3C1EA
            948495FC9C45B0EA82F3EE3B49FE8092483CE1BAAB39063AB8B5CDD16E33B449
            9909BB5D9224E934A67D218686951BC3A74150E80EB8421FE7E20A61C4185045
            66583B650864F02190C190D45D8624953A958424EBF2525A206F093596D0ED33
            B4F372C16600EF15B9F898117599C7D1F4E70CFCB93FD599DC76EE8FABA929A8
            69DC84A1611B50CE753AB87EE7CF0BAE0F9CEA052E3B0128B8EECF387EAF490D
            273CBC41099E25FC008FE3E8C571F49C25F5F6DBFA9CF29EAEC98643CC11881A
            AF6014244EC52CC6F049E0C6E7C96110E64F03CF3DDF5C3D867A0A3A54416727
            AEB85578489A7E1CC4E1C2313A8D86FC2FFD9388BE2A4C5F852CDAFC18E71BBC
            6BB634044743CC2522EC8FDD753FFE66E60758EEB5EA3265A5D4E3B4E46459EC
            A3CF69F153EDA3D0CD593649365DEA32EC845930E9C05257F27B4AA4F6C95E3E
            3216C7E202AE146271A8E7841EFBA2B32FCC5782B111F395F00BF9A196C29C25
            323D7D5F5599A5CF87A93FD7DF4677548628362662DC7DDE2C62DD33D71A1086
            B218A7DCFE704C7519A6AE2D773E1B7C18D5E061B986C5DC237293FC90513374
            39FD1092100659AC986F682C9F6D7FE29D3AD7F4452E1CE39A39926638091EBC
            D4FEA419F1B420717C2288C346663C377CBEAF89EB36CE6B1E669DE02221198C
            AAC9D5D18AABA353C08A5B526E5464DCC802C265F2A07C668CAF7CD1383552A9
            53C9FAADC54D8A68B7D3410B3DC87F41D775682C994D8966D949ED02C6848D19
            23839C02B3B6A09D524AC4ED6DBEBDCDB607DD970C759DDBE93A6345BF1B1329
            1EB0A1A52C9FEC14F03B275B7D4D3EB818326983EDC69C8BA2211379A42E578E
            9E1FA853A5E3A0B1118B99385217539DE477D445A2D46CF978920C4E3F087C24
            ED4B5E487192774A4B00570E69621A439762DAB0E371284F4A9CF221BA3021E4
            CA8953667DC4056F61048AEB6F3402C2D08706D64D46AC5631F07FE2E0BFA260
            884B6B272E692D2686EA7169DC4E2898E26260B90C79355B2A0525162871E34E
            15F9A54919188586F77CFCA4F344782849067C3A29AAE63DEE10C43C7FA29A48
            70CA8EC7A6521256D304B215D8BBF7943A82A1ED4922294904DF2A1BA352F3CF
            9404A32DDD2A3E23EA8FB6162DF63CF09DFF83A4F3BF08BA67C108EA130D02DE
            0389F0BC91EC89D0E52DDEC8525D5B9A3B8803B988E66A456227524A3EF0BDAD
            41D2635884E07604C1BF6814BA4323D6C218522E4D81ACE9004763B1DF557A09
            3B3A5639749006FA6E5D32194FF3A0B4C1FFE277F41E776DB1892CEE1FF175C5
            98DF22293CE252D06BAD126938F522BE440EB5B5A4460FFCA9D2849BA6B6185D
            2982D3668813E86987A2297F6623261DF92FC1FD8A0FB05CE9C8DF77BEE2A354
            752D909DC0F62B32F18B96932E033233FFBC92005963F198D4CFB51106535980
            CDDBDDD6CDAC1DCD13F6F8486A02E5158DA77E0788D005BD08B8D1E3195FB27D
            4E73ECC3616EB376B659FF6BB3F6B5F789E0DAFD16EDD2EFB3BA036C507B7046
            4527B8DF17707637781AC4987B6A5791871B5C0636D1E5D35D780F6EED0FE073
            FFD911EDCE2B40E1788FAEDF3984EF9D1E3E0EA5CD9E77A2D0BF79A44AF5ABF8
            C350B0EE0DD629B73F8F5AF2147E15FE934894850DAEC8AFBDF0F112242ADFE7
            34C73EE524AA3389AA6A25D222227DCC45DAA480C665105EF382DC41DC7A2ADD
            5A4E502E13945BC9A9889C9E70390D08916964BD2793C931A1F491ACD2696A4D
            3989294C624AEC8636F80DF1A7274438DDBF70B4E634B5A6DC2D69EC96B44A89
            8A28D1D380BFA7345716B7C51B819D65E82555295A732B96D62BB91591DB66CC
            EEE20832EA7C466DA95F779A51574E7206939C5149AE88E49E71C9EDF395729F
            E9596C51F93DE33292ED71BA708F72B26C3059362A591691E51697252ED21EC1
            E8784AD1B049C09F5B5C4EC9FAD305F5E5A4A872BB8C654B8DDC78BBA5C57EE9
            B15F46ECD77024D8F5D0D17048CFC265101E9FFDF2B79FA66C2FD71A9335C6AC
            74B28C5BD8238FCA8D3CE5C2E3D33FFEF6D394EDE5A45567D2AA57D22A23AD36
            21320EF0F0A5126E3F4DD95E4E5A3693965D49AB88B4FC114E9F6C2E7BA697E8
            298735A2A71CD69493D998C96C5CC9AC4C0F7B4D199593440F0BB79FA66C2F27
            AD0993D6A4925699714D2F4C4A08FC8DCDC05245EB4E33EACA49CE6392C3F675
            28805D4680DF4704780D7BF56999C91B9A67661328A1187529760D45196951EC
            945FCC500059B271095841C6ABBAC81214A014C02F048023D0FADBD220FE25BC
            8991A2394E5AFBC71E54C72B1BE29199302FF942EB827A83438D3568C2708012
            426BC8EEA651372C5568AF1EB47734B65D335E6907B596AB4D544BDA9089371E
            B9E324E8EBB985758963938B23F2B40EA80B0562C9EE071A655956BCC19AEDD7
            DA8AAD20A1476B8D403F2D8BD17DB4D60A0FF5BCBA50598F70081E9EC22175F8
            2F29CC8777FBEB5604665B92A427BD9F0C56F7AD412EF720DF79D64D59037A5E
            D78D405952156BE80DB8F134153334FCA4A9D8C81CE9233545C52C2BA9BBA18A
            8D27F89182806A6D4B4CF9C3BBFD75A9C1D3400D3EF354017C6CE5C7C56429DE
            116019AD4C904D78C39A93CA35789C785A7B1EA19A546F8BA3908F29EFEBBDAF
            4B09BEA6B1542980B623FEDD08271128373C694FA4FAA628BA2D6A4DC83BA053
            0DA79EC63B6026AC0C8D4B1E5ACF385415EF285777B9D7B7BF2E85781E732C3A
            B4AE05F75D30AECAA2A048CB53B9028F92096E55175937BCB818E013E59D5FD5
            4EF812F4DF179392D6501CB391E6944A07FFB738CFBA593BE0EA90BF1701E453
            6AD65DE57371F39C675D00F911A67D5ABD40D9A7B44C2AE8AE8B985B537437E1
            2904D4A78E1A757594467DEAC4F00C3385FA2C67E22A6A1AF5254FAC8A77948B
            B9EFF5ED2F232CBADF6EDDCCF6DB91CC8109A9C621251DA3C89BF0F7869ED6C9
            54E207521674773F066B33D8FE3402E20FFFDFEF0D6E66ADBD7DFCF3929CE4FD
            9A474B3ED1413EA247141DD65AF3D6DE2BA8FDBFB559AD4EB5564D858F52D36A
            3FC37717B6E037DC36A677CCD9B0AD0E350A7D4CDAB30E7F55A8C15FD0A4C855
            37C2BBAF0D6B5FD041E757FC8F9A12DB7333B2E76B5A0B08EDE2FB7E837724EC
            1D3ED96B9708F54370E67FC0DE7ACD14EE63401D0B0708E27D68B13D9FD2E3D5
            3E70360A3A24DFFB71EDFF108AFC231C39A06546638A4ECA8E54C28FD01A3C12
            8F3A01D7EC7F998CF8718FE03AD8E92FE18EE3576B52DAF915E5F80C283FFA2A
            15DD0D3FA33F81ADB8E7B308B22DFE501F87E68CA3F88A2D781EC1F788F2CBAE
            F8FB70A6342AF7AFA50A47B1D4F998964B911B030A32E4B6E911057F72AF05FB
            C53871FC461C79D00D4F68F101493BFB0C11A927CEF09CE8199F767D099F36D9
            AFA4EE88F791C430DA430FE14C6C1DE194BF7F899DE55B3EBC9D086D88E377CE
            9F767319E8D137D04B4DE1987D68EBEFD423DEB355CDA4856060527523E86BC1
            7BB4CEE9B8CBE0083D76C4163D75EF12466369FBC7AFF022D053A6D117A95A28
            1EF9FF40027F00526DEABD13F2292E782F3E81233F40AF674F04FB087AF989D0
            B9806D51CC4F61FF63B650905FE569848777224C4CC45D80B31F73CE6EB385B8
            153BE76667A562E78A9D2B76AED8F90ED8B94FD971BF57EC9C9B9DCD8A9D2B76
            AED8B962E715B2F346C0CED7743D9467C5D07919DAAA18BA62E88AA12B86BE03
            868E44A42B86CECDD06AC5D01543570C5D31F40A197A9333F45BEA5B6FE11ABF
            D7B48AA37373B4517174C5D11547571C7D075E7484A32B86CECDD07AC5D01543
            570C5D31F4AD195AA2CD7FB3CC3BF59E70769579577176C5D91567CB393BD4D0
            DB70F6C3CBBCBB2FEC5C65DE55EC5CB173C5CE77C1CE0F27F3EEBEB073957957
            B173C5CE153BAF929D1F66E6DD7D61E82AF3AE62E88AA12B86BE0B867E589977
            F785A1ABCCBB8AA12B86AE187A950CFD5033EFEE0B475799771547571C5D71F4
            5D78D10F2BF3EEBE30749579573174C5D01543DF9EA15BB017F681080F040FD3
            640C1D3EDDF75D6CAFE26CED803C1B35033E6368B5BD14B6CE6630517F1D21FF
            6D3B76749AD4EA4BD3F9CDD8F516E57547F7654F880D5949F4D1A3FB26AD8B0E
            E89977A27BBE3EEDC474A5A8EEF973D4BC073E485DB384D9883CBA865E83760F
            B5CD7EC0DAB6CDB52D6AEF446FF409D737CC2B06AFE541E4ACE982FCD27D5131
            EBB7CA58AB3CD187EE89AA8244BF4E4F34DEAFEF9B27BA15F229307444CAB760
            687C2FFA94FAF3FD676891752B86AE18FAEB61E82A5670FF19FA59C8A7B57126
            473F8FF5FE1DBA5BF652840FB198C180109E525DF4885FF05382B347308A53A0
            B641DC3B21CE36A8BFF89C8D633B073E1EF0B43FCAC7BD6DF8ED81568C61FF38
            67FF375CA90968798425EB9FEF00B50BD231ECD17FC2EFAB0069D4D17F07983D
            A22BEFE0DFD8599FD4C639C7748F6A8EC0E9DFC03D9AC23EEE825E2AF6AFD568
            C8228996D192CDD8DA50BFAEB86E68F452251B640C08036BFD4C32472DF07503
            B78D483BC6012BD9E40178A44568D5457B9E6E498C92ECBE2E46B4049D5ACC56
            C6BD662BB9DE94D1C0ADD8996E17D534B9AFE8919788BE641D3E06EC5F5E0B8B
            46354DC16BA8A29ACB1FC7C8B425AE7B5B708F63F06FAF09EF9D88DCFC372B1F
            D01B95FF09E7406FF69AAE8F7606FB6F590BA9830EE960F146A45563D2BA06F1
            6054FFB07E0C6751C88AA29E36C8CF1D93A5144735ABB1902F60BF64BBDF11D6
            9F60EB79C05DA2D67C4F168879ED9CB3721DB705477CA07D036B2ADCA97CF4B1
            09C75D53CB165F63353A9747578A69DF4F20D18B048AFF14ADC792F4D00DF450
            BD877A3892209147D6CF498FA268AD4F438AC9B398AE7C177DC246095D18835C
            4DD00795CBF767B28D63B07962A4C50E6C18EA025ACD31FCAF9026DD852EAC46
            3671FC8A61BF51EB069EDD65E9DE885E8501F51EA1CCBC1215DA694A24A0AD55
            02DFC37E9F88DF5C3A8A799CEF40AFFDD7EDA5CDBBC78F7BCFFB42F2C87F9036
            9A99570D8F1ED5D8BB38D38FDD4EB9E30B38C3289539D2AE173D4A76B52DE24B
            C63579AEF42CB27FFEABA4B769921A2FC96A537854FE36A55F29AD4DD957D996
            5C6591563D975E298F468968F8578CEB5356CBF21DB12DBDC3C55ABB017B2247
            7D84BFA206A9997B46E522AEDF88EE99C456CC978BEE2DB6F22E7859C6ADC5D8
            F929D45F53547A277AAE5B33B41A30B4513174C5D01543570CFD5532741ABF16
            F5A1F748CE372487E58C6827C18856BF7723DAAD50B274B64FB5298D012FE79D
            1E80D6E90D6F6667DD3D7C55F21B56CCC36D9A69B2ADF8652EE80369E1D2CF89
            B34DCB3CE7535F57977AD655F92049DD2CA6DD9BE116A86577F7A1940732A651
            BAC3FD099C47D3286F321EB9469D7762F91034474C99951341BF6F13477E949A
            8F209B3D790C32F84C73D128912F01AF2667EF372273DF18AB19DFF9BC854C5E
            71993F82F3E3B34D278194BFE7911CFF39A73B9C1577E1E8CF18832E3563D600
            C969247787A2022E9406CDA1467D4E936627F265C03CA4B8CC624C17496593EE
            E89CCF96B3FC8232DEBF4759460AC9C323D43D9AB50E678D149204F6B0F57AFF
            ABEA13321CE3E87F1BCC0F31ECC3DF65F056A1CE23CFCF08465BBE55BF4FA3AD
            D5E01D62978DF1366584602603CE8BECF8B5B7884322EE3ACDD519C4381A9D1F
            19C7A0D90193EC0EA28BD231A1AE419E174AC223E4DD3BC1FD0742D26FB9EFFD
            5E4823FCDFC01DC62DC78FA947FF0B4AA7F62166A5BE411DBB03A9674B335B13
            BEAF75E0A86B9A5598D2ECF132B4211AF3508298877EEF7AE17FD24828DAFAA8
            4C7D595F07B9133FC03DFE427C9EFEB1EEC4C22D92DAA2FE8F72F3E7196F2F71
            13246693EF60415B2DB2731E9F093288813DEAFF2AF57393B2BD304717C73236
            EDE1247CCC5549FC63A4E55169A7E77589F1AEB43324F3BD1A77D4FFB3A499AD
            095BB5B7357CBED1C725684183AFC342B95BC1A85923EB8B6BB446A405A82716
            8D4746A4011E8D50341A87A0077A37B1CE7FF35617B5002FA447AE93FDD32598
            2DF98D60EF1D92E645A96CFBB8C7A57D751E970CC538EE8F792ED105E5959F07
            FD2EB6F5563250292BD6A358239B876F503FAC2764E0E7A6FDBD64908E651E49
            3C87339E53D638ABD909F227CBF260BC4F18F7B84FFC446C17B6FD1DC5842F69
            15F855CE7CFA1F33CEB10C0F2AEBFC32C636EF28633A5B6BF2689EB8B5B8A6B9
            A43F1851C02C69165F60EB9A92F185FADFB0E78B088A719D638A1263DE9FCFBA
            BBE46DEC8435A57BF984505428BB7744111D97F0D5C9DB71F97807FF9AB496CB
            CF5A471F67429E128E85EFC6DB71A8D5EF0067BFD5F9FACE8FD223AF7929AE5D
            48CBB35C15EBA7C952EC7B6CDD613C37DC7FF6C001DDF1A707B0CE309E355DBD
            BD645D2B0DE372A8561AFE5D571A5A890C81C52B0D55E188452B0D718C5874F5
            4E7CFF22AB77EC3B60E56F5356ECC859D87F3EDC319D1FFDBA32339C15137F9D
            4C2CAE04AE98F8EFCAC4C5D77CAF9E89932B7EEFDB4ACA342EFE0E90FE40BEFF
            185AE3AF05896E2B13F3F02892CFE24B2E8FF8362279AE6C05B7029CBBDE15DC
            AB5A0B12C52FCE776E50931C332147F8710F5D78EEC00669DF978CA33CCA2768
            E490EF0BD244D6820B620BECE93BB794FA98A2FB75B2AB0D92BA45B3BA8D98D4
            4734DBD388491DFFF768DFBB99F759D5FABDC5A8AE5717D0B67FA6FB67B3C37E
            5E92BF5AB047CC794516E07D8D3D650DEDE80DB523DAFA32FA8131CF0979161E
            F95818999ED011BE7E38C40AB8921A3D33B64E4CE31CD2801A9C495A5EEED9B7
            242F37625B44FF6C55ABF88AE08CFF8E0620C2796F7778336BEE75A733CFB3E8
            DFBCCD7E35EA8E3DB2E7ED5E20E92714FB7B173EC921F0B1BD848F7D9A5AD36F
            9D8C66CABC3D6C4EB1D86F5331389ACE34F8359CCED479BBDFA25DFA7D5677C0
            8A332CE6C3B3E6CD8C5DF811981F84675A3B87E6BCBC99BDEEC13EB6323FE0E5
            70F016CEA7C0974368C5F0B0359DD5BDB1E12908C0F0ACBD9C13CDF7CF7A37B3
            F6D1109BB0D7ED63D1EB524B7ABB0472F7186FBD87557892DE90FF0624D4F96E
            AFCB8A01367A77778F7EEDB6A818C06926B0670B0FE8E04995F9AFBDDFA63313
            CB01FB79C28A1E1EDF691F62F1EB00F771A0DC673F8778BA5F074D02B6DB2344
            8FF1E63A832E6EEB0E4EB168B1A23B2009EC0D8EF0B0FDBD0136E6F8CD007F75
            07F4EB607884273918321268113DA14AFE4925A5C6CDCFDA748B674774FFC33E
            9D0E8EC4E2ACB54B276F9FC1096AF3E323E366067FA6336B4E85C70A95158A50
            40D9C6FD417DCC391540C7FBC77B580E77BB74B9DE6BBA38DE28541E1DC30147
            C72DBADABCD7392643D6AB39E4E8ED009D1F1E1184BDC32E2B70D7FFA149478F
            88634249473F03758E8950D005A9E3042E9F8856E81B9B70B669D1EA98080A83
            8863C0ED08E03EEC32B8DF00F6DDDD37D0F95E7670C3699FB4A0CBFBCD6B386C
            443DD881BE8F5076BBD4A8A301ED77B447A7691D9248F6BAD849F7F1947B2F71
            FB7E17AF359FBF3A8436BF623BCDE789EB29FC7A38C264CFE6C5FC6F16B31DC7
            AEA8E4BAE2E15127D87076D2A64C6956C4F3A6A97BA91AEB5E5052F7B2E3BDCB
            51153450C35D6A48EEA63C0E2123994A1AA116846DDEE9B76E669D9333BCF5CE
            C91B2A06F04BB7A07CC3CA1885CE3B2D30649D165DB3D37A89558A82FFC3AF03
            EC74AD5778A1930191E0C9609754BAD7DA83CBF6A1CB34E6AFFA478C0AF72245
            FF37200EDD9C987A5DB3454C0F5BDE4CB5E70787432AFBFB036F56D7E6FDC129
            9EBCD9D9C3BBC07F4027D0E46648EC1B34BDF00EFA027330A69157A08C88C031
            BCD183ED7FE130CAA7F0E62ED15873176E589FD8F366EB106FB27974849DB779
            049B9D7973B04F3B0DA8873691CBA16892509ACD9754EC1DF3133063D0EC1377
            36DB044EB34D56A079CC360E80BA1AD6BCC9CC4773C8CE3E1CB08B1CB1F3B1E2
            7017EFF218EF0AF4F64405158342C3D3B44E742ADA2A9275ABADB142C7629E0B
            99FF92214329C0E7E43AFE4CC9C0531AE0E1B29A3BC44CBD2566EAAA307BCA31
            63C6F6332D6AC2C04C163606C36692818D22C5C67563D82819D8B836C346D70A
            A3A31A0C1E87C1E330786C068FCDE0B1E7831EF09B3B9A0F06BC4493AD81791E
            0CF8977C00BEE00086EB00D8F3D6A27B46C18413139A9A9985A693034D41D3B2
            D01434CD596EEF2408816293100E7A4D5633606514D2271CD226F54770D083D4
            0C06A81F80D9A9F57DF3B7B0D74AB1543D63B9FD56774BF65BA768BF4DC3688B
            6374400391311F569CAFAADF16B00305B0515683CDF30436B7D49F255BCAF523
            B495E861A5B547EC5B45F467CD7DCBA7F416A1F39E74C34F8F67F8446AE8176A
            110B3764E1A4DD530ED2EE08A721854E3E3F589CF4A5E3F45C8A53D82B1F224A
            EAD251DA96A2C459BC38466BB76B5908990C21932164DE4A8F0E786CE7CB83F4
            8CD4B8CF6E32984C0693C36072184C728F3C09D34600D3279A71BE3BA731D305
            778D92964D61D0280C1A8541A3306814068D1283668B43B30BECC25E147541E9
            7BEF8307EE3380F23110CA34828F653080A87E2140B69101108DED22108D6FE9
            19690C218D216430840C8690C1067C28D6D8880F9B41C315D85004437FDC8C93
            027FD5D8431C17299A2E25AA6C20D50687521B650D9E45280B0D9F4B83A935F2
            81B9CDC1DCA3D928F6BC4F3FDCF025988B66806294F52A06637DCC70ACFBA119
            7987CD7244F1D05887D51677D8D29EA866E743B0C9E30FCD52786D443A31CBE6
            F8941DD0E2A8A97AEEC18DAA18C579CE54186C44A0089C97156D2887DC5B6416
            1E77D0D57161ECB209D0D737DB65C84D96E45E2859EE85B652652B0BD06FC06B
            6CEA380A90613280D491A05B7EB4546118B959C4866AB158B7C8804470B2B811
            25A55A49AF14752B20B6B21DB44F93D4D841CF33D54C6D2C57CFD6416A518C9E
            0618B1C51A2EA50A7C0852F16331885CD4C59121B55AE8A2A99ACBE141139813
            1E6BC2C90B0F468028709ACF6EE654B03EE8953699C0976652AFB231F3356A2F
            98D7CDF6F905DCA851125329E056778BAB95C1E3CB0ED72B7D6C2C1B3749C76C
            FAD1666E6E8A23D96349878B67D004243D2387F5F48C120AE8F31B0792FCB8E5
            E388F00D7C0F0E098EB972FE975ED3F7E5FC2FFDC210977190E59E1DCD94A4C3
            EC6AC5F535708F4D8DE1CC3A7C3EA0D5496EFF2E0051F3A483D73DB21A5FC836
            C479111FEEF1C782089ACDD06A30B4C854469452B9EDC0D560583168B00D3637
            BA342641B0702E8B6509A5A365F2E12B983716016930BC2C0E98C511B3B86EB2
            1E8D5F469E30A384DE72FF808C7F3E308B0D74E3E35C1A6F950CFFE7E9E14934
            73A89EAEC954CFE2487220D3700CFAB88F636EA57C12F4E5F79449F747915E9C
            0BC87CDEA01C49EACC6874464B37D64496D4877D20FB51D6643C9A8EA8CF906D
            4A44C089962186C62501CF0BE8EC6C35317EC3DCA21C1DBF08C0AA39C9139291
            9BF525798B56620ABEE947649263E07CD81DF0D51FE13B4444ECFCF976B213A4
            9E4A8C36997549D0A6D4D326939E771CECAC14BBFC50F951E370A14CBAA289A1
            16571AB0D232C624A1DB5DC27D5C999E45AD48E83B627F26DFD19E14C0F3718C
            0CCF973B9F9C33DCA72C278FA840370DC0123363BEE3609D4872629A94B9E8D4
            D8FBE5704AD0E111F96C7E73A4E3BD1C8618075619C104D761B869DCB3713561
            B837E65E2073F017D810809DA16773F86C869FCB538D5C8EA06B8B1619BFF4FD
            2FC9A4997EF0C577217B7D6E7530FD9A39E483E4E851268A1FE56E388F68B365
            4A8B666AEB25B32272E930F7323D47081B722D36463117D390A9B165C80561F2
            491293CF9240198F5B3343DE27BB3D18F4B91DE7BFD19EAB1E435AF51602BD19
            D1F97CB03A2561253F6711ACBAE0BCFB4E923FA024124FB8EE6A8E810E6E6D73
            B4DB0C6D5266C26E9724493A8D695F88A161E5C6F0691014BA03AED0C7B9B842
            183106549119D64E1902197C0864302475972149A54E2521C9BABC9416C85B42
            8D2574FB0CEDBC5CB019C0CB965B9ED352A51C8EA63F67E0CFFDA9CEE4B6737F
            5C4D4D414DE3260C0DDB8072AED3C1F53B7F5E707DE0542F70D90940C1757FC6
            F17BCD162AF3F046F451DD45FC008FE3E8C571F49C25F5F6DBFA9CF29EAEC986
            43CC11881AAF6014244EC52CC6F049E0C6E7C96110E64F03CF3DDF5C3D867A0A
            3A54416727AEB85578489A7E1CC4E1C2313A8D86FC2FFD9388BE2A4C5F852CDA
            FC18E71BBC6BB634044743CC2522EC8FDD753FFE66E60758EEB5EA3265A5D4E3
            B4E46459ECA3CF69F153EDA3D0CD593649365DEA32EC845930E9C05257F27B4A
            A4F6C95E3E3216C7E202AE146271A8E7841EFBA2B32FCC5782B111F395F00BF9
            A196C29C25323D7D5F5599A5CF87A93FD7DFA627534A10C5C6448CBBCF9B45AC
            7BE65A03C25016E394DB1F8EA92EC3D4B5E5CE67830FA31A3C2CD7B0987B446E
            921F326A862EA71F4212C2208B15F30D8DE5B3ED4FBC53E79ABEC885635C3347
            D20C27C18397DA9F34239E16248E4F0471D8C88CE786CFF735D9F327701D2E7A
            9B53198CAAC9D5D18AABA353C08A5B526E5464DCC802C265F2A07C668CAF7CD1
            383552A953C9FAADC54D8A68B7D3410B3D48F6F05B7A0C47A6E6996527B50B18
            1336668C0C720ACCDA82764A2911B7B7F9F636DB1E745F32D4756EA7EB8C15FD
            6E4CA478C08696B27C327C80E4792D7CEDAF183269D73E50CE45D190893C5297
            2B47CF0FD4A9D271D0D888C54C1CA98BA94EF23BEA22516AB67C3C4906A71F04
            3E92F6252FA43DB68A9C02792B8634318DA14B316DD8F1389427254EF9105D98
            1072E5C429B33EE282B73002C5F5371A0161E84303EB262356AB18F83F71F0D9
            631A5C5A3B71C95FC732ADB107F60682292E0696CB9057B3A5525062811237EE
            54915F9A9481516878CFC74F3A4F84879264C0A793A26ADEE30E41CCF327AA89
            04A7EC786C2A2561354D205B81BD7BCF9E52414FBA10939244F0ADB2312A35FF
            4C4930DAD2ADE233A2FE686BD162CF03DFF93F483AFF8BA07B168CA03ED120E0
            3DBD9CEA72E13A5975798B37B254D796E60EE2402EA2B95A91D88994920F7C6F
            6B90F4181621B81D41F02F1A85EED088B53086944B53206B3AC0D158EC77955E
            C28E8E550E1DA481BE5B974CC6D33C286DF0BFF81DBDC75D5B6C228BFB477C5D
            31E6B7480A8FB814F45AAB441A4EBD882F91436D2DA9D1037FAA34E1A6A92D46
            578AE0B419E2047AEA3F4E2D1331E9C87F09EE577C80E54A47FEBEF3151FA5AA
            6B818C3D21F1438EE5A4CB80CCCC3FAF2440D6583C26F5736D84C1541660F376
            B775338B3C9E699B3F9EA9CF1FF3C45E16734D2E68F85A1E8F677CC9F639CDB1
            4FB9C73739ECF14D507482FB7D01677783A7418CB9A7761579B8C16560135D3E
            DDF5813FA6E675F0EC8876E715A080CFFD81EB770EE17BA7878F4369B3E79D28
            F46F1EA952FD2AFE3014AC7B8375CAEDCFA3963C855F85FF2412F51F5BC95E3A
            CCF112242ADFE734C73EE524AA3389AA6A25D222227DCC45DAA480C665105EF3
            82DC41DC7A2ADD5A4E502E13945BC9A9889CEEC7B3EEDAD13819BB21FEF48408
            A7FB178ED69CA6D694BB258DDD9256295111257A1AF0F794E6CAE2B67823B0B3
            C1AB1505B9456B6EC5D27A25B72272DB8CD95D1C41469DCFA82DF5EB4E33EACA
            49CE6092332AC91591DC332EB97DBE52EE333D8B2D2ABF675C46B23D4E17EE51
            4E960D26CB4625CB22B2DCE2B2648FC26C518BA3AFD0DEE2724AD69F2EA82F27
            4595DB652C5B6AE4C6DB2D2DF64B8FFD3262BF8623C1AE878E86437A162E83F0
            F8EC97BFFD34657BB9D698AC3166A59365DCC21E79546EE429171E9FFEF1B79F
            A66C2F27AD3A9356BD92561969B5D9AB1B023C7CA984DB4F53B6979396CDA465
            57D22A222D7F84D3279BCB9EE9257ACA618DE8298735E5643666321B57322BD3
            C35ED7D813BFC51E166E3F4DD95E4E5A1326AD4925AD32E39A5E989410F81B9B
            81A58AD69D66D495939CC72487EDEB5000BB8C00BF8F08F01AF6EAD332933734
            CFCC26504231EA52EC1A8A32D2A2D829BF98A100B264E312B0828C5775912528
            4029805F080047A0F5B7A541FC4B78132345739CB4F68F3DA88E5736C4233361
            5EF285D605F506877A8FDED9F199062821B486EC6E1A75C35285F6EA417B4763
            DB35E39576506BB9DA44B5A40D9978E3913B4E82BE9E5B58973836B938224FEB
            80BA502096EC7ED883FFE30DD66CBFD6566C05093D5A6B04FA69598CEEA3B556
            78A8E7D585CA7A8443F0F0140EA9C37F49613EBCDB5FB72230DB92243DE9FD64
            B0BA6F0D72B907F9CEB36ECA1AD0F3BA6E04CA92AA58436FC08DA7A998A1E127
            4DC546E6481FA9292AE6BF7143AE62E3097EA420A05ADB1253FEF06E7F5D6AF0
            345083CF3C55001F5BF97131598A770458462B136413DEB0E6A4720D7FBF4ADC
            E844A926D5DBE228E463CAFB7AEFEB5282AF692C550AA0ED887F37C24904CA0D
            4FDA13A9BE298A6E8B5A13F20EE854C3A9A7F10E98092B43E39287D6330E55C5
            3BCAD55DEEF5EDAF4B219EC71C8B0EAD6BC17D178CABB22828D2F254AEC0A364
            825BD545D60D2F2E06F84479E757B513BE04FDF7C5A4A43514C76CA439A5D2C1
            FF2DCEB36ED60EB83AE4EF4500F9949A7557F95CDC3CE75917407E84699F562F
            50F6292D930ABAEB22E6D614DD4D780A01F5A9A3465D1DA5519F3A313CC34CA1
            3ECB99B88A9A467DC913ABE21DE562EE7B7DFBCB088BEEB75B37B3C86B6C9F91
            0BFBAE764849C7B1D7AE7395F8819405DDDD8FC1DA0CB63F8D80F8C3FF8BBFC2
            B64EB516BDAE165F4D8BAF38C697FC6AC12B6CF11D73366CABD32B6CF163D29E
            75F8AB420DFE9A0B2FF30D5F7A3EAC7D41073DE5C5E09B913D5FD35A406857EA
            CB6B37234FF60A5E78CEF7FE07ECAD0BAF38DF00B43E50606B92B80F4D7871F1
            018D26191BC95E741F79CDBC70E48096198D293A293B32EDB5F29B74241E7502
            AED9FF321905AF79F6A8D35F0A2FF87D0A785D53141C737CD86BD8AF52D1DD08
            5ED82E622BEEF92C82ACFC95EEFF20FD5084571587F81E517ED9157F1FCE9446
            E5F297D53FE7A9F3312D972287AF559621B74D8F28F8937B2DD82FC689E337E2
            C8836E78428B0F48DAD96788483D7186E744CFF8B4EB4BF8B4C97E257547BC8F
            2486E55FF7FC4CC0EF9C3FEDE632F202E8BAD0279EC1F5C6F4CE597C4A06AD6A
            262D040393AA1B415F0BDEA3754EC75D0647C45FE6BD454FDDC3177AA7ED1FBF
            C28B404F99465FA46AA178E46A5E67FD34C2C33B11269EC75E3DBE98B31F73CE
            6EB385B8153BE76667A562E78A9D2B76AED8F90ED8B94FD971BF57EC9C9B9DCD
            8A9D2B76AED8B962E715B2F346C0CED7743D9467C5D07919DAAA18BA62E88AA1
            2B86BE03868E44A42B86CECDD06AC5D01543570C5D31F40A197A9333F45BEA5B
            6FE11ABFD7B48AA37373B4517174C5D11547571C7D075E7484A32B86CECDD07A
            C5D01543570C5D31F4AD195AA2CD7FB3CC3BF59E70769579577176C5D91567CB
            393BD4D0DB70F6C3CBBCBB2FEC5C65DE55EC5CB173C5CE77C1CE0F27F3EEBEB0
            73957957B173C5CE153BAF929D1F66E6DD7D61E82AF3AE62E88AA12B86BE0B86
            7E589977F785A1ABCCBB8AA12B86AE187A950CFD5033EFEE0B47579977154757
            1C5D71F45D78D10F2BF3EEBE30749579573174C5D01543DF9EA15BB017F68108
            0F040FD3640C1D3EDDF75D6CAFE26CED803C1B35033E6368B5BD14B6CE663051
            7F1D21FF6D3B76749AD4EA4BD3F9CDD8F516E57547F7654F880D5949F4D1A3FB
            26AD8B0EE89977A27BBE3EEDC474A5A8EEF973D4BC073E485DB384D9883CBA86
            5E83760FB5CD7EC0DAB6CDB52D6AEF446FF409D737CC2B06AFE541E4ACE982FC
            D27D5131EBB7CA58AB3CD187EE89AA8244BF4E4F34DEAFEF9B27BA15F2293074
            44CAB760687C2FFA94FAF3FD676891752B86AE18FAEB61E82A5670FF19FA59C8
            A7B57126473F8FF5FE1DBA5BF652840FB198C180109E525DF4885FF05382B347
            308A53A0B641DC3B21CE36A8BFF89C8D633B073E1EF0B43FCAC7BD6DF8ED8156
            8C61FF3867FF375CA90968798425EB9FEF00B50BD231ECD17FC2EFAB0069D4D1
            7F07983DA22BEFE0DFD8599FD4C639C7748F6A8EC0E9DFC03D9AC23EEE825E2A
            F6AFD568C8228996D192CDD8DA50BFAEB86E68F452251B640C08036BFD4C3247
            2DF07503B78D483BC6012BD9E40178A44568D5457B9E6E498C92ECBE2E46B404
            9D5ACC56C6BD662BB9DE94D1C0ADD8996E17D534B9AFE8919788BE641D3E06EC
            5F5E0B8B46354DC16BA8A29ACB1FC7C8B425AE7B5B708F63F06FAF09EF9D88DC
            FC372B1FD01B95FF09E7406FF69AAE8F7606FB6F590BA9830EE960F146A45563
            D2BA06F16054FFB07E0C6751C88AA29E36C8CF1D93A5144735ABB1902F60BF64
            BBDF11D69F60EB79C05DA2D67C4F168879ED9CB3721DB705477CA07D036B2ADC
            A97CF4B109C75D53CB165F63353A9747578A69DF4F20D18B048AFF14ADC792F4
            D00DF450BD877A3892209147D6CF498FA268AD4F438AC9B398AE7C177DC24609
            5D18835C4DD00795CBF767B28D63B07962A4C50E6C18EA025ACD31FCAF9026DD
            852EAC463671FC8A61BF51EB069EDD65E9DE885E8501F51EA1CCBC1215DA694A
            24A0AD5502DFC37E9F88DF5C3A8A799CEF40AFFDD7EDA5CDBBC78F7BCFFB42F2
            C87F90369A99570D8F1ED5D8BB38D38FDD4EB9E30B38C3289539D2AE173D4A76
            B52DE24BC63579AEF42CB27FFEABA4B769921A2FC96A537854FE36A55F29AD4D
            D957D9965C6591563D975E298F468968F8578CEB5356CBF21DB12DBDC3C55ABB
            017B22477D84BFA206A9997B46E522AEDF88EE99C456CC978BEE2DB6F22E7859
            C6ADC5D8F929D45F53547A277AAE5B33B41A30B4513174C5D01543570CFD5532
            741ABF16F5A1F748CE372487E58C6827C18856BF7723DAAD50B274B64FB5298D
            012FE79D1E80D6E90D6F6667DD3D7C55F21B56CCC36D9A69B2ADF8652EE80369
            E1D2CF89B34DCB3CE7535F57977AD655F92049DD2CA6DD9BE116A86577F7A194
            0732A651BAC3FD099C47D3286F321EB9469D7762F91034474C99951341BF6F13
            477E949A8F209B3D790C32F84C73D128912F01AF2667EF372273DF18AB19DFF9
            BC854C5E71993F82F3E3B34D278194BFE7911CFF39A73B9C1577E1E8CF18832E
            3563D600C969247787A2022E9406CDA1467D4E936627F265C03CA4B8CC624C17
            496593EEE89CCF96B3FC8232DEBF4759460AC9C323D43D9AB50E678D149204F6
            B0F57AFFABEA13321CE3E87F1BCC0F31ECC3DF65F056A1CE23CFCF08465BBE55
            BF4FA3ADD5E01D62978DF1366584602603CE8BECF8B5B7884322EE3ACDD519C4
            381A9D1F19C7A0D90193EC0EA28BD231A1AE419E174AC223E4DD3BC1FD0742D2
            6FB9EFFD5E4823FCDFC01DC62DC78FA947FF0B4AA7F62166A5BE411DBB03A967
            4B335B13BEAF75E0A86B9A5598D2ECF132B4211AF3508298877EEF7AE17FD248
            28DAFAA84C7D595F07B9133FC03DFE427C9EFEB1EEC4C22D92DAA2FE8F72F3E7
            196F2F7113246693EF60415B2DB2731E9F093288813DEAFF2AF57393B2BD3047
            17C73236EDE1247CCC5549FC63A4E55169A7E77589F1AEB43324F3BD1A77D4FF
            B3A499AD095BB5B7357CBED1C725684183AFC342B95BC1A85923EB8B6BB446A4
            05A827168D4746A4011E8D50341A87A0077A37B1CE7FF35617B5002FA447AE93
            FDD325982DF98D60EF1D92E645A96CFBB8C7A57D751E970CC538EE8F792ED105
            E5959F07FD2EB6F5563250292BD6A358239B876F503FAC2764E0E7A6FDBD6490
            8E651E493C87339E53D638ABD909F227CBF260BC4F18F7B84FFC446C17B6FD1D
            C5842F6915F855CE7CFA1F33CEB10C0F2AEBFC32C636EF28633A5B6BF2689EB8
            B5B8A6B9A43F1851C02C69165F60EB9A92F185FADFB0E78B088A719D638A1263
            DE9FCFBABBE46DEC8435A57BF984505428BB7744111D97F0D5C9DB71F97807FF
            9AB496CBCF5A471F67429E128E85EFC6DB71A8D5EF0067BFD5F9FACE8FD223AF
            7929AE5D48CBB35C15EBA7C952EC7B6CDD613C37DC7FF6C001DDF1A707B0CE30
            9E355DBDBD645D2B0DE372A8561AFE5D571A5A890C81C52B0D55E188452B0D71
            8C5874F54E7CFF22AB77EC3B60E56F5356ECC859D87F3EDC319D1FFDBA32339C
            15137F9D4C2CAE04AE98F8EFCAC4C5D77CAF9E89932B7EEFDB4ACA342EFE0E90
            FE40BEFF185AE3AF05896E2B13F3F02892CFE24B2E8FF8362279AE6C05B7029C
            BBDE15DCAB5A0B12C52FCE776E50931C332147F8710F5D78EEC00669DF978CA3
            3CCA2768E490EF0BD244D6820B620BECE93BB794FA98A2FB75B2AB0D92BA45B3
            BA8D98D44734DBD388491DFFF768DFBB99F759D5FABDC5A8AE5717D0B67FA6FB
            67B3C37E5E92BF5AB047CC794516E07D8D3D650DEDE80DB523DAFA32FA8131CF
            0979161EF95818999ED011BE7E38C40AB8921A3D33B64E4CE31CD2801A9C495A
            5EEED9B7242F37625B44FF6C55ABF88AE08CFF7ABBC39B5973AF3B9D799E45FF
            E66DF6AB5177EC913D6FF702193FA1A8DFBBF0190E8177ED25BCEBD3D49A7EEB
            643453E6ED61738AC57E9B8AC1D174A6C1AFE174A6CEDBFD16EDD2EFB3BA0356
            9C61311F9E356F66ECC28FC0F02030D3DAF9FC68F0F266F6BA07FBD8CAFC8097
            C3C15B389F025F0EA115C3C3D67456F7C686A760D38767EDE59C68BE7FD6BB99
            B58F86D884BD6E1F8B5E975AD2DB85DDE1C731DE7A0FABF024BD21FF0D48A8F3
            DD5E9715036CF4EEEE1EFDDA6D513180D34C60CF161ED0C1932AF35F7BBF4D67
            269603F6F384153D3CBED33EC4E2D701EEE340B9CF7E0EF174BF0E9A046CB747
            881EE3CD75065DDCD61D9C62D16245774012D81B1CE161FB7B036CCCF19B01FE
            EA0EE8D7C1F0084F723064DDBF45C484CAF827959414373F6BD32D9E1DD1FD0F
            FB743A38128BB3D62E9DBC7D0627A8CD8F8F8C9B19FC99CEAC39151E2B545628
            4201651BF707F531E7540011EF1FEF6139DCEDD2E57AAFE9E278A35079740C07
            1C1DB7E86AF35EE7984C58AFE6908BB703447E784410F60EBBACC05DFF874CCF
            88A6913DA2929F29D4CA163F1AE454D83CE9C0A180B843F58C8058BA29D26C03
            703B02B8BB6F00F4EEEE1BE8752F3B7899D33EC39F2704366BECF1B89882CDC2
            A6E379B74BED3962923ADAA3A27548D2D8EB62FFDCC793EEBDC4EDFB5DB8CCE1
            5127D87076D2A6646556C4539749CF558DE93994A4E7765CCD1D55411B31DC85
            BBC77FAF0E01C757ECEAF3796A531E03EF38C058EC3907AAAC116A7623165F4B
            E5D7DA00F64421ED84D78C5D4FCD055AE27AF34EBF7533EB9C9C21549D933754
            0CE097AAFCA26A267C7F137E8F71E8BCD3021BD669D1453BAD9758A528F83FFC
            3AC05ED77A85173C19100B9E0C7649A7FF3FADB78EB1F52A4F53000000BE6D6B
            4253789C5D4ECB0E823010ECCDDFF0130083E011CAC386AD1AA811BC81B10957
            4D9A98CDFEBB2D2007E73293999DCDC82A3558D47C449F5AE01A3DEA66BA894C
            6310EEE92894463F0AA8CE1B8D8E9BEB680FD2D2B6F402820E0C42D2194CAB72
            B0F1B5064770926F641B06AC671FF6642FB6653EC9660A39D812CF5D9357CEC8
            411A14B25C8DF65C4C9B66FA5B7869ED6CCFA3A313FD8354731F31F64809FB51
            896CC4481F82D8A74587D1D0FF741FECF6AB0EE390285389415AF005A7A65F59
            20ED045800000AB56D6B4254FACECAFE007F57BA000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000789CED9D8D91DB38
            0C4653481A492129248DA49014924652486E909B77F3EE0B48C959AF1DDB7833
            9ED5EA87A40812A20090FAF9731886611886611886611886617849BE7FFFFEDB
            EFC78F1FFF1DBB27558E7B97E1D9F9F0E1C36FBFAF5FBFFEAAF7DABE67FD5739
            AA0CC3FB81BCCFE2F6F096FEB9BBB68ED56F277FAE47570D7B3E7EFCD8D6D54A
            FEEEFF6C7FFAF4E9D7DF6FDFBEFDFCF2E5CB7FFAA2F617B5AFF2292A2FCEE518
            E7914EFD5CAEDACFB1DA6FF993769D5B695A5FD5B161CF4ACE9DFE2F3AF97FFE
            FCF9D736F54FFF2DB9940C903932623FE754FEC81499D7FE6C17F46BCE253FB7
            13DA02E51BF6ECE45F32F2F8AFE8E4CF31E4427FB50C9173B515F759E4C735E0
            3EBE3A863E00CA633D31ECD9C9FFACFE4FF977EF0CE879E45E7FAB2D20D7DAB6
            2CFDCC58C9DF7A00E8FB959E75C3D0734DF923D792555DEB3E485FF798C079F8
            5992C776BA21DB89F58CE55F6DC4690CFF5275E2FE73B41F5DCD589C6D1FA75F
            67FB295959DE290FFA6DE65DD7792C97B2AC6DDA207A8631C9EA9A6118866118
            8661784518C7DF9347B0D7A7FFF36F2FEF59F2DDFA1E5CEA6BBA36F5AE7884CB
            E8ED6A07CFE667489DF096F6BEBB96F7F39DFCCFD8F18F7C86799EF775BEC42E
            BD95FCFF86FEF3165CFEF4B361CFC3A68E4D26FD77E9DBC317E46BE9239DCF90
            FA243FCE5DF9034DE76FA48C5C8FFDC8BE2CDB2FEDDFDAA597F2B71FE251DB40
            CADF7E361F733F297D89CE2CB9201B6CBEECE79CF40BD867582023EC7605E751
            E7B40F93F667B71DDA0CF7429E9916F2EEECD9995ECADF75F4A8E381AEFF0375
            68BDE0BE6D3F8E7D7B5D8CD02E7EC87DD0765FF7FF4A3BEB78E76FCC674AF6EB
            F4595D92DEB3EB7F40B6E9032EECAB2999E16F717F4396FCBF933F7DDF3E40C7
            FB589FC0CEDF98F2272DFC00E4D3C9FF28BD57913FCFF6FA9BB2B1BC8BF4C5DB
            17E7FADEE906F489DB09BAC5BA1876FEC694BFCFEBE44F9CCA99F452FE9CD7F9
            C3FE76EC5B4B3F5B417DA53F2DFD77F6EDE5B5D46DD1D591FD7D3C47C863E54B
            8495BF317D88BCA775E5F178E64C7ADEA61E1E55FEC3300CC3300CC350635BEC
            9BFC3C3EBF675C3DF6801963BF1FB67DF1B34DBE8B0BBD157FC3FCC3676767D3
            EAFCE0D609E80EC784E7DCC0F42D425EEBF36B5F673FCCF2A0AF463F9CA3B3AB
            20FF95DDD776307C7CD88ED01BD87F3DC7A748BF50C6EEDB67E773ECB7E32FC7
            681FD891F1490DC774FDDC7E17D77B91F2E7FA6E5EA77D81B6EF5AE6F80FBA79
            449EEB97F3CFECB7F335E888E9FFE758C97FA5FF5776F0F4A5A74F1D1B29ED22
            FBB16330CE1CCB7659E093D8C50B0CFFE75AF2EF7C7EE0B95F252FCF052CCEF4
            7F705C80CBC9B979CEB0E75AF22FD0C9E93B2F788617D6E1CE73F5FC5FE906B7
            393FFF1DAB50CCDCAF35DDBB5CED5BBDE3797CDED90218C3E7F5C48D389DD4CF
            DDF89F6700E4FBBFCBCAB14C7BE43F0CC3300CC3300CE7185FE06B33BEC0E786
            3EB492E3F8029F1BDBDCC617F87AE41AABC9F8025F839DFCC717F8FC5C53FEE3
            0B7C3CAE29FF627C818FC5CAE737BEC061188661188661786E2EB59574EB861C
            617F123F6CC4F75E43E395DF11766BADACD8BD23AEE0FDDC7E65FB90EE29FFB4
            333C335ED707DB1BB6B9C26BF0AC646CF9637FC126B76A4B2B9B9CE56F7F2265
            F2FA3C2EE3CA9E609BC1EA5E28337ACCF2CFF6E8750A9FC1A66CDB2B36BBFADF
            76B4EE9B3C9986D710C3AF870DBE6B375DFF2F6CD3631B5B60FD4FDAF6F9D06E
            7DBDD7E7F29A84ABEF0B9147CADFEB8EB1069AD7C47A749011B85E76DFE43229
            7F3F3B576DC672F5359DFC1D6FE463F61FB39FFE497AEC3FFABE988F914FEEF7
            7A78F78C7BB926D8C721FB8565B97A2EFEA9FCBBFD9DFCD317D4C522D1AFD1ED
            A47FF40DB9DD31FC14D6F3E4C1F14767D7FFED7B2BD28F03B7927FD71E6CFB77
            3C01FD3D7D47DDBDECDA46C6A8905EFA291FF59D81B6EC7A491D70E447BF95FC
            0BAFE34BEC00ACD69CCE7BCD7BD9C9DF65C8EF0BFB9A47957F913132E9C7DBAD
            AFCF71AFA79969756D661797933EBF2EBFD5FEDD7DACAECDEBF29CAE7E9E61EC
            3F0CC3300CC3300CB09A5B75B4BF9B2BF037F8537671ACC3EFECE6D6ADF679CE
            85E70A1DBD3FDE82917F8F7D18B6A1E59C1A58F9E777EDC5B691DA76CC3FDFE5
            B0DFA9F0F744F0FF818FF95ADB93F02D712F963FDFB3F13DBFEA3C11CBCC7EB6
            8C9B8723FDDFD9E6ADFFD9E6BB3EB6D3D9466BFF8CDB2271FEF87AB00172ADBF
            51E86F0939C6C472A62CF888EEADA76ECD595B3B1CEDA76FE63A01297F400FB8
            2D60D7A72DD8378BFC287BCE1BB1DFAF9B53D2EDA7DDFABB40AFC2B5E5DFF59F
            4BE4EF391FE8EEFCD6A0BFC9B8937F3E0F3A9F6EC133E915E70A5F5BFF5F2A7F
            EB6D74B0636DECC3433EE471A4FF53FEB48D4C93F810C7083CB23FE7123C6EA2
            8FD1AF6E21FFC23E3DF7E7DD3CF2BC36C77F3BF9E3C7ABF473FCF7E8FEDC6118
            866118866118867BE078CB8C995CC57FDE8ADDFBEA701D78E7B63F30D78BBC17
            23FF359EDFE0F87AE6C7D18F998363BF5DA6B3B2A1780E5EFAEA6C87F2BCA095
            0FD0C72813D766F9B1FF3A7E1F9FA6CBD3D9A35E016CA0690FC56EE7351A39AF
            B3A9179E57C7CF7EB75C3B14DB3F76FE6E8E97EDBBF6E7923665CC72A5DFD1FD
            BFF35562537E76F9A7FEA35EB9F7550C4F374F28E97C3B2BF953CFE947F4FC34
            7C3FD866ED1FB4FFD0F7B62A3FC7728E97F7577ECF32CF6FC54EFE96D99FCA7F
            A5FF53FE39FFD77E648E61ABE798E7F2EED687DCC9DF6D14488B36F6EC6DC058
            FF5BFFDD4AFE85FD907ECE732EE312DA03799CD1FF906D8334D9B64FDCEDEF15
            7C421EFFAD64FC9EF2F7F82FE7F8D90798FEC16235FEDBC9BFC879FEDDF8EF55
            E43F0CC3300CC3300CC3300CC3300CC3300CC3300CC330BC2EC45016977E0F04
            1FFE2AD6CE3140475CE29FBFE4DC4BCAF0DE10DF724B58FF98B573327FE2B128
            DFA5F2E7BA8E4AEBECB716BA38948E8C273EE2925840E296BC0ECE51ACFB51FD
            1A62A3E0DA71F48E9DF27778890BEC62F72993BFEBEEB85FCA4B7C958F9176CE
            1720DEDC31E78ED54DBC36106B08659F652D32C79BEFFA35F99F3997F31D3F4B
            5E8E45BAA47E8939F2CFB151EFB1AE59AED746B93896EB7F110F4E3FE57E3B3A
            3D4A3C97EFDBDFFEA12DEC7400F1BAC492794E41DE1BC7E967BBFE43FE8E095C
            E1FB4EFDE258CA4BEA97732927E95E4BFF675C7EE2E7327D9B36ED7DD4B3BFB7
            E1EF29B91EDC6E5D4FBBFB72DE1D5E1BCCF7B36A877E8622B7EE7B1F70E6B9E2
            F93239778036941CD52FD02E1C9F7A2D76ED3AFB2BFDC7FFA3F3B24D7BDE5797
            1EFD8FFB4A59B9AF5AF7ADCAEAB5A26025B78C0DEDD2A46C398F85BC12E795ED
            9EB6991CD5AFCF234FCF557A2BE8C155FF3F3BEEFD13F9738EE7DC649A7E1E76
            F1E04EB79B87449DE7372A2E59E7AB1B2B763AD379653BF4F838CB7DA67EE9FF
            DD7C85B7B22BC391DE854EFE397FA3E0DDC07D957B42C69E237406AFE998D778
            EE90E3D5AD738F58C9BF6BAF8C53AC1F56ED9BFC2FD5E7BB754A3D6FEA0C47FD
            BFF03C8BD5BB4C27FFA3B2F34CACF23A0FE4445DB236DC6AAC669D99F2674C98
            EB047A9D2FAF2BD8BD5B7B8E99DF1DBA72F0DD43F44DAE59D771A67EE1E85BBB
            1C7B8F798BBCA3AEF2CD791A096305C87A41BFA7DEF4BBF491DE3BD3EE77EF84
            ABB180C73997AC137AC9737A57BF94FB48AE9CF3ECF35687617833FF00A082FA
            20E0BF25A300000ED76D6B4254FACECAFE007F92810000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000000000789CED9D8D911C
            290C851D881371200EC489381007E2441CC85EE9EA3ED7BB674940CFCFFE58AF
            6A6A67BB69101208D0839E9797C16030180C0683C16030180C0683C1E03FFCFA
            F5EBE5E7CF9F7F7CE23AF7AAE7E273A5AC0065F8F7C1FF51E9F98AFE337CFFFE
            FDE5D3A74F7F7CE23AF7327CF9F2E5DFCF2EBE7DFBF63BEFB0376504F4FB4746
            D4FBB49E959E4FF5BF0236D1FEAEF65FF551FA7695A693D7EDDFF99D5D54F2AC
            E4045D1ABD5EA5CBAE67EDBC7B3E706AE7AB7AEBEC1FE56BDF75B9B46F7B1E9A
            0F7905AAFEAF7965F58EFB9F3F7FFEF77BE82DD2FDF8F1E3F7BD7886BAA82F0B
            443ABD1EE93344FE9E26F288BCB91765AB5E4817D7F579EAA069232F4F471DF4
            7AFC8DCFAAFFC7DFAF5FBFFE7EEE0A3AFB734D65D1F2234D94CF33599F233DF7
            32FBBB0C519EDB089BC7DFD099A689EF8C5B5C733D451A9DF338B47D453EA447
            17C8A9E954EEF8A00BDAB2CA1DD7541FAA672D9FF17DD7FEFACC15ACFC7F5666
            D6FFE97F9DBC81CCFEEA6FA8535677EC1C7A567DD12EE2832FD03EA87E813C56
            7276BA403ECA213FF715559DFDF990CFCBDF19FFEF3117B8C5FEE83CFA23F5EE
            E4A5FE95FD7D1DE2C0B6D83DFE465B207FFEF77E86ACF451DA8B42F3A14E992E
            F0B72E2BED91B95E657F64D4E7BDFC4C6F2B5B5CC52DF6A71D6BBBEFE40D64F6
            577F87EFCDFA287DDDFD8FEA36EE71DDFD24BE23B33F7AD03696E942D3A9CD69
            17C8EFF6C73FF24CFCE519CD37AE21E333EC4F5F517DD09F0175F5EFEA6F19DF
            1C9A1E99E95BFA3D9EA50F746BA5C88BFBF84DC0FF91C6EF21277D2F03F5C687
            64BAD07232F9C95FC743FA87FFEFB2A8FC3A97A9F4E9BA1D0C0683C16030180C
            3A38F797DD7FCDF26FC13DB8842B382DF3347DC5DB9EC263E5C4A558CF647181
            7B6255FEEAD9159FD671988FC2A9CEAEE8B8E26DEF21ABC6B6AB672ACEAAF21F
            555C7AB7FC5BF9B44741E5D63D135EA72B7275F1FC7BB5EB4C56E5D5FCFE09E7
            55A53F29FF563EADD293F386CE29FA1E05E77890857C9C0359E9ACD281C615BB
            671E697FF4E39C5CC57969DC5E63E655FAD3F26FE1D32A3D11A30BC0B3C2F321
            F3CAFEC4ED541695B3D359A503B53F7266F267FEFFCA1E9A13FB579C9773D6CA
            BD561CD96EF9D4F52A9F56D91FEE58F923E5143DFFCC46C8DCFD7FAA03CFAB92
            7F972B5BA11AABE046F47EC5790548AB5C4C977EB7FC5BF9B4CE4FD287A38C68
            0FF4359EDDB5BF8E199EF65407A7F6BF15EA6FE01A9477AF7C536617AEFBDCC1
            D39F947F2B9FD6E929B3B7CE3B1917B4ECCC4601E516B3B43B3A780DFBEBD8C9
            C7F7E2292F884F53CE0B79B2EB55FA93F26FE1D332DECE6503CA295665332777
            AE94E791674767998E3DEF4AFEAE5E83C16030180C0683C10AC4BE88F99C8275
            206B98552CAA4B1373DB1DFEE71ED89135806E1E59E6AE2CF706E76258777B0C
            7F05E21FACBF77D626DDFAF599FB1933AE51D79481F84EACF0516576D71F098F
            5D07A8AFC6B7BAF6AF676348AFFACB9EE719EE69BD9DF78A7BEE97F4CC41A633
            9EE9F4497FF33886C768B3F277F2CA64CCD275D777CBC8F4B883551C49F7E457
            E7719483F038ADEED5D7E749A33E079D2B97A3F140E5EC940F7099F41C51C59F
            E1F3C84763FE5A97AAFC9DF25CC6AACCEAFA8EBCC41B55C613ACECDF9DB7045D
            CCD2F92FF83AEDFFE8CACF3364E73BC9AB3A674239C8529D8DC8F4EF7C47577E
            9597EED77719AB32ABEB3BF2667A3C41C78F91DF8A67ECEC5FE97FE76C11F9FA
            A7CB1779D0FD8ECFD2FE9EC5E2B3F23DAF9DB3845599D5F51D79333D9E201BFF
            955BF4365FEDFBB9DAFF335D55FD5FCBEEECEF1CF4AAFF6BDE5DFFAFE67F5DFF
            D7B2AB32ABEB3BF2DE6AFF808E2D3E86E19F747CE9F82B976935FEABDC6EFF80
            9EE1ABCE9F67BA5ACD597C3CF5314E79C5AC7C4537FE6BFAAACCEAFA8EBCF7B0
            3FF5AED6FF7A2F6B9BDCD73EE43C9ACFFF3D8DCE917D4E9FCDE5BB1881CE85F9
            9E0119FC3EE575E55779AD64ACCAACAEAFD2647A1C0C0683C16030180C2AE8DC
            5C3F5738C047A392CBD71F1F01CFE20259BBFB1ECCD53A82FDD2CF441567ABF6
            63BE673C8B0BCCF6322BB2B880EED9D5FDFF27EB57B515B136BD9E716ED89F7B
            9E0772E875E72277B83CD2546BF4CE2E991EF45CA072A495BE6EE51B4FE0FBEF
            D53E55EC8F98137E638723543FA3F12BAEEB9E79F6EF7BBC51F9C22C8F2C5E9D
            71461D2F58C5FB7638BA2ED6A96713E1D7337DEDC8B8E2024F50F97FEC8F0C7E
            6E25E3685507DE47340EA7E7F8285FFB85736E7C577D546726785E63EBF4932C
            46EDFD85B6C7F915B0C3D1ADB80EF2ABF4B52BE38A0B3CC1CAFF232B7D2FE355
            773842CE52685FCFCAEFE4D17CBB3333210F6D96725C3755398C6DEADF287BC5
            D19D709D99BE7665DCE50277D0E95BFBACFA78AFEB0E47A8EFB5CCFABF8EDF5D
            FFDFB13F673BF52CE76EDFD2BD03DA6F7738BA5DAEB3D2D795FEAFCFDF627FF7
            FFC8EEE33FFAC74F56E9BC3DF9B85AD95FF3CEC6FF1DFBA323BF7665FC3FE1E8
            76B9CE4E5F57C6FF9DB38E15AAF5BF72DE594C80EBDA6F3B8E10F9B09FCE31B3
            67B23970565E9547B57E3E995B5FE1E876B84E4FB753F71D199F1533180C0683
            C1603018BC7FC0E7E8DAEF51B892B7BE5BE31EEFBED7D8C00976657F4F5C146B
            5E3800D6948FA803763C01EB5A627ABAAFB2DB075C018EE1141A4FEC70A58EAF
            056216BE6E247E16F07DACBE0EC76FE87A953318F1D1980D6D4BE30BE8ABE376
            55C6CEFE5D5EBB69B44EBA0FDEE5B8571D41F6BB23B4F7788EEB94ABE90291E6
            6ADFCA74C4F5EC1C0B710B8DB33A07A3BFCF453DD00D7A25D685DF71F9294363
            F1D55901B545C5D1EDA47199B4AECA795247FD2DA12B750C280F4B5C0FFB68AC
            50D31127A5DC2A5ED8A1B2BF5EAFECAFF171DA3D6D123D797C4BF3F2F876C5AB
            65FC89DB5CFD9872C88A9D3401B59FC71F3D8E9BF17B57EAB8FADD31D2FBFB04
            9D3B3DDDB7E5F2781CDAEB1370FB3B6F403EFA9B94C898E906545CD48EFD2B1E
            43B193063D2AEF99C9AB7C98BF47F04A1D4FB843CAE503575DF99615788E312E
            B399EFB5A00F395F459FD0B1A9E20DBDFD56FD71C7FE01F57FCAE32976D228E7
            A8E3A0CA917DCFECBF5B47E504F1F91D77A89C9FEEC7BA021DDBF4E37B2DE283
            6FF4BD1CDC531D64D7955FCB9EEFCED783CAFEF832E5D41D3B6954269F772ADF
            CE77FA87B799933A06D406BAA7C7C767D7ADB69353FE4FA1E30773CCECDE6A8F
            DDEABAEF255A8D5B7E5FCBAF64E9D6AEB7A4F1B22B9D9CD6F1F4B9CC775DD9FF
            37180C0683C16030F8BBA0EB185DCFDC6B1ED9ED498C7590BE2B65A74C5DAB12
            EFCED682EF016F415E8FE7B0EE3B3D4752A1B33F9C00E976ECAFB116D63B3CF7
            16F47982B7206F168F244EEE311BE7B4883D3ADFA550EE56E315019E759FA33C
            B4C7203C26ABFCBFEA334BAB791343A9B8182F17F93496A31C72C729693DB5FE
            2A2F7CCE8E5E905DCB51B94ED09D31718E47B9088DA5773EC3B97BE595E10B3C
            46AAF5F3F38DCEC156FE9F72B232BD6ED9DE6C6FFFD88DD8A7C77CB16DB66F9B
            B60227E27162ECADEDA2D38BCBEE729D60657FECEA6566B1FF158FE8360A3007
            A86C7A929F7341DE5FB2BCAB18B0EE0FD27837B1D6ECB7A32AEE557D8DEEAD52
            AE25F3192BBDB8BF43AE13ACFCBFDB5FE709B7DA9F7E495CFD51F6D77EB16B7F
            FC0679A9CF235FB7FF6A6F077E447955E50FC0AE5EAAFA9E6035FFA39E708CBA
            07E516FB6BB9EE876FB53F3AA41CD5CBAEFDC943C70EB5B9EE77D9C9077FAEFC
            9FCBEB3E3FD34B76CFE53A41B6FEF37D453AB7C8CE5FAB6E1C2B7BD1FE75FFC3
            3DECAFF3BFEADC72A0B39BF771CD93BECCB35D3E3EFFCB64D17D182BBDF8FCCF
            E51A7C4CBC85F5E2E0F530F6FFBB31FCFE6030180CEE856CFDB78A6580B7F4AE
            F98E673A85AED7BAF1B68A9D9E6057D7F72C33CB4FE33FABBD91015D97BE055C
            39FB5081F8D7EE7ECD5BB0A36B4FFF08FB57F969EC4763157EC629E3081DC42D
            3C9E0E77A6BC2EFD8F3371CC7D950FE39E7F2776AA75F0772456B192AC6E1A93
            D176E1F228B272B2BAC2FFB8AE358EEF32A9BD88533B57B88BCAFF6B8C5FCF4B
            D1CF94F3AD38422F07DDC19D68F9E845CFD5A01F97278B39EA773F7F4B3BD278
            3AF2781BF0BA053C96EC7C40B60FDB63B3C4CFBDAE1587A7F956FAE079E2C615
            07BB637FF7FF40DB968E531E77CD3842071C95F271AEC3EEFF5DFBA3173D8FE9
            3207F46C8F42D36536567D65F6F7B9889EADABF252FD28B7D8E9C3CBE1DE0956
            FEDF65CAF65A541CA1EB8434DDFB1FEF617F64A2AD653207DE92FD2B6EF159F6
            CFE67FF842F597BA8F029F547184AE53FC7FD7FF03BBFE0EDF94E93C9BC3EFF8
            7FAD5B26CF3DFC7F66FF8E5B7C86FFF70FF5F773B07AEE50E7291947E8E5E8D9
            C1AA7D7B5AD785CE33ABB3996E37C56AFE1770FB57F3BFCE7766E574F6EFB845
            BF77CFF9DF5BC7BDD73B83F785B1FF606C3F180C0683C16030180C0683C16030
            180C0683C160F0F7E1117BD1D9FBF491C17E13FFACF6BDB3C7D2DF6911606F4C
            F679843E756FA9C3DF695C7189EC4BF37C7DFF08EF00D20FFB379EC953767539
            CD47F7EDF1A9ECAFBF63C2BE23F6D9E93EB72CCF6A6FF0ADF2777BF5D586FA1E
            1087D61BDDB2874CFB04F93DAB6D57E8EAF2C832755FA4F68DACFF38D8AF96E5
            E99F6A6F9E3FBBDA1BB26B7FDECB44FAF8DFDFB1A1F67F6DBC86FDFD7707D43E
            F4C30EEC23AEA07DA9DBCB16D7F5B7453AACEC4FDBA14F3B3CFFACFF739DFC79
            979BEEA1D47D9B01DA9BBE6B897D7EFA8CEEB1D57CB54D9286EF273819435417
            FEAEA1AC6F2BA85B579EFA82CCF68CBDF8865599E4A9EFEF5199F5FD7227F6F7
            BDEE5CE77FAD27E792749C5459B8CF77F48ACC7A2E44F3A53DA8DC577CD3C97E
            713D5FA1BE0079AABE4DBBDCF1E7D9D901CDC7F796AFE4C78F6BFE0174A7EF62
            533D32E6FB7CA5D2B1CF79B44EDA5F7D4FAFEE65D7F994E691BDDB8FF6E0FDF0
            744CE09C53369F716043FFEDCC6A1C66FDB4339623CBE9DCB0B33F7AD5310BFF
            E9ED48EDAFFE5DF79A93E789FDF55C22ED57CBCCDE5DE5F3ACCAFEFC4F3BBE32
            2740BEECE3407E74471BCEFC3ABAABFCAAE77BE5DD7581CAFEEA37016D318B15
            E899515DDF50579D1F56E71B32FB53AE8EE57A5DCFA57A9FD2731F9DFD91C9DB
            D733D0C55D76E71691EEAADCDD7877D29EF4DD3ADA973EDA798AC160F0A1F10F
            88246AA2EB77BD16000004626D6B4254FACECAFE007FA1030000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000000000000000789CEDD7
            6D4C956518C0F1073AE78820708EC01942E7C801147073C8215ED63944C298A3
            8D8D68B5FA90AF10648304B58D406C146CCEE987DADC92BE446FAEC9A4D81223
            6424124E41D4F5BA45AB7C097C599618A072753FDBE3E6073E34A03DD1FE67FB
            EDDCE77A9E0FD7BDEBBEAF73DF9A886833B014171484145BADDEF2888847CA23
            23438B8383AD257EFF4CEFE2FFC3B67ECB968CF2F8F8BD950EC7C04EBB7DB4CE
            E91CAB773A075FB1DBDFAA7238FC151E4F70595191D97962FE4595F97C6F562E
            5F2EB5E1E172202141BED8B851CEEFDF2F1794E39B37CBC1152BE4D5B0B0D62A
            B7FBE1173233CDCE17F3C7B1C9E7EBD9A66AFFBAD52A9D696972A5B5556E0D0E
            CACDFE7EF95DB935342463870E49575696345B2C67B7B9DDAED2AC2CB3F3C6DC
            054435347CF0B2DAEF4D4141F2F9B26532D2D8283FD4D7CB404E8EF47A3CD21B
            1727033E9F7C575B2B3F353549B7DB2D7B6CB6EE1A8FC7F6646EAED9F9636E1E
            7F29395976399DD2A66932E4F7CBB9820239A9D6C209F5FBA4D2AFE8E3BE458B
            64383F5F86D6AE954F0203A53122E2E9CA952B35ADBBDBEC3960762C457E7FCB
            76B5C70F2C5E2C5DAAC63D4B9648AF51F733CAB0E18C11D39FF58685498FAA7F
            8BCDF6E9CEB8386B11F78285CAB12135F55C5D6CAC7CA8EFF38C0CB9D8D929BF
            B5B7CBE8E1C372B5AD4DAE19F4B11E1B55CF7EEEE8903E7546F858D3461A6262
            DC65AB579B3D0FCC4EE6D6E4E4ABAFA9FFFC7655FFF32525F24F3E3794DEBC3C
            F94CD36E34399DFE8A9414B3E781D9C9A8484E1ED3EB7F54D5FFEBE262F9EBEE
            5DB93D3525E3939332AE7F3F48C526EEDC915F2726E4446EAE1C57F56F763A7D
            E5D47FA1B23FB366CD70BDEAFFC70202E482BA037C555727A7AAAB65A8B252CE
            5655C9B0411FEBB1D33B76C897353532E872E967811F77C7C4B89EA7FF2F5496
            1C9FEFED6A75FEFB2824447E513DE092F28732A54C2B629836627F2AA3CA65E5
            4850D091EDEAFCE7CDC9317B1E98BDDC4D2929D2141D2DDF1AF51D57EE3D50FB
            FBF4D86D637D8C287B9DCEA7CAF4FBDFF5EB66CF01B317A89596BEFBA2EAFD07
            972E956BC63E9F34EA3D6DB867C4753795F7C3C38F55C6C75B97E7E5999D3FE6
            2EFCB1ECECAEAD6A0DB4A835707186BD7F9FDEFBDFB3DB4F572524C43E919E6E
            76DE983F91795EEFBEB2C444698E89918EB030F9C66A954BEA5C7859F9DE6291
            A3A1A1B2273AFA9D8AC4C4D842AFD7EC7C31FFAC51EBD6799F5DB5EA0DD5DBFB
            76B95C57D45A18554EED76B9F655C5C7673F97921294EAF3999D27FE5D0F6985
            85218FA6A7A7AE4F4A4ADF9094149293966609CDCF373B2F0000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000FF5D7F031F143A6D952AB7CA000004796D6B4254FACE
            CAFE007FA2360000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000789CED9A896DEB3010055D481A492129248DA4901492
            4652883F36F8633C6C48D9B164F89A070C7490E2B1CB4322B5DF2BA594524A29
            A594524AFDD7F7F7F7FEEBEB6B4A85DF83B21E974CFB12E95F53559FDD6E37E5
            F3F373FFFAFAFA737ECB75A71E55D62D55BE7F797939D863EBF4AFADF4FFFBFB
            FB2F4A75AC7A3FA3FF69FBCFE0FF993E3E3E7EDA0073016DA3AE2B8C76C17585
            D591F815CEBD599A75CC38B3B4FAB3754E19D23FA457503ECA314A73A48A5769
            56FFE7FC91FD5F754BF0451FFF89CFB8882F729CCCF9A3C2885FE29A674B9557
            5DD7B19E99CD45591EF2636CCAF32C5BA69F549C591B48BB54BECFE0FF0EB69B
            F9FFEDEDEDF08E887D78A6F7C74C237D419B20BCD2E29CF647FC9E561DCB37BC
            97915EF77D3E9369D29EBAB22DE71CF8E8FE9F69E6FFEC3B7D9E4C4AF8B0EC58
            ED26C754CA50F733FD54DE23AFF4DFA81D67FFAEF04A1F1FD6F96C0E201E65E4
            FD27EF3D8AD6F83F85CD986FE9E7F96E80EDB161F6EBEC9BF4BD7C37188D15F9
            3E9AFD3FC790F4559625CB3BABEF128FA2ADFC8F2FF16DF6B59E4E7F2FE8E349
            8EB5D9F766F351D683FC7A7BC8F13CD364CCE936E964996EF93BE8AFDACAFFA5
            B251BE03966DFB7B7BF735ED24FDC0FB0469D1A678E614FF673CC624F222CD5E
            BE253DEAFCAF94524A29A59E5397DAE7CD74EF652FF9D694EB2097B0617D1BCD
            BE6BFAF7D45FB5F679B53FAC39D49AC96CCD7A8DD2FF7D6D23BFF347DFFC4B6B
            21AC9BF4F36B28CB39EA47FCE331BBBF94DEE87A96D72CAD51BF26EE6CCD6956
            E6BF8AFDB2DCFB235FD63CF29CF6C233B9CE9E6D24F75E39670D977B3926B077
            B326BCDB3ACB99EB89758FF566D69AFABA5285F73AD6BD4C2B6D57C7F4199057
            5EA31EA7C47A25F74997BDEEA5329FA3EE976C6FA3FECF5A1BB6663FBE6B34F6
            57BCDCC72DE823ACF3AD093F562FEC97635EFFB721F721107B1975CCB5CAB455
            A6D9F31AD9B7FF13419CD1FD91FF47653E477DFE3FC5FF197FF6FE9076E29CBD
            198EF833FFC958137E6ABDFA9C977B02F87A54A7F441B74F5ECFF2CAB0D13E13
            F7B33F739D798FCA7CAEB6F07FDF47299F50A63C2F31D6317E3296D19ED7869F
            522FC21837F88F001BD3BE10736DF77F1F73728FF298FFF97F22F328F5FBDDFF
            B3329FAB63FECFB91D3BF47E92752DF5F1297D83BF88CB3CB655F831BB6718B6
            E4FD3AE761C670E262E7B4357B9DF833F7288F95837F6BF1216D276DCA9ED9C8
            FFA3329FF32EC87E5BD6297D47DFCEBA628FD15845DC4CAFE7D7FDD9FBC19A70
            C296EA9561D483B9A4FB37E7F2D13718CFF7E74679F530DA40DF8B4C1B133FF3
            9E95B9F7B54B6869BD403DBEF4BF524A29A594524A29A594524A5D4D3B111111
            1111111111111111111111111111111111111111111111111111111111111111
            1111111111111111111111111111111111111111111111111111111111111111
            111111111111111111111111111111913BE41F87978E6AD93B8E9C000001536D
            6B4254FACECAFE007FA585000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000789CEDD6E1698360148651077111077110
            17711007711107B1BC810BB7A621FF8A09E781439B4FFBEB4D6CCE5392244992
            24499224499224499224499224491FD1711CE7BEEF4FE739CBB577F7BFBA4FF7
            6F5DD7731CC7739AA6C7CFEC18FD2CF7D4BD7516CBB23C5EC7300C7FBE8774EF
            B263957DB36176ADCDFB3DB57FD537BFFE8DEE5FB6EB7B5639EB9FE57A9D7DFB
            C6D9BFBA5ED3FDCB73BEEF5FFFD7E7797EDA3FD7ECFF7D65DB7AEED7EFDBB6FD
            FACCF7E7BFFDBFAFFA1ED7F7ABF740AED577FB9C45D59F1DD76B922449922449
            922449FAF7060000000000000000000000000000000000000000000000000000
            000000000000000000000000000000F8403F0AF9ACB852DA2A6600002A176D6B
            4254FACECAFE007FD4F000000001000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000789CED7D2BB8EC28D6F692482C1289C42291
            4824161989C422239158241219898D8C8C8C8D2C997F51FB9CEE9E9EE9F9D4FF
            D4885A73E93E557BD709B02EEFBB2E54E6E77D369E00DAB3912DC6D7466087A3
            C302705DC5056B00DF857EC3F3621DE0810A1001B60A1BD09E24C177DD93D9B1
            84C1F1CD7C73FCF1436F00959BDD412BD57133B6BE6C4F1514E0789D40E128E9
            30F061B9AF2B3FF70912A0DC542CA45F8D03AF3781B8735C9DDBDECF985E426C
            3129FC4311F395D20F0F2BD46BDB28EE46794E2238F596645043CC5F3916C8D2
            3E4F0630266CAB34B88F496D2BFEEEEB6E9077EEDB47178F72C5B0F88D99E001
            3C51AA8371090FD114092BAF97B28548937D0CFAA1AEC165A1B71D7F718FB9AE
            7E7E825B292EA335638389362CD6FAB8C5C0C1826D0E9E1D04754FA0F8EFA839
            705CF8D3FD3C2F1B0F2F3FBCFCB7B84EC43A129E934DC29B057029B6152015F6
            C49C2D1CD51E3270C0270F87754B716002BEB4CD5FB7E0DAE6C01FD52FB899FB
            36FC341D3C7E00850BB41E373753EA1B81C7E14EDDD54251D7E1D6EDF3EBA7A8
            94754DE0F77B8F8EFB35C8252E42A64EC98A0B186B3A18096B9B4EC0BC6D8139
            D80FFCE7022AA7758155C57C32A886D9253BD1EF11819BAB1DB85D46E161D792
            29CF0BAA524525485763304D6703C63EBBF8292F746968936698F5D509D1B858
            863ECACA1CA812CB45CBC5F2E3291596D43C0F2CE936F67334C5E1C07FD6359B
            7AE062F03FA4A24A1FF0E0F65C1B3C194F1C4D254F232837E436E03AA7163D09
            9DAAEAFDD38B075941A3F7C283480DB6AB08904CA073369BCE034D8358EAC8F9
            4263589D26C7984ABD13740465BB2ECAF612FCA8CF09332E186A652894CF3FD4
            3C3F9D2D31E924709D4F013D00FD7F78141A128C0BFFDAFD091F5D3C4A74C2A1
            B756679B9A607C492C3CE4B8957DE046F30E516A5DD06F255B5061D1FD018836
            FD18581259BFCD3CE117AA3F10A8596F680080469E17FC303637E181AD1F364A
            46F197475BF085057776299ACF373F2C1CE440778E0A8D066E4DE0C7A6DD136D
            CC05CA6B3E3FF5E8C94CDA6AEF0FB3153D80DD0FDA2577835A88697A46547806
            8110F484241181AF6B50F6389B45B7906DF2F8096A414F99F1D4D7FADE80AB9E
            1C3E7EFE9286E5DCE0D88691BA06E94239FAB5E209860BD6A4023855ADAB4B1C
            0E43C376B46A62EB0F4C0BE8E5E743BC02EF8079AF05A10BE71E8D3BA46D176A
            0B502ED4052097F8E3EF446BF115C2EA77FEA155FF45C2C28033F4DCA8C19491
            95923878EB55C0854ACAFCB973128FA312899E5C84B3080EE8C99F8E2B3B067D
            070473AD184610E31D51281E4B49ADEEF7A658DD9B84C6A80AB9310BCBFAFE2B
            4B8FFAA8E864588C1F5D3B4AC4A38EEF63088878249DA744D1D7B7DE0F109EA2
            13586069D71E20ECA8EBD110406CCC8FFB726EB06D2481A8C65ED739CE84EF7A
            4247CF9EA0513D15C66E6610E46B8444EAF6AC653B0A3CA8FDF81661D3FC3E2C
            B5E2A29E9B6AC6EF6B8730429F5B7028F5E224BF1D00BA87C7A091DBF6CC70FD
            340C6ECB19CB71609458C693F909FA76CFB5F6E818D92E78F5486E8CFB8D6F72
            9F4ABE80CF35ACF1C1E0FF48E01C75A989F1EAEB87978F0B66E0A7160CEDD7D7
            61EC189586895B5A17193A3E3CC74D404AA339F302FD02ACE224D3715D1501A1
            007D3D4885160C6B04D0FE33C6CA18BAE3AFF9E9B2BA74BF51933D7F82012C09
            37C6C706B5DFBBFDECEAE7730DC43E90E3A233F8B6EFDEDC365BA6D16795A897
            0C524C8DD88DAAA8F911AD3F17B7280C8D2677DD2E3743237E427B08825DAFD3
            0AD7E29755D45702B20C3799D2317F6A6B7E8265946347BBBF7216CBC7F91FD0
            E344D82E1B123DF4CB4BB4DCEEEB08C540DD57DDC7B14D1203FB30E5809003E3
            FBEDE8E4BC30CE5C06DAF2787F90F3AE76CF71DF4E5AA20B3E2304C60D83848C
            E04245970999A5299582BA2679D8417D74E53F42FBEA0B59EC6D28C2574970E1
            81C9B1F280F10BB87CBD32972BE8FDE05C32B7F620EDDE29906CDC38B7D6746C
            18051CC1405A2E42BD80A3EF18049565F1858B8D835253DFF481C6836D3E6498
            4981E9FE6CFEF4F2274E0D618664C4A24733B9258D86BC23AB293FE8BCCF2405
            01731F1CDF09035F353D13B2ED591CC74252232D6B227147502DD06512FE22E7
            66ADC108C2E125D6A92DCF93331E37EAD0E4CCC838D44D39991981CF8A198A2C
            1BACE8E45F2A6E3B4882C1FAC6451642C6B1861DD6636CBF7EF8CEEEB1E70DCB
            9D5B838E2F73619F67B8491517450832E52C7A03D231DA1774811B3A926B4CC6
            D3E7CEC106A1CDED1CC899080FE5A38B4729E61CD47B1237CA6FF0CBC56E64A8
            F8A4E8B7F0E1957B4072F550983E10C66BC2778C6BD7BDBEA10B23B80F6B5817
            66799112D645C7F79AC841A9CD42C239C2754D10B0DBDE34503DB95F04D36C92
            90C667578FAED887DD4E9514D523965F6E998747EFA47003700B2C5A851E12FF
            55759B36C893F7C356A69BD3B0B8E530454B91372A7CB7FD185DAF7B9DFC3735
            465CE9D4B6BBFA7A51D815A07A21E182C70709751548803EEEFFF3A675709AB2
            DAF6F554D9A3BB6F33502988F8B45BE05ED536E3D6DAF3E360202D9A642612E1
            2A3DB625C4C0CA6659923CBF5E9283D8B7605F369DA8DFC87C681DB8CCEB0533
            D8A13E808432201950BA10FA71FFD7370715CF8EB30BFDD50EFC2C4E73BE6ABB
            46993D42B58AFC600BA8ED81B39543A7F2F604698E5592290152E9908F404CC5
            DF06D2AE848BFF891D02B7C7A76D623C32134648935271B0B21CC3B946BD1EE5
            E3F8F7581CBA698DE48EB2F54F6DAC4741FDDD10B7F4D27D3AB62A1ABECB1375
            0CC46605D83A1D40CAAB5248992E03F2D9EF8AB036C2F1BCB1C3368E6A90E501
            A763E6474F704F2D0D10FAAD361D4817D2FDFADCCA7F4B9DC94AE6DB55C0CEEC
            163ABA4AC783BE9D8AFDC9763C677A8EE38CE804F120F1FF0831462A716D992D
            3B930D49F28D1400370D3F03DE1EE24FEC2859720DD96465C70ACFC94606CA17
            0DE59909D2FAD1A5FF9672C5D84896101FCBC161ECC7C7DBA1E8A53E18C61000
            2CA195B8AF33FF8B1B44EC5A088BB945F1CAC6AE01D27171F0ECD837701B813F
            B883C88CDE4BAC0690F7C5250EC8A724813B0FE2BC3F1EFD51AC72188D36B370
            50033760BC619986B8E95E3D840784FDC952E7B65F1786F599B3296DA384C73E
            C04433231EC2A30CBC5F270DE749FEC21DC9AD750FCD8B43C1CA2D528D6E1065
            E3AF84B3B2CFF31F737395C0EE4CCFCC3CC8AD2F13B5E01B52297C4C745F31BB
            E9F2C13C75F57D450A44C87A6CC2F1241448D3110E2BEF4E081D5F1532ECBF73
            076301DBAF2DF2724891562EA019B3A588F41AFFCED4D68F278091EF8C998528
            7D0BE06F09B2ED3A5DE8ACA7DB36A746686C77B186BC408CD27AC67B36BA505F
            993F0C01B60D45EB1BD2DD18D068B3A2F6DFB9A383C376A2E64BAB0C2FFB42E9
            224DD2FEB2683BC0D7F1F1FA17E704D0B1A16FBFEB296752026D20C324AC35BF
            2C2094458378FC283FAA3A13B667C055EBB5851746BC349E99EAC02009E8E016
            08F3B5DFB9C345348C81062196B3713F106CE4980790F541AEF50E889F165976
            B4EE733A6D521EAA284707FFB05ADF79DA4771842B773011294E7AFBF6E7E175
            8859F42DC52695A78FE8C022A25910093D274986FDCE1D8338F0B7E8187BBB99
            6D881B4C2F7E84B98F1983C221FE8FC7FBFF2EE342EFAEE0D8D1CC413DA89EF8
            E7BCB15999CB0C7C7A04F4F03A66891B23C2AC7F6F68B932586A81F8C7BC497C
            31D6D869331341287CF9A776106631C50313A5D60D4E4B80889A4CC0CDAB1ADA
            2E9FEBD3EB3FD272D95DC3714253A05E236F16F2FE2E6C8025047A02E2E2818B
            0DAFC4F759D2E37E6988E4948350AE008871101EEB7526372884051CF9553B42
            02A1926C207A46EB78D78E06B381A28B4D9BF7CBF20B2C7C50660C56F5D6A0F6
            6B8291279B4EBAF462CC942FA124454E95B9AA0A480341D769DEFB510B3D8275
            2D1F2F54E65141443993A3A8D267D5EC57EDF0E025595AEFAE5C809FDA61D4A5
            A4E335904FAD6A72A80FCBD1F1A9F8752239E3D642D87A7083CCACD6766CA5AD
            6C3D0B83108F1E15C9B859ECE8C7799F15DCBE357403FD85A6D2110BD76D4583
            817A9E2BFCAA1DEF4D1BB1BE8B3EA84CBF6BC73D8B72720C348D03F9ECEAA7FC
            142F67FD0F9A45C07212FEC07E508618A66E42DF5BA0AE5C675B157BA1AB8792
            671AA3E359DB0376529F57271B86870A7B4665B06D31EFDE018C7B0B02DD77BE
            07034CFFD53B901D37A8262491E7FE78FA63DAF8C3D0309F0B818E9E6EDDF689
            F3ED2611FADA75C540357343E81443D5B16D9CF11F38481883E36566F1EFB9C6
            740C92CE3C504A5AFFF48EB040838FEF90F9C8DCFFE81DA1BB16349D4B7CAE8F
            23600E177D17619F6B11524EE2FFA027977E495521C26BF2570180814C8C9B5A
            D7F54498044E4B95C1A505F7CCA155E3060CA39CCFC4F7FDDD3BB49A67CC12EF
            4C7E61285DE5AFDE21426A76E828D166F2C7F51FA3BFB9F45CB7F342E5057D92
            417548F752A1A4A01106CE0200D567EBF798EE1A4D1FEE0BA83C37870C4F8BB7
            3AC8EDCA5BF76D3675ED76F68EDDC73B338EE6B53DC8FCEE771DE9A7778C6E1E
            E8FBAFFFF8FA8F9704A4A433704BFECE4DA2A4B6A583A8AB7BF32E00740BAE22
            A103F36E749A1A3F13E0EB8D6469F1B062CC4336B3F33DB0CA4509B319A01EAD
            1ED50E852C80A51BD1AE4FC80AB29CF530B968FE7687CB47178F923B1E3DBAEF
            F54D5625A513F6F79BCAAA8872FCA700C0E4C2349D48180D1D3872E4D9D4064B
            EC8D80C978BAED411CF43ACA320DDA1165C02EA9AC01D7DD9F304E3C679DEBE4
            83F8992788A6CAEECD36A3E98725C1C347CC31D6D6B76D7DEEA15E6AAE6EEDD2
            BDD353FD300C437A018BC7ED4C588633FD9CC85583F6844D3B5E05E2FE5E157E
            5863B0BD8E800161011AE876034748057522E1E70D318AF36B4ED74BFD54823F
            2C88D9E772833DEEDC8E86587D364342105736DBBB009046DF17A85CEE33966D
            7B34215D39FFE1BBADD7DC4A346EE914D813354AD373847782DC5E0CAA449FF7
            68A80F828DF48C7AF682BBB6A3DFFD38FF95E01C50EB945D977A9D17F0F3BA31
            B61B78A5E27E1700FCB54A382363BE2581CFBE13AEB763467B64F3971BDDDF03
            1DBABD6F1DF7884077C53089517350AFE3B9129A5F15CC81CE203F0833794232
            C4907B7CBEFF0535B3A7B8877DCB3E787B712861BFB2DBD18261A13F05808ED0
            FE519325F2A7CC6CC1ACF634F482A4CF82786D5749D7868047EDAFA643E81AD2
            F4EC3112EA129208DB126BD751D6FD8C33694A681BDC2CC7FF80FAE3FA891A4B
            BA9A5288F7C5C4F0A215C4C2C8F6C84F0160FAC8E785CAB2BB868F3C21F38D5B
            109EB84E77D9F4B661C4DCF8B6A25A808EC078895C5274769A01D25E5A4AEDDD
            615C2801CA1EC85A995045968FEBFFEE20318A9ADEA305A1688EE0F79DEC7906
            30F75300904C21C8790ECD5103500FCC9E10ED235240D3B12634AF619F391002
            2732C9019EC48BE0B64915AC45C73858C9F84972D5C40A34A813962A799EFD62
            1FCF7F8BCBBCD31A2F23890D78B0DDD1DC3BC632527E1700AA8B01F5E219D6E1
            4F37CFEDA268EF93D598558EF35E08A76B04F40DBB9AA5E3A728E4BEA02CA588
            9F321887FCD729CF4307F73A28D9903B971C51333EBDFE34E129FA2588F9D462
            36EE17423801FD5CA0141FB30070B5F59AC9ECAB653CEABAED53E9B9109082D8
            ECDA2BD36A73F0C4708C84B808DF253C2619747B333F8CA308AC7C4E06297037
            116299D4027FEEE3E93FD461A469E44413B5576C087F921601A1BDF08858979F
            02C05ADA3E3B75F89D29A46B6F03292357E1C8CD539A6EAE6352BD78F4947B5B
            C073587631A4AC393589115FAC1AAC304BE918F5C1188A11B6D59937DA3E9E00
            5470A135878BB8D9B4A46C1A33A553FC22D89DEA4CEEBD885890EA85E79DAB5B
            E1356DF6A1F80E0CBABF51003D22757DF691C670CF982A788D62F6D589BAEEE3
            97E323694D2BB3F940BB5A219009FEB7CFAE7E6AE0D25994DDAC151891A1B4D2
            241E3F358A95A06D0674EA75885D2087258E408EF7DD853A0E346838DB83B898
            A1BB7475EC1733C03BFA0ACE914FA431412F728BBF04BE99050A1BC611CF522A
            35C0C7FBFFCBEC69DC266A2304591E323ABA245A082861AD64E640DF3E277A0A
            9E140684D74C10ACAFB3ACDB0217EB87B6A9BD365A90D1C0387C601BC636DD22
            02E58C580131DF5F800F7A0527100DEE462DA9F7BBD18FFB3FB0FA585E02F20B
            413A3F3108A2073BD8CC682F4B189E564227F5070CFC764F6E121F19CF044653
            F282BCC90CF506C6A4EAB0EFCCDE517B3D6B683799C0174DE5AFC0775851F970
            FC5C76EFCD93CE4F2FFFB62EC5F6DAF1B90AF48D4E33B7CD484B52F0C96C8A4B
            96229B711D0FF2941E895E57DC04B36881BC317774F91EE3A00B68400702A7AC
            D133F065121F36FE4E7C969217B6C1A98B493B79EE8FF33F1F0338745B06835B
            E921910BFAA5B5242C1FCEAE4CADB76596228F057AA6E52549DE8641EA6BDCCC
            171152E46C213375FA38E0DA817913DFEB3F135F9E57C5E9BD2983416243D2F5
            E9F54FF921727ABF8461A2A43553B1CD6ED697A3B3881123C2143CFD3433798F
            DC3622AA15A0D252FDEAD1F4DF834381825104E5BF263EB85B8FBC230A420048
            CDC7BDDF7B76A165E005D76B4FC3D754C96C71288F554803F0CDB5688F0F0CBB
            DD943810BA2C4074B0B5F6C8C3D5824CDB7B7008B41995FC1F892FD82ACB4C22
            8D14645F790C1FEF7F9F6B2C34EE0B47CC96FDD162443E2CC1CF2E6F6B1222FD
            443B867C37965B2E151CB544D643ED17419C9F11E4238969C7E6E96CFFFCAF89
            CF9FA149D6ACD016F208E2F3DE1F44BF71BD5D2BDE1865450995F2965FAB2D2D
            A09983A60BDAB063A91C9BB3E8E7805EF8BFA54CF4129871B1317E11EB104390
            DF4393FF94F89E439339A18E08674E8D11E4F3FDFFFB1A93F548C8043842166B
            68EAE7AB4AC18E235AA42D60FA56816FA7994DCB61203972181117240013EED5
            BA14035A2DBC68F36B68F21F0A1F3F439324B709FB5E96F174C48FF7BF396428
            91381650DD855DDAB69AA3D7775B12A201776C18E9CF3BB58C6495D46E97D786
            F46FCE4BABE88D64F90C481AA6DE842844FAAF85AF9FA1496EFC49CC204DEFE3
            FC5F2800F981BC0E19F01A9C9218EEF035293612482FF6F5CC59CD3187B820B1
            5152E68C6B1F2C6ECBD6FB5848BDAD06CA89F00E9183CACB3F143EFF189A6466
            930401E72636B37FFCFCBD5E457F154A966D8B1214AAE974DEC87BA54397B59B
            BDCC43AC026360BDEED930CA85761E351DC3C2783CE483F35C395902B7DDFF63
            E1FBD7D0E47D31DA303622D7B421D68FF39FEB39EA646C3A27960CFB314822C1
            3C484EB602265D0BC435CFF68F36B639C7211649ED313B2290C91EF8EE597841
            CFD74B2D9779F57F6D7C687F1F9A0C641C0DA2225DF0CFD7FFDBEBB90855B92E
            616BAB676262773234AC8DA6FD9883C06A2DB920510EAACCC2004F64962DD604
            D6C13A4E8A14096447A797CBA54DD9FEA5F1E5F8F7A1490956F8473DB357F87F
            21017236E99B77D14833F3B118BB16FBD27022F11DD7DB8B170C01B9A182A323
            67362A78A5391FF0AE84EF6B7B4890AE3C5790A8F608EDDC421651DF8D4FE7BF
            0F4D560411F9857B4B68F59F5E3CCC467F1589570D1D3CE4B54CC086C7FD3A77
            247CB06F59809C2D515D3C13CAABCDDA21E121E59EB9FBF046CF1E7140107D33
            66A152F8251DBB988D6F15C4BF0F4D8EA3D00672AF44F5F2F1FE0F2BCB4E7CEC
            59CD59FC998E36FD6A1B97720331D131156B34F8FA692758C919FC66835C3ADC
            65AEDEBCF720DC7EB950399AE5D231EDDF8D8FB30AF61F8626378E3851A16170
            65F5C7F1EF86E8F6883520396F73A64DDA799709F54B042DD1DB758AA4751639
            E6DC074264783748875699BED6D826A65F0FA8AF9D2143F2A36C0118674C0E20
            FF303489B17FB77953F702A57D7CFE71D9B3DE6BD0F0EC01D9FACC62AE733A01
            66BA272FD0FC82C00E1DE3BCB34021FE5D25B983DC7A23D73DC44AA473C76033
            977F5720657A3C8D504947F20F439382AEFB30A840E834EDC7FBBF0B03D5DE1E
            FB35B8023567B59578FF638EED54BF47F4DCFB5519F423AF52D41B4343C63F74
            6478C71CF486F84C608CC68138A7F5EBE964677354E23F0F4D367D2C0C025F9D
            9A93201F965C826BD9AC04DEF89E6C74CE846CAF73A08B3A6D2232D7E335B762
            01655C5D085CF20CCB9BDCE47B7861DF4C6FB98B51D37F6C50774B378DECE93F
            0F4DEEA589005E612CD51F5FFE6C6228D4C031873FF1BFEB8306EDF30ECF3393
            1D84DD8C5E37A2DBF63AF01085CBDE83C3C35EBA7573ACCF9A7142B9382AC18D
            E8688047788C1FB059FE0F43936D3502834D7EED7B531F67C0396EE891525896
            1D437D5BF9AB8B179F68074FCE74439B9731235733E8072A9AFB3A3BBD265F18
            874714DBDB82B4269C487C89DDD0E0C1E835824C9189FF3C34C983EFF25C6205
            A6FBC7FBBF861197443F5D664D7B56362A8253E43C879BD9DB65998D302CA021
            ABD80D41B4CBD8BEBCE7F685E4A1F68C4BB8089F6DA49C6D9DC1C6DF8DC3728B
            9DBD4FF76F4393ADA49AFCBC32890A081FF77FD6E12383C3702724B44690CBBF
            4021D27B309E17568411A65957A9D8C26F65AD2CA98A27AA8B4827BABFF760E7
            72FD31CEE2DAE81583239ACDBF0F4D5253961ADD101359BA8FDF7F925A421DD0
            68C47C9678B2B748F3400D36DB597A69571F6C84775113C10C111CE17D827971
            0F1773E0ADECB32160ABB31F7E7923A22D4F18DD0BD591AAF6B7A149A25895F7
            906DD6CB11147FBCFE07F1A8CC79CFF181D1F59F7CEFFC2A306F40A2811B5DDB
            93895E2860500F11CA71EDABC28376B6AD6566B701E9CF76EE279A4F413D4280
            FB1E8C83DD8270E4EF43934A230ABCA8100CD69E9E8FA7FF7195E635B10D52D1
            C3EE17BA80EB81775626ED85290CD4A983D96E40706FEF8DE7B25DDDCC7B33AC
            76B63A0BFA0E18C7FAB586DEC35991E8CD662A6157EFD25F8726270A4A6B306E
            A589A2AF44B878E88FFB7F0B945C2F4893DCCCC9440CE17503CE710F5A965CDA
            8C472BE595B5580B7FEC5AA5543E7A271137F951878171119B84B98EBEB9C98C
            ED02234BE2522EF22F4393BB0756D6DC67C751D7C8ACA8E5E9E3F31F5C0BE210
            EC60B8B73F64DCDB173179B394E5754DDB36C6B5385A585D38C3F85E7085AA77
            51EB1645BEE70D2608EF8C87AD3116667213529A03C14B69FBF1E7D0241047A4
            16CE13D3F0D4DD9C9D8FDBC701D095181E8CAFF068332781C0AEC2F894B79306
            C77BBC1C1401B19A1E1E3B3BD67E46A0F64BEE3337D06B9A1496CC753C0870F6
            B564CA8EE5E8882B43A87F199AA408990C8D52E10F91F74D7AB9C68FE7BF371B
            296E00D28008A9E604F6D4206C45030E471D1B79CD6CBD873A12CC91FF498DDE
            ED926F1FB142EC3C415C8E8C9A5C368F64F0E8FD46A6E0711FE0CFA1C9855189
            5BE2B5313C6BA8EEDD4EC33EDEFF9753257CEB82CED095EF73015475C66C65C1
            F592629A417D41B8EBE6ED169ECDB4FE31E3FD1B30C0417B1FC94BF993CA981B
            14D3BABC746AD107F2C7D064164C493D729E09110FA2505267F3FBC7F35F4C62
            B852B3A3E90DC59EEB106C3FABE290949E2921B0D65BAB8946C2E6086FD6E70B
            776926026B5E94435628744070FC5732D3F7B20EF37B68D27881489747526EB2
            04CD898C6511044362FA7805D489B081AAE93647C1B3A9F71D91AC8D5185D664
            32375CCCD8AB649C53911BC93D5CBB4602A7662ABC30E9911D03DBA300DC0E4F
            500390FAC7352872845ADF9913785191105A163E08A57E47A041651E4E2DF5E3
            F9FF6A59F4DC3797D2BE6E3BFA6E3FD3B92250B7AF78D27D1687B7951A16101D
            2FE04EE4F61800DE573ADD8A26B497D7BE86D93A78220CEAADA5D183103B86C4
            52E714ED8E94B9170C81AE63E49B85D199F5B1F1DC15FDFCFD17456C6D47C2A7
            613D8F0B176808F216C2A842475FE67585B3D7596E5AECABAD46597320F455E9
            B522157A4D1B26CB3ACBDD476EB801CF75ED2EF54458891A83C935586E141C9A
            C1A1F6029B3BDE7DB6D4AB25584F3FBD7E3226F9DDD81CEEB80746726A6AA211
            18A21D8538889B0B7941CAC6E4172AB157100911A1B3138980A9D2104990D211
            98F70493392FB9A775826229F5815AB36C183AEB0C73E1BC0EB92038B20835C0
            C04AF59A3E7EFF69B4819C8190D0F398493C906B9DED0EC2B60D88D9A4E35EA2
            53D7789A5B8BE807B2D6730E80AD474417B8E116C0E32886002B89972245A3B9
            B3486ED686415F9BE15C46B00B5AF9BDD91925D2CC1B8B92C4D23FDEFF3460B5
            04ACAC779DD71E5F7BD937A11C1C12B91022F4DD30AB59ED06F1AE4093667D98
            A5B6C9FFE7C550456AAF6DC8DA763AEF51C81E1D88BF04EFD2DE724EBEAF5B77
            CCF49D7AE02AF6B18A351C088B633FA26A1F9FFFE51894AC94669D37B5B5973F
            4B5FD11A509DD1272C20735A286F540D7C91EAC3935C2D25EAE89492FB688492
            EC7983C1F8C5F3CA5C09634B2F1709CBA75947D4BBDA90FE868D12D17A266322
            0C2AC7282CDFD17FDCFFB779ED459F71289A7907985BF5BCB21C7160E561A037
            58C4BCDDE07E10FFC1FEA4BE52AEA5D02FE6C97B68926885F1CC22A667F8C31A
            113D7708988EF7DDA0FBD597888A843FFAD3E9FFCCB69175124E1D687BDC6717
            0FF3FA3F7471AA9E886DED2CE5A275A25BF759C2F3DA6F74FF06A12BF4801421
            AB6866DAE72E325DECDDB93F8726959C7741E15288B4BE46C3C4BEEBB6BE1155
            65AD82AB0725FD9D64CFCB6C021BB369F8818BDAFE71FE974D7326E73699589B
            77162D26CE1E1659EDBE853328A5AD99473991AC7B63D781CCD6ACC7BF0F4DE6
            DD3BA3A2ADE91C76DEF0FA806E812297CE0801ED62B51DB92904BD3C83D7BECD
            DCF187655FF031B6151DFC9C70E8E8F7E77DF7AB3131F4DD462391DF59588381
            7015A471141A5D97DC738E7F1F9A2C5BC2252A261CA106B140831D44BC66F3C3
            D2B94187D9996673940CBDCB2CA883DE3EBFFE3359CF1CD49517083BE73A2368
            454CACD79D5B01524F648BCA115E47E99A418DCBA966DF7E5921FDCBD0E445E5
            EA18F1086E17B70EF4FC30AF7EC5E02FAB410EDDF2810A964BE56DF78201B110
            3E5EFFDD5759A2718622B5011213A5E23C1808D186468AB2CEEB2A6307B9BD3A
            1A78DB77847CA4CD9E77AD9725FD65685267B0E5D8FA01E6DCE664BF39E7B4FC
            CC95AACBC3769E33C0760D4467998D68E73E3E3FFFF233E989689F59446B9067
            43E32803CAB910C283AAD4958DF4D753C901B786ACD49C7CE80D113251C1FC39
            34A928F1BD3F4F471495513334850D66EB6363B3B6506F700354805961839657
            28A33E1FC7FF40AD74E358348860F04C47A6D99E7095088BC984E361EFE39AC5
            B06C1E5CA45B398263FB3236F3E2550E7F0C4D36662CBA8AF2BCCB00279B17A4
            1185069E43D0D6F134F8693C44F76E04B2EFA123F878FC97D0B30D487A35E7BE
            0F5BAA0AB25FA9CFC1B7E81BB451749CC16D89764ECB435FCCF160A08778E8D1
            FCE27E0D4D62080D730016D714504578BB86C7D8873BE2C0F76357C1178C2A6E
            5C0298D63F99FF8FD7BF76833A4F08F5B1334066BE1F83C2D252CF26C665DBF2
            F5F31D15EFC76D05965B6DD99C43078487EA35661728FC0C4DD6E4D6D94E6903
            BF8E5958D078D0A813A5E6D53DA7340A79C448184F913CE49E307C9A8FE77F1C
            1333F4A5CC1008CC5BFFF642093A7F643191225AD94F242B4B78F769CC923DEF
            7398E54AB8FE80D467A688C80C057EDF695B527A278618BC9A07C647159E23AF
            7691977DDA3EA53F577E701FAF73CFA03F9EFF6BB3DE41F7D74BC372C5B5C4C5
            CE6B409649F07C3E5E78F073B83FFD5CD5F0602C441BE8E4F5CC9201A98CB08E
            FB35AF07E99D5703178FDBFCC95EA313E8F8E7770B8044D319B54D0788E116F8
            58665F383C257C1E0013385FEC9989701250F3318685E3EE8457FEC06C6DDF83
            98938A663F349EFDBCBB3ABDF2CC810F935FA3D4947620FB8F1DFB4DE03B6B9E
            3A70CDD67FB21F0EE21C8D5FD6F9E1736AD88E71775D244687A37D1CFFA215BB
            79AB0DD7D7FB2C621827D5E8B04E87CEFE3DD46FB9F6D6F4D4302C0AF5A8C7FF
            BABBE27E96C64D8B1E83C4FB0A599552B489A534E2362B218F947D407E75876A
            B063749D43D4FAE0F5502EC55928FD78FFD78E8FA0BDD77AB53F371230C65758
            46DCA3BE6F1B038C1BBDB7AF8B337A0E8B818A8030087FB016AE10C16338A852
            A3EA47B1A2671F9B30E0F6130C02A6549755EB1AF8F284BDBB048B9D77AD222F
            34B3DED68F8FF7BFBEEE43BE51605B057B4FB39304BA63C86EAF5D9503B62B95
            7BDB7BADE7BCDED5CE0B4E1121813395813CAEDEC756ED82EC7978E92C21430A
            E69962B22EA0EA086C66D6D7E5C1F8270E84D2C15C20D79FCECFEDE3EB67752C
            10CEBCB7B89A772D2F16F4DF33DBA5F9BAF1ED4EB0EDE258289B630D838ED3E2
            6FF54D1144F09173CA19A261B723FC23307B630DC1C8C0F025B5754457434201
            13A55A8041E9CD5A36BB2CD88FE7FB78FD0B285A2587B1B5D8E77780D1C0E18A
            48620668546232F9FE3C24F7C62A63C0BCE6086E6BF7B3945FF7D79095F0ABD0
            F7BF237B442B42103C9921E2C7FC532FBC67FF03C38F60F83994AD2E5E075D9F
            8FC39F99C643EDCC2B3E99EC33EF832B9505FD35C6EB5DA406719D8784C470A6
            6A270A72AF39B5BC4644C8AC297E3A0CE3E813BA9F9739476DDCEC93783292A5
            F92D3F73069672614722797655B38170613B520F0F02ABE7E3F8F7C4839C1720
            CC419F5C2617FAB9930AFF3F8D23C407EC6E09DBED30DA65658DBDB493647E6F
            9271E5B6ADAF210021C7B2505E48293EBE6FB5EBC8912EAEC4BC0891D4B63D48
            79BB1937B453B42D4D02BD0AE13FDEFFF43879A363B6CE1199DFA77113847CDC
            2308DE3522F932D0910B876CB56D2397FD5589D1CA0EBBECFD65FCCEA4CE5686
            CEC862174D901483A4CD9805F76A41CC633706BE5A1F0AE45D3E0B34BD6762F6
            0AC415FDF1F5730932575273154B6703ED36DE08E6E70D277338711F1B7AF154
            545B94529B5B77C400CD29498B9739F83578A58EDC576AFDDA0D2394216E4E2B
            7A5092C4DA9413E209C14B1067E2B2C1DE54458C2C07C201C1F9C7EB3FB3A57B
            E95E527FA844DDA53DB40452A5755E7AC3AE63AF92A7B3CC07A526440EBC0489
            27693734F85315CB4ABD1CDF948FED2648A5E655A91B47E0BB1C5B11FB82E163
            7208C3CDA6818A3CFA928BA11ED7BF7E1EFE89347DDA85189EED68A2B0CE3BAF
            FCF26C70415AF0B4259258D45A163B74AE513F8413B1F7F71D0E9EF37999EF6B
            312BC6B37536C21D5BABA9CCD6E8860CE144F5996334BFC69CDAF3D0DD2A6484
            954223217DDEFF653EC773616D68A1B9FFEA4733635EE71EE697387539F3BCB5
            951BE2B888DF82CF55E9798787423B660B225990693DD644A70B3DCAE21C82C1
            3491ED8A26A18E92DED77CBE43FD93D233BBC4F79A675DD87EFCFE9B57676A06
            68534958550E939122314135461E7F723406D7127BFCE1DCEB41E497E96C6A9F
            77B854F0CEE196DD74363C1DEF2F4EC1A0208D5CFBA4F5F3AB52A574C7FB0E98
            617C0CC669A8CCCD3E89542E9A576F3E3EFF788C95CFAFBC59BCE6C87BE7B7B7
            006D2C074AB27B67677DC9767E29EA5D0F17D1E673213F77F8E8F7589B8981E6
            E8981E479746B0A56C21378E86559CD67C436EE11666EFB3853A2E406D7125AE
            C1E88794B17FDCFFD3520617753F072E968F3AAFE86142EBBCD6BACCCC0F4523
            471C8367277958AB44E5FF75875357BAE499C78A44298C983231D7D1B5198956
            B588616757ACE0508EB3B2718DBDE7ABCFC892CF0B03CD1673941F3F7FC2B695
            40E5672229AAEDAAE7A9735CD654F2E2F47BDE01EAAB663367F7896F02D1FECF
            1D5E10773A5EEBBC220095DD7BB918AA6423B3151821CF8674E07DA92C6EC679
            57464B76088FC2845894123496837C3CFB8D422B04A0E8AEC23888693D8F2D3B
            B408B35809351C6C3D2F786CEAF38E779596E5F71D6EB35DEC200A19E02B53DB
            D3BC2C7BD59E00AF2FD094E25600A1FBBB2B3C3C0DD8CC08A4AEC06F201E9FE2
            DEE7E8D487654E70F95E4FFFFE16BCD9F98E4F760B7152B620A3137748014633
            FBDD81DF3D6FFD8F3BFC607E6B9252CF037743DFCFEDB29475C2A6E3196BA16A
            4598137CFB8971CFA98ED41404824B562CCF0BE0CF2A3FDEFFFE786BE1DC7D51
            9078C155B9E913069C2F4DDBFCDE03C4C2E1813D9D0BA4D5B070FDBECAE63DE7
            8A90081ECE5E78FA4216CB8FF717DEDA4B78ABA7D340F05B90F2CE4999BED459
            425D1654AAA6E29E9007998FE7FFFAD14B7105C92E02E1BD8050D6DB771BFFBC
            C3D341475CF49A57C2CF8B81D8E239F9E30ECF32531EB397E5415CE893595C9C
            DF793DC7A8F0476AF7BECCE9C7F5D5A2C24DEE401AE28C74D482B6847603447F
            BEFC830E7ACE2BB2D9CC420EC4BA5CB79FACFCBCC3D5AC85F7D9EB36CBDB6B99
            364CFEB8CAA6DA52DF5F72FD6E9D6C7C5541CFAF103C110AA2B9CB7CA6B22182
            B83BBA12C138995F31DC67E973DE8DF9C6439F87FFBFE4200B3EEA5642897EE6
            2CB6B9AE19A0CB985FFF266699E4D56A70F12F57D9D48DCA776100F94F20BC9A
            B0480C1233C9DBFBFEBE01496098C8F275D8F915BBF5B831EACDA4C9FBB708C8
            CFF7FF7FE52B5FF9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA57
            BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA
            57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9
            CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5F
            F9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B
            5FF9CA57BEF295AF7CE52B5FF9CA57BEF21580FF07DD9A19997729A6F7000032
            1369545874584D4C3A636F6D2E61646F62652E786D7000000000003C3F787061
            636B657420626567696E3D22EFBBBF222069643D2257354D304D704365686948
            7A7265537A4E54637A6B633964223F3E0A3C783A786D706D65746120786D6C6E
            733A783D2261646F62653A6E733A6D6574612F2220783A786D70746B3D224164
            6F626520584D5020436F726520342E312D633033342034362E3237323937362C
            20536174204A616E20323720323030372032323A33373A333720202020202020
            20223E0A2020203C7264663A52444620786D6C6E733A7264663D22687474703A
            2F2F7777772E77332E6F72672F313939392F30322F32322D7264662D73796E74
            61782D6E7323223E0A2020202020203C7264663A4465736372697074696F6E20
            7264663A61626F75743D22220A202020202020202020202020786D6C6E733A78
            61703D22687474703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F
            223E0A2020202020202020203C7861703A43726561746F72546F6F6C3E41646F
            62652046697265776F726B73204353333C2F7861703A43726561746F72546F6F
            6C3E0A2020202020202020203C7861703A437265617465446174653E32303130
            2D30362D31365431333A31383A33335A3C2F7861703A43726561746544617465
            3E0A2020202020202020203C7861703A4D6F64696679446174653E323031302D
            30362D31365431333A31393A31335A3C2F7861703A4D6F64696679446174653E
            0A2020202020203C2F7264663A4465736372697074696F6E3E0A202020202020
            3C7264663A4465736372697074696F6E207264663A61626F75743D22220A2020
            20202020202020202020786D6C6E733A64633D22687474703A2F2F7075726C2E
            6F72672F64632F656C656D656E74732F312E312F223E0A202020202020202020
            3C64633A666F726D61743E696D6167652F706E673C2F64633A666F726D61743E
            0A2020202020203C2F7264663A4465736372697074696F6E3E0A2020203C2F72
            64663A5244463E0A3C2F783A786D706D6574613E0A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020200A20202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020200A2020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020200A202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020200A20202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            0A20202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020200A2020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020200A202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020200A20202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020200A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020200A20202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020200A2020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020200A202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020200A20202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            0A20202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020200A2020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020200A202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020200A20202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020200A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020200A20202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020200A2020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020200A202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020200A20202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            0A20202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020200A2020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020200A202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020200A20202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020200A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            202020200A3C3F787061636B657420656E643D2277223F3EDCF3B5F10000037C
            49444154388D75944B485C571880BF73EF75E6CEC399F1FA883A5190B12D1213
            8B6209CD284220495D14DA4516D9144A28A4B485749742E32264EDA28B604329
            3449A1A40DC145176952B52321926ACCA3C5A6C9986646EB03667C4C66EEDCB9
            F79E2E1CC518FBC3819F73FEFFFBCFFF38474829D94DDE3B72446374D4BB2714
            7A032194C57CFE2FA5B3D3FC299128ED662F76823E3879D2E31B19E9F064B3C7
            75297B3C1E4F8B00615956CA14E2B61589FCE0B4B74F7D3D3C9CFF5FD047F178
            AD9E4E7F195C59F9B4A9A686D77B7AA83B7000012C3F7AC4934482678B8BE422
            914B667DFD17431313E957401FC6E355E174FA5AF5FC7C5F777B3B1DA74F53B9
            6F1F4EB18804345D27FFF831F70707B93B39C95263E374AEA1E1DD8B77EEA4B6
            40750303E2C4952B97EBE6E64E745755D17AEA14B66591191BA3984E839478A3
            5122BDBD788341924343FCBEB0C06234FAEB6C73F33BD746472D21A5E493B6B6
            3E2393197973698996781CD5E7239748E09A260A200007105E2FC1781CD77549
            8D8D71BFAA8AE5EAEAE35F5DB870559DBA754BDB93CD9E69CE643A1B6D9B5226
            43716606C5B6D1011DA80054C0711C0AB3B358990C1ECBA264DBACFAFD7AF5D4
            D48F9AB1BE5EA95BD65B914281407737CDE7CEA19926C2B6518440948B290157
            4AD0344C552575F62CE17BF7F059567BFDEA6A831628165FAB70DD463F106C6A
            227AF4E8AE73B55DB28033384810F0DA7644B5ED66CDDD0826BD80EABA988E83
            745DA49420C4CB0429511585178E83E238E8E5FA49905A46D7FFAE595F9F5784
            A8751F3E647A6000259FA7C2B6113B529352E278BD145C974032490E286A5A36
            AF69CFB57F03815C74757522E3F777B43D7D8A71FE3C95E5226BE5889B201B28
            02F9721727749D9CC7F3E08F486441F96D7CDC5ED1F5EF939595BC0042E50EA9
            DB2094F5CD7D1F60024F4221D63C9ECB53D7AF9714806F0F1D4AA40381EF1286
            41B1DC6E1B7037532AEB4EF99612B81D0EF33C18BC7163EFDE6169181B794B29
            E93D7830FC712CF6CB45C3901BB3BCFB5A04792912919FC56277FBBBBAA29BFE
            2F3DDAC35D5D35B1B5B5332DF9FCE7FB733962850261DB4600EBAA4AD2E7E341
            20C06C30F8CD3FA1D0C0CF9393735BA9EFFC46EA8E1DAB389C4AEDAF35CDF723
            A5529FCF7162805254D567D98A8AF165AFF7EA9F86313D3D3E6E6EF77B05B475
            D0DFAFBEBDB4A4B7E672AD02B4A4DF3F336D18C5B59B37EDDDECFF03A83BA00D
            3A3980600000000049454E44AE426082}
          TabOrder = 1
          OnClick = AdvGlowButton1Click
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
    object rbAdicionar: TRadioButton
      Left = 14
      Top = 54
      Width = 73
      Height = 17
      Caption = 'Adicionar'
      Checked = True
      TabOrder = 1
      TabStop = True
    end
    object rbRetirar: TRadioButton
      Left = 96
      Top = 54
      Width = 73
      Height = 17
      Caption = 'Retirar'
      TabOrder = 2
    end
    object edQuantidade: TEdit
      Left = 176
      Top = 52
      Width = 121
      Height = 21
      TabOrder = 3
      Text = '0,00'
      OnExit = edQuantidadeExit
      OnKeyPress = edQuantidadeKeyPress
    end
  end
  object dsCliente: TDataSource
    DataSet = qCliente
    Left = 192
    Top = 37
  end
  object qCliente: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCFO, NOME, NOMEFANTASIA, CODCOLIGADA, ATIVO, CFOIMOB,'
      
        '          TELEFONE, FAX,  EMAIL, CGCCFO, CIDADE + '#39' - '#39'  + CODET' +
        'D CIDADE,'
      '   CODETD, CODTCF'
      'FROM  FCFO'
      'WHERE (CODCOLIGADA = 0 OR CODCOLIGADA =:P_CODCOLIGADA)'
      '      AND PAGREC IN ( 1 , 3 )'
      '      AND ATIVO = 1'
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
    Left = 224
    Top = 37
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qClienteCODCFO: TStringField
      DisplayWidth = 7
      FieldName = 'CODCFO'
      Origin = 'BD.FCFO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qClienteNOME: TStringField
      DisplayWidth = 20
      FieldName = 'NOME'
      Origin = 'BD.FCFO.NOME'
      FixedChar = True
      Size = 60
    end
    object qClienteNOMEFANTASIA: TStringField
      DisplayWidth = 20
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.FCFO.NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qClienteTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.FCFO.TELEFONE'
      FixedChar = True
      Size = 15
    end
    object qClienteFAX: TStringField
      FieldName = 'FAX'
      Origin = 'BD.FCFO.FAX'
      FixedChar = True
      Size = 15
    end
    object qClienteEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'BD.FCFO.EMAIL'
      FixedChar = True
      Size = 60
    end
    object qClienteCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCFO.CODCOLIGADA'
    end
    object qClienteCGCCFO: TStringField
      DisplayWidth = 12
      FieldName = 'CGCCFO'
      Origin = 'BD.FCFO.CGCCFO'
      FixedChar = True
    end
    object qClienteCIDADE: TStringField
      FieldName = 'CIDADE'
      Origin = 'BD.FCFO.CIDADE'
      FixedChar = True
      Size = 37
    end
    object qClienteCODETD: TStringField
      FieldName = 'CODETD'
      Origin = 'BD.FCFO.CODETD'
      FixedChar = True
      Size = 2
    end
    object qClienteATIVO: TSmallintField
      FieldName = 'ATIVO'
    end
    object qClienteCFOIMOB: TSmallintField
      FieldName = 'CFOIMOB'
    end
    object qClienteCODTCF: TStringField
      FieldName = 'CODTCF'
      FixedChar = True
      Size = 25
    end
  end
  object qFilial: TQuery
    AfterScroll = qFilialAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT'
      '          CODFILIAL,'
      '          NOMEFANTASIA NOME'
      'FROM'
      '          GFILIAL'
      'WHERE'
      '          CODCOLIGADA = :P_COLIGADA')
    Left = 224
    Top = 72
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
    Left = 192
    Top = 72
  end
  object qCondPagto: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCPG,NOME'
      'FROM TCPG'
      'WHERE CODCOLIGADA = :P_CODCOLIGADA AND PLANOVENDA = 1'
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
    Left = 224
    Top = 106
    ParamData = <
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
  end
  object dsCondPagto: TDataSource
    DataSet = qCondPagto
    Left = 192
    Top = 106
  end
  object qTipoFaturamento: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODTB5FLX, DESCRICAO'
      'FROM FTB5'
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
      ''
      '')
    Left = 560
    Top = 53
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qTipoFaturamentoCODTB5FLX: TStringField
      FieldName = 'CODTB5FLX'
      Origin = 'BD.FTB5.CODTB5FLX'
      FixedChar = True
      Size = 25
    end
    object qTipoFaturamentoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.FTB5.DESCRICAO'
      FixedChar = True
      Size = 40
    end
  end
  object dsTipoFaturamento: TDataSource
    DataSet = qTipoFaturamento
    Left = 528
    Top = 53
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
      '')
    Left = 544
    Top = 24
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object QrprCODRPR: TStringField
      DisplayWidth = 9
      FieldName = 'CODRPR'
      Origin = 'BD.TRPR.CODRPR'
      FixedChar = True
      Size = 15
    end
    object QrprNOME: TStringField
      DisplayWidth = 15
      FieldName = 'NOME'
      Origin = 'BD.TRPR.NOME'
      FixedChar = True
      Size = 40
    end
    object QrprPERCENTUAL: TFloatField
      FieldName = 'PERCENTUAL'
    end
  end
  object DSrpr: TDataSource
    DataSet = Qrpr
    Left = 512
    Top = 24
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
    Left = 224
    Top = 5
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
    Left = 192
    Top = 5
  end
  object qMotivo: TQuery
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      
        'SELECT CODCLIENTE, DESCRICAO FROM GCONSIST WHERE CODTABELA = '#39'MC' +
        #39' AND '
      'CODCOLIGADA = :CODCOLIGADA '
      'ORDER BY DESCRICAO')
    Left = 480
    Top = 24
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
  object dsMotivo: TDataSource
    DataSet = qMotivo
    Left = 448
    Top = 24
  end
  object qLocEstoque: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODLOC, NOME '
      'FROM TLOC'
      'WHERE CODCOLIGADA = :CODCOLIGADA '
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
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 608
    Top = 24
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qLocEstoqueCODLOC: TStringField
      FieldName = 'CODLOC'
      Origin = 'BD.TLOC.CODLOC'
      FixedChar = True
      Size = 15
    end
    object qLocEstoqueNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.TLOC.NOME'
      FixedChar = True
      Size = 40
    end
  end
  object dsLocEstoque: TDataSource
    DataSet = qLocEstoque
    Left = 576
    Top = 24
  end
  object qTransportadora: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODTRANSPORTADORA CODTRA, NOME'
      'FROM CRMTRANSPORTADORA'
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
      ''
      '')
    Left = 568
    Top = 85
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qTransportadoraCODTRA: TStringField
      FieldName = 'CODTRA'
      Origin = 'BD.TTRA.CODTRA'
      FixedChar = True
      Size = 5
    end
    object qTransportadoraNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.TTRA.NOME'
      FixedChar = True
      Size = 40
    end
  end
  object dsTransportadora: TDataSource
    DataSet = qTransportadora
    Left = 536
    Top = 85
  end
  object qVen: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODVEN, NOME'
      'FROM TVEN'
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
      '')
    Left = 160
    Top = 8
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qVenCODVEN: TStringField
      FieldName = 'CODVEN'
      Origin = 'BD.TVEN.CODVEN'
      FixedChar = True
      Size = 16
    end
    object qVenNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.TVEN.NOME'
      FixedChar = True
      Size = 80
    end
  end
  object dsVen: TDataSource
    DataSet = qVen
    Left = 128
    Top = 8
  end
  object qCxa: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCOLIGADA, CODCXA, DESCRICAO'
      'FROM FCXA'
      'WHERE CODCXA IN ('#39'009'#39','#39'060'#39')'
      'AND ( CODCOLIGADA = :CODCOLIGADA OR CODCOLIGADA = 0 )'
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
    Left = 160
    Top = 40
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qCxaCODCXA: TStringField
      FieldName = 'CODCXA'
      FixedChar = True
      Size = 10
    end
    object qCxaDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qCxaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
  end
  object dsCxa: TDataSource
    DataSet = qCxa
    Left = 128
    Top = 40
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
    Left = 160
    Top = 72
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
    Left = 128
    Top = 72
  end
  object pmMens: TPopupMenu
    Left = 760
    Top = 32
    object InserirMensagem1: TMenuItem
      Caption = 'Inserir Mensagem'
      OnClick = InserirMensagem1Click
    end
  end
  object dtsTipoNF: TDataSource
    DataSet = qryTipoNF
    Left = 152
    Top = 104
  end
  object qryTipoNF: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDTIPONF, DESCRICAO'
      'FROM CRMTIPONF'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      
        '  AND ((IDTIPONF IN (1, 2, 4, 5, 6, 7)) OR (IDTIPONF = :IDTIPONF' +
        '))'
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 104
    Top = 104
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftUnknown
        Name = 'IDTIPONF'
        ParamType = ptUnknown
      end>
    object qryTipoNFIDTIPONF: TIntegerField
      FieldName = 'IDTIPONF'
      Origin = 'BD.CRMTIPONF.IDTIPONF'
    end
    object qryTipoNFDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMTIPONF.DESCRICAO'
      FixedChar = True
      Size = 40
    end
  end
end
