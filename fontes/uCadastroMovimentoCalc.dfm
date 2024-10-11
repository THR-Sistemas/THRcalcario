object fCadastroMovimentoCalc: TfCadastroMovimentoCalc
  Left = 583
  Top = 357
  Width = 900
  Height = 561
  VertScrollBar.Style = ssFlat
  ActiveControl = cbStatus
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
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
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
    Width = 892
    Height = 484
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Identifica'#231#227'o'
      object Label6: TLabel
        Left = 9
        Top = 72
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
        Top = 10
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
        Top = 12
        Width = 65
        Height = 17
        DataField = 'USUARIOCRIACAO'
      end
      object dbIDMov: TDBText
        Left = 768
        Top = 9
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
        Top = 10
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
        Top = 70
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
      object Label8: TLabel
        Left = 588
        Top = 69
        Width = 160
        Height = 24
        AutoSize = False
        Caption = 'Data de Entrega'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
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
        Top = 265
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
        Top = 267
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
        Top = 265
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
        Top = 267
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
        Top = 299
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
        Top = 297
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
        Top = 32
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
        Top = 34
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
        Top = 35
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
        Left = 5
        Top = 305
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
        Top = 344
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
        Left = 503
        Top = 297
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
        Left = 704
        Top = 298
        Width = 91
        Height = 20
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
        Top = 368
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
        Top = 320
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
      object dbDataEmissao: TJvDBDateEdit
        Left = 169
        Top = 71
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
        Top = 4
        Width = 306
        Height = 56
        Caption = 'Movimento Gerado Nucleus '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 20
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
          DataField = 'IDMOVGERADO'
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
        Left = 458
        Top = 69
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
        Left = 733
        Top = 68
        Width = 131
        Height = 21
        DataField = 'DATAENTREGA'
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
        TabOrder = 3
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
        TabOrder = 4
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
        TabOrder = 5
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
        TabOrder = 8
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
        TabOrder = 10
        OnChange = lcbClienteChange
        OnEnter = lcbNomeClienteEnter
      end
      object dbCotacao: TDBEdit
        Left = 0
        Top = 322
        Width = 161
        Height = 21
        Color = clInfoBk
        DataField = 'NORDEM'
        DataSource = DM.dsMovimento
        TabOrder = 11
      end
      object lcbCondPagto: TJvDBLookupCombo
        Left = 185
        Top = 320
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
        TabOrder = 12
      end
      object lcbNomeCondPagto: TJvDBLookupCombo
        Left = 305
        Top = 320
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
        TabOrder = 13
        OnEnter = lcbNomeCondPagtoEnter
      end
      object Panel5: TPanel
        Left = 0
        Top = 411
        Width = 884
        Height = 45
        Align = alBottom
        BevelInner = bvLowered
        TabOrder = 21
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
        Top = 31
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
        Left = 272
        Top = 247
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
        TabOrder = 14
        Visible = False
        OnEnter = lcbCodTranspEnter
      end
      object lcbDescTrans: TJvDBLookupCombo
        Left = 392
        Top = 247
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
        TabOrder = 15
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
        TabOrder = 9
        OnChange = lcbClienteChange
        OnEnter = JvDBLookupCombo5Enter
      end
      object JvDBLookupCombo1: TJvDBLookupCombo
        Left = 121
        Top = 367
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
        TabOrder = 16
        OnEnter = JvDBLookupCombo1Enter
      end
      object JvDBLookupCombo2: TJvDBLookupCombo
        Left = 1
        Top = 367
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
        TabOrder = 17
        OnEnter = JvDBLookupCombo2Enter
      end
      object JvDBRadioPanel1: TJvDBRadioPanel
        Left = 504
        Top = 320
        Width = 185
        Height = 25
        Columns = 2
        DataField = 'FRETECIFOUFOB'
        DataSource = DM.dsMovimento
        Items.Strings = (
          'CIF'
          'FOB')
        TabOrder = 18
        Values.Strings = (
          '1'
          '2')
      end
      object DBEdit6: TDBEdit
        Left = 477
        Top = 159
        Width = 132
        Height = 21
        Color = clInfoBk
        DataField = 'NUMPROCESSO'
        DataSource = DM.dsMovimento
        TabOrder = 6
      end
      object DBComboBoxEh1: TDBComboBoxEh
        Left = 616
        Top = 159
        Width = 121
        Height = 21
        Color = clInfoBk
        DataField = 'CULTURA'
        DataSource = DM.dsMovimento
        EditButtons = <>
        Items.Strings = (
          'Cana'
          'Milho'
          'Citrus'
          'Soja'
          'Caf'#233
          'Pasto'
          'Outros')
        KeyItems.Strings = (
          '01'
          '02'
          '03'
          '04'
          '05'
          '06'
          '07')
        TabOrder = 7
        Visible = True
      end
      object DBEdit7: TDBEdit
        Left = 704
        Top = 320
        Width = 121
        Height = 21
        DataField = 'VALORFRETE2'
        DataSource = DM.dsMovimento
        TabOrder = 19
      end
      object cbDestaca: TDBCheckBox
        Left = 324
        Top = 376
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
        TabOrder = 22
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object DBCheckBox1: TDBCheckBox
        Left = 508
        Top = 376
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
        TabOrder = 23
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
        TabOrder = 24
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
        TabOrder = 25
        OnEnter = lcbDescrTipoNfEnter
      end
      object DBCheckBox2: TDBCheckBox
        Left = 656
        Top = 376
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
        TabOrder = 26
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Itens'
      ImageIndex = 1
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 877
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
      end
      object dbgItens: TDBGridEh
        Tag = 15
        Left = 0
        Top = 33
        Width = 877
        Height = 418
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
      end
      object Panel3: TPanel
        Left = 0
        Top = 401
        Width = 877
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
        Width = 521
        Height = 21
        DataField = 'OBSERVACAO'
        DataSource = DM.dsMovimento
        TabOrder = 0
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
    end
  end
  object Panel2: TAdvDockPanel
    Left = 0
    Top = 484
    Width = 892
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
      Width = 428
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
        Left = 82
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
        Left = 165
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
        Left = 248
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
        Left = 331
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
        Left = 2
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
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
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
    Left = 104
    Top = 104
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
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
