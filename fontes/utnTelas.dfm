object frmTelas: TfrmTelas
  Left = 107
  Top = 37
  Width = 1166
  Height = 690
  Caption = 'fTelas'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poDesktopCenter
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pItens: TPanel
    Left = 592
    Top = -112
    Width = 492
    Height = 251
    BevelInner = bvLowered
    TabOrder = 0
    Visible = False
    object Panel1: TPanel
      Left = 2
      Top = 206
      Width = 488
      Height = 43
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      object btOKItem: TBitBtn
        Left = 5
        Top = 6
        Width = 92
        Height = 31
        Caption = '&OK'
        TabOrder = 0
        OnClick = btOKItemClick
        Glyph.Data = {
          36050000424D3605000000000000360000002800000015000000140000000100
          18000000000000050000C40E0000C40E00000000000000000000808080808080
          8080808080808080808080808080808080808080808080808080808080808080
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080808080808080
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080808080808080
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080808080808080
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080800000FF0000FF0000808080808080808080
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080800000FF0000800000808080
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080800000FF0000FF0000
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080800000FF0000
          FF00008080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080800000FF0000
          FF0000FF80808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080800000FF0000
          FF00008080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080800000FF0000800000FF0000
          FF0000FF0000800000FF80808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080800000FF0000FF0000
          FF0000FF0000FF80808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080800000FF0000
          FF0000FF80808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080808080800000
          FF80808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080808080808080
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080808080808080
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080808080808080
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080808080808080
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080808080808080
          8080808080808080808080808080808080808080808080808000808080808080
          8080808080808080808080808080808080808080808080808080808080808080
          8080808080808080808080808080808080808080808080808000}
      end
    end
    object dbgItens: TDBGridEh
      Left = 2
      Top = 39
      Width = 488
      Height = 167
      Align = alClient
      Color = clBtnFace
      DataSource = dsProdutos
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -15
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      ParentFont = False
      TabOrder = 1
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = [fsBold]
      Columns = <
        item
          Checkboxes = True
          EditButtons = <>
          FieldName = 'FLAG'
          Footers = <>
          KeyList.Strings = (
            '1'
            '0')
          Width = 27
        end
        item
          EditButtons = <>
          FieldName = 'CODIGOPRD'
          Footers = <>
          ReadOnly = True
          Width = 141
        end
        item
          EditButtons = <>
          FieldName = 'NOMEFANTASIA'
          Footers = <>
          ReadOnly = True
          Width = 352
        end
        item
          EditButtons = <>
          FieldName = 'QUANTIDADE'
          Footers = <>
          Width = 102
        end
        item
          EditButtons = <>
          FieldName = 'PRECOUNITARIO'
          Footers = <>
          Width = 96
        end
        item
          EditButtons = <>
          FieldName = 'ALIQUOTA'
          Footers = <>
          ReadOnly = True
          Width = 79
        end>
    end
    object Panel2: TPanel
      Left = 2
      Top = 2
      Width = 488
      Height = 37
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object sbPesquisa: TJvSpeedButton
        Left = 463
        Top = 1
        Width = 31
        Height = 31
        Flat = True
        Glyph.Data = {
          06020000424D0602000000000000760000002800000019000000190000000100
          04000000000090010000C40E0000C40E00001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7777777777777000000077777777777777777777777770000000777777777777
          7777777777777000000077777777777777777777777770000000777777777777
          7777777777777000000077770888877777888807777770000000777700000777
          7700000777777000000077770F000777770F000777777000000077770F000777
          770F000777777000000077770000000700000007777770000000777700F00000
          0F000007777770000000777700F000F00F000007777770000000777700F000F0
          0F000007777770000000777770000000000000777777700000007777770F0007
          0F00077777777000000077777700000700000777777770000000777777700077
          700077777777700000007777777000777000777777777000000077777778F877
          78F8777777777000000077777770007770007777777770000000777777777777
          7777777777777000000077777777777777777777777770000000777777777777
          7777777777777000000077777777777777777777777770000000777777777777
          77777777777770000000}
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -14
        HotTrackFont.Name = 'MS Sans Serif'
        HotTrackFont.Style = []
        OnClick = sbPesquisaClick
      end
      object sbFiltro: TJvSpeedButton
        Left = 502
        Top = 1
        Width = 31
        Height = 31
        Flat = True
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FF
          FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF00000000C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FF
          FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0000000000000000000FFFF00FFFF00000000C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0000000FF
          FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0000000C0C0C0000000FFFF00FFFF00C0C0C0808000000000C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000FFFF00FFFF00C0
          C0C0FFFF00C0C0C0808000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0000000FFFF00FFFF00C0C0C0FFFF00C0C0C0808000C0C0C08080000000
          00C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF00FFFF00FFFF00C0
          C0C0808000C0C0C0808000C0C0C0808000000000C0C0C0C0C0C0C0C0C0000000
          FFFF00FFFF00FFFF00FFFF00C0C0C0808000C0C0C0808000C0C0C0808000C0C0
          C0808000000000C0C0C0000000FFFF00FFFF0000000000000000000000000000
          0000000000000000000000000000000000C0C0C0808000000000000000000000
          000000C0C0C0C0C0C0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FF000000000000000000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0000000
          000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0FFFFFFFFFF
          FF000000000000C0C0C0C0C0C0C0C0C0C0C0C000000000000000000000000000
          0000000000000000000000000000000000C0C0C0C0C0C0C0C0C0}
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -14
        HotTrackFont.Name = 'MS Sans Serif'
        HotTrackFont.Style = []
        OnClick = sbFiltroClick
      end
      object cbCampo: TComboBox
        Left = 4
        Top = 4
        Width = 178
        Height = 21
        ItemHeight = 13
        ItemIndex = 1
        TabOrder = 0
        Text = 'Nome Fantasia'
        Items.Strings = (
          'C'#243'digo'
          'Nome Fantasia')
      end
      object ePesquisa: TEdit
        Left = 187
        Top = 4
        Width = 267
        Height = 21
        TabOrder = 1
      end
    end
  end
  object pnlPessagem: TPanel
    Left = 744
    Top = 568
    Width = 505
    Height = 265
    TabOrder = 1
    Visible = False
    object DBGridEh1: TDBGridEh
      Tag = 46
      Left = 1
      Top = 81
      Width = 503
      Height = 183
      Align = alClient
      Color = clBtnFace
      DataSource = dtsPesagem
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -15
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      ParentFont = False
      PopupMenu = pmImprimir
      TabOrder = 0
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = [fsBold]
      OnTitleClick = DBGridEh1TitleClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'NROPESAGEM'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'IDVEICULO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'CODMOTORISTA'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'NOME'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'DESCRICAOVEICULO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'TARACAMINHAO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'PESOBRUTO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'PESOLIQUIDOTOTAL'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'NOMECLIENTE'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'HORA'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'DATACRIACAO'
          Footers = <>
        end>
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 503
      Height = 80
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object sbFiltroPesagem: TJvSpeedButton
        Left = 470
        Top = 1
        Width = 31
        Height = 31
        Flat = True
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FF
          FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF00000000C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FF
          FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0000000000000000000FFFF00FFFF00000000C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0000000FF
          FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0000000C0C0C0000000FFFF00FFFF00C0C0C0808000000000C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000FFFF00FFFF00C0
          C0C0FFFF00C0C0C0808000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0000000FFFF00FFFF00C0C0C0FFFF00C0C0C0808000C0C0C08080000000
          00C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF00FFFF00FFFF00C0
          C0C0808000C0C0C0808000C0C0C0808000000000C0C0C0C0C0C0C0C0C0000000
          FFFF00FFFF00FFFF00FFFF00C0C0C0808000C0C0C0808000C0C0C0808000C0C0
          C0808000000000C0C0C0000000FFFF00FFFF0000000000000000000000000000
          0000000000000000000000000000000000C0C0C0808000000000000000000000
          000000C0C0C0C0C0C0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FF000000000000000000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0000000
          000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0FFFFFFFFFF
          FF000000000000C0C0C0C0C0C0C0C0C0C0C0C000000000000000000000000000
          0000000000000000000000000000000000C0C0C0C0C0C0C0C0C0}
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -14
        HotTrackFont.Name = 'MS Sans Serif'
        HotTrackFont.Style = []
        OnClick = sbFiltroPesagemClick
      end
      object sbImprimir: TJvSpeedButton
        Left = 507
        Top = 2
        Width = 31
        Height = 31
        Flat = True
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
          00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
          8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
          8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
          8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
          03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
          03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
          33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
          33333337FFFF7733333333300000033333333337777773333333}
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -14
        HotTrackFont.Name = 'MS Sans Serif'
        HotTrackFont.Style = []
        NumGlyphs = 2
        OnClick = sbImprimirClick
      end
      object cbEscolhaPesagem: TComboBox
        Left = 4
        Top = 4
        Width = 178
        Height = 21
        ItemHeight = 13
        TabOrder = 0
        Text = 'Placa'
        Items.Strings = (
          'Placa'
          'Data'
          'Nome Cliente')
      end
      object ePesqPesagem: TEdit
        Left = 187
        Top = 4
        Width = 267
        Height = 21
        TabOrder = 1
      end
      object eEmiIni: TJvDateEdit
        Left = 5
        Top = 37
        Width = 121
        Height = 21
        TabOrder = 2
      end
      object eEmiFim: TJvDateEdit
        Left = 133
        Top = 37
        Width = 121
        Height = 21
        TabOrder = 3
      end
    end
  end
  object pMensagem: TPanel
    Left = 40
    Top = 8
    Width = 433
    Height = 65
    TabOrder = 2
    Visible = False
    object DBGridEh2: TDBGridEh
      Left = 1
      Top = 1
      Width = 431
      Height = 63
      Align = alClient
      Color = clBtnFace
      DataSource = dtsMensagem
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -15
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = [fsBold]
      OnDblClick = DBGridEh2DblClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'DESCRICAO'
          Footers = <>
          Width = 361
        end
        item
          EditButtons = <>
          FieldName = 'IDENTIFICADOR'
          Footers = <>
        end>
    end
  end
  object pnlCFOP: TPanel
    Left = 160
    Top = 168
    Width = 265
    Height = 193
    TabOrder = 4
    Visible = False
    object Panel6: TPanel
      Left = 1
      Top = 151
      Width = 263
      Height = 41
      Align = alBottom
      TabOrder = 0
      object AdvDockPanel1: TAdvDockPanel
        Left = 1
        Top = -1
        Width = 261
        Height = 41
        Align = daBottom
        MinimumSize = 3
        LockHeight = False
        Persistence.Location = plRegistry
        Persistence.Enabled = False
        ToolBarStyler = fMain.AdvToolBarOfficeStyler1
        UseRunTimeHeight = False
        Version = '3.1.9.0'
        object AdvToolBar2: TAdvToolBar
          Left = 4
          Top = 1
          Width = 175
          Height = 26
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
          object AdvGlowButton2: TAdvGlowButton
            Left = 2
            Top = 2
            Width = 80
            Height = 21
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
          object AdvGlowButton3: TAdvGlowButton
            Left = 82
            Top = 2
            Width = 79
            Height = 21
            Caption = '&Sair'
            FocusType = ftHot
            NotesFont.Charset = DEFAULT_CHARSET
            NotesFont.Color = clWindowText
            NotesFont.Height = -11
            NotesFont.Name = 'Tahoma'
            NotesFont.Style = []
            Picture.Data = {
              424D620300000000000042000000280000001400000014000000010010000300
              000020030000120B0000120B00000000000000000000007C0000E00300001F00
              0000FF7FFF7FFF7F967FBB7BDD7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
              997B967FFF7FFF7FFF7FFF7FFF7FFF7F0C7B8D6AEF76767FDE7FFF7FFF7FFF7F
              FF7FFF7FFF7FFF7FAB724E7BFF7FFF7FFF7FFF7FFF7FFF7F0C7B8D6ACC76C67E
              EC7E777FFE7FFF7FFF7FFF7FFF7FFF7F8A724E7BFF7FFF7FFF7FFF7FFF7FFF7F
              0C7B6F5EEF76C17EC17EC57E0E7FDD7FFF7FFF7FFF7FFF7FAA724F7BFF7FFF7F
              FF7FFF7FFF7FFF7F2C7B715A1273E27EC07EC07EE77EBB7FFF7FFF7FFF7FFF7F
              8B724F7BFF7FFF7FFF7FFF7FFF7FFF7F2C7B6F5E1077E27EE07EE07EE87EDC7F
              FF7FFF7FFF7FFF7FAB6E4F7BFF7FFF7FFF7FFF7FFF7FFF7F2C7B8D66EE76037F
              E07EE07E087FDC7FFF7FFF7FFF7FFF7F8B6E4F7BFF7FFF7FFF7FFF7FFF7FFF7F
              4C7B8E660F77237F007F007F097FDC7FFF7FFF7FFF7FFF7F8B6E4F7BFF7FFF7F
              FF7FFF7FFF7FFF7F4C7B8E661077237F007F007F297FDC7FFF7FFF7FFF7FFF7F
              8B6E4F7BFF7FFF7FFF7FFF7FFF7FFF7F4C7B6E623077437F207F007F0977BC77
              FF7FFF7FFF7FFF7F8B6A4F7BFF7FFF7FFF7FFF7FFF7FFF7F6C7B6E623177437F
              207F207FEB6EBA4ADF77FF7FFF7FFF7F8B6A4F7BFF7FFF7FFF7FFF7FFF7FFF7F
              6C7B6E623177647F407F207F4A7F9C6BDF6FDF6FDF6FDF6FAC6A4F7BFF7FFF7F
              FF7FFF7FFF7FFF7F6C7B705A5473637F407F207F4B7FBD6FBF67BF6BBF6B9F6B
              8C6A6F7BFF7FFF7FFF7FFF7FFF7FFF7F6C7B71527673637F407F407F6B7F9D6B
              7F637F679F677F678C666F7BFF7FFF7FFF7FFF7FFF7FFF7F8C7B50567573647F
              607F407F6C7F7E675F5F5F5F5F5F5F5F8C666F7BFF7FFF7FFF7FFF7FFF7FFF7F
              8C7B4E5A5373847F607F407F6C7F5E633F5B3F5B3F5B3F5B8C666F7BFF7FFF7F
              FF7FFF7FFF7FFF7F8C7B4E5A5373A67F837F637F8E7F3E5FFF56FF56FF56FF56
              8D626F7BFF7FFF7FFF7FFF7FFF7FFF7F8C7B2F56196B5673567357737973DE5A
              BF52BF52BF52BF526D626F7BFF7FFF7FFF7FFF7FFF7FFF7F8C7B6562685E695E
              695E69626962696289628962696269628666707BFF7FFF7FFF7FFF7FFF7FFF7F
              D87FD47FD57FD57FD57FD57FD57FD57FB57FB57FB57FB57FB47FD97FFF7FFF7F
              FF7F}
            TabOrder = 1
            OnClick = AdvGlowButton3Click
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
    object DBGridEh4: TDBGridEh
      Left = 1
      Top = 25
      Width = 263
      Height = 126
      Align = alClient
      DataSource = dtsAmarraNatureza
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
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
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = [fsBold]
      Columns = <
        item
          EditButtons = <>
          FieldName = 'CODCOLIGADA'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'IDLIGACAO'
          Footers = <>
        end
        item
          Alignment = taLeftJustify
          Checkboxes = False
          EditButtons = <>
          FieldName = 'IDNAT'
          Footers = <>
          Width = 338
        end
        item
          Alignment = taLeftJustify
          Checkboxes = False
          EditButtons = <>
          FieldName = 'NOPCOD'
          Footers = <>
          Width = 400
        end>
    end
    object Panel8: TPanel
      Left = 1
      Top = 1
      Width = 263
      Height = 24
      Align = alTop
      TabOrder = 2
      object Panel9: TPanel
        Left = 1
        Top = 1
        Width = 432
        Height = 22
        Align = alLeft
        Caption = 'CFOP NO RM'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object Panel10: TPanel
        Left = 433
        Top = 1
        Width = 48
        Height = 22
        Align = alLeft
        Caption = 'Panel10'
        Color = clBlack
        TabOrder = 1
      end
      object Panel11: TPanel
        Left = 481
        Top = 1
        Width = 53
        Height = 22
        Align = alClient
        Caption = 'CFOP NO DELPHI'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
    end
  end
  object pConsultaLim: TPanel
    Left = 448
    Top = 224
    Width = 113
    Height = 105
    BevelInner = bvLowered
    TabOrder = 6
    Visible = False
    object PageControl2: TPageControl
      Tag = 93
      Left = 2
      Top = 2
      Width = 109
      Height = 101
      ActivePage = tsMovimentacao
      Align = alClient
      TabOrder = 0
      object tsMovimentacao: TTabSheet
        Caption = 'Movimentacao'
        ImageIndex = 5
        object Panel7: TPanel
          Left = 0
          Top = 0
          Width = 101
          Height = 35
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object sbFiltroMov: TJvSpeedButton
            Left = 6
            Top = 5
            Width = 25
            Height = 25
            Flat = True
            Glyph.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000C40E0000C40E00000000000000000000C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FF
              FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF00000000C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FF
              FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0000000000000000000FFFF00FFFF00000000C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0000000FF
              FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0000000C0C0C0000000FFFF00FFFF00C0C0C0808000000000C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000FFFF00FFFF00C0
              C0C0FFFF00C0C0C0808000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0000000FFFF00FFFF00C0C0C0FFFF00C0C0C0808000C0C0C08080000000
              00C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF00FFFF00FFFF00C0
              C0C0808000C0C0C0808000C0C0C0808000000000C0C0C0C0C0C0C0C0C0000000
              FFFF00FFFF00FFFF00FFFF00C0C0C0808000C0C0C0808000C0C0C0808000C0C0
              C0808000000000C0C0C0000000FFFF00FFFF0000000000000000000000000000
              0000000000000000000000000000000000C0C0C0808000000000000000000000
              000000C0C0C0C0C0C0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FF000000000000000000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0000000
              000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0FFFFFFFFFF
              FF000000000000C0C0C0C0C0C0C0C0C0C0C0C000000000000000000000000000
              0000000000000000000000000000000000C0C0C0C0C0C0C0C0C0}
            HotTrackFont.Charset = DEFAULT_CHARSET
            HotTrackFont.Color = clWindowText
            HotTrackFont.Height = -11
            HotTrackFont.Name = 'MS Sans Serif'
            HotTrackFont.Style = []
            OnClick = sbFiltroMovClick
          end
          object JvSpeedButton1: TJvSpeedButton
            Left = 679
            Top = 6
            Width = 25
            Height = 23
            Hint = 'Pesquisar'
            Flat = True
            Glyph.Data = {
              E6040000424DE604000000000000360000002800000014000000140000000100
              180000000000B0040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000007F7F7F7F7F7F7F7F7F
              7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF7F7F7F7F7F7F7F7F7F7F7F7F0000
              00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000000000000000000000BF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000000000000000000000BFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFF000000000000000000BFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBF000000FFFFFF000000000000000000BFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBF000000FFFFFF000000000000000000BFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBF000000FFFFFF000000000000000000BFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBF000000000000000000000000000000000000000000BFBFBF00000000
              0000000000000000000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              000000000000FFFFFF000000000000000000000000000000000000FFFFFF0000
              00000000000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
              0000FFFFFF000000000000000000FFFFFF000000000000FFFFFF000000000000
              000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000FFFF
              FF000000000000000000FFFFFF000000000000FFFFFF00000000000000000000
              0000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000000000
              000000000000000000000000000000000000000000000000000000000000BFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFF00000000
              0000000000BFBFBF000000FFFFFF000000000000000000BFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000000000
              00BFBFBF000000000000000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000000000BFBFBFBFBFBF
              BFBFBF000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBF000000000000000000BFBFBFBFBFBFBFBFBF00
              0000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBF7F7F7FFFFFFF7F7F7FBFBFBFBFBFBFBFBFBF7F7F7FFFFF
              FF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBF000000000000000000BFBFBFBFBFBFBFBFBF000000000000000000
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
              BFBFBFBFBFBFBFBFBFBF}
            HotTrackFont.Charset = DEFAULT_CHARSET
            HotTrackFont.Color = clWindowText
            HotTrackFont.Height = -11
            HotTrackFont.Name = 'MS Sans Serif'
            HotTrackFont.Style = []
            OnClick = JvSpeedButton1Click
          end
          object Label12: TLabel
            Left = 64
            Top = 11
            Width = 53
            Height = 13
            Caption = 'Data Inicial'
          end
          object Label13: TLabel
            Left = 240
            Top = 11
            Width = 48
            Height = 13
            Caption = 'Data Final'
          end
          object sbAlterarItens: TJvSpeedButton
            Left = 35
            Top = 5
            Width = 25
            Height = 25
            Hint = 'Alterar Colunas de Pedidos'
            Flat = True
            Glyph.Data = {
              A2070000424DA207000000000000360000002800000019000000190000000100
              1800000000006C070000C40E0000C40E00000000000000000000C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0
              C0C0000000000000000000000000000000000000000000000000000000000000
              000000000000000000000000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000FFFFFF
              FFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0
              C0C0C0C0C0C0000000FFFFFFFFFFFF0000FFFFFFFFFFFFFF0000FF0000FFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFF0000FF0000
              FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C00000
              00FFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FF00
              00FFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0
              C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFF0000FF0000FF0000FF0000FFFF
              FFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF
              000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0
              C0C0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FFFFFFFF
              FFFFFF0000FFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFF0000FF0000FF0000FF
              0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0
              C0C0C0C0C0C00000000000000000000000000000000000000000000000000000
              00000000000000000000000000000000000000C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFFFFFFFFFFFF
              FF000000FFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFF000000C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C00000
              00FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFF000000FFFFFFFF
              FFFFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0
              C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFF
              FFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C000}
            HotTrackFont.Charset = DEFAULT_CHARSET
            HotTrackFont.Color = clWindowText
            HotTrackFont.Height = -11
            HotTrackFont.Name = 'MS Sans Serif'
            HotTrackFont.Style = []
            OnClick = sbAlterarItensClick
          end
          object deDataInicial: TJvDateEdit
            Left = 128
            Top = 7
            Width = 105
            Height = 21
            TabOrder = 0
          end
          object deDataFinal: TJvDateEdit
            Left = 304
            Top = 7
            Width = 97
            Height = 21
            TabOrder = 1
          end
          object cbPesquisaMov: TComboBox
            Left = 409
            Top = 7
            Width = 128
            Height = 21
            Hint = 'Campo da Pesquisa'
            ItemHeight = 13
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            Items.Strings = (
              '')
          end
          object ePesquisaMov: TEdit
            Left = 544
            Top = 7
            Width = 129
            Height = 21
            Hint = 'Valor da Pesquisa'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 3
          end
        end
        object pMovimentos: TPanel
          Left = 0
          Top = 41
          Width = 577
          Height = 312
          BevelInner = bvLowered
          TabOrder = 1
          Visible = False
          object dbgMovEntrada: TDBGridEh
            Left = 2
            Top = 37
            Width = 298
            Height = 273
            Align = alLeft
            Color = clBtnFace
            DataSource = dsMovEntrada
            Flat = True
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            FooterColor = clWindow
            FooterFont.Charset = DEFAULT_CHARSET
            FooterFont.Color = clWindowText
            FooterFont.Height = -11
            FooterFont.Name = 'MS Sans Serif'
            FooterFont.Style = []
            ParentFont = False
            TabOrder = 0
            TitleFont.Charset = ANSI_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Arial'
            TitleFont.Style = [fsBold]
            Columns = <
              item
                Checkboxes = True
                EditButtons = <>
                FieldName = 'FLAG'
                Footers = <>
                KeyList.Strings = (
                  '1'
                  '0')
                Width = 21
              end
              item
                EditButtons = <>
                FieldName = 'CODTMV'
                Footers = <>
                ReadOnly = True
                Width = 46
              end
              item
                EditButtons = <>
                FieldName = 'DESCRICAO'
                Footers = <>
                ReadOnly = True
                Width = 186
              end>
          end
          object dbgSaida: TDBGridEh
            Left = 294
            Top = 37
            Width = 281
            Height = 273
            Align = alRight
            Color = clBtnFace
            DataSource = dsMovSaida
            Flat = True
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            FooterColor = clWindow
            FooterFont.Charset = DEFAULT_CHARSET
            FooterFont.Color = clWindowText
            FooterFont.Height = -11
            FooterFont.Name = 'MS Sans Serif'
            FooterFont.Style = []
            ParentFont = False
            TabOrder = 1
            TitleFont.Charset = ANSI_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'Arial'
            TitleFont.Style = [fsBold]
            Columns = <
              item
                Checkboxes = True
                EditButtons = <>
                FieldName = 'FLAG'
                Footers = <>
                KeyList.Strings = (
                  '1'
                  '0')
                Width = 22
              end
              item
                EditButtons = <>
                FieldName = 'CODTMV'
                Footers = <>
                ReadOnly = True
                Width = 44
              end
              item
                EditButtons = <>
                FieldName = 'DESCRICAO'
                Footers = <>
                ReadOnly = True
                Width = 205
              end>
          end
          object Pane: TPanel
            Left = 2
            Top = 2
            Width = 573
            Height = 35
            Align = alTop
            BevelInner = bvLowered
            TabOrder = 2
            object Label14: TLabel
              Left = 5
              Top = 3
              Width = 91
              Height = 29
              Caption = 'Entrada'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -24
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label15: TLabel
              Left = 285
              Top = 3
              Width = 68
              Height = 29
              Caption = 'Sa'#237'da'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -24
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object sbConfirmaMov: TJvSpeedButton
              Left = 536
              Top = 5
              Width = 25
              Height = 25
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                555555555555555555555555555555555555555555FF55555555555559055555
                55555555577FF5555555555599905555555555557777F5555555555599905555
                555555557777FF5555555559999905555555555777777F555555559999990555
                5555557777777FF5555557990599905555555777757777F55555790555599055
                55557775555777FF5555555555599905555555555557777F5555555555559905
                555555555555777FF5555555555559905555555555555777FF55555555555579
                05555555555555777FF5555555555557905555555555555777FF555555555555
                5990555555555555577755555555555555555555555555555555}
              HotTrackFont.Charset = DEFAULT_CHARSET
              HotTrackFont.Color = clWindowText
              HotTrackFont.Height = -11
              HotTrackFont.Name = 'MS Sans Serif'
              HotTrackFont.Style = []
              NumGlyphs = 2
              OnClick = sbConfirmaMovClick
            end
          end
        end
        object dbgMovimentosLC: TDBGridEh
          Tag = 92
          Left = 0
          Top = 35
          Width = 101
          Height = 116
          Align = alClient
          DataSource = dsMovimentos
          Flat = True
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          FooterColor = clWindow
          FooterFont.Charset = DEFAULT_CHARSET
          FooterFont.Color = clWindowText
          FooterFont.Height = -11
          FooterFont.Name = 'Arial'
          FooterFont.Style = []
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          PopupMenu = pmCadContatos
          SumList.Active = True
          TabOrder = 2
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Arial'
          TitleFont.Style = [fsBold]
          Columns = <
            item
              EditButtons = <>
              FieldName = 'CODTMV'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'IDMOV'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'DATAEMISSAO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'NUMEROMOV'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'NOME'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'NORDEM'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'VALORLIQUIDO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CIFOUFOB'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'VALORFRETE'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'VALORDESC'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'VALORDESP'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CODTRA'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'NOMETRA1'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CODTRA2'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'NOMETRA2'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CAMPOLIVRE1'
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
              FieldName = 'TOTAL_ITEM'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CODIGOPRD'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'DESC_PRODUTO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'DESC_ITEM'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'UNITARIO_DESC'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'TOTCOMDESC'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CODCFO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'NOMECLI'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'DATAENTREGA'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'SERIE'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CODFILIAL'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'NOMEFILIAL'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'DATAEXTRA1'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CAMPOLIVRE2'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CAMPOLIVRE'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'DATAEXTRA2'
              Footers = <>
            end>
        end
        object Panel12: TPanel
          Left = 0
          Top = -1
          Width = 101
          Height = 74
          Align = alBottom
          BevelInner = bvLowered
          TabOrder = 3
          object Label17: TLabel
            Left = 7
            Top = 9
            Width = 81
            Height = 13
            Caption = 'Valor do Frete'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label18: TLabel
            Left = 135
            Top = 9
            Width = 105
            Height = 13
            Caption = 'Vl. Total dos Itens'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label19: TLabel
            Left = 263
            Top = 9
            Width = 69
            Height = 13
            Caption = 'Vl. Total IPI'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label20: TLabel
            Left = 391
            Top = 9
            Width = 66
            Height = 13
            Caption = 'Quantidade'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lbMensagem: TLabel
            Left = 9
            Top = 53
            Width = 5
            Height = 13
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object veValorFrete: TJvValidateEdit
            Left = 7
            Top = 22
            Width = 121
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object veTotalItens: TJvValidateEdit
            Left = 135
            Top = 22
            Width = 121
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object veTotalIPI: TJvValidateEdit
            Left = 263
            Top = 22
            Width = 121
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
          object veQuantidade: TJvValidateEdit
            Left = 391
            Top = 22
            Width = 121
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
          object rbEmAberto: TRadioButton
            Left = 528
            Top = 24
            Width = 81
            Height = 17
            Caption = 'Em Aberto'
            TabOrder = 4
          end
          object rbFinalizado: TRadioButton
            Left = 608
            Top = 24
            Width = 72
            Height = 17
            Caption = 'Finalizado'
            TabOrder = 5
          end
          object rbTodos: TRadioButton
            Left = 685
            Top = 24
            Width = 75
            Height = 17
            Caption = 'Todos'
            Checked = True
            TabOrder = 6
            TabStop = True
          end
        end
      end
      object tsLancamentos: TTabSheet
        Caption = 'Lan'#231'amentos'
        object Panel13: TPanel
          Left = 0
          Top = 0
          Width = 101
          Height = 79
          Align = alTop
          BevelInner = bvRaised
          BevelOuter = bvLowered
          TabOrder = 0
          object Label16: TLabel
            Left = 6
            Top = 37
            Width = 150
            Height = 13
            Caption = 'Data do Cadastro ( 1'#186' Compra ):'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label21: TLabel
            Left = 162
            Top = 37
            Width = 112
            Height = 13
            Caption = 'Data da '#218'ltima Compra:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label22: TLabel
            Left = 293
            Top = 37
            Width = 113
            Height = 13
            Caption = 'Valor da '#218'ltima Compra:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label23: TLabel
            Left = 423
            Top = 37
            Width = 68
            Height = 13
            Caption = 'Maior Compra:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label24: TLabel
            Left = 550
            Top = 37
            Width = 153
            Height = 13
            Caption = 'Maior Acumulo: M'#234's/Ano - Valor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label25: TLabel
            Left = 714
            Top = 37
            Width = 53
            Height = 13
            Caption = 'Qtde Total:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lMesAno: TLabel
            Left = 553
            Top = 56
            Width = 5
            Height = 13
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lClienteLim: TLabel
            Left = 7
            Top = 12
            Width = 6
            Height = 20
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object edVlUltCompra: TJvValidateEdit
            Left = 293
            Top = 52
            Width = 121
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Enabled = False
            TabOrder = 2
          end
          object edMaiorCompra: TJvValidateEdit
            Left = 423
            Top = 52
            Width = 121
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Enabled = False
            TabOrder = 3
          end
          object edMaiorAcumulo: TJvValidateEdit
            Left = 622
            Top = 52
            Width = 83
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Enabled = False
            TabOrder = 4
          end
          object edQtdeTot: TJvValidateEdit
            Left = 714
            Top = 52
            Width = 121
            Height = 21
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Enabled = False
            TabOrder = 5
          end
          object edDataCadastro: TJvDateEdit
            Left = 6
            Top = 52
            Width = 147
            Height = 21
            Enabled = False
            TabOrder = 0
          end
          object edDataUltcompra: TJvDateEdit
            Left = 162
            Top = 52
            Width = 121
            Height = 21
            Enabled = False
            TabOrder = 1
          end
        end
        object rgFiltro: TRadioGroup
          Left = 0
          Top = 79
          Width = 101
          Height = 33
          Align = alTop
          Columns = 4
          ItemIndex = 2
          Items.Strings = (
            'Todos'
            'Em Aberto N'#227'o Vencido'
            'Em Aberto Vencido'
            'Baixados com Atraso')
          TabOrder = 1
          OnClick = rgFiltroClick
        end
        object dbgLancamentos: TDBGridEh
          Left = 0
          Top = 112
          Width = 101
          Height = 76
          Align = alClient
          Color = clBtnFace
          DataSource = dsFinanceiro
          Flat = True
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          FooterColor = clWindow
          FooterFont.Charset = DEFAULT_CHARSET
          FooterFont.Color = clWindowText
          FooterFont.Height = -11
          FooterFont.Name = 'MS Sans Serif'
          FooterFont.Style = []
          FooterRowCount = 1
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          SumList.Active = True
          TabOrder = 2
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clNavy
          TitleFont.Height = -11
          TitleFont.Name = 'Arial'
          TitleFont.Style = [fsBold]
          Columns = <
            item
              EditButtons = <>
              FieldName = 'NUMERODOCUMENTO'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
              Width = 82
            end
            item
              EditButtons = <>
              FieldName = 'DATAEMISSAO'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
              Width = 78
            end
            item
              EditButtons = <>
              FieldName = 'DATAVENCIMENTO'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
              Width = 74
            end
            item
              EditButtons = <>
              FieldName = 'VALORORIGINAL'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footer.ValueType = fvtSum
              Footers = <>
              Width = 85
            end
            item
              EditButtons = <>
              FieldName = 'VALORLIQ'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footer.ValueType = fvtSum
              Footers = <>
              Width = 90
            end
            item
              EditButtons = <>
              FieldName = 'DIAS'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
              Width = 58
            end
            item
              EditButtons = <>
              FieldName = 'DATABAIXA'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
              Width = 74
            end
            item
              EditButtons = <>
              FieldName = 'CODCXA'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'HISTORICO'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
              Width = 270
            end>
        end
        object GroupBox1: TGroupBox
          Left = 0
          Top = 36
          Width = 101
          Height = 37
          Align = alBottom
          Caption = ' Mensagem / Total'
          TabOrder = 3
          object lMensagem1: TLabel
            Left = 145
            Top = 16
            Width = 5
            Height = 13
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clRed
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object veTotal: TJvValidateEdit
            Left = 7
            Top = 14
            Width = 121
            Height = 14
            BorderStyle = bsNone
            Color = clBtnFace
            CriticalPoints.MaxValueIncluded = False
            CriticalPoints.MinValueIncluded = False
            DisplayFormat = dfFloat
            DecimalPlaces = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            ReadOnly = True
            TabOrder = 0
          end
        end
      end
      object tsCliente: TTabSheet
        Caption = 'Cliente'
        ImageIndex = 2
        object Label26: TLabel
          Left = 7
          Top = 36
          Width = 78
          Height = 13
          Caption = 'Limite de Cr'#233'dito'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label27: TLabel
          Left = 7
          Top = 103
          Width = 52
          Height = 13
          Caption = 'Mensagem'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object lNomeCliente: TLabel
          Left = 7
          Top = 10
          Width = 6
          Height = 20
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label28: TLabel
          Left = 271
          Top = 36
          Width = 94
          Height = 13
          Caption = 'Em aberto a Vencer'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label29: TLabel
          Left = 676
          Top = 36
          Width = 55
          Height = 13
          Caption = 'Saldo Geral'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label30: TLabel
          Left = 541
          Top = 36
          Width = 89
          Height = 13
          Caption = 'Pedidos em Aberto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label31: TLabel
          Left = 407
          Top = 36
          Width = 91
          Height = 13
          Caption = 'Em Aberto Vencido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label32: TLabel
          Left = 135
          Top = 36
          Width = 113
          Height = 13
          Caption = 'Consigna'#231#227'o em Aberto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object veLimiteCredito: TJvValidateEdit
          Left = 7
          Top = 51
          Width = 121
          Height = 21
          CriticalPoints.MaxValueIncluded = False
          CriticalPoints.MinValueIncluded = False
          DisplayFormat = dfFloat
          DecimalPlaces = 2
          TabOrder = 0
        end
        object cbBloqueado: TCheckBox
          Left = 7
          Top = 77
          Width = 97
          Height = 17
          Caption = 'Bloqueado'
          TabOrder = 1
        end
        object mMensagem: TMemo
          Left = 7
          Top = 120
          Width = 521
          Height = 169
          ScrollBars = ssVertical
          TabOrder = 2
        end
        object btAtualizaDados: TBitBtn
          Left = 8
          Top = 293
          Width = 137
          Height = 28
          Caption = ' Atualiza Dados'
          TabOrder = 3
          OnClick = btAtualizaDadosClick
          Glyph.Data = {
            EE050000424DEE05000000000000360400002800000011000000160000000100
            080000000000B801000000000000000000000001000000000000000000000000
            80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
            A6000020400000206000002080000020A0000020C0000020E000004000000040
            20000040400000406000004080000040A0000040C0000040E000006000000060
            20000060400000606000006080000060A0000060C0000060E000008000000080
            20000080400000806000008080000080A0000080C0000080E00000A0000000A0
            200000A0400000A0600000A0800000A0A00000A0C00000A0E00000C0000000C0
            200000C0400000C0600000C0800000C0A00000C0C00000C0E00000E0000000E0
            200000E0400000E0600000E0800000E0A00000E0C00000E0E000400000004000
            20004000400040006000400080004000A0004000C0004000E000402000004020
            20004020400040206000402080004020A0004020C0004020E000404000004040
            20004040400040406000404080004040A0004040C0004040E000406000004060
            20004060400040606000406080004060A0004060C0004060E000408000004080
            20004080400040806000408080004080A0004080C0004080E00040A0000040A0
            200040A0400040A0600040A0800040A0A00040A0C00040A0E00040C0000040C0
            200040C0400040C0600040C0800040C0A00040C0C00040C0E00040E0000040E0
            200040E0400040E0600040E0800040E0A00040E0C00040E0E000800000008000
            20008000400080006000800080008000A0008000C0008000E000802000008020
            20008020400080206000802080008020A0008020C0008020E000804000008040
            20008040400080406000804080008040A0008040C0008040E000806000008060
            20008060400080606000806080008060A0008060C0008060E000808000008080
            20008080400080806000808080008080A0008080C0008080E00080A0000080A0
            200080A0400080A0600080A0800080A0A00080A0C00080A0E00080C0000080C0
            200080C0400080C0600080C0800080C0A00080C0C00080C0E00080E0000080E0
            200080E0400080E0600080E0800080E0A00080E0C00080E0E000C0000000C000
            2000C0004000C0006000C0008000C000A000C000C000C000E000C0200000C020
            2000C0204000C0206000C0208000C020A000C020C000C020E000C0400000C040
            2000C0404000C0406000C0408000C040A000C040C000C040E000C0600000C060
            2000C0604000C0606000C0608000C060A000C060C000C060E000C0800000C080
            2000C0804000C0806000C0808000C080A000C080C000C080E000C0A00000C0A0
            2000C0A04000C0A06000C0A08000C0A0A000C0A0C000C0A0E000C0C00000C0C0
            2000C0C04000C0C06000C0C08000C0C0A000F0FBFF00A4A0A000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
            0000FFFFFFFFFFFFA4A4FFFFFFFFFFFFFFFFFF000000FFFFFFFFFF0000A4A4FF
            FFFFFFFFFFFFFF000000FFFFFFFFFF00FB00A4A4FFFFFFFFFFFFFF000000FFFF
            FFFFFF00FBFB00A4A4FFFFFFFFFFFF000000FFFFFF00000000FBFB00A4A4FFFF
            FFFFFF000000FFFFFF00FBFBFBFBFBFB00A4FFFFFFFFFF000000FFFFFFFF00FB
            FB00000000FFFFFFFFFFFF000000FFFFFFFF00FBFBFB00A4A4FFFFFFFFFFFF00
            0000FF0000000000FBFBFB00A4A4FFFFFFFFFF000000FF00FBFBFBFBFBFBFBFB
            00A4FFFFFFFFFF000000FFFF00FBFBFBFB00000000FFFFFFFFFFFF000000FFFF
            00FBFBFBFBFB00A4A4FFFFFFFFFFFF000000FFFFFF00FBFBFBFBFB00A4A4FFFF
            FFFFFF000000FFFFFF00FBFBFBFBFBFB00A4A4FFFFFFFF000000FFFFFFFF00FB
            FBFBFBFBFB00A4A4FFFFFF000000FFFFFFFF000000000000000000FFFFFFFF00
            0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000}
        end
        object veTotalEmAberto: TJvValidateEdit
          Left = 271
          Top = 51
          Width = 130
          Height = 21
          Color = clBtnFace
          CriticalPoints.MaxValueIncluded = False
          CriticalPoints.MinValueIncluded = False
          DisplayFormat = dfFloat
          DecimalPlaces = 2
          ReadOnly = True
          TabOrder = 4
        end
        object veTotalGeral: TJvValidateEdit
          Left = 676
          Top = 51
          Width = 108
          Height = 21
          Color = clBtnFace
          CriticalPoints.MaxValueIncluded = False
          CriticalPoints.MinValueIncluded = False
          DisplayFormat = dfFloat
          DecimalPlaces = 2
          ReadOnly = True
          TabOrder = 5
        end
        object vePedidosemAberto: TJvValidateEdit
          Left = 541
          Top = 51
          Width = 130
          Height = 21
          Color = clBtnFace
          CriticalPoints.MaxValueIncluded = False
          CriticalPoints.MinValueIncluded = False
          DisplayFormat = dfFloat
          DecimalPlaces = 2
          ReadOnly = True
          TabOrder = 6
        end
        object veEmAbertoVencido: TJvValidateEdit
          Left = 407
          Top = 51
          Width = 130
          Height = 21
          Color = clBtnFace
          CriticalPoints.MaxValueIncluded = False
          CriticalPoints.MinValueIncluded = False
          DisplayFormat = dfFloat
          DecimalPlaces = 2
          ReadOnly = True
          TabOrder = 7
        end
        object veConsignacaoAberto: TJvValidateEdit
          Left = 135
          Top = 51
          Width = 130
          Height = 21
          Color = clBtnFace
          CriticalPoints.MaxValueIncluded = False
          CriticalPoints.MinValueIncluded = False
          DisplayFormat = dfFloat
          DecimalPlaces = 2
          ReadOnly = True
          TabOrder = 8
        end
      end
      object tsDossie: TTabSheet
        Caption = 'Dossi'#234
        ImageIndex = 3
        object Panel14: TPanel
          Left = 0
          Top = 36
          Width = 101
          Height = 37
          Align = alBottom
          BevelInner = bvLowered
          TabOrder = 0
          object btAtualizaDossie: TBitBtn
            Left = 4
            Top = 5
            Width = 137
            Height = 28
            Caption = ' Atualiza Dados'
            TabOrder = 0
            OnClick = btAtualizaDossieClick
            Glyph.Data = {
              EE050000424DEE05000000000000360400002800000011000000160000000100
              080000000000B801000000000000000000000001000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
              A6000020400000206000002080000020A0000020C0000020E000004000000040
              20000040400000406000004080000040A0000040C0000040E000006000000060
              20000060400000606000006080000060A0000060C0000060E000008000000080
              20000080400000806000008080000080A0000080C0000080E00000A0000000A0
              200000A0400000A0600000A0800000A0A00000A0C00000A0E00000C0000000C0
              200000C0400000C0600000C0800000C0A00000C0C00000C0E00000E0000000E0
              200000E0400000E0600000E0800000E0A00000E0C00000E0E000400000004000
              20004000400040006000400080004000A0004000C0004000E000402000004020
              20004020400040206000402080004020A0004020C0004020E000404000004040
              20004040400040406000404080004040A0004040C0004040E000406000004060
              20004060400040606000406080004060A0004060C0004060E000408000004080
              20004080400040806000408080004080A0004080C0004080E00040A0000040A0
              200040A0400040A0600040A0800040A0A00040A0C00040A0E00040C0000040C0
              200040C0400040C0600040C0800040C0A00040C0C00040C0E00040E0000040E0
              200040E0400040E0600040E0800040E0A00040E0C00040E0E000800000008000
              20008000400080006000800080008000A0008000C0008000E000802000008020
              20008020400080206000802080008020A0008020C0008020E000804000008040
              20008040400080406000804080008040A0008040C0008040E000806000008060
              20008060400080606000806080008060A0008060C0008060E000808000008080
              20008080400080806000808080008080A0008080C0008080E00080A0000080A0
              200080A0400080A0600080A0800080A0A00080A0C00080A0E00080C0000080C0
              200080C0400080C0600080C0800080C0A00080C0C00080C0E00080E0000080E0
              200080E0400080E0600080E0800080E0A00080E0C00080E0E000C0000000C000
              2000C0004000C0006000C0008000C000A000C000C000C000E000C0200000C020
              2000C0204000C0206000C0208000C020A000C020C000C020E000C0400000C040
              2000C0404000C0406000C0408000C040A000C040C000C040E000C0600000C060
              2000C0604000C0606000C0608000C060A000C060C000C060E000C0800000C080
              2000C0804000C0806000C0808000C080A000C080C000C080E000C0A00000C0A0
              2000C0A04000C0A06000C0A08000C0A0A000C0A0C000C0A0E000C0C00000C0C0
              2000C0C04000C0C06000C0C08000C0C0A000F0FBFF00A4A0A000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
              0000FFFFFFFFFFFFA4A4FFFFFFFFFFFFFFFFFF000000FFFFFFFFFF0000A4A4FF
              FFFFFFFFFFFFFF000000FFFFFFFFFF00FB00A4A4FFFFFFFFFFFFFF000000FFFF
              FFFFFF00FBFB00A4A4FFFFFFFFFFFF000000FFFFFF00000000FBFB00A4A4FFFF
              FFFFFF000000FFFFFF00FBFBFBFBFBFB00A4FFFFFFFFFF000000FFFFFFFF00FB
              FB00000000FFFFFFFFFFFF000000FFFFFFFF00FBFBFB00A4A4FFFFFFFFFFFF00
              0000FF0000000000FBFBFB00A4A4FFFFFFFFFF000000FF00FBFBFBFBFBFBFBFB
              00A4FFFFFFFFFF000000FFFF00FBFBFBFB00000000FFFFFFFFFFFF000000FFFF
              00FBFBFBFBFB00A4A4FFFFFFFFFFFF000000FFFFFF00FBFBFBFBFB00A4A4FFFF
              FFFFFF000000FFFFFF00FBFBFBFBFBFB00A4A4FFFFFFFF000000FFFFFFFF00FB
              FBFBFBFBFB00A4A4FFFFFF000000FFFFFFFF000000000000000000FFFFFFFF00
              0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000}
          end
          object dbImprimirDossie: TBitBtn
            Left = 156
            Top = 5
            Width = 137
            Height = 28
            Caption = ' Imprimir Relat'#243'rio'
            TabOrder = 1
            OnClick = dbImprimirDossieClick
            Glyph.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFF0F0F0CBCBCB8B8B8B868686A7A7A7939393838383B9B9B9E4E4
              E4F6F6F6FFFFFFFFFFFFFFFFFFFFFFFFF8F8F8DEDEDE9494945F5F5F44444442
              4242544E4E817A7A4E4E4E555555737373AEAEAEE0E0E0FFFFFFFFFFFFF8F8F8
              BABABA636363A5A5A5F1F1F1B2B2B29E8B8BA68686B6B3B3E5E5E5B4B4B45757
              575050507A7A7AE9E9E9FFFFFFB7B7B79A9A9AEEEEEEF1F1F1E8E8E8ACACAC93
              93935F5F5F6D6D6D8C8C8CBCBCBCE9E9E9B1B1B1717171ECECECFFFFFFCBCBCB
              FAFAFAF2F2F2D8D8D89595957E7E7E979797B2B2B2A6A6A69494948E8E8E8989
              896464647A7A7AEDEDEDFFFFFFB5B5B5D8D8D8A0A0A09B9B9BC9C9C9ABABAB8D
              8D8D8080808383839F9F9FBFBFBF7AAA8A5757577C7C7CEDEDEDFFFFFF767676
              A6A6A6D9D9D9D8D8D8D8D8D8D8D8D8E0E0E0CFCFCFBEBEBE9D9D9D8989896784
              71565656828282EDEDEDFFFFFF9E9E9EE1E1E1D8D8D8D2D2D2C9C9C9D5D5D5CE
              CECEC2C2C2C0C0C0CCCCCCD4D4D4CCCCCC707070A5A5A5F3F3F3FFFFFFAEAEAE
              D5D5D5C2C2C2AAAAAAA5A5A5CFCFCFF0F0F0EDEDEDEAEAEAD9D9D9BFBFBFBEBE
              BE888888E4E4E4FFFFFFFFFFFFF5F5F5C6C6C6C9C9C9ECECECB2B2B2BABABAAE
              AEAEB6B6B6BDBDBDBDBDBDB3B3B3A7A7A7E9E9E9FFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFC3BBBBFFD4C5FFD2C7FBD7CEEFDCD5E5E1DFE7E7E7858585BFBFBFF6F6
              F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD5BFB8FFDCB8FFDCB8FFDCB8FF
              D6B3FFD4AF796260BCBCBCF8F8F8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FEFEFECAAAA1FFE5CBFFE5CBFFE5CBFFE5CBF9DDC4736666E3E3E3FFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECE9E9DFC3B7FFEDDCFFEDDCFFEDDCFF
              EDDCDAC1B5929292F0F0F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFE
              CDB9B8FFF7EEFFF7EEFFF7EEFFF7EEFFF7EEB0A19CCECECEFCFCFCFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFF8F5F5D8C5C4F5F1F0E6D8D7E6D8D7E6D8D7EA
              DFDEDFD8D8FCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          end
        end
        object mDossie: TJvRichEdit
          Left = 0
          Top = 0
          Width = 101
          Height = 36
          Align = alClient
          AutoSize = False
          TabOrder = 1
        end
      end
      object tsClientePorCNPJ: TTabSheet
        Caption = 'Cliente Por CNPJ'
        ImageIndex = 4
        object lClientePorCNPJ: TLabel
          Left = 7
          Top = 10
          Width = 6
          Height = 20
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object dbgClientePorCNPJ: TDBGridEh
          Left = 0
          Top = 176
          Width = 1045
          Height = 369
          Align = alBottom
          Color = clBtnFace
          DataSource = dsCliPorCNPJ
          Flat = True
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          FooterColor = clWindow
          FooterFont.Charset = DEFAULT_CHARSET
          FooterFont.Color = clWindowText
          FooterFont.Height = -11
          FooterFont.Name = 'MS Sans Serif'
          FooterFont.Style = []
          FooterRowCount = 1
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          SumList.Active = True
          TabOrder = 0
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Arial'
          TitleFont.Style = [fsBold]
          Columns = <
            item
              EditButtons = <>
              FieldName = 'CODCFO'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
              Width = 45
            end
            item
              EditButtons = <>
              FieldName = 'NOME'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
              Width = 197
            end
            item
              EditButtons = <>
              FieldName = 'LIMITECREDITO'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'VALORCONS'
              Footers = <>
              Width = 113
            end
            item
              EditButtons = <>
              FieldName = 'A_VENCER'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footer.ValueType = fvtSum
              Footers = <>
              Width = 100
            end
            item
              EditButtons = <>
              FieldName = 'VENCIDO'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footer.ValueType = fvtSum
              Footers = <>
              Width = 108
            end
            item
              EditButtons = <>
              FieldName = 'SALDO'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footer.ValueType = fvtSum
              Footers = <>
              Width = 106
            end>
        end
      end
      object tsGrupoCliFor: TTabSheet
        Caption = 'Grupo Cliente/Fornecedor'
        ImageIndex = 5
        object dbggrupos: TDBGridEh
          Left = 0
          Top = 32
          Width = 1045
          Height = 513
          Align = alClient
          Color = clBtnFace
          DataSource = dsGrupoCliente
          Flat = True
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          FooterColor = clWindow
          FooterFont.Charset = DEFAULT_CHARSET
          FooterFont.Color = clWindowText
          FooterFont.Height = -11
          FooterFont.Name = 'MS Sans Serif'
          FooterFont.Style = []
          FooterRowCount = 1
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          SumList.Active = True
          TabOrder = 0
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'Arial'
          TitleFont.Style = [fsBold]
          Columns = <
            item
              EditButtons = <>
              FieldName = 'CODCFO'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
              Width = 53
            end
            item
              EditButtons = <>
              FieldName = 'NOMEFANTASIA'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
              Width = 203
            end
            item
              EditButtons = <>
              FieldName = 'LIMITECREDITO'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footers = <>
              Width = 94
            end
            item
              EditButtons = <>
              FieldName = 'VALORCONS'
              Footers = <>
              Width = 110
            end
            item
              EditButtons = <>
              FieldName = 'AVENCER'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footer.ValueType = fvtSum
              Footers = <>
              Width = 110
            end
            item
              EditButtons = <>
              FieldName = 'VENCIDO'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footer.ValueType = fvtSum
              Footers = <>
              Width = 141
            end
            item
              EditButtons = <>
              FieldName = 'SALDOGERAL'
              Footer.Color = clBtnFace
              Footer.Font.Charset = ANSI_CHARSET
              Footer.Font.Color = clWindowText
              Footer.Font.Height = -11
              Footer.Font.Name = 'Arial'
              Footer.Font.Style = [fsBold]
              Footer.ValueType = fvtSum
              Footers = <>
              Width = 123
            end>
        end
        object Panel15: TPanel
          Left = 0
          Top = 0
          Width = 1045
          Height = 32
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 1
          object lGrupoCF: TLabel
            Left = 9
            Top = 6
            Width = 6
            Height = 20
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
      end
      object tsContato: TTabSheet
        Caption = 'Contatos'
        ImageIndex = 7
        object Panel16: TPanel
          Left = 0
          Top = 0
          Width = 1045
          Height = 34
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object lContatoPrincipal: TLabel
            Left = 33
            Top = 6
            Width = 6
            Height = 20
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object sbAlteraColunasContatos: TJvSpeedButton
            Left = 3
            Top = 4
            Width = 25
            Height = 25
            Hint = 'Alterar Colunas de Pedidos'
            Flat = True
            Glyph.Data = {
              A2070000424DA207000000000000360000002800000019000000190000000100
              1800000000006C070000C40E0000C40E00000000000000000000C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0
              C0C0000000000000000000000000000000000000000000000000000000000000
              000000000000000000000000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000FFFFFF
              FFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0
              C0C0C0C0C0C0000000FFFFFFFFFFFF0000FFFFFFFFFFFFFF0000FF0000FFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFF0000FF0000
              FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C00000
              00FFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FF00
              00FFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0
              C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFF0000FF0000FF0000FF0000FFFF
              FFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF
              000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0
              C0C0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FFFFFFFF
              FFFFFF0000FFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFF0000FF0000FF0000FF
              0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0
              C0C0C0C0C0C00000000000000000000000000000000000000000000000000000
              00000000000000000000000000000000000000C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFFFFFFFFFFFF
              FF000000FFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFF000000C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C00000
              00FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFF000000FFFFFFFF
              FFFFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0
              C0C0C0C0C0C0C0C0C0C0000000FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFF
              FFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C000000000000000000000
              0000000000000000000000000000000000000000000000000000000000000000
              000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
              C0C0C0C0C000}
            HotTrackFont.Charset = DEFAULT_CHARSET
            HotTrackFont.Color = clWindowText
            HotTrackFont.Height = -11
            HotTrackFont.Name = 'MS Sans Serif'
            HotTrackFont.Style = []
            OnClick = sbAlteraColunasContatosClick
          end
        end
        object dbgContatos: TDBGridEh
          Tag = 93
          Left = 0
          Top = 34
          Width = 1045
          Height = 511
          Align = alClient
          Color = clBtnFace
          DataSource = dsContato
          Flat = True
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          FooterColor = clWindow
          FooterFont.Charset = DEFAULT_CHARSET
          FooterFont.Color = clWindowText
          FooterFont.Height = -11
          FooterFont.Name = 'MS Sans Serif'
          FooterFont.Style = []
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          PopupMenu = pmCadastro
          SumList.Active = True
          TabOrder = 1
          TitleFont.Charset = ANSI_CHARSET
          TitleFont.Color = clNavy
          TitleFont.Height = -11
          TitleFont.Name = 'Arial'
          TitleFont.Style = [fsBold]
          Columns = <
            item
              EditButtons = <>
              FieldName = 'CODCOLIGADA'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CODCFO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'IDCONTATO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'NOME'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'EMAIL'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'TELEFONE'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'RAMAL'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'FAX'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'FUNCAO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'OBSERVACAO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CODUSUARIO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'RUA'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'NUMERO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'COMPLEMENTO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'BAIRRO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CIDADE'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CODETD'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CEP'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'PAIS'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'USUARIOALTERACAO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'DATAALTERACAO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'ATIVO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'DATANASCIMENTO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'DEFAUTPARAEMAIL'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CODAPLIC'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'CODMUNICIPIO'
              Footers = <>
            end
            item
              EditButtons = <>
              FieldName = 'LOCALIDADE'
              Footers = <>
            end>
        end
      end
    end
  end
  object pClientes: TPanel
    Left = 88
    Top = 312
    Width = 561
    Height = 177
    TabOrder = 7
    Visible = False
    object Panel17: TPanel
      Left = 1
      Top = 1
      Width = 559
      Height = 34
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 0
      object sbFiltraCliente: TJvSpeedButton
        Left = 512
        Top = 5
        Width = 25
        Height = 25
        Flat = True
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FF
          FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF00000000C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FF
          FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0000000000000000000FFFF00FFFF00000000C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000C0C0C0C0C0C0000000FF
          FF00FFFF00000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0000000C0C0C0000000FFFF00FFFF00C0C0C0808000000000C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000000000FFFF00FFFF00C0
          C0C0FFFF00C0C0C0808000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0000000FFFF00FFFF00C0C0C0FFFF00C0C0C0808000C0C0C08080000000
          00C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0000000FFFF00FFFF00FFFF00FFFF00C0
          C0C0808000C0C0C0808000C0C0C0808000000000C0C0C0C0C0C0C0C0C0000000
          FFFF00FFFF00FFFF00FFFF00C0C0C0808000C0C0C0808000C0C0C0808000C0C0
          C0808000000000C0C0C0000000FFFF00FFFF0000000000000000000000000000
          0000000000000000000000000000000000C0C0C0808000000000000000000000
          000000C0C0C0C0C0C0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FF000000000000000000000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000C0C0C0000000
          000000C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0FFFFFFFFFF
          FF000000000000C0C0C0C0C0C0C0C0C0C0C0C000000000000000000000000000
          0000000000000000000000000000000000C0C0C0C0C0C0C0C0C0}
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -11
        HotTrackFont.Name = 'MS Sans Serif'
        HotTrackFont.Style = []
        OnClick = sbFiltraClienteClick
      end
      object cbPesquisa: TComboBox
        Left = 8
        Top = 7
        Width = 145
        Height = 21
        ItemHeight = 13
        TabOrder = 1
        TabStop = False
        Text = 'Nome/Nome Fantasia'
        OnChange = cbPesquisaChange
        Items.Strings = (
          'Nome/Nome Fantasia'
          'Cidade'
          'CNPJ/CPF'
          'U.F.'
          'C'#243'digo'
          'Telefone')
      end
      object Edit1: TEdit
        Left = 160
        Top = 7
        Width = 345
        Height = 21
        TabOrder = 0
        OnChange = Edit1Change
      end
    end
    object dbgClientes: TDBGridEh
      Left = 1
      Top = 35
      Width = 559
      Height = 141
      Align = alClient
      Color = clBtnFace
      DataSource = dsCliente
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      TabOrder = 1
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = [fsBold]
      OnDblClick = dbgClientesDblClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'CODCFO'
          Footers = <>
          Width = 82
        end
        item
          EditButtons = <>
          FieldName = 'NOME'
          Footers = <>
          Width = 228
        end
        item
          EditButtons = <>
          FieldName = 'NOMEFANTASIA'
          Footers = <>
          Width = 184
        end
        item
          EditButtons = <>
          FieldName = 'CIDADE'
          Footers = <>
          Width = 142
        end
        item
          EditButtons = <>
          FieldName = 'CODETD'
          Footers = <>
          Width = 22
        end
        item
          EditButtons = <>
          FieldName = 'CGCCFO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'TELEFONE'
          Footers = <>
        end>
    end
  end
  object pCadContatos: TPanel
    Left = 248
    Top = 24
    Width = 313
    Height = 305
    BevelInner = bvLowered
    TabOrder = 9
    Visible = False
    object dbgCadContatos: TDBGridEh
      Tag = 95
      Left = 2
      Top = 127
      Width = 309
      Height = 258
      Align = alClient
      Color = clBtnFace
      DataSource = dsCadContatoDados
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      PopupMenu = pmCadContatos
      TabOrder = 0
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = [fsBold]
      Columns = <
        item
          EditButtons = <>
          FieldName = 'IDCONTATO'
          Footers = <>
          Width = 40
        end
        item
          EditButtons = <>
          FieldName = 'NOME'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'EMAIL'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'TELEFONE'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'RAMAL'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'FAX'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'FUNCAO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'OBSERVACAO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'RUA'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'NUMERO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'COMPLEMENTO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'BAIRRO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'CIDADE'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'CODETD'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'CEP'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'PAIS'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'USUARIOALTERACAO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'DATAALTERACAO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'ATIVO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'DATANASCIMENTO'
          Footers = <>
        end>
    end
    object Panel18: TPanel
      Left = 2
      Top = 2
      Width = 309
      Height = 125
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 1
      object Label39: TLabel
        Left = 7
        Top = 9
        Width = 91
        Height = 13
        Caption = 'C'#243'digo Cli/For: '
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object DBText1: TDBText
        Left = 121
        Top = 9
        Width = 57
        Height = 14
        AutoSize = True
        DataField = 'CODCFO'
        DataSource = dsClienteCadContato
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label40: TLabel
        Left = 7
        Top = 27
        Width = 93
        Height = 13
        Caption = 'Nome Fantasia: '
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object DBText2: TDBText
        Left = 121
        Top = 27
        Width = 57
        Height = 14
        AutoSize = True
        DataField = 'NOMEFANTASIA'
        DataSource = dsClienteCadContato
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label41: TLabel
        Left = 7
        Top = 45
        Width = 42
        Height = 13
        Caption = 'Nome: '
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object DBText3: TDBText
        Left = 121
        Top = 43
        Width = 57
        Height = 14
        AutoSize = True
        DataField = 'NOME'
        DataSource = dsClienteCadContato
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label42: TLabel
        Left = 387
        Top = 62
        Width = 113
        Height = 13
        Caption = 'Inscri'#231#227'o Estadual: '
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object DBText4: TDBText
        Left = 500
        Top = 61
        Width = 57
        Height = 14
        AutoSize = True
        DataField = 'INSCRESTADUAL'
        DataSource = dsClienteCadContato
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label43: TLabel
        Left = 7
        Top = 62
        Width = 91
        Height = 13
        Caption = 'CNPJ/CPF/CEI: '
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object DBText5: TDBText
        Left = 121
        Top = 61
        Width = 57
        Height = 14
        AutoSize = True
        DataField = 'CGCCFO'
        DataSource = dsClienteCadContato
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label44: TLabel
        Left = 7
        Top = 81
        Width = 114
        Height = 13
        Caption = 'Endere'#231'o Principal: '
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object DBText6: TDBText
        Left = 121
        Top = 80
        Width = 57
        Height = 14
        AutoSize = True
        DataField = 'RUA'
        DataSource = dsClienteCadContato
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label46: TLabel
        Left = 535
        Top = 80
        Width = 83
        Height = 13
        Caption = 'Clidade / U.F.:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object DBText7: TDBText
        Left = 625
        Top = 79
        Width = 57
        Height = 14
        AutoSize = True
        DataField = 'CIDADE'
        DataSource = dsClienteCadContato
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label52: TLabel
        Left = 7
        Top = 100
        Width = 102
        Height = 13
        Caption = 'Contato Principal:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object DBText8: TDBText
        Left = 121
        Top = 99
        Width = 57
        Height = 14
        AutoSize = True
        DataField = 'CONTATO'
        DataSource = dsClienteCadContato
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label33: TLabel
        Left = 390
        Top = 100
        Width = 39
        Height = 13
        Caption = 'E-Mail:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object DBText9: TDBText
        Left = 432
        Top = 99
        Width = 57
        Height = 14
        AutoSize = True
        DataField = 'EMAIL'
        DataSource = dsClienteCadContato
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object sbCadContatoFiltra: TJvSpeedButton
        Left = 440
        Top = 6
        Width = 119
        Height = 25
        Caption = ' Atualizar Dados'
        Flat = True
        Glyph.Data = {
          A6020000424DA6020000000000003600000028000000100000000D0000000100
          18000000000070020000C40E0000C40E00000000000000000000C0C0C0000080
          0000FF0000FF0000FFC0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C00000800000FF0000FFC0C0C0C0C0C00000FFC0C0C0C0
          C0C0C0C0C00000FF0000800000FF0000800000FF000080C0C0C00000800000FF
          C0C0C0C0C0C0C0C0C0C0C0C00000FFC0C0C0C0C0C00000FF0000FF0000800000
          FF000080C0C0C0C0C0C00000800000FFC0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C00000FF0000FF0000FF000080C0C0C0C0C0C0C0C0C00000800000FF
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C00000FF0000FF0000FF0000
          FF000080C0C0C0C0C0C00000800000FFC0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C0C00000FF0000FFC0C0C0C0C0C00000FF000080C0C0C0C0C0C0000080
          0000FFC0C0C0C0C0C0C0C0C00000FFC0C0C0C0C0C00000FFC0C0C0C0C0C0C0C0
          C00000FF000080C0C0C0C0C0C00000800000FFC0C0C0C0C0C00000FF0000FFC0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C00000FF000080C0C0C0C0C0C0
          0000800000FF0000FF0000FF0000FFC0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
          C0C0C0C00000FF000080C0C0C0C0C0C0C0C0C00000800000FF0000FF0000FFC0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C00000FF000080C0C0C0C0C0C0
          0000800000FF0000800000FF0000FFC0C0C0C0C0C00000FFC0C0C0C0C0C0C0C0
          C0C0C0C00000FF000080C0C0C00000800000FF0000800000FF0000800000FFC0
          C0C0C0C0C0C0C0C00000FFC0C0C0C0C0C00000FF0000FF000080C0C0C0C0C0C0
          C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C00000FF0000
          FF0000FF000080C0C0C0}
        HotTrackFont.Charset = DEFAULT_CHARSET
        HotTrackFont.Color = clWindowText
        HotTrackFont.Height = -11
        HotTrackFont.Name = 'MS Sans Serif'
        HotTrackFont.Style = []
        Layout = blGlyphLeft
        Visible = False
        OnClick = sbCadContatoFiltraClick
      end
      object Label49: TLabel
        Left = 695
        Top = 57
        Width = 54
        Height = 13
        Caption = 'Telefone:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object DBText10: TDBText
        Left = 757
        Top = 57
        Width = 66
        Height = 14
        AutoSize = True
        DataField = 'TELEFONE'
        DataSource = dsClienteCadContato
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object pcCadContato: TPageControl
      Left = 2
      Top = 73
      Width = 309
      Height = 230
      ActivePage = tsIdentificacao
      Align = alBottom
      TabOrder = 2
      Visible = False
      object tsIdentificacao: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object Label34: TLabel
          Left = 4
          Top = 1
          Width = 28
          Height = 13
          Caption = 'Nome'
          FocusControl = DBEdit1
        end
        object Label35: TLabel
          Left = 260
          Top = 1
          Width = 29
          Height = 13
          Caption = 'E-Mail'
          FocusControl = DBEdit2
        end
        object Label36: TLabel
          Left = 716
          Top = 1
          Width = 42
          Height = 13
          Caption = 'Telefone'
          FocusControl = DBEdit3
        end
        object Label37: TLabel
          Left = 4
          Top = 42
          Width = 30
          Height = 13
          Caption = 'Ramal'
          FocusControl = DBEdit4
        end
        object Label38: TLabel
          Left = 96
          Top = 42
          Width = 17
          Height = 13
          Caption = 'Fax'
          FocusControl = DBEdit5
        end
        object Label45: TLabel
          Left = 304
          Top = 42
          Width = 36
          Height = 13
          Caption = 'Fun'#231#227'o'
          FocusControl = DBEdit6
        end
        object Label47: TLabel
          Left = 600
          Top = 42
          Width = 58
          Height = 13
          Caption = 'Observa'#231#227'o'
          FocusControl = DBEdit7
        end
        object Label48: TLabel
          Left = 4
          Top = 82
          Width = 20
          Height = 13
          Caption = 'Rua'
          FocusControl = DBEdit8
        end
        object Label50: TLabel
          Left = 280
          Top = 82
          Width = 37
          Height = 13
          Caption = 'N'#250'mero'
          FocusControl = DBEdit9
        end
        object Label51: TLabel
          Left = 392
          Top = 82
          Width = 64
          Height = 13
          Caption = 'Complemento'
          FocusControl = DBEdit10
        end
        object Label53: TLabel
          Left = 656
          Top = 82
          Width = 27
          Height = 13
          Caption = 'Bairro'
          FocusControl = DBEdit11
        end
        object Label54: TLabel
          Left = 4
          Top = 120
          Width = 33
          Height = 13
          Caption = 'Cidade'
        end
        object Label55: TLabel
          Left = 296
          Top = 120
          Width = 20
          Height = 13
          Caption = 'U.F.'
          FocusControl = DBEdit12
        end
        object Label56: TLabel
          Left = 344
          Top = 120
          Width = 21
          Height = 13
          Caption = 'CEP'
          FocusControl = DBEdit13
        end
        object Label57: TLabel
          Left = 472
          Top = 120
          Width = 22
          Height = 13
          Caption = 'Pa'#237's'
        end
        object Label58: TLabel
          Left = 64
          Top = 160
          Width = 73
          Height = 13
          Caption = 'Dt. Nascimento'
        end
        object DBEdit1: TDBEdit
          Left = 4
          Top = 17
          Width = 249
          Height = 21
          DataField = 'NOME'
          DataSource = dsCadContatoDados
          TabOrder = 0
        end
        object DBEdit2: TDBEdit
          Left = 260
          Top = 17
          Width = 452
          Height = 21
          DataField = 'EMAIL'
          DataSource = dsCadContatoDados
          TabOrder = 1
        end
        object DBEdit3: TDBEdit
          Left = 716
          Top = 17
          Width = 173
          Height = 21
          DataField = 'TELEFONE'
          DataSource = dsCadContatoDados
          TabOrder = 2
        end
        object DBEdit4: TDBEdit
          Left = 4
          Top = 58
          Width = 82
          Height = 21
          DataField = 'RAMAL'
          DataSource = dsCadContatoDados
          TabOrder = 3
        end
        object DBEdit5: TDBEdit
          Left = 96
          Top = 58
          Width = 199
          Height = 21
          DataField = 'FAX'
          DataSource = dsCadContatoDados
          TabOrder = 4
        end
        object DBEdit6: TDBEdit
          Left = 304
          Top = 58
          Width = 289
          Height = 21
          DataField = 'FUNCAO'
          DataSource = dsCadContatoDados
          TabOrder = 5
        end
        object DBEdit7: TDBEdit
          Left = 600
          Top = 58
          Width = 289
          Height = 21
          DataField = 'OBSERVACAO'
          DataSource = dsCadContatoDados
          TabOrder = 6
        end
        object DBEdit8: TDBEdit
          Left = 4
          Top = 98
          Width = 265
          Height = 21
          DataField = 'RUA'
          DataSource = dsCadContatoDados
          TabOrder = 7
        end
        object DBEdit9: TDBEdit
          Left = 280
          Top = 98
          Width = 108
          Height = 21
          DataField = 'NUMERO'
          DataSource = dsCadContatoDados
          TabOrder = 8
        end
        object DBEdit10: TDBEdit
          Left = 392
          Top = 98
          Width = 257
          Height = 21
          DataField = 'COMPLEMENTO'
          DataSource = dsCadContatoDados
          TabOrder = 9
        end
        object DBEdit11: TDBEdit
          Left = 656
          Top = 98
          Width = 233
          Height = 21
          DataField = 'BAIRRO'
          DataSource = dsCadContatoDados
          TabOrder = 10
        end
        object DBEdit12: TDBEdit
          Left = 296
          Top = 136
          Width = 41
          Height = 21
          Color = clBtnFace
          DataField = 'CODETD'
          DataSource = dsCadContatoDados
          ReadOnly = True
          TabOrder = 11
        end
        object DBEdit13: TDBEdit
          Left = 344
          Top = 136
          Width = 121
          Height = 21
          DataField = 'CEP'
          DataSource = dsCadContatoDados
          TabOrder = 12
        end
        object btSalvarCadContatos: TBitBtn
          Left = 192
          Top = 170
          Width = 75
          Height = 25
          Caption = 'Sa&lvar'
          TabOrder = 13
          OnClick = btSalvarCadContatosClick
          Glyph.Data = {
            76010000424D7601000000000000760000002800000020000000100000000100
            04000000000000010000120B0000120B00001000000000000000000000000000
            800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
            555555555555555555555555555555555555555555FF55555555555559055555
            55555555577FF5555555555599905555555555557777F5555555555599905555
            555555557777FF5555555559999905555555555777777F555555559999990555
            5555557777777FF5555557990599905555555777757777F55555790555599055
            55557775555777FF5555555555599905555555555557777F5555555555559905
            555555555555777FF5555555555559905555555555555777FF55555555555579
            05555555555555777FF5555555555557905555555555555777FF555555555555
            5990555555555555577755555555555555555555555555555555}
          NumGlyphs = 2
        end
        object btCancelarCadContatos: TBitBtn
          Left = 296
          Top = 170
          Width = 75
          Height = 25
          Caption = 'Calcela&r'
          TabOrder = 14
          OnClick = btCancelarCadContatosClick
          Glyph.Data = {
            E6010000424DE60100000000000036000000280000000B0000000C0000000100
            180000000000B0010000C40E0000C40E00000000000000000000FFFFFF000000
            000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF0000000000
            00000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF00
            0000FFFFFF000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF
            FFFFFF000000FFFFFFFFFFFF000000000000000000FFFFFFFFFFFF0000000000
            00FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFF000000000000000000FFFFFF00
            0000FFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFF000000000000
            000000000000FFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FF000000000000FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFF
            FFFF000000000000000000000000FFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF
            000000000000000000000000FFFFFF000000000000FFFFFFFFFFFF0000000000
            00000000000000000000000000FFFFFFFFFFFFFFFFFF000000000000FFFFFF00
            0000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFF000000}
        end
        object dbAtivo: TDBCheckBox
          Left = 4
          Top = 178
          Width = 49
          Height = 17
          Caption = 'Ativo'
          DataField = 'ATIVO'
          DataSource = dsCadContatoDados
          TabOrder = 15
          ValueChecked = '1'
          ValueUnchecked = '0'
        end
        object dbDataNascimento: TJvDBDateEdit
          Left = 64
          Top = 174
          Width = 121
          Height = 21
          DataField = 'DATANASCIMENTO'
          DataSource = dsCadContatoDados
          TabOrder = 16
        end
        object lcbCodCidade: TJvDBLookupCombo
          Left = 4
          Top = 136
          Width = 285
          Height = 21
          DataField = 'CIDADE'
          DataSource = dsCadContatoDados
          LookupField = 'NOMEMUNICIPIO'
          LookupDisplay = 'NOMEMUNICIPIO'
          LookupSource = dsCidade
          TabOrder = 17
          OnChange = lcbCodCidadeChange
        end
        object lcbPais: TJvDBLookupCombo
          Left = 472
          Top = 136
          Width = 418
          Height = 21
          DataField = 'PAIS'
          DataSource = dsCadContatoDados
          LookupField = 'DESCRICAO'
          LookupDisplay = 'DESCRICAO'
          LookupSource = dsPais
          TabOrder = 18
        end
      end
    end
  end
  object pBotoes: TAdvDockPanel
    Left = 0
    Top = 609
    Width = 1158
    Height = 47
    Align = daBottom
    MinimumSize = 3
    LockHeight = False
    Persistence.Location = plRegistry
    Persistence.Enabled = False
    ToolBarStyler = fMain.AdvToolBarOfficeStyler1
    UseRunTimeHeight = False
    Version = '3.1.9.0'
    object AdvToolBar1: TAdvToolBar
      Left = 4
      Top = 1
      Width = 482
      Height = 32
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
      object btOK: TAdvGlowButton
        Left = 2
        Top = 2
        Width = 103
        Height = 28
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
        Left = 105
        Top = 2
        Width = 102
        Height = 28
        Caption = '&Sair'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        Picture.Data = {
          424D620300000000000042000000280000001400000014000000010010000300
          000020030000120B0000120B00000000000000000000007C0000E00300001F00
          0000FF7FFF7FFF7F967FBB7BDD7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F
          997B967FFF7FFF7FFF7FFF7FFF7FFF7F0C7B8D6AEF76767FDE7FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7FAB724E7BFF7FFF7FFF7FFF7FFF7FFF7F0C7B8D6ACC76C67E
          EC7E777FFE7FFF7FFF7FFF7FFF7FFF7F8A724E7BFF7FFF7FFF7FFF7FFF7FFF7F
          0C7B6F5EEF76C17EC17EC57E0E7FDD7FFF7FFF7FFF7FFF7FAA724F7BFF7FFF7F
          FF7FFF7FFF7FFF7F2C7B715A1273E27EC07EC07EE77EBB7FFF7FFF7FFF7FFF7F
          8B724F7BFF7FFF7FFF7FFF7FFF7FFF7F2C7B6F5E1077E27EE07EE07EE87EDC7F
          FF7FFF7FFF7FFF7FAB6E4F7BFF7FFF7FFF7FFF7FFF7FFF7F2C7B8D66EE76037F
          E07EE07E087FDC7FFF7FFF7FFF7FFF7F8B6E4F7BFF7FFF7FFF7FFF7FFF7FFF7F
          4C7B8E660F77237F007F007F097FDC7FFF7FFF7FFF7FFF7F8B6E4F7BFF7FFF7F
          FF7FFF7FFF7FFF7F4C7B8E661077237F007F007F297FDC7FFF7FFF7FFF7FFF7F
          8B6E4F7BFF7FFF7FFF7FFF7FFF7FFF7F4C7B6E623077437F207F007F0977BC77
          FF7FFF7FFF7FFF7F8B6A4F7BFF7FFF7FFF7FFF7FFF7FFF7F6C7B6E623177437F
          207F207FEB6EBA4ADF77FF7FFF7FFF7F8B6A4F7BFF7FFF7FFF7FFF7FFF7FFF7F
          6C7B6E623177647F407F207F4A7F9C6BDF6FDF6FDF6FDF6FAC6A4F7BFF7FFF7F
          FF7FFF7FFF7FFF7F6C7B705A5473637F407F207F4B7FBD6FBF67BF6BBF6B9F6B
          8C6A6F7BFF7FFF7FFF7FFF7FFF7FFF7F6C7B71527673637F407F407F6B7F9D6B
          7F637F679F677F678C666F7BFF7FFF7FFF7FFF7FFF7FFF7F8C7B50567573647F
          607F407F6C7F7E675F5F5F5F5F5F5F5F8C666F7BFF7FFF7FFF7FFF7FFF7FFF7F
          8C7B4E5A5373847F607F407F6C7F5E633F5B3F5B3F5B3F5B8C666F7BFF7FFF7F
          FF7FFF7FFF7FFF7F8C7B4E5A5373A67F837F637F8E7F3E5FFF56FF56FF56FF56
          8D626F7BFF7FFF7FFF7FFF7FFF7FFF7F8C7B2F56196B5673567357737973DE5A
          BF52BF52BF52BF526D626F7BFF7FFF7FFF7FFF7FFF7FFF7F8C7B6562685E695E
          695E69626962696289628962696269628666707BFF7FFF7FFF7FFF7FFF7FFF7F
          D87FD47FD57FD57FD57FD57FD57FD57FB57FB57FB57FB57FB47FD97FFF7FFF7F
          FF7F}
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
      object sbAtualizaAnalise: TAdvGlowButton
        Left = 207
        Top = 2
        Width = 50
        Height = 28
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        Picture.Data = {
          424D360900000000000036000000280000001800000018000000010020000000
          00000009000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FAFAFA00DCDCDC00CBCBCB00D6D6D600EDEDED00FCFCFC00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00F9F9F9007499760024922D0023932E0037823D00677B6700B1B1B100E5E5
          E500FEFEFE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F8F8
          F80068966A000EB7210017BE2D001EC4370026CD42002ACC47002E963D006C7A
          6C00C4C4C400F8F8F800FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F2F2F2005C8E
          5C000EB6200014BA27001CC2350025C940002DCF4B0034D655003CDE620038CF
          580046754B00ADADAD00F1F1F100FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7F7005B97620053ED
          810057F388004FEC7A0040DF660030D2500032D453003ADC600043E169004AE8
          740052EE7E003A844500ADADAD00FBFBFB00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007FA984005FF6900059F4
          8A0045D76A0043DB6A0048E971004DEA77004EEA790042E1690049E7730052EE
          7F0059F4890054E98200A6B1A600FDFDFD00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0050CB6F0057F086003BC2
          5B0055E58100327435006E96720039B74C002FD350004EEB780055F0830059F4
          8A0058EE87007E9E8100DEDEDE00EEEEEE00F9F9F900FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004DDA730041CE640061F8
          93005FF892003ABC570081868100E4E6E4007BAA7E0017B72B003DDE610059EF
          8A0081A08400638D64003D783E00627A620093989300B8B8B800D3D3D300ECEC
          EC00F8F8F800FFFFFF00FFFFFF00FFFFFF00FFFFFF0048C9660039C858005DF5
          8F005BF28A0058F187002E7F3700AAAAAA00F9F9F90096B29600109B1A0081A7
          8700A0B3A00024BF3C0009B51A000DB21E000DA21B00188A2100357639005C77
          5D008D938D00C1C1C100F9F9F900FFFFFF00FFFFFF0061B86D003AD15C004DDD
          760056ED840052E97E0047DB6E00406F4200A1A3A1003991420035793A00CDCD
          CD003A953C003BD65D000BB41B0011B9250014BB290018C02E001CC434001DC0
          35001AB12E00587C5900F0F0F000FFFFFF00FFFFFF00B3CBB4003BDB5F0030B5
          490053EC81004EE3760049DF700035C252003C9B510039CF5900259E3400AAAA
          AA0055A35A0043DB680012B9260013BA280018BE2E001AC032001EC3390023C8
          3E001FBA370090A09000FDFDFD00FFFFFF00FFFFFF00FFFFFF0047B0530023BB
          3C0043D2670049DF700044D969003FD3600039CF570034C64F0025B139007B87
          7B0085A7860049DD6F0022C73D0017BD2D001AC132001FC4390022C63D0028CE
          4500267C2D00BFBFBF00FDFDFD00FFFFFF00FFFFFF00FFFFFF00D4DCD40024BC
          3A0017A6290042D465003FD360003ACD580034C54F002EC0460027B93B004F72
          5100B5C1B50042D1650037D759001AC031001FC4380023C63E0026CB44002CCF
          4A0023B23A0063746300DCDCDC00FFFFFF00FFFFFF00FFFFFF00FFFFFF0097B7
          98000EAE1F0023A937003ACE590034C74E002DC0460028B83C0022B535002C78
          3100C8CAC8003FB958004CEA77001CC2340021C63C0026C942002CCE4A002FD1
          510036D95A00239A340091939100F4F4F400FFFFFF00FFFFFF00FBFBFB006B97
          6D001B9E29003BCF590034C74F002DBF460029B83D0022B134001CAC2A001588
          1D00B0B0B00056AC610060F993001EC438003EDE630046E46F002ED04D0035D6
          570038D95E003FE065003E734200CDCDCD00FFFFFF00FFFFFF009DBD9D0009B3
          1B001EA731002BB642002BBB420028BA3C0021B333001BAB2A0015A420000C94
          1200858E850082A7840066FF9D0049E7730023AE390018C02F0047E5700038D8
          5C003DDE650044E46C002FB2480094979400F7F7F700FFFFFF00D4E2D40054AC
          590028AE370021BB3A002ABF450029B640001DA52E0011991B000B9510000795
          0B00768C7800809A800033C55000118B1C005C745C0015971F0036DA5A0045E4
          6E0042E16A0049E673004BE7750052745400E3E3E300FFFFFF00FFFFFF00FFFF
          FF00FDFDFD00D3DBD3009CC99E0069BB73004BC666004BDD74003BBD58006091
          630089A389003FC5610041CC6A004AE08200289E4500336A33001EBA350051EE
          7E0047E571004DEB790056F3850032803900D3D3D300FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DFE5DF00E3E7E300A5B5
          A50037B7550058F291004BE1820040D3780036CB700020A94700118D1E0043E4
          6B0055F0830052EE81005DFB9000358D4000DCDCDC00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBFBFB002BA5
          3A00119D21003CC96A0041D77A0035C96E0029BB59001BAB3C000B9019003BD2
          5D005BF58B0057F288005DF68E005B895D00F5F5F500FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0087AE
          880008A717000B9E170021A5450028BB5A001AAB3C00109E2200028B090038C8
          58005CF78E0061FC950039A34B00D9DAD900FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00A3BFA3001AA6290022C23B00159726000A8D1900028A0900017C03004ADE
          730062FA950042A45300D3D5D300FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00DBE1DB004DA4540030CB4F0040DC66003FD161004DE3770062FC
          95003C9A4800DADBDA00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00C5CFC5006AAF6E004BB25C0047B65D0066A6
          6B00E4E5E400FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        TabOrder = 2
        OnClick = sbAtualizaAnaliseClick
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
      object sbPesquisaForm: TAdvGlowButton
        Left = 257
        Top = 2
        Width = 104
        Height = 28
        Caption = 'Pesquisar'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        Picture.Data = {
          424D360C00000000000036000000280000002000000020000000010018000000
          000000000000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFEBEBEBFBF7F5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFC4C4C45D5A56676D737B8596ECDEDDFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFAFAAA885929F1A6AC008529F646C80F5E8E6FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFCDDCE850B9FF1C97FF0B69DD094E93737788FBF0EDFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFDDE9F644A4F32EAFFF1E94FF0962D60B4F8E81818BFFF5F3
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFD6E2F341A4F12CADFF1C92FF085FCF0E5089908B94
          FFFBF9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFC9DBF238A2F52BABFF1B8EFF065CC7125085
          9F979DFFFFFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBCD3EF32A2F528A9FF1A8CFE0457BF
          165081AEA3A9FCFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAECEED2DA2F827A6FF1988FB
          0254BB1E517EE5DCDDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA2C7EF2EA6FE24A6FF
          1B85EF48688CEEEDECFFFFFFFEFEFEF8F8F8F8F6F6F6F5F5F9F8F8FCFCFCFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8FBFEE42A8F4
          B4D7F1948E8C787878E2E0E0F0EEEEF0EFEFFCFBFBFEFCFCEFEEEEEFECECF1F1
          F1FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEE0E9F3
          FFFFFDC2C2C2A1A0A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFECEBEBFCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FEFEFEDFDDDDFFFEFEFFFFFFFEFEFEFEFEFEFCFCFCFFFFFFFCFCFCFFFFFFFFFF
          FFFFFFFFE5E4E4FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          EEECECE4E2E1FFFFFFFCFCFCCFCCCABFBBB9DCD9D9FFFFFFD9D6D6BFB9B9D1CF
          CDFFFFFFF7F7F7E9E9E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          D9D8D6FFFFFFFFFFFFFFFFFFE6E4E49A9694EEEEEDFFFFFFEAE8E8989493E8E8
          E7FFFFFFFFFFFFD7D4D4FCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F8F8
          D6D5D5FFFFFFFFFFFFFFFFFFFFFFFF8A8988928F8FA09D9D8E8C8C8E8C8CFFFF
          FFFFFFFFFFFFFFD9D8D8F2F1F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2
          DBD9D9FFFFFFFFFFFFFFFFFFFFFFFFA09D9D585656B0AFAF535151A6A5A5FFFF
          FFFFFFFFFFFFFFE3E3E3EFEEEEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4F4F4
          DADADAFFFFFFFFFFFFFFFFFFFFFFFFCCCACA585757F1F1F1515151D0D0D0FFFF
          FFFFFFFFFFFFFFE0E0E0EFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFB
          D4D4D4FFFFFFFFFFFFFFFFFFFFFFFFF8F8F7767675A8A8A8757573F9F9F9FFFF
          FFFFFFFFFFFFFFD4D4D4F5F5F5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          DCDCDCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC1C1C19D9D9DC3C3C3FFFFFFFFFF
          FFFFFFFFFFFFFFD5D5D5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          F5F5F5DEDEDEFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBE6E6E6FBFBFBFFFFFFFFFF
          FFFFFFFFDFDFDFECECECFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFEEEEEEEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFF8F8F8E2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFF1F1F1EAEAEAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEE
          EEEAEAEAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFF8F8F8F1F1F1ECECECEEEEEEEDEDEDEEEEEEEFEFEFF8F8
          F8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFCFBFBFBFBFBFEFEFEFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        TabOrder = 3
        Visible = False
        OnClick = sbPesquisaFormClick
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
      object sbAplicar: TAdvGlowButton
        Left = 361
        Top = 2
        Width = 107
        Height = 28
        Caption = 'Aplicar'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        Picture.Data = {
          424D361000000000000036000000280000002000000020000000010020000000
          0000001000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000612081204090509000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000C330F3B26942CC1277A2C8E0C0D0D0D0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000C30
          1037036C07D363CE68FF43CE49FF29752E8F0C0C0C0C00000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000082C0C370672
          0AD14BC651FF9CFFA7FF8DFB97FF33C539FF3175348F0C0C0C0C000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000052A0937036607D13FC3
          47FF7BFF89FF75FF82FF82FF8FFF7CFB88FF2CC331FF227327900C0C0C0C0000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000002260537026507D13ABC42FF65FF
          75FF5BFC6AFF5CFD6BFF62FF70FF70FF7EFF6DFB79FF24C12AFF176E1B8F090C
          0B0C000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000210337016306D237B63FFF59FA69FF4DF1
          5CFF54F363FF6FF77CFF5FF86DFF55FA65FF62FF71FF60FB6EFF20BE27FF116B
          178F070C090C0000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000001C0237026406D133B63CFF4BEB5AFF3DE44DFF56E9
          63FF7EF088FF8AF294FF7CF287FF57F165FF4FF25FFF5AF96AFF59F767FF1FBE
          25FF0E671390060C070C00000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000180137035B0AD12FB43AFF39DD48FF34D743FF64E270FF8BEA
          94FF89EB93FF7FEB8AFF82ED8CFF78EE84FF50EA5FFF48EB58FF53F363FF56F2
          63FF1FAF25FF095A0D8F040C060C000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000002170437236428D234AC3EFF24CC34FF37CE46FF7CDF85FF94E69CFF8AE5
          92FF83E58DFF9AEEA3FF88EA91FF7DE887FF74E87FFF49E357FF41E350FF4BEB
          5BFF4EE95CFF1B9820FF044D098F020C040C0000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000091D
          0B37527E57D147B051FF16BC25FF4DCB59FF93E09BFF98E29FFF8DE194FF8AE1
          92FF8CE494FF70D075FF7DDE86FF7EE387FF7BE385FF70E37AFF41DB50FF39DB
          48FF43E553FF47DF55FF17831CFF0044048F000C020C00000000000000000000
          0000000000000000000000000000000000000000000000000000001500346491
          68D063C26CFF15AF22FF70CF79FFA5E1ABFF99DEA0FF91DC98FF8EDD96FF97E1
          9EFF54D360FF008603D86DC674F394EA9CFF79DE83FF77DE81FF6BDD76FF39D3
          48FF31D340FF3BDD4AFF40D64DFF147518FF003D018F000C020C000000000000
          0000000000000000000000000000000000000000000000000000002F007960B1
          66FF62C36AFF93D599FFAEE0B4FF9DDCA3FF98DB9EFF95DA9CFF9CDEA3FF51D0
          5DFF02830EC30116031E1C47205B39C045F873DD7DFF7ADA83FF73D97DFF66D8
          71FF32CB40FF28CA37FF32D642FF38CC45FF126815FF0031018F0009010C0000
          0000000000000000000000000000000000000000000000000000000B001B4C85
          51BAAFE5B5FFC2E2C6FFABD9AFFFA3D8A7FF9FD8A4FFA6DCABFF52CB5CFF007D
          07C40012011B0000000000000000003E035F20B52EF873D97DFF76D57FFF6FD4
          79FF62D26CFF2AC338FF1FC12EFF29CE38FF30C23DFF115F15FF0028008E0005
          010C00000000000000000000000000000000000000000000000000000000000C
          00151C7824B963CA6CFFBFDEC3FFADD4B1FFB4D9B7FF55C75EFF007902C40011
          011C00000000000000000000000000000000003D035E1DAF2BF871D57BFF72D0
          7BFF6CCF75FF5DCC67FF21BA30FF15B825FF1FC42FFF28BC36FF116216FF0022
          018D0004000C0000000000000000000000000000000000000000000000000000
          0000000A0015007000BA5FCD69FFE6EFE9FF62CC6CFF007800C40010001C0000
          00000000000000000000000000000000000000000000003B015E18A926F86DD0
          77FF6ECC76FF67CA71FF58C662FF18B227FF0CAE1BFF15BB25FF20B52EFF105F
          16FF0021018C0003000C00000000000000000000000000000000000000000000
          000000000000000D0015097B14B95ACC60FF088012C40011001C000000000000
          00000000000000000000000000000000000000000000000000000038005F15A1
          1FF86BC873FF6BC574FF64C56DFF53C05DFF0FA91DFF02A510FF0AB01AFF17AD
          25FF0F6116FF0324078D0002000C000000000000000000000000000000000000
          0000000000000000000000110119003F006F0013012000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000034
          005F15991EF86DC175FF6CBC74FF65BC6EFF52B75BFF0C9C17FF009809FF01A4
          10FF0EA219FF3B8041FF2E45328D0104010C0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000034005F189C22F871BC79FF6EB175FF67B26EFF54AB5CFF0C8C16FF0087
          07FF009109FF199F25FF679C6BFF102B128A0002000B00000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000036005F199E22F873B979FF71AC76FF69AC6FFF55A35DFF0D7C
          15FF007505FF007F07FF358E3CFF0B410DF20007001E00000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000037005E199F22F874B87BFF72AB77FF6BAA71FF559E
          5DFF117517FF157B1EFF096210FB001F01650000000200000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000037005E199F24F878B87EFF72A778FF6CA6
          71FF5BA562FF0C7215FB00230063000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000037005F1D9F26F882BB88FF98C5
          9DFF5DAC64FB032D076400000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000037005E1D9824FC62B2
          67FF264629630000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000002700500026
          0054000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000}
        TabOrder = 4
        OnClick = sbAplicarClick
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
  object pnlFaturas: TPanel
    Left = 256
    Top = 136
    Width = 601
    Height = 257
    TabOrder = 5
    Visible = False
    object DBGridEh5: TDBGridEh
      Left = 1
      Top = 65
      Width = 599
      Height = 191
      Align = alClient
      DataSource = dtsFaturas
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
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
      PopupMenu = pmFatura
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = [fsBold]
      Columns = <
        item
          EditButtons = <>
          FieldName = 'CODCOLIGADA'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'IDLAN'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'IDFAT'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'NUMERODOCUMENTO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'CODCFO'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'NOME'
          Footers = <>
        end
        item
          EditButtons = <>
          FieldName = 'VALORORIGINAL'
          Footers = <>
        end>
    end
    object Panel5: TPanel
      Left = 1
      Top = 1
      Width = 599
      Height = 64
      Align = alTop
      TabOrder = 1
      object Label11: TLabel
        Left = 16
        Top = 8
        Width = 50
        Height = 13
        Caption = '&3. Per'#237'odo'
      end
      object JvDateEdit1: TJvDateEdit
        Left = 16
        Top = 28
        Width = 121
        Height = 21
        Color = clInfoBk
        TabOrder = 0
      end
      object JvDateEdit2: TJvDateEdit
        Left = 150
        Top = 28
        Width = 121
        Height = 21
        Color = clInfoBk
        TabOrder = 1
      end
      object Button1: TButton
        Left = 280
        Top = 24
        Width = 33
        Height = 25
        Caption = 'OK'
        TabOrder = 2
        OnClick = Button1Click
      end
    end
  end
  object pnlMaeFat: TPanel
    Left = 48
    Top = 128
    Width = 1249
    Height = 473
    TabOrder = 3
    Visible = False
    object PageControl1: TPageControl
      Left = 1
      Top = 1
      Width = 1247
      Height = 471
      ActivePage = tsFatura
      Align = alClient
      TabOrder = 0
      object tsFatura: TTabSheet
        Caption = 'Faturamento'
        object pnlFaturamento: TPanel
          Left = 0
          Top = 0
          Width = 1239
          Height = 443
          Align = alClient
          TabOrder = 0
          object pnlMeio: TPanel
            Left = 529
            Top = 185
            Width = 8
            Height = 226
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
          end
          object dbgItemFaturas: TDBGridEh
            Left = 537
            Top = 185
            Width = 701
            Height = 226
            Align = alClient
            DataSource = dtsFaturar
            Flat = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            FooterColor = clWindow
            FooterFont.Charset = DEFAULT_CHARSET
            FooterFont.Color = clWindowText
            FooterFont.Height = -11
            FooterFont.Name = 'MS Sans Serif'
            FooterFont.Style = []
            FooterRowCount = 1
            ParentFont = False
            PopupMenu = pmFaturamento
            SumList.Active = True
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clNavy
            TitleFont.Height = -11
            TitleFont.Name = 'Arial'
            TitleFont.Style = [fsBold]
            OnDblClick = dbgItemFaturasDblClick
            Columns = <
              item
                Checkboxes = True
                EditButtons = <>
                FieldName = 'FLAG'
                Footers = <>
                KeyList.Strings = (
                  '1'
                  '0')
                PickList.Strings = (
                  '1'
                  '0')
                Width = 23
              end
              item
                EditButtons = <>
                FieldName = 'NUMEROMOV'
                Footers = <>
                Width = 92
              end
              item
                EditButtons = <>
                FieldName = 'VALORORIGINAL'
                Footer.ValueType = fvtSum
                Footers = <>
              end
              item
                EditButtons = <>
                FieldName = 'NOMEFANTASIA'
                Footers = <>
                Width = 253
              end
              item
                EditButtons = <>
                FieldName = 'CODCOLIGADA'
                Footers = <>
              end
              item
                EditButtons = <>
                FieldName = 'CODFILIAL'
                Footers = <>
                Width = 58
              end
              item
                EditButtons = <>
                FieldName = 'CODCFO'
                Footers = <>
                Width = 78
              end
              item
                EditButtons = <>
                FieldName = 'CODTMV'
                Footers = <>
              end
              item
                EditButtons = <>
                FieldName = 'NOME'
                Footers = <>
                Width = 266
              end
              item
                EditButtons = <>
                FieldName = 'PLANOFINANCEIRO'
                Footers = <>
                Width = 181
              end
              item
                EditButtons = <>
                FieldName = 'CODIGOPRD'
                Footers = <>
                Width = 97
              end
              item
                EditButtons = <>
                FieldName = 'DESCRICAOPRODUTO'
                Footers = <>
                Width = 300
              end
              item
                EditButtons = <>
                FieldName = 'NUMERODOCUMENTO'
                Footers = <>
                Width = 98
              end
              item
                EditButtons = <>
                FieldName = 'DATAVENCIMENTO'
                Footers = <>
                Width = 104
              end
              item
                EditButtons = <>
                FieldName = 'IDFAT'
                Footers = <>
              end
              item
                EditButtons = <>
                FieldName = 'NFOUDUP'
                Footers = <>
              end
              item
                EditButtons = <>
                FieldName = 'DATAEMISSAO'
                Footers = <>
                Width = 85
              end>
          end
          object pnlCabecaFatura: TPanel
            Left = 1
            Top = 1
            Width = 1237
            Height = 184
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 2
            object Label1: TLabel
              Left = 8
              Top = 16
              Width = 76
              Height = 13
              Caption = 'Tipo Movimento'
            end
            object Label2: TLabel
              Left = 8
              Top = 64
              Width = 20
              Height = 13
              Caption = 'Filial'
            end
            object Label5: TLabel
              Left = 544
              Top = 16
              Width = 38
              Height = 13
              Caption = 'Per'#237'odo'
            end
            object Label6: TLabel
              Left = 544
              Top = 64
              Width = 251
              Height = 13
              Caption = 'Cond. de pagamento ( N'#227'o Considerar na Apura'#231#227'o )'
            end
            object Label8: TLabel
              Left = 784
              Top = 163
              Width = 58
              Height = 13
              Caption = 'Item Faturas'
            end
            object SpeedButton1: TSpeedButton
              Left = 496
              Top = 32
              Width = 23
              Height = 22
              Caption = '...'
              OnClick = SpeedButton1Click
            end
            object Label9: TLabel
              Left = 808
              Top = 16
              Width = 51
              Height = 13
              Caption = '&5. Emiss'#227'o'
            end
            object Label10: TLabel
              Left = 8
              Top = 163
              Width = 77
              Height = 13
              Caption = 'Pr'#243'ximo N'#250'mero'
            end
            object Label7: TLabel
              Left = 320
              Top = 168
              Width = 35
              Height = 13
              Caption = 'Faturas'
            end
            object Label3: TLabel
              Left = 8
              Top = 110
              Width = 32
              Height = 13
              Caption = 'Cliente'
            end
            object lcbCodtmv: TJvDBLookupCombo
              Left = 8
              Top = 32
              Width = 113
              Height = 23
              DropDownWidth = 500
              Color = clInfoBk
              FieldsDelimiter = '|'
              LookupField = 'CODTMV'
              LookupDisplay = 'CODTMV;NOME'
              LookupSource = dtsTipoMovimento
              TabOrder = 0
              OnChange = lcbCodtmvChange
              OnEnter = lcbCodtmvEnter
            end
            object lcbNomeTMV: TJvDBLookupCombo
              Left = 128
              Top = 32
              Width = 361
              Height = 23
              DropDownWidth = 500
              Color = clInfoBk
              FieldsDelimiter = '|'
              LookupField = 'CODTMV'
              LookupDisplay = 'CODTMV;NOME'
              LookupDisplayIndex = 1
              LookupSource = dtsTipoMovimento
              TabOrder = 1
              OnChange = lcbNomeTMVChange
              OnEnter = lcbNomeTMVEnter
            end
            object lcbFilial: TJvDBLookupCombo
              Left = 8
              Top = 80
              Width = 113
              Height = 23
              DropDownWidth = 500
              Color = clInfoBk
              FieldsDelimiter = '|'
              LookupField = 'CODFILIAL'
              LookupDisplay = 'CODFILIAL;NOME'
              LookupSource = dtsFilial
              TabOrder = 2
              OnChange = lcbFilialChange
              OnEnter = lcbFilialEnter
            end
            object lcbNomeFilial: TJvDBLookupCombo
              Left = 128
              Top = 80
              Width = 401
              Height = 23
              DropDownWidth = 500
              Color = clInfoBk
              FieldsDelimiter = '|'
              LookupField = 'CODFILIAL'
              LookupDisplay = 'CODFILIAL;NOME'
              LookupDisplayIndex = 1
              LookupSource = dtsFilial
              TabOrder = 3
              OnChange = lcbNomeFilialChange
              OnEnter = lcbNomeFilialEnter
            end
            object edDataIni: TJvDateEdit
              Left = 544
              Top = 32
              Width = 121
              Height = 21
              Color = clInfoBk
              TabOrder = 4
            end
            object edDataFim: TJvDateEdit
              Left = 680
              Top = 32
              Width = 121
              Height = 21
              Color = clInfoBk
              TabOrder = 5
            end
            object lcbCodcpg: TJvDBLookupCombo
              Left = 544
              Top = 80
              Width = 113
              Height = 23
              DropDownWidth = 500
              Color = clInfoBk
              FieldsDelimiter = '|'
              LookupField = 'CODCPG'
              LookupDisplay = 'CODCPG;NOME'
              LookupSource = dtsCPG
              TabOrder = 6
              OnChange = lcbCodcpgChange
              OnEnter = lcbCodcpgEnter
            end
            object lcbNomeCPG: TJvDBLookupCombo
              Left = 664
              Top = 80
              Width = 225
              Height = 23
              DropDownWidth = 500
              Color = clInfoBk
              FieldsDelimiter = '|'
              LookupField = 'CODCPG'
              LookupDisplay = 'CODCPG;NOME'
              LookupDisplayIndex = 1
              LookupSource = dtsCPG
              TabOrder = 7
              OnChange = lcbNomeCPGChange
              OnEnter = lcbNomeCPGEnter
            end
            object sbPesquisaFatura: TAdvGlowButton
              Left = 545
              Top = 106
              Width = 72
              Height = 31
              Caption = 'Filtrar'
              FocusType = ftHot
              NotesFont.Charset = DEFAULT_CHARSET
              NotesFont.Color = clWindowText
              NotesFont.Height = -11
              NotesFont.Name = 'Tahoma'
              NotesFont.Style = []
              Picture.Data = {
                424D360C00000000000036000000280000002000000020000000010018000000
                000000000000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFEBEBEBFBF7F5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFC4C4C45D5A56676D737B8596ECDEDDFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFAFAAA885929F1A6AC008529F646C80F5E8E6FFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFCDDCE850B9FF1C97FF0B69DD094E93737788FBF0EDFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFDDE9F644A4F32EAFFF1E94FF0962D60B4F8E81818BFFF5F3
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFD6E2F341A4F12CADFF1C92FF085FCF0E5089908B94
                FFFBF9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFC9DBF238A2F52BABFF1B8EFF065CC7125085
                9F979DFFFFFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBCD3EF32A2F528A9FF1A8CFE0457BF
                165081AEA3A9FCFAFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAECEED2DA2F827A6FF1988FB
                0254BB1E517EE5DCDDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA2C7EF2EA6FE24A6FF
                1B85EF48688CEEEDECFFFFFFFEFEFEF8F8F8F8F6F6F6F5F5F9F8F8FCFCFCFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8FBFEE42A8F4
                B4D7F1948E8C787878E2E0E0F0EEEEF0EFEFFCFBFBFEFCFCEFEEEEEFECECF1F1
                F1FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEE0E9F3
                FFFFFDC2C2C2A1A0A0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFECEBEBFCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FEFEFEDFDDDDFFFEFEFFFFFFFEFEFEFEFEFEFCFCFCFFFFFFFCFCFCFFFFFFFFFF
                FFFFFFFFE5E4E4FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                EEECECE4E2E1FFFFFFFCFCFCCFCCCABFBBB9DCD9D9FFFFFFD9D6D6BFB9B9D1CF
                CDFFFFFFF7F7F7E9E9E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                D9D8D6FFFFFFFFFFFFFFFFFFE6E4E49A9694EEEEEDFFFFFFEAE8E8989493E8E8
                E7FFFFFFFFFFFFD7D4D4FCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F8F8
                D6D5D5FFFFFFFFFFFFFFFFFFFFFFFF8A8988928F8FA09D9D8E8C8C8E8C8CFFFF
                FFFFFFFFFFFFFFD9D8D8F2F1F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2F2F2
                DBD9D9FFFFFFFFFFFFFFFFFFFFFFFFA09D9D585656B0AFAF535151A6A5A5FFFF
                FFFFFFFFFFFFFFE3E3E3EFEEEEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4F4F4
                DADADAFFFFFFFFFFFFFFFFFFFFFFFFCCCACA585757F1F1F1515151D0D0D0FFFF
                FFFFFFFFFFFFFFE0E0E0EFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFB
                D4D4D4FFFFFFFFFFFFFFFFFFFFFFFFF8F8F7767675A8A8A8757573F9F9F9FFFF
                FFFFFFFFFFFFFFD4D4D4F5F5F5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                DCDCDCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC1C1C19D9D9DC3C3C3FFFFFFFFFF
                FFFFFFFFFFFFFFD5D5D5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                F5F5F5DEDEDEFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBE6E6E6FBFBFBFFFFFFFFFF
                FFFFFFFFDFDFDFECECECFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFEEEEEEEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFF8F8F8E2E2E2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFF1F1F1EAEAEAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEE
                EEEAEAEAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFF8F8F8F1F1F1ECECECEEEEEEEDEDEDEEEEEEEFEFEFF8F8
                F8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFCFBFBFBFBFBFEFEFEFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
              TabOrder = 8
              OnClick = sbPesquisaFaturaClick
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
              Left = 625
              Top = 106
              Width = 96
              Height = 31
              Caption = 'Gerar Pr'#233'-Fatura'
              FocusType = ftHot
              NotesFont.Charset = DEFAULT_CHARSET
              NotesFont.Color = clWindowText
              NotesFont.Height = -11
              NotesFont.Name = 'Tahoma'
              NotesFont.Style = []
              Picture.Data = {
                89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
                F40000083E4944415458859D975B8C5D551980BFB5F6EDDC66CECC99E9CCB433
                854E69A180C522B4546C036D51C4988600093E083131A660BC44C30BA4407D00
                5F54944430F2A0246D4C44A2911844841043235A69C39D296DA7B49DCE4C0F73
                3973AE7BEFB5D6EFC3194A27D261F04F56F64ED6DEFFFFFDD7ACA5F894725907
                DCB93A5AE307DE91070E3628F9706127288197A73EAD36F016DB5C9383F59D8A
                E12CCC26D012B8BCDB67D3C583DF093A8A33831D6AF29B9B2FE4A2BCDAFE85E1
                D2E8F347E6B8B408BD1194E3A501A8C5366F590E3BD60DDC1675761D2866C3F7
                FF70E03D02844D43F95FE74AFDCF6472D133C6BA3D4AE907CB278FAB0E5FD3AC
                D72E695846EE3BB83402BDD8A6008D46BCD2CBE68E9B5CF1F1AF6C18565BD7F6
                92A4E96A7149D11ABBA73933F5E0A9370E9D09039FCCF2A13D514FDFA34E6469
                EE03FE629B076761CB40F591D143077744F9F0AEB5575DF30D23F65B7EB3B131
                0C83F56973AEAF5A3E4D940D929E15834FD62B33779AFAEC95C71B8B0676817C
                E2975F5EAEB869854FC3BAA79DB1B70C5EBA8EFA076768D52A68A5505A932974
                A27C9FEAD499FDC530D8B2FBD598C9D6D200162D4280233570283EB7CCFBBD78
                BAB75199DEA46C8A177A78BE87EF814B634CDC240AFC2F8DD6DCD473636E69D6
                97020070B4268C351D9BFBF4B3283DEC076A83EF693CADCE2E85ECCDFBF2C49E
                8329C9D2ED2F5E84E74A3154F85D253A4BC5075C9A206982B2296253C4A5D5DE
                A1E577245DBDD4D2A51B8725D44077003FBEAE44DFF2015C90B9A7D053DAD3B1
                2C9707E1C362574A93D49B2FCC9D1ABF394F52FBCDCBC7D837B234924501AEEC
                86FBB65D48538557750EACF85B65EC58A9313349BEAF1FA538BB0048524A836B
                48D378B767E387CAE3937CF7D949AAF6FF04D85084FBB65D405D6777E5BBBA7E
                35F6C6BF89A2003FF0F09523F0158103ED299C0FC629D23821D3DD4F7168EDD1
                6A79626B4125E3BBFF728C43B39F12A0DB875FECE8270E0B7787D9F0B1F29111
                B2F900ED69024FE17B0A953A4E6CE9C2AFA75CFC6E93442B8C75A4A923691996
                AFBF86FACCD4173B7DF7F7879E3BCC3FCB1F0FF0B15DB0FBCA1C3A93DF9C2D76
                FE7162E46DA22880F9AAD75AE127821DB074FC643DB91DDD787B4FE2290F0B38
                344A6BA64E8CD2D1377467239577B70D17DF7A676CFA6367C3FF005C55842DAB
                4B445D3D6F8DBDF366146422B4064F29B428EA3309539F2FE1DF7C2DA67018DB
                AC508F36327EFC0485B2414285730AB4CFF4C41885D2C06DD566F2AF6D439923
                7F3D5A23954F00B87B5D962057D8DDA84CDDE48C416BD04AA345D18813324F6E
                A577670FCDDED7A00562045937CE8A3BAE65B23B8FFFE204F80A2702CA677AE2
                34DD83ABBE5EA9D61FDFD061EB2F4D2CEC8E05736020848E5C084ADD5F9DAE20
                0A108515704D83FFBD61FC651354E6DE26FC9385A81D6E5DF6981A3F40F78D42
                7A7D172E119C5358EBF0BD90936FBD4E98EF7C66B0A7C0DA1CE707585F8456EA
                76A6491A8A92B6710B38874D20BAC2A3559FC5CD8534F7D5101F6C16A27B2A88
                09A8E949BC4A8C15C15810146E7E5EC48DE6A65AD36CD9BE22383FC0EABC4794
                EFBC757A7C12251ECE81E030566181F8D42C5605A86C48E6F1ED98AAC38AC76C
                3926BCE50CE18DD3B8D75A18AD11119C7338AB402BCA27DEC7CB177EB8A6D33F
                3FC0B2AC4FADD6B8DE010E87B30EE714E21C1229EC4F2B58A389B5632E7A1363
                02980B283CBD93B96F6F65226961ADC319C13A87310A27F33A94A6365BBB4969
                4D783E80082149D20B9C6BE7B0BD1C461456043BE550B78EC3DE3AAEACB1CEA3
                9518A69303C8F6E3AC7CFE6B4CAFECC426166B15220EEB14C6B59F691267D2D4
                663A82F300A4D6154D9222677F12AC53D879057346182F68F46F67F07E54A6E5
                FB2436C09EF468353D4E8EEEA7B0E70A6CCD608D9C352E462122A4892149D2DE
                7393B000C0A4268A5B0922D28610D7566414AE62887F394CF6776B3973450E2B
                8A240D888388EC5D27486B1A9366A96467314661C5915A69A743042742DC4C30
                46ECB9F3770180B5548D15CCBCD7E2DA8A9C08A911F042E2538EF4071730590A
                314D8D69694EF7473455486A7CE291060E48ADC219871575B61E4404B1325E37
                E70150D0740E27226D2F8CC39A763FDB50E13D3646239BC3B800F7FD55C4731E
                F1AC26FDD9A5A4A94F2393C37F629CD40767A56DDC3AAC6D3B629C7A4503B573
                0E2C0B26E12519083D365BC75A1428A5DA370EA7C153A8634D8203B3C403055A
                C51CA6A5305663F0F00E37E878E428DE480317E876EE1D3827380B56145AE4EE
                B198C3AFD71638FD91DCD00D9FC973B1114644402BF03CD0BA0DE2298DB20EDD
                043314F1C1CFAF46B462F0F69711079201F13422B43B4014CED21E469617F21E
                37EC9D8453E75C191644E0580B366698728E3160278AB617CC074200A59000D4
                9C45424D74600A6FA48ACB6A9C12AC637E29C409D6824B3986E1EAF7EAF09F06
                0BE46C04868787E9EE5DC6AA9CCFE56E866AF9F46DCD89CA533A00E5B7A3F1E1
                0948EBF698D5B1B435446D356D50C1397029A409F8595ECCF50FEEE85E7B394F
                8D56C8061EE3E3E38C8E8EB601FAFBFBD9B76F1FB55A0DE71C56D046C48F67A7
                6C7DECFDBEF2A1FDF7975F79E9F6B44E49F9A0E6CB56EB8F3C7002088880B3A0
                20ED5A77D1FEBE4DD73DDAB9FAB23F67960D045E947591A78C02A7B52697CBB1
                6BD72ED4C68D1BB9F7DE7BFD46A3F155E05A600028A1544169AF43FB41AA8290
                C6F88955B513478AADA9C9C0D4ABDA26B11211BC20101D66C4CF175C54EC4973
                032B9BF9A18B269592AA4B132DD67AE26C05A80353C069E01FB95CEEB9871F7E
                D8F9711C0358E04DA00AF40079444A624DD65AE3889BDD6167F7AB3D9FDD2C4A
                6B40893A7B1A15444421323FC01CB659D5F30667E683D4987FAF011F00C701E7
                9CE3BFB1F6744732B0223A0000000049454E44AE426082}
              TabOrder = 9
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
              Enabled = False
            end
            object sbFaturar: TAdvGlowButton
              Left = 729
              Top = 106
              Width = 96
              Height = 31
              Caption = 'Faturar'
              FocusType = ftHot
              NotesFont.Charset = DEFAULT_CHARSET
              NotesFont.Color = clWindowText
              NotesFont.Height = -11
              NotesFont.Name = 'Tahoma'
              NotesFont.Style = []
              Picture.Data = {
                89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7A
                F40000083E4944415458859D975B8C5D551980BFB5F6EDDC66CECC99E9CCB433
                854E69A180C522B4546C036D51C4988600093E083131A660BC44C30BA4407D00
                5F54944430F2A0246D4C44A2911844841043235A69C39D296DA7B49DCE4C0F73
                3973AE7BEFB5D6EFC3194A27D261F04F56F64ED6DEFFFFFDD7ACA5F894725907
                DCB93A5AE307DE91070E3628F9706127288197A73EAD36F016DB5C9383F59D8A
                E12CCC26D012B8BCDB67D3C583DF093A8A33831D6AF29B9B2FE4A2BCDAFE85E1
                D2E8F347E6B8B408BD1194E3A501A8C5366F590E3BD60DDC1675761D2866C3F7
                FF70E03D02844D43F95FE74AFDCF6472D133C6BA3D4AE907CB278FAB0E5FD3AC
                D72E695846EE3BB83402BDD8A6008D46BCD2CBE68E9B5CF1F1AF6C18565BD7F6
                92A4E96A7149D11ABBA73933F5E0A9370E9D09039FCCF2A13D514FDFA34E6469
                EE03FE629B076761CB40F591D143077744F9F0AEB5575DF30D23F65B7EB3B131
                0C83F56973AEAF5A3E4D940D929E15834FD62B33779AFAEC95C71B8B0676817C
                E2975F5EAEB869854FC3BAA79DB1B70C5EBA8EFA076768D52A68A5505A932974
                A27C9FEAD499FDC530D8B2FBD598C9D6D200162D4280233570283EB7CCFBBD78
                BAB75199DEA46C8A177A78BE87EF814B634CDC240AFC2F8DD6DCD473636E69D6
                97020070B4268C351D9BFBF4B3283DEC076A83EF693CADCE2E85ECCDFBF2C49E
                8329C9D2ED2F5E84E74A3154F85D253A4BC5075C9A206982B2296253C4A5D5DE
                A1E577245DBDD4D2A51B8725D44077003FBEAE44DFF2015C90B9A7D053DAD3B1
                2C9707E1C362574A93D49B2FCC9D1ABF394F52FBCDCBC7D837B234924501AEEC
                86FBB65D48538557750EACF85B65EC58A9313349BEAF1FA538BB0048524A836B
                48D378B767E387CAE3937CF7D949AAF6FF04D85084FBB65D405D6777E5BBBA7E
                35F6C6BF89A2003FF0F09523F0158103ED299C0FC629D23821D3DD4F7168EDD1
                6A79626B4125E3BBFF728C43B39F12A0DB875FECE8270E0B7787D9F0B1F29111
                B2F900ED69024FE17B0A953A4E6CE9C2AFA75CFC6E93442B8C75A4A923691996
                AFBF86FACCD4173B7DF7F7879E3BCC3FCB1F0FF0B15DB0FBCA1C3A93DF9C2D76
                FE7162E46DA22880F9AAD75AE127821DB074FC643DB91DDD787B4FE2290F0B38
                344A6BA64E8CD2D1377467239577B70D17DF7A676CFA6367C3FF005C55842DAB
                4B445D3D6F8DBDF366146422B4064F29B428EA3309539F2FE1DF7C2DA67018DB
                AC508F36327EFC0485B2414285730AB4CFF4C41885D2C06DD566F2AF6D439923
                7F3D5A23954F00B87B5D962057D8DDA84CDDE48C416BD04AA345D18813324F6E
                A577670FCDDED7A00562045937CE8A3BAE65B23B8FFFE204F80A2702CA677AE2
                34DD83ABBE5EA9D61FDFD061EB2F4D2CEC8E05736020848E5C084ADD5F9DAE20
                0A108515704D83FFBD61FC651354E6DE26FC9385A81D6E5DF6981A3F40F78D42
                7A7D172E119C5358EBF0BD90936FBD4E98EF7C66B0A7C0DA1CE707585F8456EA
                76A6491A8A92B6710B38874D20BAC2A3559FC5CD8534F7D5101F6C16A27B2A88
                09A8E949BC4A8C15C15810146E7E5EC48DE6A65AD36CD9BE22383FC0EABC4794
                EFBC757A7C12251ECE81E030566181F8D42C5605A86C48E6F1ED98AAC38AC76C
                3926BCE50CE18DD3B8D75A18AD11119C7338AB402BCA27DEC7CB177EB8A6D33F
                3FC0B2AC4FADD6B8DE010E87B30EE714E21C1229EC4F2B58A389B5632E7A1363
                02980B283CBD93B96F6F65226961ADC319C13A87310A27F33A94A6365BBB4969
                4D783E80082149D20B9C6BE7B0BD1C461456043BE550B78EC3DE3AAEACB1CEA3
                9518A69303C8F6E3AC7CFE6B4CAFECC426166B15220EEB14C6B59F691267D2D4
                663A82F300A4D6154D9222677F12AC53D879057346182F68F46F67F07E54A6E5
                FB2436C09EF468353D4E8EEEA7B0E70A6CCD608D9C352E462122A4892149D2DE
                7393B000C0A4268A5B0922D28610D7566414AE62887F394CF6776B3973450E2B
                8A240D888388EC5D27486B1A9366A96467314661C5915A69A743042742DC4C30
                46ECB9F3770180B5548D15CCBCD7E2DA8A9C08A911F042E2538EF4071730590A
                314D8D69694EF7473455486A7CE291060E48ADC219871575B61E4404B1325E37
                E70150D0740E27226D2F8CC39A763FDB50E13D3646239BC3B800F7FD55C4731E
                F1AC26FDD9A5A4A94F2393C37F629CD40767A56DDC3AAC6D3B629C7A4503B573
                0E2C0B26E12519083D365BC75A1428A5DA370EA7C153A8634D8203B3C403055A
                C51CA6A5305663F0F00E37E878E428DE480317E876EE1D3827380B56145AE4EE
                B198C3AFD71638FD91DCD00D9FC973B1114644402BF03CD0BA0DE2298DB20EDD
                043314F1C1CFAF46B462F0F69711079201F13422B43B4014CED21E469617F21E
                37EC9D8453E75C191644E0580B366698728E3160278AB617CC074200A59000D4
                9C45424D74600A6FA48ACB6A9C12AC637E29C409D6824B3986E1EAF7EAF09F06
                0BE46C04868787E9EE5DC6AA9CCFE56E866AF9F46DCD89CA533A00E5B7A3F1E1
                0948EBF698D5B1B435446D356D50C1397029A409F8595ECCF50FEEE85E7B394F
                8D56C8061EE3E3E38C8E8EB601FAFBFBD9B76F1FB55A0DE71C56D046C48F67A7
                6C7DECFDBEF2A1FDF7975F79E9F6B44E49F9A0E6CB56EB8F3C7002088880B3A0
                20ED5A77D1FEBE4DD73DDAB9FAB23F67960D045E947591A78C02A7B52697CBB1
                6BD72ED4C68D1BB9F7DE7BFD46A3F155E05A600028A1544169AF43FB41AA8290
                C6F88955B513478AADA9C9C0D4ABDA26B11211BC20101D66C4CF175C54EC4973
                032B9BF9A18B269592AA4B132DD67AE26C05A80353C069E01FB95CEEB9871F7E
                D8F9711C0358E04DA00AF40079444A624DD65AE3889BDD6167F7AB3D9FDD2C4A
                6B40893A7B1A15444421323FC01CB659D5F30667E683D4987FAF011F00C701E7
                9CE3BFB1F6744732B0223A0000000049454E44AE426082}
              TabOrder = 10
              OnClick = sbFaturarClick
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
              Enabled = False
            end
            object edEmissao: TJvDateEdit
              Left = 808
              Top = 32
              Width = 121
              Height = 21
              Color = clInfoBk
              TabOrder = 11
            end
            object edFatura: TEdit
              Left = 104
              Top = 161
              Width = 121
              Height = 21
              TabOrder = 12
              Text = 'edFatura'
            end
            object cbRegerar: TCheckBox
              Left = 544
              Top = 144
              Width = 97
              Height = 17
              Caption = 'Regerar Parcelas'
              TabOrder = 13
              Visible = False
            end
            object lcbCODCFO: TJvDBLookupCombo
              Left = 8
              Top = 126
              Width = 113
              Height = 23
              DropDownWidth = 500
              Color = clInfoBk
              FieldsDelimiter = '|'
              LookupField = 'CODCFO'
              LookupDisplay = 'CODCFO'
              LookupSource = dsCliente
              TabOrder = 14
              OnChange = lcbCODCFOChange
              OnEnter = lcbCODCFOEnter
            end
            object lcbCODCFO2: TJvDBLookupCombo
              Left = 128
              Top = 126
              Width = 401
              Height = 23
              DropDownWidth = 500
              Color = clInfoBk
              FieldsDelimiter = '|'
              LookupField = 'CODCFO'
              LookupDisplay = 'CODCFO;NOME;CGCCFO'
              LookupDisplayIndex = 1
              LookupSource = dsCliente
              TabOrder = 15
              OnChange = lcbCODCFO2Change
              OnEnter = lcbCODCFO2Enter
            end
            object BitBtn1: TBitBtn
              Left = 933
              Top = 32
              Width = 20
              Height = 20
              TabOrder = 16
              OnClick = BitBtn1Click
              Glyph.Data = {
                F6000000424DF600000000000000360000002800000008000000080000000100
                180000000000C0000000C30E0000C30E00000000000000000000FFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFF2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2DFFFFFFFFFFFF2D2D2D
                2D2D2D2D2D2D2D2D2D2D2D2D2D2D2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            end
            object BitBtn2: TBitBtn
              Left = 957
              Top = 32
              Width = 20
              Height = 20
              TabOrder = 17
              OnClick = BitBtn2Click
              Glyph.Data = {
                F6000000424DF600000000000000360000002800000008000000080000000100
                180000000000C0000000C30E0000C30E00000000000000000000FFFFFFFFFFFF
                FFFFFF2D2D2D2D2D2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2D2D2D2D2D
                2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2D2D2D2D2D2DFFFFFFFFFFFFFF
                FFFF2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D
                2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2DFFFFFFFFFFFFFFFFFF2D2D2D2D2D
                2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2D2D2D2D2D2DFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFF2D2D2D2D2D2DFFFFFFFFFFFFFFFFFF}
            end
          end
          object dbgFaturas: TDBGridEh
            Left = 1
            Top = 185
            Width = 528
            Height = 226
            Align = alLeft
            DataSource = dtsFaturaVizualiza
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
            FooterRowCount = 1
            ParentFont = False
            SumList.Active = True
            TabOrder = 3
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clNavy
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            Columns = <
              item
                Checkboxes = True
                EditButtons = <>
                FieldName = 'FLAG'
                Footers = <>
                KeyList.Strings = (
                  '1'
                  '0')
                PickList.Strings = (
                  '1'
                  '0')
                Width = 24
              end
              item
                EditButtons = <>
                FieldName = 'CODCFO'
                Footers = <>
                Width = 72
              end
              item
                EditButtons = <>
                FieldName = 'NOME'
                Footers = <>
                Width = 199
              end
              item
                EditButtons = <>
                FieldName = 'DATAVENCIMENTO'
                Footers = <>
                Width = 94
              end
              item
                EditButtons = <>
                FieldName = 'VALORORIGINAL'
                Footer.ValueType = fvtSum
                Footers = <>
                Width = 91
              end
              item
                EditButtons = <>
                FieldName = 'VALORORIGINAL2'
                Footers = <>
                Visible = False
              end>
          end
          object pnlProgresso: TPanel
            Left = 1
            Top = 411
            Width = 1237
            Height = 31
            Align = alBottom
            BevelOuter = bvNone
            TabOrder = 4
            Visible = False
            object lbInfo: TLabel
              Left = 4
              Top = 2
              Width = 18
              Height = 13
              Caption = 'Info'
            end
            object pbProgresso: TProgressBar
              Left = 0
              Top = 18
              Width = 1237
              Height = 13
              Align = alBottom
              TabOrder = 0
            end
          end
        end
      end
      object TsMov: TTabSheet
        Caption = 'Tipos de Movimentos'
        ImageIndex = 1
        TabVisible = False
        object Panel4: TPanel
          Left = 0
          Top = 0
          Width = 449
          Height = 419
          Align = alLeft
          Caption = 'Panel4'
          TabOrder = 0
          object pnlCabFat: TPanel
            Left = 1
            Top = 376
            Width = 447
            Height = 42
            Align = alBottom
            TabOrder = 0
            object sbtOk: TSpeedButton
              Left = 12
              Top = 5
              Width = 41
              Height = 33
              Glyph.Data = {
                36100000424D3610000000000000360000002800000020000000200000000100
                2000000000000010000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000006120812040905090000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000C330F3B26942CC1277A2C8E0C0D0D0D00000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000C301037036C07D363CE68FF43CE49FF29752E8F0C0C0C0C000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000000000000000000000000000082C
                0C3706720AD14BC651FF9CFFA7FF8DFB97FF33C539FF3175348F0C0C0C0C0000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000052A09370366
                07D13FC347FF7BFF89FF75FF82FF82FF8FFF7CFB88FF2CC331FF227327900C0C
                0C0C000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000002260537026507D13ABC
                42FF65FF75FF5BFC6AFF5CFD6BFF62FF70FF70FF7EFF6DFB79FF24C12AFF176E
                1B8F090C0B0C0000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000210337016306D237B63FFF59FA
                69FF4DF15CFF54F363FF6FF77CFF5FF86DFF55FA65FF62FF71FF60FB6EFF20BE
                27FF116B178F070C090C00000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000001C0237026406D133B63CFF4BEB5AFF3DE4
                4DFF56E963FF7EF088FF8AF294FF7CF287FF57F165FF4FF25FFF5AF96AFF59F7
                67FF1FBE25FF0E671390060C070C000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000180137035B0AD12FB43AFF39DD48FF34D743FF64E2
                70FF8BEA94FF89EB93FF7FEB8AFF82ED8CFF78EE84FF50EA5FFF48EB58FF53F3
                63FF56F263FF1FAF25FF095A0D8F040C060C0000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000002170437236428D234AC3EFF24CC34FF37CE46FF7CDF85FF94E6
                9CFF8AE592FF83E58DFF9AEEA3FF88EA91FF7DE887FF74E87FFF49E357FF41E3
                50FF4BEB5BFF4EE95CFF1B9820FF044D098F020C040C00000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000091D0B37527E57D147B051FF16BC25FF4DCB59FF93E09BFF98E29FFF8DE1
                94FF8AE192FF8CE494FF70D075FF7DDE86FF7EE387FF7BE385FF70E37AFF41DB
                50FF39DB48FF43E553FF47DF55FF17831CFF0044048F000C020C000000000000
                0000000000000000000000000000000000000000000000000000000000000015
                0034649168D063C26CFF15AF22FF70CF79FFA5E1ABFF99DEA0FF91DC98FF8EDD
                96FF97E19EFF54D360FF008603D86DC674F394EA9CFF79DE83FF77DE81FF6BDD
                76FF39D348FF31D340FF3BDD4AFF40D64DFF147518FF003D018F000C020C0000
                000000000000000000000000000000000000000000000000000000000000002F
                007960B166FF62C36AFF93D599FFAEE0B4FF9DDCA3FF98DB9EFF95DA9CFF9CDE
                A3FF51D05DFF02830EC30116031E1C47205B39C045F873DD7DFF7ADA83FF73D9
                7DFF66D871FF32CB40FF28CA37FF32D642FF38CC45FF126815FF0031018F0009
                010C00000000000000000000000000000000000000000000000000000000000B
                001B4C8551BAAFE5B5FFC2E2C6FFABD9AFFFA3D8A7FF9FD8A4FFA6DCABFF52CB
                5CFF007D07C40012011B0000000000000000003E035F20B52EF873D97DFF76D5
                7FFF6FD479FF62D26CFF2AC338FF1FC12EFF29CE38FF30C23DFF115F15FF0028
                008E0005010C0000000000000000000000000000000000000000000000000000
                0000000C00151C7824B963CA6CFFBFDEC3FFADD4B1FFB4D9B7FF55C75EFF0079
                02C40011011C00000000000000000000000000000000003D035E1DAF2BF871D5
                7BFF72D07BFF6CCF75FF5DCC67FF21BA30FF15B825FF1FC42FFF28BC36FF1162
                16FF0022018D0004000C00000000000000000000000000000000000000000000
                000000000000000A0015007000BA5FCD69FFE6EFE9FF62CC6CFF007800C40010
                001C000000000000000000000000000000000000000000000000003B015E18A9
                26F86DD077FF6ECC76FF67CA71FF58C662FF18B227FF0CAE1BFF15BB25FF20B5
                2EFF105F16FF0021018C0003000C000000000000000000000000000000000000
                00000000000000000000000D0015097B14B95ACC60FF088012C40011001C0000
                0000000000000000000000000000000000000000000000000000000000000038
                005F15A11FF86BC873FF6BC574FF64C56DFF53C05DFF0FA91DFF02A510FF0AB0
                1AFF17AD25FF0F6116FF0324078D0002000C0000000000000000000000000000
                000000000000000000000000000000110119003F006F00130120000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000034005F15991EF86DC175FF6CBC74FF65BC6EFF52B75BFF0C9C17FF0098
                09FF01A410FF0EA219FF3B8041FF2E45328D0104010C00000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000034005F189C22F871BC79FF6EB175FF67B26EFF54AB5CFF0C8C
                16FF008707FF009109FF199F25FF679C6BFF102B128A0002000B000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000000036005F199E22F873B979FF71AC76FF69AC6FFF55A3
                5DFF0D7C15FF007505FF007F07FF358E3CFF0B410DF20007001E000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000037005E199F22F874B87BFF72AB77FF6BAA
                71FF559E5DFF117517FF157B1EFF096210FB001F016500000002000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000037005E199F24F878B87EFF72A7
                78FF6CA671FF5BA562FF0C7215FB002300630000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000000000000037005F1D9F26F882BB
                88FF98C59DFF5DAC64FB032D0764000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000000000000037005E1D98
                24FC62B267FF2646296300000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000027
                0050002600540000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000}
              OnClick = sbtOkClick
            end
          end
          object DBGridEh3: TDBGridEh
            Left = 1
            Top = 1
            Width = 447
            Height = 375
            Align = alClient
            DataSource = dtsTipoMov
            Flat = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            FooterColor = clWindow
            FooterFont.Charset = DEFAULT_CHARSET
            FooterFont.Color = clWindowText
            FooterFont.Height = -11
            FooterFont.Name = 'MS Sans Serif'
            FooterFont.Style = []
            ParentFont = False
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clNavy
            TitleFont.Height = -11
            TitleFont.Name = 'Arial'
            TitleFont.Style = [fsBold]
            Columns = <
              item
                Checkboxes = True
                EditButtons = <>
                FieldName = 'FLAG'
                Footers = <>
                KeyList.Strings = (
                  '1'
                  '0')
                PickList.Strings = (
                  '1'
                  '0')
                Width = 19
              end
              item
                EditButtons = <>
                FieldName = 'CODTMV'
                Footers = <>
                Width = 70
              end
              item
                EditButtons = <>
                FieldName = 'NOME'
                Footers = <>
                Width = 314
              end>
          end
        end
      end
    end
  end
  object qProdutos: TQuery
    DatabaseName = 'BD'
    Left = 376
  end
  object dsProdutos: TDataSource
    DataSet = mdProdutos
    Left = 344
  end
  object mdProdutos: TJvMemoryData
    FieldDefs = <>
    DatasetClosed = True
    Left = 312
    object mdProdutosFLAG: TIntegerField
      DisplayLabel = ' '
      FieldName = 'FLAG'
    end
    object mdProdutosIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object mdProdutosCODIGOPRD: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGOPRD'
      Size = 25
    end
    object mdProdutosNOMEFANTASIA: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object mdProdutosALIQUOTA: TFloatField
      DisplayLabel = 'Vl. Al'#237'quota'
      FieldName = 'ALIQUOTA'
      DisplayFormat = '##,###,##0.00'
    end
    object mdProdutosPRECOUNITARIO: TFloatField
      DisplayLabel = 'Pre'#231'o Unit'#225'rio'
      FieldName = 'PRECOUNITARIO'
      DisplayFormat = '##,###,##0.00'
    end
    object mdProdutosQUANTIDADE: TFloatField
      DisplayLabel = 'Quantidade'
      FieldName = 'QUANTIDADE'
      DisplayFormat = '##,###,##0.00'
    end
    object mdProdutosCODUND: TStringField
      FieldName = 'CODUND'
      Size = 5
    end
  end
  object mdTemp: TJvMemoryData
    FieldDefs = <>
    DatasetClosed = True
    Left = 272
    object mdTempFLAG: TIntegerField
      FieldName = 'FLAG'
    end
    object mdTempIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object mdTempCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      Size = 25
    end
    object mdTempNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object mdTempALIQUOTA: TFloatField
      FieldName = 'ALIQUOTA'
    end
    object mdTempPRECOUNITARIO: TFloatField
      FieldName = 'PRECOUNITARIO'
    end
    object mdTempQUANTIDADE: TFloatField
      FieldName = 'QUANTIDADE'
    end
    object mdTempCODUND: TStringField
      FieldName = 'CODUND'
      Size = 10
    end
  end
  object qryPesagem: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM'
      
        ' (SELECT A.CODCOLIGADA,  A.IDPESAGEM NROPESAGEM, A.IDVEICULO , A' +
        '.CODMOTORISTA, ( SELECT NOME FROM CRMMOTORISTA WHERE CODMOTORIST' +
        'A = A.CODMOTORISTA AND CODCOLIGADA = A.CODCOLIGADA ) NOME,'
      
        ' ( SELECT DESCRICAO FROM CRMVEICULO WHERE IDVEICULO = A.IDVEICUL' +
        'O AND CODCOLIGADA = A.CODCOLIGADA ) DESCRICAOVEICULO,'
      'A.TARACAMINHAO, A.PESOBRUTO, A.PESOLIQUIDOTOTAL ,'
      
        '( SELECT NOME FROM FCFO WHERE CODCFO + '#39'-'#39' + CAST ( CODCOLIGADA ' +
        'AS VARCHAR ) = ( SELECT CODCFO + '#39'-'#39' + CAST ( CODCOLCFO AS VARCH' +
        'AR ) CODCFO FROM CRMMOVIMENTO WHERE IDMOV = B.IDMOV AND CODCOLIG' +
        'ADA = A.CODCOLIGADA ) ) NOMECLIENTE,'
      
        'CONVERT( VARCHAR(5), A.DATAHORACRIACAO, 108 ) HORA, A.DATACRIACA' +
        'O'
      'FROM CRMPESAGEM A, CRMITMMOVIMENTO B'
      'WHERE A.CODCOLIGADA  = B.CODCOLIGADA'
      'AND A.IDPESAGEM = B.IDPESAGEM'
      'AND A.IDMOV = B.IDMOV'
      ')X'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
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
    Left = 440
    object qryPesagemNROPESAGEM: TIntegerField
      DisplayLabel = 'n.'#186' da Pesagem'
      FieldName = 'NROPESAGEM'
    end
    object qryPesagemIDVEICULO: TIntegerField
      DisplayLabel = 'N.'#186' Va'#237'culo'
      FieldName = 'IDVEICULO'
    end
    object qryPesagemCODMOTORISTA: TStringField
      DisplayLabel = 'C'#243'd. Motorista'
      FieldName = 'CODMOTORISTA'
      FixedChar = True
      Size = 30
    end
    object qryPesagemNOME: TStringField
      DisplayLabel = 'Nome Motorista'
      FieldName = 'NOME'
      FixedChar = True
      Size = 100
    end
    object qryPesagemDESCRICAOVEICULO: TStringField
      DisplayLabel = 'Descri'#231#227'o Ve'#237'culo'
      FieldName = 'DESCRICAOVEICULO'
      FixedChar = True
      Size = 100
    end
    object qryPesagemTARACAMINHAO: TFloatField
      DisplayLabel = 'Tara da Pesagem'
      FieldName = 'TARACAMINHAO'
      DisplayFormat = '##,###,###0.0000'
    end
    object qryPesagemPESOBRUTO: TFloatField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PESOBRUTO'
      DisplayFormat = '##,###,###0.0000'
    end
    object qryPesagemPESOLIQUIDOTOTAL: TFloatField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PESOLIQUIDOTOTAL'
      DisplayFormat = '##,###,###0.0000'
    end
    object qryPesagemNOMECLIENTE: TStringField
      DisplayLabel = 'Nome do Cliente'
      FieldName = 'NOMECLIENTE'
      FixedChar = True
      Size = 60
    end
    object qryPesagemHORA: TStringField
      DisplayLabel = 'Hora da Pesagem'
      FieldName = 'HORA'
      FixedChar = True
      Size = 5
    end
    object qryPesagemDATACRIACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data'
      FieldName = 'DATACRIACAO'
    end
  end
  object dtsPesagem: TDataSource
    DataSet = qryPesagem
    Left = 408
  end
  object qryMensagem: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT DESCRICAO, IDENTIFICADOR '
      'FROM CRMMOTIVONAPROVA'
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
      '')
    Left = 504
    ParamData = <
      item
        DataType = ftString
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = ''
      end>
    object qryMensagemDESCRICAO: TMemoField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMMOTIVONAPROVA.DESCRICAO'
      OnGetText = qryMensagemDESCRICAOGetText
      BlobType = ftMemo
    end
    object qryMensagemIDENTIFICADOR: TStringField
      Tag = 1
      DisplayLabel = 'Identifica'#231#227'o'
      FieldName = 'IDENTIFICADOR'
      Origin = 'BD.CRMMOTIVONAPROVA.IDENTIFICADOR'
      FixedChar = True
      Size = 50
    end
  end
  object dtsMensagem: TDataSource
    DataSet = qryMensagem
    Left = 472
  end
  object PrintDBGridEh1: TPrintDBGridEh
    DBGridEh = DBGridEh1
    Options = []
    PageFooter.Font.Charset = DEFAULT_CHARSET
    PageFooter.Font.Color = clWindowText
    PageFooter.Font.Height = -11
    PageFooter.Font.Name = 'MS Sans Serif'
    PageFooter.Font.Style = []
    PageHeader.Font.Charset = DEFAULT_CHARSET
    PageHeader.Font.Color = clWindowText
    PageHeader.Font.Height = -11
    PageHeader.Font.Name = 'MS Sans Serif'
    PageHeader.Font.Style = []
    Units = MM
    Left = 464
    Top = 208
  end
  object qryTipoMovimento: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODTMV, NOME'
      'FROM TTMV'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      'AND CODTMV LIKE '#39'2.2%'#39
      ''
      ''
      ''
      ''
      ''
      ''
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
    Left = 232
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryTipoMovimentoCODTMV: TStringField
      FieldName = 'CODTMV'
      Origin = 'BD.TTMV.CODTMV'
      FixedChar = True
      Size = 10
    end
    object qryTipoMovimentoNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.TTMV.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dtsTipoMovimento: TDataSource
    DataSet = qryTipoMovimento
    Left = 200
  end
  object qryFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODFILIAL, NOME'
      'FROM GFILIAL'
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
      '')
    Left = 168
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryFilialCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
      Origin = 'BD.GFILIAL.CODFILIAL'
    end
    object qryFilialNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.GFILIAL.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dtsFilial: TDataSource
    DataSet = qryFilial
    Left = 136
  end
  object qryCPG: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCPG, NOME'
      'FROM TCPG'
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
      '')
    Left = 568
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryCPGCODCPG: TStringField
      FieldName = 'CODCPG'
      Origin = 'BD.TCPG.CODCPG'
      FixedChar = True
      Size = 5
    end
    object qryCPGNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.TCPG.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dtsCPG: TDataSource
    DataSet = qryCPG
    Left = 536
  end
  object qryFaturar: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM ('
      ''
      
        'SELECT C.IDLAN IDLANFLAN, A.IDMOV, A.CODCOLIGADA, A.CODFILIAL, A' +
        '.CODCFO, A.CODTMV,  A.CODCPG, C.IDLAN,'
      
        '( SELECT NOME FROM FCFO WHERE CODCOLIGADA = A.CODCOLCFO AND CODC' +
        'FO = A.CODCFO ) NOME,'
      
        '( SELECT NOME FROM FCFO WHERE CODCOLIGADA = A.CODCOLCFO AND CODC' +
        'FO = A.CODCFO ) NOMEFANTASIA,'
      'D.DESCRICAO PLANOFINANCEIRO, A.NUMEROMOV, D.CODTB1FLX,'
      
        '( SELECT CODIGOPRD FROM TPRD WHERE CODCOLIGADA = B.CODCOLIGADA A' +
        'ND IDPRD = B.IDPRD ) CODIGOPRD,'
      
        '( SELECT NOMEFANTASIA FROM TPRD WHERE CODCOLIGADA = B.CODCOLIGAD' +
        'A AND IDPRD = B.IDPRD ) DESCRICAOPRODUTO,'
      
        'C.NUMERODOCUMENTO, C.VALORORIGINAL, C.DATAVENCIMENTO, C.IDFAT, C' +
        '.NFOUDUP, A.DATAEMISSAO, 0 FLAG'
      ''
      'FROM TMOV A'
      
        'INNER JOIN TITMMOV B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.IDMO' +
        'V = A.IDMOV'
      
        'INNER JOIN FLAN C ON C.CODCOLIGADA = A.CODCOLIGADA AND C.IDMOV =' +
        ' A.IDMOV AND C.STATUSLAN = 0 AND NFOUDUP = 0'
      'INNER JOIN FTB1 D ON D.CODCOLIGADA = C.CODCOLIGADA'
      
        'INNER JOIN CRMRELACFATURAMENTO PR ON PR.CODCOLIGADA = A.CODCOLIG' +
        'ADA AND PR.CODFILIAL = A.CODFILIAL'
      
        '                                 AND PR.CODTB1FL = D.CODTB1FLX A' +
        'ND PR.IDPRD = B.IDPRD '
      'WHERE A.STATUS <> '#39'C'#39' '
      ''
      ')X'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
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
    object qryFaturarCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
    end
    object qryFaturarCODFILIAL: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
    end
    object qryFaturarCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qryFaturarCODTMV: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Tipo Movimento'
      FieldName = 'CODTMV'
      FixedChar = True
      Size = 10
    end
    object qryFaturarNOME: TStringField
      Tag = 1
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qryFaturarNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qryFaturarPLANOFINANCEIRO: TStringField
      Tag = 1
      DisplayLabel = 'Plano Financeiro'
      DisplayWidth = 40
      FieldName = 'PLANOFINANCEIRO'
      FixedChar = True
      Size = 40
    end
    object qryFaturarNUMEROMOV: TStringField
      Tag = 1
      DisplayLabel = 'N'#250'mero NF'
      FieldName = 'NUMEROMOV'
      FixedChar = True
      Size = 35
    end
    object qryFaturarCODIGOPRD: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qryFaturarDESCRICAOPRODUTO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'DESCRICAOPRODUTO'
      FixedChar = True
      Size = 100
    end
    object qryFaturarNUMERODOCUMENTO: TStringField
      Tag = 1
      DisplayLabel = 'Documento'
      FieldName = 'NUMERODOCUMENTO'
      FixedChar = True
      Size = 40
    end
    object qryFaturarVALORORIGINAL: TFloatField
      Tag = 1
      DisplayLabel = 'Vr. Original'
      FieldName = 'VALORORIGINAL'
      DisplayFormat = '##,###,###0.00'
    end
    object qryFaturarDATAVENCIMENTO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Vencimento'
      FieldName = 'DATAVENCIMENTO'
    end
    object qryFaturarIDFAT: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. Fatura'
      FieldName = 'IDFAT'
    end
    object qryFaturarNFOUDUP: TSmallintField
      Tag = 1
      DisplayLabel = 'NF ou Dup'
      FieldName = 'NFOUDUP'
    end
    object qryFaturarDATAEMISSAO: TDateTimeField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object qryFaturarIDLAN: TIntegerField
      FieldName = 'IDLAN'
    end
    object qryFaturarIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object qryFaturarCODCPG: TStringField
      FieldName = 'CODCPG'
      FixedChar = True
      Size = 5
    end
    object qryFaturarCODTB1FLX: TStringField
      FieldName = 'CODTB1FLX'
      FixedChar = True
      Size = 25
    end
    object qryFaturarIDLANFLAN: TIntegerField
      FieldName = 'IDLANFLAN'
    end
    object qryFaturarFLAG: TSmallintField
      DisplayLabel = ' '
      FieldName = 'FLAG'
    end
  end
  object dtsFaturar: TDataSource
    DataSet = qryFaturar
    Left = 641
    Top = 1
  end
  object qryPreFatura: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      
        ' SELECT CODTMV, CODCFO, NOME , CODIGOPRD, CODCPG, DESCRICAOPRODU' +
        'TO, DATAVENCIMENTO, CODTB1FLX PLANOFINANCEIRO, CODFILIAL, SUM( V' +
        'ALORORIGINAL ) VALORORIGINAL FROM ( '
      ''
      'SELECT * FROM ('
      ''
      'SELECT A.CODCOLIGADA, A.CODFILIAL, A.CODCFO, A.CODTMV, A.CODCPG,'
      
        '( SELECT NOME FROM FCFO WHERE CODCOLIGADA = A.CODCOLCFO AND CODC' +
        'FO = A.CODCFO ) NOME,'
      
        '( SELECT NOME FROM FCFO WHERE CODCOLIGADA = A.CODCOLCFO AND CODC' +
        'FO = A.CODCFO ) NOMEFANTASIA,'
      'D.DESCRICAO PLANOFINANCEIRO, A.NUMEROMOV,  D.CODTB1FLX, '
      
        '( SELECT CODIGOPRD FROM TPRD WHERE CODCOLIGADA = B.CODCOLIGADA A' +
        'ND IDPRD = B.IDPRD ) CODIGOPRD,'
      
        '( SELECT NOMEFANTASIA FROM TPRD WHERE CODCOLIGADA = B.CODCOLIGAD' +
        'A AND IDPRD = B.IDPRD ) DESCRICAOPRODUTO,'
      
        'C.NUMERODOCUMENTO, C.VALORORIGINAL, C.DATAVENCIMENTO, C.IDFAT, C' +
        '.NFOUDUP, A.DATAEMISSAO'
      ''
      'FROM TMOV A'
      
        'INNER JOIN TITMMOV B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.IDMO' +
        'V = A.IDMOV'
      
        'INNER JOIN CRMLANCAMENTO C ON C.CODCOLIGADA = A.CODCOLIGADA AND ' +
        'C.IDMOV = A.IDMOV'
      'INNER JOIN FTB1 D ON D.CODCOLIGADA = C.CODCOLIGADA'
      
        'INNER JOIN CRMRELACFATURAMENTO PR ON PR.CODCOLIGADA = A.CODCOLIG' +
        'ADA AND PR.CODFILIAL = A.CODFILIAL'
      
        '                                 AND PR.CODTB1FL = D.CODTB1FLX A' +
        'ND PR.IDPRD = B.IDPRD '
      ''
      ''
      ''
      ')X'
      ''
      ' )F  '
      ''
      
        'GROUP BY CODTMV, CODCFO, NOME, CODIGOPRD, CODCPG, DESCRICAOPRODU' +
        'TO, DATAVENCIMENTO,  CODTB1FLX , PLANOFINANCEIRO, CODFILIAL'
      'ORDER BY CODTMV, CODCFO, CODIGOPRD, CODCPG, DATAVENCIMENTO ')
    Left = 824
    object qryPreFaturaCODTMV: TStringField
      DisplayLabel = 'Tipo de Movimento'
      FieldName = 'CODTMV'
      FixedChar = True
      Size = 10
    end
    object qryPreFaturaCODCFO: TStringField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qryPreFaturaNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qryPreFaturaCODIGOPRD: TStringField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qryPreFaturaDESCRICAOPRODUTO: TStringField
      DisplayLabel = 'Descricao'
      FieldName = 'DESCRICAOPRODUTO'
      FixedChar = True
      Size = 100
    end
    object qryPreFaturaDATAVENCIMENTO: TDateTimeField
      DisplayLabel = 'Vencimento'
      FieldName = 'DATAVENCIMENTO'
    end
    object qryPreFaturaVALORORIGINAL: TFloatField
      DisplayLabel = 'Vr. Original'
      FieldName = 'VALORORIGINAL'
      DisplayFormat = '##,###,###0.00'
    end
    object qryPreFaturaPLANOFINANCEIRO: TStringField
      DisplayWidth = 25
      FieldName = 'PLANOFINANCEIRO'
      FixedChar = True
      Size = 25
    end
    object qryPreFaturaCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object qryPreFaturaCODCPG: TStringField
      FieldName = 'CODCPG'
      FixedChar = True
      Size = 5
    end
  end
  object dtsPreFatura: TDataSource
    DataSet = qryPreFatura
    Left = 792
  end
  object mdTipoMov: TJvMemoryData
    FieldDefs = <>
    DatasetClosed = True
    Left = 72
    Top = 8
    object mdTipoMovFLAG: TIntegerField
      DisplayLabel = ' '
      FieldName = 'FLAG'
    end
    object mdTipoMovCODTMV: TStringField
      DisplayLabel = 'C'#243'd. Tipo Movimento'
      FieldName = 'CODTMV'
      Size = 30
    end
    object mdTipoMovNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 100
    end
  end
  object dtsTipoMov: TDataSource
    DataSet = mdTipoMov
    Left = 104
    Top = 8
  end
  object mdFaturaVisualiza: TJvMemoryData
    FieldDefs = <>
    DatasetClosed = True
    AfterOpen = mdFaturaVisualizaAfterOpen
    Left = 72
    Top = 72
    object mdFaturaVisualizaFLAG: TIntegerField
      DisplayLabel = ' '
      FieldName = 'FLAG'
    end
    object mdFaturaVisualizaCODTMV: TStringField
      DisplayLabel = 'Tipo de Movimento'
      FieldName = 'CODTMV'
      FixedChar = True
      Size = 10
    end
    object mdFaturaVisualizaCODCFO: TStringField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object mdFaturaVisualizaNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object mdFaturaVisualizaCODIGOPRD: TStringField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object mdFaturaVisualizaDESCRICAOPRODUTO: TStringField
      DisplayLabel = 'Descricao'
      FieldName = 'DESCRICAOPRODUTO'
      FixedChar = True
      Size = 100
    end
    object mdFaturaVisualizaDATAVENCIMENTO: TDateTimeField
      DisplayLabel = 'Vencimento'
      FieldName = 'DATAVENCIMENTO'
    end
    object mdFaturaVisualizaVALORORIGINAL: TFloatField
      DisplayLabel = 'Vr. Original'
      FieldName = 'VALORORIGINAL'
      DisplayFormat = '##,###,###0.000'
    end
    object mdFaturaVisualizaPLANOFINANCEIRO: TStringField
      FieldName = 'PLANOFINANCEIRO'
      Size = 30
    end
    object mdFaturaVisualizaCODFILIAL: TIntegerField
      FieldName = 'CODFILIAL'
    end
    object mdFaturaVisualizaCODCPG: TStringField
      FieldName = 'CODCPG'
      Size = 15
    end
    object mdFaturaVisualizaIDLAN: TStringField
      DisplayWidth = 5000
      FieldName = 'IDLAN'
      Size = 5000
    end
    object mdFaturaVisualizaVALORORIGINAL2: TFloatField
      FieldName = 'VALORORIGINAL2'
      DisplayFormat = '##,###,###0.000'
    end
  end
  object dtsFaturaVizualiza: TDataSource
    DataSet = mdFaturaVisualiza
    Left = 104
    Top = 72
  end
  object qryItmFatura: TQuery
    DatabaseName = 'BD'
    DataSource = dtsFaturaVizualiza
    SQL.Strings = (
      'SELECT * FROM ('
      ''
      
        'SELECT A.IDMOV, A.CODCOLIGADA, A.CODFILIAL, A.CODCFO, A.CODTMV, ' +
        ' A.CODCPG, C.IDLAN,'
      
        '( SELECT NOME FROM FCFO WHERE CODCOLIGADA = A.CODCOLCFO AND CODC' +
        'FO = A.CODCFO ) NOME,'
      
        '( SELECT NOME FROM FCFO WHERE CODCOLIGADA = A.CODCOLCFO AND CODC' +
        'FO = A.CODCFO ) NOMEFANTASIA,'
      'D.DESCRICAO PLANOFINANCEIRO, A.NUMEROMOV, D.CODTB1FLX,'
      
        '( SELECT CODIGOPRD FROM TPRD WHERE CODCOLIGADA = B.CODCOLIGADA A' +
        'ND IDPRD = B.IDPRD ) CODIGOPRD,'
      
        '( SELECT NOMEFANTASIA FROM TPRD WHERE CODCOLIGADA = B.CODCOLIGAD' +
        'A AND IDPRD = B.IDPRD ) DESCRICAOPRODUTO,'
      
        'C.NUMERODOCUMENTO, C.VALORORIGINAL, C.DATAVENCIMENTO, C.IDFAT, C' +
        '.NFOUDUP, A.DATAEMISSAO'
      ''
      'FROM TMOV A'
      
        'INNER JOIN TITMMOV B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.IDMO' +
        'V = A.IDMOV'
      
        'INNER JOIN CRMLANCAMENTO C ON C.CODCOLIGADA = A.CODCOLIGADA AND ' +
        'C.IDMOV = A.IDMOV AND C.STATUSLAN = 0 AND C.NFOUDUP <> 2 AND C.F' +
        'LAG = 0'
      'INNER JOIN FTB1 D ON D.CODCOLIGADA = C.CODCOLIGADA'
      
        'INNER JOIN CRMRELACFATURAMENTO PR ON PR.CODCOLIGADA = A.CODCOLIG' +
        'ADA AND PR.CODFILIAL = A.CODFILIAL'
      
        '                                 AND PR.CODTB1FL = D.CODTB1FLX A' +
        'ND PR.IDPRD = B.IDPRD '
      'WHERE A.STATUS <> '#39'C'#39
      ''
      ')X'
      ''
      'WHERE CODTMV = :CODTMV'
      'AND CODCFO = :CODCFO'
      'AND CODIGOPRD = :CODIGOPRD'
      'AND DATAVENCIMENTO = :DATAVENCIMENTO'
      'AND CODTB1FLX = :PLANOFINANCEIRO'
      'AND CODFILIAL = :CODFILIAL'
      'AND DATAEMISSAO BETWEEN :DATAINI AND :DATAFIM'
      'AND CODCPG <> :CODCPG'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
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
    Left = 696
    ParamData = <
      item
        DataType = ftFixedChar
        Name = 'CODTMV'
        ParamType = ptUnknown
        Size = 11
      end
      item
        DataType = ftFixedChar
        Name = 'CODCFO'
        ParamType = ptUnknown
        Size = 26
      end
      item
        DataType = ftFixedChar
        Name = 'CODIGOPRD'
        ParamType = ptUnknown
        Size = 31
      end
      item
        DataType = ftDateTime
        Name = 'DATAVENCIMENTO'
        ParamType = ptUnknown
        Size = 8
      end
      item
        DataType = ftString
        Name = 'PLANOFINANCEIRO'
        ParamType = ptUnknown
        Size = 31
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptUnknown
        Size = 4
      end
      item
        DataType = ftDateTime
        Name = 'DATAINI'
        ParamType = ptUnknown
        Value = 0d
      end
      item
        DataType = ftDateTime
        Name = 'DATAFIM'
        ParamType = ptUnknown
        Value = 0d
      end
      item
        DataType = ftString
        Name = 'CODCPG'
        ParamType = ptUnknown
        Size = 16
      end>
    object qryItmFaturaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object qryItmFaturaCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object qryItmFaturaCODCFO: TStringField
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qryItmFaturaCODTMV: TStringField
      FieldName = 'CODTMV'
      FixedChar = True
      Size = 10
    end
    object qryItmFaturaCODCPG: TStringField
      FieldName = 'CODCPG'
      FixedChar = True
      Size = 5
    end
    object qryItmFaturaNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qryItmFaturaNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qryItmFaturaPLANOFINANCEIRO: TStringField
      FieldName = 'PLANOFINANCEIRO'
      FixedChar = True
      Size = 40
    end
    object qryItmFaturaNUMEROMOV: TStringField
      FieldName = 'NUMEROMOV'
      FixedChar = True
      Size = 35
    end
    object qryItmFaturaCODTB1FLX: TStringField
      FieldName = 'CODTB1FLX'
      FixedChar = True
      Size = 25
    end
    object qryItmFaturaCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qryItmFaturaDESCRICAOPRODUTO: TStringField
      FieldName = 'DESCRICAOPRODUTO'
      FixedChar = True
      Size = 100
    end
    object qryItmFaturaNUMERODOCUMENTO: TStringField
      FieldName = 'NUMERODOCUMENTO'
      FixedChar = True
      Size = 40
    end
    object qryItmFaturaVALORORIGINAL: TFloatField
      FieldName = 'VALORORIGINAL'
    end
    object qryItmFaturaDATAVENCIMENTO: TDateTimeField
      FieldName = 'DATAVENCIMENTO'
    end
    object qryItmFaturaIDFAT: TIntegerField
      FieldName = 'IDFAT'
    end
    object qryItmFaturaNFOUDUP: TSmallintField
      FieldName = 'NFOUDUP'
    end
    object qryItmFaturaDATAEMISSAO: TDateTimeField
      FieldName = 'DATAEMISSAO'
    end
    object qryItmFaturaIDLAN: TIntegerField
      FieldName = 'IDLAN'
    end
    object qryItmFaturaIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
  end
  object dtsItmFatura: TDataSource
    DataSet = qryItmFatura
    Left = 729
    Top = 1
  end
  object qryCFOPdelphi: TQuery
    DatabaseName = 'DBSGA'
    SQL.Strings = (
      'SELECT NOPNUM3, NOPCOD, NOPNOME FROM NATUREZAOPERACAO'
      'ORDER BY NOPNOME ')
    Left = 1096
    Top = 16
    object qryCFOPdelphiNOPNUM3: TStringField
      FieldName = 'NOPNUM3'
      Origin = 'DBSGA.NATUREZAOPERACAO.NOPNUM3'
      Size = 10
    end
    object qryCFOPdelphiNOPCOD: TIntegerField
      FieldName = 'NOPCOD'
      Origin = 'DBSGA.NATUREZAOPERACAO.NOPCOD'
    end
    object qryCFOPdelphiNOPNOME: TStringField
      FieldName = 'NOPNOME'
      Origin = 'DBSGA.NATUREZAOPERACAO.NOPNOME'
      Size = 40
    end
  end
  object dtsCFOPdelphi: TDataSource
    DataSet = qryCFOPdelphi
    Left = 1064
    Top = 16
  end
  object qryCFOPRM: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDNAT, CODNAT, NOME FROM DCFOP'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      
        'AND IDNAT NOT IN( SELECT IDNAT FROM CRMCFOPDELPHI WHERE CODCOLIG' +
        'ADA = :CODCOLIGADA)'
      'ORDER BY NOME')
    Left = 1024
    Top = 16
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
      end>
    object qryCFOPRMIDNAT: TIntegerField
      FieldName = 'IDNAT'
      Origin = 'BD.DCFOP.IDNAT'
    end
    object qryCFOPRMCODNAT: TStringField
      FieldName = 'CODNAT'
      Origin = 'BD.DCFOP.CODNAT'
      FixedChar = True
    end
    object qryCFOPRMNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.DCFOP.NOME'
      FixedChar = True
      Size = 50
    end
  end
  object dtsCfopRM: TDataSource
    DataSet = qryCFOPRM
    Left = 992
    Top = 16
  end
  object mdAmarraNatureza: TJvMemoryData
    FieldDefs = <>
    DatasetClosed = True
    AfterOpen = mdFaturaVisualizaAfterOpen
    Left = 80
    Top = 208
    object mdAmarraNaturezaCODCOLIGADA: TSmallintField
      DisplayLabel = 'Cod. Coligada'
      FieldName = 'CODCOLIGADA'
    end
    object mdAmarraNaturezaIDLIGACAO: TIntegerField
      DisplayLabel = 'Id. Liga'#231#227'o'
      FieldName = 'IDLIGACAO'
    end
    object mdAmarraNaturezaIDNAT: TIntegerField
      DisplayLabel = 'Natureza RM'
      FieldName = 'IDNAT'
    end
    object mdAmarraNaturezaNOPCOD: TIntegerField
      DisplayLabel = 'Natureza Delphi'
      FieldName = 'NOPCOD'
    end
  end
  object dtsAmarraNatureza: TDataSource
    DataSet = mdAmarraNatureza
    Left = 112
    Top = 208
  end
  object Query1: TQuery
    Left = 256
    Top = 80
  end
  object qryFaturas: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCOLIGADA, IDLAN, IDFAT, NUMERODOCUMENTO , '
      
        'CODCFO, ( SELECT NOME FROM FCFO WHERE CODCOLIGADA = FLAN.CODCOLC' +
        'FO AND CODCFO = FLAN.CODCFO ) NOME,'
      'VALORORIGINAL'
      'FROM FLAN'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      'AND STATUSLAN = 0'
      'AND NFOUDUP = 2'
      'AND DATAEMISSAO BETWEEN :DATAINI AND :DATAFIM'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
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
    Left = 1096
    Top = 64
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = 'DATAINI'
        ParamType = ptUnknown
        Value = 0d
      end
      item
        DataType = ftDateTime
        Name = 'DATAFIM'
        ParamType = ptUnknown
        Value = 0d
      end>
    object qryFaturasCODCOLIGADA: TSmallintField
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
    end
    object qryFaturasIDLAN: TIntegerField
      DisplayLabel = 'Identificador'
      FieldName = 'IDLAN'
    end
    object qryFaturasIDFAT: TIntegerField
      DisplayLabel = 'Id. Fatura'
      FieldName = 'IDFAT'
    end
    object qryFaturasNUMERODOCUMENTO: TStringField
      DisplayLabel = 'Numero Documento'
      FieldName = 'NUMERODOCUMENTO'
      FixedChar = True
      Size = 40
    end
    object qryFaturasCODCFO: TStringField
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qryFaturasNOME: TStringField
      DisplayLabel = 'Nome Cliente'
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qryFaturasVALORORIGINAL: TFloatField
      DisplayLabel = 'Vr. Original'
      FieldName = 'VALORORIGINAL'
      DisplayFormat = '##,###,###0.00'
    end
  end
  object dtsFaturas: TDataSource
    DataSet = qryFaturas
    Left = 1064
    Top = 56
  end
  object pmFatura: TPopupMenu
    Left = 328
    Top = 112
    object Apagar1: TMenuItem
      Caption = 'Apagar'
      OnClick = Apagar1Click
    end
  end
  object qFinanceiro: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT HISTORICO, NUMERODOCUMENTO, DATAEMISSAO, VALORORIGINAL, D' +
        'ATAVENCIMENTO, ( VALORORIGINAL+VALORJUROS-VALORDESCONTO ) AS VAL' +
        'ORLIQ, DATABAIXA,'
      
        '( CASE WHEN STATUSLAN = 0 THEN ( CASE WHEN GETDATE() > DATAVENCI' +
        'MENTO THEN DATEDIFF( D, GETDATE(), DATAVENCIMENTO ) ELSE 0 END )' +
        ' ELSE DATEDIFF( D, DATABAIXA, DATAVENCIMENTO ) END ) AS DIAS,'
      'FLAN.CODCXA'
      'FROM FLAN '
      'WHERE CODCOLIGADA =:P_CODCOLIGADA AND '
      '      CODCFO = :P_CODCFO AND'
      '      CODCOLCFO =:P_CODCOLCFO AND'
      '      PAGREC = 1 AND NFOUDUP <> 2'
      ''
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
    Left = 880
    Top = 65
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end>
    object qFinanceiroNUMERODOCUMENTO: TStringField
      DisplayLabel = 'N'#186' Documento'
      FieldName = 'NUMERODOCUMENTO'
      FixedChar = True
      Size = 40
    end
    object qFinanceiroDATAVENCIMENTO: TDateTimeField
      DisplayLabel = 'Vencimento'
      FieldName = 'DATAVENCIMENTO'
    end
    object qFinanceiroDATABAIXA: TDateTimeField
      DisplayLabel = 'Data de Baixa'
      FieldName = 'DATABAIXA'
    end
    object qFinanceiroDIAS: TIntegerField
      DisplayLabel = 'Dias Atraso'
      FieldName = 'DIAS'
    end
    object qFinanceiroDATAEMISSAO: TDateTimeField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object qFinanceiroHISTORICO: TStringField
      DisplayLabel = 'Hist'#243'rico do Banco'
      FieldName = 'HISTORICO'
      FixedChar = True
      Size = 255
    end
    object qFinanceiroVALORLIQ: TFloatField
      DisplayLabel = 'Valor Liquido'
      FieldName = 'VALORLIQ'
      DisplayFormat = '###,##0.00'
    end
    object qFinanceiroVALORORIGINAL: TFloatField
      DisplayLabel = 'Valor Original'
      FieldName = 'VALORORIGINAL'
      DisplayFormat = '###,##0.00'
    end
    object qFinanceiroCODCXA: TStringField
      DisplayLabel = 'Conta/Caixa'
      FieldName = 'CODCXA'
      FixedChar = True
      Size = 10
    end
  end
  object dsFinanceiro: TDataSource
    DataSet = qFinanceiro
    Left = 848
    Top = 65
  end
  object qMovimentos: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT * FROM (  SELECT TMOV.CODTMV, TMOV.IDMOV, TMOV.DATAEMISSA' +
        'O, TMOV.NUMEROMOV, TCPG.NOME, NORDEM, '
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN TMOV.VALORL' +
        'IQUIDO * -1 ELSE TMOV.VALORLIQUIDO END VALORLIQUIDO,'
      
        'CASE WHEN TMOV.FRETECIFOUFOB = 1 THEN '#39'CIF'#39' ELSE '#39'FOB'#39' END CIFOU' +
        'FOB, '
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN ISNULL(TMOV' +
        '.VALORFRETE,0) * -1 ELSE ISNULL(TMOV.VALORFRETE,0) END VALORFRET' +
        'E,'
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN ISNULL(TMOV' +
        '.VALORDESC,0) * -1 ELSE ISNULL(TMOV.VALORDESC,0) END VALORDESC,'
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN ISNULL(TMOV' +
        '.VALORDESP,0) * -1 ELSE ISNULL(TMOV.VALORDESP,0) END VALORDESP,'
      'TMOV.CODTRA,  '
      
        '( SELECT NOME FROM TTRA X WHERE TMOV.CODCOLIGADA = X.CODCOLIGADA' +
        ' AND TMOV.CODTRA = X.CODTRA ) NOMETRA1,  TMOV.CODTRA2, '
      
        '( SELECT NOME FROM TTRA X WHERE TMOV.CODCOLIGADA = X.CODCOLIGADA' +
        ' AND TMOV.CODTRA2 = X.CODTRA ) NOMETRA2,  '
      'TMOV.CAMPOLIVRE1, TITMMOV.CODTB3FAT, TITMMOV.CAMPOLIVRE,'
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN TITMMOV.QUA' +
        'NTIDADE * -1 ELSE TITMMOV.QUANTIDADE END QUANTIDADE,'
      'TITMMOV.PRECOUNITARIO,  '
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN'
      
        '   (TITMMOV.QUANTIDADE * TITMMOV.PRECOUNITARIO) * -1 ELSE (TITMM' +
        'OV.QUANTIDADE * TITMMOV.PRECOUNITARIO) END TOTAL_ITEM, '
      'TPRD.CODIGOPRD, TPRD.DESCRICAO DESC_PRODUTO,  '
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN ISNULL(TITM' +
        'MOV.VALORDESC,0) * -1 ELSE ISNULL(TITMMOV.VALORDESC,0) END DESC_' +
        'ITEM,'
      
        '(TITMMOV.PRECOUNITARIO-ISNULL(TITMMOV.VALORDESC,0)) UNITARIO_DES' +
        'C,  '
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN ((TITMMOV.P' +
        'RECOUNITARIO- ISNULL(TITMMOV.VALORDESC,0)) * TITMMOV.QUANTIDADE)' +
        ' * -1 ELSE ((TITMMOV.PRECOUNITARIO- ISNULL(TITMMOV.VALORDESC,0))' +
        ' * TITMMOV.QUANTIDADE) END  TOTCOMDESC,'
      'TMOV.CODCFO, FCFO.NOME NOMECLI, '
      'TITMMOV.DATAENTREGA,'
      'TMOV.SERIE, TMOV.CODFILIAL, TMOV.DATAEXTRA1, TMOV.CAMPOLIVRE2, '
      
        '(SELECT NOME FROM GFILIAL WHERE TMOV.CODCOLIGADA = GFILIAL.CODCO' +
        'LIGADA AND TMOV.CODFILIAL = GFILIAL.CODFILIAL) NOMEFILIAL, TMOV.' +
        'DATAEXTRA2'
      'FROM TMOV '
      
        'LEFT OUTER JOIN TCPG ON (TMOV.CODCOLIGADA = TCPG.CODCOLIGADA AND' +
        ' TMOV.CODCPG = TCPG.CODCPG)  '
      
        'LEFT OUTER JOIN FCFO ON (TMOV.CODCOLCFO = FCFO.CODCOLIGADA AND T' +
        'MOV.CODCFO = FCFO.CODCFO)  '
      
        'LEFT OUTER JOIN TITMMOV ON (TITMMOV.CODCOLIGADA = TMOV.CODCOLIGA' +
        'DA AND TITMMOV.IDMOV = TMOV.IDMOV)  '
      
        'LEFT OUTER JOIN TPRD ON (TPRD.CODCOLIGADA = TITMMOV.CODCOLIGADA ' +
        'AND TPRD.IDPRD = TITMMOV.IDPRD)  '
      
        'LEFT OUTER JOIN TTRA ON (TTRA.CODCOLIGADA = TMOV.CODCOLIGADA AND' +
        ' TTRA.CODTRA = TMOV.CODTRA)  '
      'WHERE TMOV.CODCOLIGADA =:P_CODCOLIGADA AND '
      'TMOV.CODCFO =:P_CODCFO AND'
      'TMOV.CODCOLCFO =:P_CODCOLCFO'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ') X'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      'ORDER BY DATAEMISSAO DESC')
    Left = 880
    Top = 104
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end>
    object qMovimentosCODTMV: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Mov.'
      FieldName = 'CODTMV'
      FixedChar = True
      Size = 10
    end
    object qMovimentosIDMOV: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. Movimento'
      FieldName = 'IDMOV'
    end
    object qMovimentosDATAEMISSAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object qMovimentosNUMEROMOV: TStringField
      Tag = 1
      DisplayLabel = 'N'#186' Movimento'
      FieldName = 'NUMEROMOV'
      FixedChar = True
      Size = 35
    end
    object qMovimentosNOME: TStringField
      Tag = 1
      DisplayLabel = 'Cond. Pagto'
      FieldName = 'NOME'
      FixedChar = True
      Size = 100
    end
    object qMovimentosNORDEM: TStringField
      Tag = 1
      DisplayLabel = 'Ped. Cliente'
      FieldName = 'NORDEM'
      FixedChar = True
    end
    object qMovimentosVALORLIQUIDO: TFloatField
      Tag = 1
      DisplayLabel = 'Vl Tot NF'
      FieldName = 'VALORLIQUIDO'
      DisplayFormat = '##,###,##0.00'
    end
    object qMovimentosCIFOUFOB: TStringField
      Tag = 1
      DisplayLabel = 'CIF ou FOB'
      FieldName = 'CIFOUFOB'
      FixedChar = True
      Size = 3
    end
    object qMovimentosVALORFRETE: TFloatField
      Tag = 1
      DisplayLabel = 'Vl. Frete'
      FieldName = 'VALORFRETE'
      DisplayFormat = '##,###,##0.00'
    end
    object qMovimentosVALORDESC: TFloatField
      Tag = 1
      DisplayLabel = 'Desconto'
      FieldName = 'VALORDESC'
      DisplayFormat = '##,###,##0.00'
    end
    object qMovimentosVALORDESP: TFloatField
      Tag = 1
      DisplayLabel = 'VL Despesa'
      FieldName = 'VALORDESP'
      DisplayFormat = '##,###,##0.00'
    end
    object qMovimentosCODTRA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Transp 1'
      FieldName = 'CODTRA'
      FixedChar = True
      Size = 5
    end
    object qMovimentosNOMETRA1: TStringField
      Tag = 1
      DisplayLabel = 'Transp 1'
      FieldName = 'NOMETRA1'
      FixedChar = True
      Size = 40
    end
    object qMovimentosCODTRA2: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Transp 2'
      FieldName = 'CODTRA2'
      FixedChar = True
      Size = 5
    end
    object qMovimentosNOMETRA2: TStringField
      Tag = 1
      DisplayLabel = 'Transp 2'
      FieldName = 'NOMETRA2'
      FixedChar = True
      Size = 40
    end
    object qMovimentosCAMPOLIVRE1: TStringField
      Tag = 1
      DisplayLabel = 'Contato'
      FieldName = 'CAMPOLIVRE1'
      FixedChar = True
      Size = 100
    end
    object qMovimentosQUANTIDADE: TFloatField
      Tag = 1
      DisplayLabel = 'Quantidade'
      FieldName = 'QUANTIDADE'
      DisplayFormat = '##,###,##0.00'
    end
    object qMovimentosPRECOUNITARIO: TFloatField
      Tag = 1
      DisplayLabel = 'Pr'#231' Unit'
      FieldName = 'PRECOUNITARIO'
      DisplayFormat = '##,###,##0.00'
    end
    object qMovimentosTOTAL_ITEM: TFloatField
      Tag = 1
      DisplayLabel = 'Total do Item'
      FieldName = 'TOTAL_ITEM'
      DisplayFormat = '##,###,##0.00'
    end
    object qMovimentosCODIGOPRD: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qMovimentosDESC_PRODUTO: TStringField
      Tag = 1
      DisplayLabel = 'Desc. Produto'
      FieldName = 'DESC_PRODUTO'
      FixedChar = True
      Size = 240
    end
    object qMovimentosDESC_ITEM: TFloatField
      Tag = 1
      DisplayLabel = 'Desconto. Item'
      FieldName = 'DESC_ITEM'
      DisplayFormat = '##,###,##0.00'
    end
    object qMovimentosUNITARIO_DESC: TFloatField
      Tag = 1
      DisplayLabel = 'Pr'#231' c/ Desc'
      FieldName = 'UNITARIO_DESC'
      DisplayFormat = '##,###,##0.00'
    end
    object qMovimentosTOTCOMDESC: TFloatField
      Tag = 1
      DisplayLabel = 'Tot. Com Desconto'
      FieldName = 'TOTCOMDESC'
      DisplayFormat = '##,###,##0.00'
    end
    object qMovimentosCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qMovimentosNOMECLI: TStringField
      Tag = 1
      DisplayLabel = 'Cliente'
      FieldName = 'NOMECLI'
      FixedChar = True
      Size = 60
    end
    object qMovimentosDATAENTREGA: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Entrega'
      FieldName = 'DATAENTREGA'
    end
    object qMovimentosSERIE: TStringField
      Tag = 1
      DisplayLabel = 'S'#233'rie'
      FieldName = 'SERIE'
      FixedChar = True
      Size = 8
    end
    object qMovimentosCODFILIAL: TSmallintField
      Tag = 1
      DisplayLabel = 'Filial'
      FieldName = 'CODFILIAL'
    end
    object qMovimentosNOMEFILIAL: TStringField
      Tag = 1
      DisplayLabel = 'Nome Filial'
      FieldName = 'NOMEFILIAL'
      FixedChar = True
      Size = 60
    end
    object qMovimentosDATAEXTRA1: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Canhoto'
      FieldName = 'DATAEXTRA1'
    end
    object qMovimentosCAMPOLIVRE2: TStringField
      Tag = 1
      DisplayLabel = 'Redespacho'
      FieldName = 'CAMPOLIVRE2'
      FixedChar = True
      Size = 100
    end
    object qMovimentosCAMPOLIVRE: TStringField
      Tag = 1
      DisplayLabel = 'Pre'#231'o Dolar'
      FieldName = 'CAMPOLIVRE'
      FixedChar = True
      Size = 15
    end
    object qMovimentosDATAEXTRA2: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data de Faturamento'
      FieldName = 'DATAEXTRA2'
    end
  end
  object dsMovimentos: TDataSource
    DataSet = qMovimentos
    Left = 816
    Top = 200
  end
  object qCliPorCNPJ: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT CODCFO, NOME, LIMITECREDITO, ISNULL(VLFIM_AVENCER,0) A_VE' +
        'NCER, ISNULL(VLFIM_VENCIDO,0) VENCIDO,  ISNULL(VALORCONS, 0) VAL' +
        'ORCONS,'
      
        '       LIMITECREDITO - (ISNULL(VLFIM_AVENCER,0) + ISNULL(VLFIM_V' +
        'ENCIDO,0) + ISNULL(VALORCONS, 0)) SALDO'
      'FROM ('
      'SELECT CODCFO, NOME, LIMITECREDITO,'
      
        '( SELECT SUM( VALORORIGINAL+VALORJUROS-VALORDESCONTO ) AS VALORL' +
        'IQ '
      '  FROM FLAN WHERE '
      '  CODCOLIGADA =:P_CODCOLIGADA AND '
      '  CODCFO = FCFO.CODCFO AND '
      '  CODCOLCFO = FCFO.CODCOLIGADA AND '
      
        '  STATUSLAN=0 AND PAGREC = 1 AND DATAVENCIMENTO >= GETDATE() ) V' +
        'LFIM_AVENCER,'
      
        '( SELECT SUM( VALORORIGINAL+VALORJUROS-VALORDESCONTO ) AS VALORL' +
        'IQ '
      '  FROM FLAN WHERE '
      '  CODCOLIGADA =:P_CODCOLIGADA AND '
      '  CODCFO = FCFO.CODCFO AND '
      '  CODCOLCFO = FCFO.CODCOLIGADA AND '
      
        '  STATUSLAN=0 AND PAGREC = 1 AND DATAVENCIMENTO < GETDATE() ) VL' +
        'FIM_VENCIDO,'
      '( SELECT SUM( VALORLIQUIDO )'
      '  FROM TMOV WHERE '
      '  CODCOLIGADA =:P_CODCOLIGADA AND '
      '  CODCFO = FCFO.CODCFO AND '
      '  CODCOLCFO = FCFO.CODCOLIGADA AND '
      '  STATUS = '#39'A'#39' AND CODTMV = '#39'2.1.95'#39' ) VALORCONS'
      'FROM FCFO'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ') X')
    Left = 884
    Top = 136
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qCliPorCNPJCODCFO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qCliPorCNPJNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qCliPorCNPJLIMITECREDITO: TFloatField
      DisplayLabel = 'Limite'
      FieldName = 'LIMITECREDITO'
      DisplayFormat = '##,###,##0.0000'
    end
    object qCliPorCNPJA_VENCER: TFloatField
      DisplayLabel = 'A Vencer'
      FieldName = 'A_VENCER'
      DisplayFormat = '##,###,##0.0000'
    end
    object qCliPorCNPJVENCIDO: TFloatField
      DisplayLabel = 'Vencido'
      FieldName = 'VENCIDO'
      DisplayFormat = '##,###,##0.0000'
    end
    object qCliPorCNPJVALORCONS: TFloatField
      DisplayLabel = 'Valor Consignado'
      FieldName = 'VALORCONS'
      DisplayFormat = '##,###,##0.0000'
    end
    object qCliPorCNPJSALDO: TFloatField
      DisplayLabel = 'Saldo'
      FieldName = 'SALDO'
      DisplayFormat = '##,###,##0.0000'
    end
  end
  object dsCliPorCNPJ: TDataSource
    DataSet = qCliPorCNPJ
    Left = 852
    Top = 136
  end
  object qGrupoCliente: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT CODCFO, GRUPOCF, NOMEFANTASIA, ISNULL(LIMITECREDITO,0) LI' +
        'MITECREDITO, ISNULL( VALORCONS, 0) VALORCONS,'
      '       ISNULL(AVENCER,0) AVENCER, ISNULL(VENCIDO,0) VENCIDO,'
      
        '       ISNULL(LIMITECREDITO,0) - (ISNULL(AVENCER,0)+ ISNULL(VENC' +
        'IDO,0) + ISNULL( VALORCONS, 0) )  SALDOGERAL'
      'FROM ('
      
        'SELECT G.CODCFO, G.GRUPOCF, G.CODCOLCFO, FCFO.LIMITECREDITO, FCF' +
        'O.NOME NOMEFANTASIA,'
      ''
      '(SELECT SUM( VALORORIGINAL+VALORJUROS-VALORDESCONTO ) AS TOTAL '
      'FROM FLAN, FCFO '
      
        'WHERE FCFO.CODCOLIGADA = FLAN.CODCOLCFO AND FLAN.CODCFO = FCFO.C' +
        'ODCFO AND '
      'FCFO.CODCFO = G.CODCFO AND FCFO.CODCOLIGADA = G.CODCOLCFO AND'
      'STATUSLAN=0 AND FLAN.PAGREC = 1 AND DATAVENCIMENTO >= GETDATE()'
      ') AVENCER,'
      '(SELECT SUM( VALORORIGINAL+VALORJUROS-VALORDESCONTO ) AS TOTAL '
      'FROM FLAN, FCFO '
      
        'WHERE FCFO.CODCOLIGADA = FLAN.CODCOLCFO AND FLAN.CODCFO = FCFO.C' +
        'ODCFO AND '
      'FCFO.CODCFO = G.CODCFO AND FCFO.CODCOLIGADA = G.CODCOLCFO AND'
      'STATUSLAN=0 AND FLAN.PAGREC = 1 AND DATAVENCIMENTO < GETDATE()'
      ') VENCIDO,'
      '( SELECT SUM( VALORLIQUIDO )'
      '  FROM TMOV WHERE '
      '  CODCOLIGADA =:P_CODCOLIGADA AND '
      '  CODCFO = FCFO.CODCFO AND '
      '  CODCOLCFO = FCFO.CODCOLIGADA AND '
      '  STATUS = '#39'A'#39' AND CODTMV = '#39'2.1.95'#39' ) VALORCONS'
      'FROM TCFOGRUPOCF G, FCFO'
      
        'WHERE G.GRUPOCF IN (SELECT GRUPOCF FROM TCFOGRUPOCF WHERE CODCFO' +
        ' =:P_CODCFO AND CODCOLCFO =:P_CODCOLCFO) AND G.CODCOLIGADA =:P_C' +
        'ODCOLIGADA AND'
      'FCFO.CODCOLIGADA = G.CODCOLCFO AND FCFO.CODCFO = G.CODCFO'
      ') Y'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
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
    Left = 892
    Top = 168
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qGrupoClienteLIMITECREDITO: TFloatField
      DisplayLabel = 'Limite de Cr'#233'dito'
      FieldName = 'LIMITECREDITO'
      DisplayFormat = '##,###,##0.0000'
    end
    object qGrupoClienteAVENCER: TFloatField
      DisplayLabel = 'A Vencer'
      FieldName = 'AVENCER'
      DisplayFormat = '##,###,##0.0000'
    end
    object qGrupoClienteVENCIDO: TFloatField
      DisplayLabel = 'Vencido'
      FieldName = 'VENCIDO'
      DisplayFormat = '##,###,##0.0000'
    end
    object qGrupoClienteSALDOGERAL: TFloatField
      DisplayLabel = 'Saldo Geral'
      FieldName = 'SALDOGERAL'
      DisplayFormat = '##,###,##0.0000'
    end
    object qGrupoClienteVALORCONS: TFloatField
      DisplayLabel = 'Valor Consigna'#231#227'o'
      FieldName = 'VALORCONS'
      DisplayFormat = '##,###,##0.0000'
    end
    object qGrupoClienteCODCFO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qGrupoClienteGRUPOCF: TStringField
      FieldName = 'GRUPOCF'
      FixedChar = True
      Size = 10
    end
    object qGrupoClienteNOMEFANTASIA: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
  end
  object dsGrupoCliente: TDataSource
    DataSet = qGrupoCliente
    Left = 852
    Top = 168
  end
  object qContato: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT *'
      'FROM FCFOCONTATO'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA AND'
      '               CODCFO =:P_CODCFO'
      ''
      ''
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
    Left = 888
    Top = 208
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    object qContatoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCFOCONTATO.CODCOLIGADA'
    end
    object qContatoCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.FCFOCONTATO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qContatoIDCONTATO: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDCONTATO'
      Origin = 'BD.FCFOCONTATO.IDCONTATO'
    end
    object qContatoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.FCFOCONTATO.NOME'
      FixedChar = True
      Size = 50
    end
    object qContatoEMAIL: TStringField
      Tag = 1
      DisplayLabel = 'E-Mail'
      FieldName = 'EMAIL'
      Origin = 'BD.FCFOCONTATO.EMAIL'
      FixedChar = True
      Size = 80
    end
    object qContatoTELEFONE: TStringField
      Tag = 1
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Origin = 'BD.FCFOCONTATO.TELEFONE'
      FixedChar = True
      Size = 15
    end
    object qContatoRAMAL: TStringField
      Tag = 1
      DisplayLabel = 'Ramal'
      FieldName = 'RAMAL'
      Origin = 'BD.FCFOCONTATO.RAMAL'
      FixedChar = True
      Size = 6
    end
    object qContatoFAX: TStringField
      Tag = 1
      DisplayLabel = 'Fax'
      FieldName = 'FAX'
      Origin = 'BD.FCFOCONTATO.FAX'
      FixedChar = True
      Size = 15
    end
    object qContatoFUNCAO: TStringField
      Tag = 1
      DisplayLabel = 'Fun'#231#227'o'
      FieldName = 'FUNCAO'
      Origin = 'BD.FCFOCONTATO.FUNCAO'
      FixedChar = True
      Size = 50
    end
    object qContatoOBSERVACAO: TStringField
      Tag = 1
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBSERVACAO'
      Origin = 'BD.FCFOCONTATO.OBSERVACAO'
      FixedChar = True
      Size = 80
    end
    object qContatoCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Origin = 'BD.FCFOCONTATO.CODUSUARIO'
      FixedChar = True
    end
    object qContatoRUA: TStringField
      Tag = 1
      DisplayLabel = 'Rua'
      FieldName = 'RUA'
      Origin = 'BD.FCFOCONTATO.RUA'
      FixedChar = True
      Size = 100
    end
    object qContatoNUMERO: TStringField
      Tag = 1
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NUMERO'
      Origin = 'BD.FCFOCONTATO.NUMERO'
      FixedChar = True
      Size = 8
    end
    object qContatoCOMPLEMENTO: TStringField
      Tag = 1
      DisplayLabel = 'Complemento'
      FieldName = 'COMPLEMENTO'
      Origin = 'BD.FCFOCONTATO.COMPLEMENTO'
      FixedChar = True
      Size = 30
    end
    object qContatoBAIRRO: TStringField
      Tag = 1
      DisplayLabel = 'Bairro'
      FieldName = 'BAIRRO'
      Origin = 'BD.FCFOCONTATO.BAIRRO'
      FixedChar = True
      Size = 30
    end
    object qContatoCIDADE: TStringField
      Tag = 1
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      Origin = 'BD.FCFOCONTATO.CIDADE'
      FixedChar = True
      Size = 32
    end
    object qContatoCODETD: TStringField
      Tag = 1
      DisplayLabel = 'U.F.'
      FieldName = 'CODETD'
      Origin = 'BD.FCFOCONTATO.CODETD'
      FixedChar = True
      Size = 2
    end
    object qContatoCEP: TStringField
      Tag = 1
      FieldName = 'CEP'
      Origin = 'BD.FCFOCONTATO.CEP'
      FixedChar = True
      Size = 9
    end
    object qContatoPAIS: TStringField
      Tag = 1
      DisplayLabel = 'Pa'#237's'
      FieldName = 'PAIS'
      Origin = 'BD.FCFOCONTATO.PAIS'
      FixedChar = True
    end
    object qContatoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.FCFOCONTATO.USUARIOALTERACAO'
      FixedChar = True
    end
    object qContatoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.FCFOCONTATO.DATAALTERACAO'
    end
    object qContatoATIVO: TSmallintField
      FieldName = 'ATIVO'
      Origin = 'BD.FCFOCONTATO.ATIVO'
    end
    object qContatoDATANASCIMENTO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Dt. Nascimento'
      FieldName = 'DATANASCIMENTO'
      Origin = 'BD.FCFOCONTATO.DATANASCIMENTO'
    end
    object qContatoDEFAUTPARAEMAIL: TSmallintField
      FieldName = 'DEFAUTPARAEMAIL'
      Origin = 'BD.FCFOCONTATO.DEFAUTPARAEMAIL'
    end
    object qContatoCODAPLIC: TStringField
      FieldName = 'CODAPLIC'
      Origin = 'BD.FCFOCONTATO.CODAPLIC'
      FixedChar = True
      Size = 2
    end
    object qContatoCODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
      Origin = 'BD.FCFOCONTATO.CODMUNICIPIO'
      FixedChar = True
    end
    object qContatoLOCALIDADE: TStringField
      FieldName = 'LOCALIDADE'
      Origin = 'BD.FCFOCONTATO.LOCALIDADE'
      FixedChar = True
      Size = 40
    end
  end
  object dsContato: TDataSource
    DataSet = qContato
    Left = 848
    Top = 208
  end
  object mdMovEntrada: TJvMemoryData
    FieldDefs = <>
    DatasetClosed = True
    Left = 945
    Top = 42
    object mdMovEntradaFLAG: TIntegerField
      DisplayLabel = ' '
      FieldName = 'FLAG'
    end
    object mdMovEntradaCODTMV: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODTMV'
      Size = 6
    end
    object mdMovEntradaDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 100
    end
  end
  object dsMovEntrada: TDataSource
    DataSet = mdMovEntrada
    Left = 912
    Top = 40
  end
  object mdMovSaida: TJvMemoryData
    FieldDefs = <>
    DatasetClosed = True
    Left = 801
    Top = 394
    object mdMovSaidaFLAG: TIntegerField
      DisplayLabel = ' '
      FieldName = 'FLAG'
    end
    object mdMovSaidaCODTMV: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODTMV'
      Size = 6
    end
    object mdMovSaidaDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 100
    end
  end
  object dsMovSaida: TDataSource
    DataSet = mdMovSaida
    Left = 768
    Top = 392
  end
  object qRelDossie: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT A.DOSSIE, B.CODCFO + '#39' - '#39' + B.NOME CLIENTE, B.CGCCFO, B.' +
        'RUA + '#39', '#39' + B.NUMERO + '#39' - '#39' + B.BAIRRO RUA, B.CIDADE + '#39' / '#39' +' +
        ' B.CODETD CIDADE,'
      '       B.CONTATO, B.EMAIL, B.INSCRESTADUAL, B.TELEFONE '
      'FROM CRMDOSSIE A, FCFO B'
      'WHERE A.CODCOLCFO = B.CODCOLIGADA AND'
      '      A.CODCFO = B.CODCFO AND'
      '      A.CODCOLIGADA =:P_CODCOLIGADA AND'
      '      A.CODCOLCFO =:P_CODCOLCFO AND'
      '      A.CODCFO =:P_CODCFO')
    Left = 744
    Top = 536
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    object qRelDossieDOSSIE: TMemoField
      FieldName = 'DOSSIE'
      Origin = 'BD.RCDOSSIE.DOSSIE'
      BlobType = ftMemo
    end
    object qRelDossieCLIENTE: TStringField
      FieldName = 'CLIENTE'
      Origin = 'BD.FCFO.CODCFO'
      FixedChar = True
      Size = 88
    end
    object qRelDossieCGCCFO: TStringField
      FieldName = 'CGCCFO'
      Origin = 'BD.FCFO.CGCCFO'
      FixedChar = True
    end
    object qRelDossieRUA: TStringField
      FieldName = 'RUA'
      Origin = 'BD.FCFO.RUA'
      FixedChar = True
      Size = 143
    end
    object qRelDossieCIDADE: TStringField
      FieldName = 'CIDADE'
      Origin = 'BD.FCFO.CIDADE'
      FixedChar = True
      Size = 37
    end
    object qRelDossieCONTATO: TStringField
      FieldName = 'CONTATO'
      Origin = 'BD.FCFO.CONTATO'
      FixedChar = True
      Size = 40
    end
    object qRelDossieEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'BD.FCFO.EMAIL'
      FixedChar = True
      Size = 60
    end
    object qRelDossieINSCRESTADUAL: TStringField
      FieldName = 'INSCRESTADUAL'
      Origin = 'BD.FCFO.INSCRESTADUAL'
      FixedChar = True
    end
    object qRelDossieTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.FCFO.TELEFONE'
      FixedChar = True
      Size = 15
    end
  end
  object bdeRelDossie: TppBDEPipeline
    DataSource = dsRelDossie
    UserName = 'bdeRelDossie'
    Left = 776
    Top = 536
    object bdeRelDossieppField1: TppField
      FieldAlias = 'DOSSIE'
      FieldName = 'DOSSIE'
      FieldLength = 0
      DataType = dtMemo
      DisplayWidth = 10
      Position = 0
      Searchable = False
      Sortable = False
    end
    object bdeRelDossieppField2: TppField
      FieldAlias = 'CLIENTE'
      FieldName = 'CLIENTE'
      FieldLength = 88
      DisplayWidth = 88
      Position = 1
    end
    object bdeRelDossieppField3: TppField
      FieldAlias = 'CGCCFO'
      FieldName = 'CGCCFO'
      FieldLength = 20
      DisplayWidth = 20
      Position = 2
    end
    object bdeRelDossieppField4: TppField
      FieldAlias = 'RUA'
      FieldName = 'RUA'
      FieldLength = 143
      DisplayWidth = 143
      Position = 3
    end
    object bdeRelDossieppField5: TppField
      FieldAlias = 'CIDADE'
      FieldName = 'CIDADE'
      FieldLength = 37
      DisplayWidth = 37
      Position = 4
    end
    object bdeRelDossieppField6: TppField
      FieldAlias = 'CONTATO'
      FieldName = 'CONTATO'
      FieldLength = 40
      DisplayWidth = 40
      Position = 5
    end
    object bdeRelDossieppField7: TppField
      FieldAlias = 'EMAIL'
      FieldName = 'EMAIL'
      FieldLength = 60
      DisplayWidth = 60
      Position = 6
    end
    object bdeRelDossieppField8: TppField
      FieldAlias = 'INSCRESTADUAL'
      FieldName = 'INSCRESTADUAL'
      FieldLength = 20
      DisplayWidth = 20
      Position = 7
    end
    object bdeRelDossieppField9: TppField
      FieldAlias = 'TELEFONE'
      FieldName = 'TELEFONE'
      FieldLength = 15
      DisplayWidth = 15
      Position = 8
    end
  end
  object ppRelDossie: TppReport
    AutoStop = False
    DataPipeline = bdeRelDossie
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297000
    PrinterSetup.mmPaperWidth = 210000
    PrinterSetup.PaperSize = 9
    DeviceType = 'Screen'
    EmailSettings.ReportFormat = 'PDF'
    EmailSettings.Enabled = True
    OutlineSettings.CreateNode = False
    OutlineSettings.CreatePageNodes = False
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PDFSettings.EmbedFontOptions = []
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zsPageWidth
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 816
    Top = 536
    Version = '11.06'
    mmColumnWidth = 0
    DataPipelineName = 'bdeRelDossie'
    object ppHeaderBand1: TppHeaderBand
      mmBottomOffset = 0
      mmHeight = 69321
      mmPrintPosition = 0
      object ppShape1: TppShape
        UserName = 'Shape1'
        mmHeight = 22490
        mmLeft = 0
        mmTop = 44979
        mmWidth = 194734
        BandType = 0
      end
      object ppSystemVariable1: TppSystemVariable
        UserName = 'SystemVariable1'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        VarType = vtPageSet
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 10
        Font.Style = []
        Transparent = True
        mmHeight = 4233
        mmLeft = 178859
        mmTop = 4763
        mmWidth = 11113
        BandType = 0
      end
      object ppImage1: TppImage
        UserName = 'Image1'
        AlignHorizontal = ahCenter
        AlignVertical = avCenter
        MaintainAspectRatio = False
        Stretch = True
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Picture.Data = {
          0A544A504547496D616765ACD60200FFD8FFE000104A46494600010101012C01
          2C0000FFDB0043000302020302020303030304030304050805050404050A0707
          06080C0A0C0C0B0A0B0B0D0E12100D0E110E0B0B1016101113141515150C0F17
          1816141812141514FFDB00430103040405040509050509140D0B0D1414141414
          1414141414141414141414141414141414141414141414141414141414141414
          14141414141414141414141414FFC000110803CC096103012200021101031101
          FFC4001F0000010501010101010100000000000000000102030405060708090A
          0BFFC400B5100002010303020403050504040000017D01020300041105122131
          410613516107227114328191A1082342B1C11552D1F02433627282090A161718
          191A25262728292A3435363738393A434445464748494A535455565758595A63
          6465666768696A737475767778797A838485868788898A92939495969798999A
          A2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6
          D7D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FAFFC4001F01000301
          01010101010101010000000000000102030405060708090A0BFFC400B5110002
          0102040403040705040400010277000102031104052131061241510761711322
          328108144291A1B1C109233352F0156272D10A162434E125F11718191A262728
          292A35363738393A434445464748494A535455565758595A636465666768696A
          737475767778797A82838485868788898A92939495969798999AA2A3A4A5A6A7
          A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3
          E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00FD53
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A82F2
          F6DF4FB792E2EA78EDA08C6E796570AAA3D493C0A06936EC89E8AF1DF19FED71
          F0B3C15E624FE278353B95FF00977D254DC927D372FC83F1615E17E2EFF828F5
          BA1923F0C7842497FB973AADC04FCE34CFFE875E7D5CC30B47E29AF96BF91F55
          81E15CE730B3A38695BBCBDD5FF935AFF23ED6A6BC8B1A96760AA06492718AFC
          C3F157EDB9F15BC4C5D61D62DF4381BFE596996AAB8FA33EE71F835792788FE2
          0789BC5EE5B5CF106A7AB12738BCBB92503E818902BC8A99F518FF000E0DFE1F
          E67DD613C32C7D4B3C5578C3D2F27FFB6AFC4FD65F107C68F01F85B70D57C61A
          2D9C8BD626BD8CC9FF007C025BF4AF3CD6FF006DBF849A3EE58FC4136A522F54
          B2B294FEACAAA7F3AFCBE2734579D3CFABBF82297DEFFC8FACC3F8659743F8F5
          A727E568AFC9BFC4FD0BD53FE0A29E04B7C8B1D075EBC61DE58E1894FE3E613F
          A573179FF0526B4427ECBE039A5F4336A813F9446BE1BA2B9259C631ED2B7C91
          EED2E00C829FC549CBD652FD1A3ECE97FE0A49A91CF97E06B54FF7B5166FFDA6
          2A15FF0082916B20FCDE0AB123DAF5C7FECB5F1BD1597F6AE33FE7E7E0BFC8ED
          5C13C3EBFE6197FE052FFE48FB5AD3FE0A4F3A9C5D7806371EB16AA571F8188D
          749A57FC1477C31311FDA5E12D56D477FB2CD1CDFF00A16CAF8168AB8E6F8C5F
          6EFF0025FE473D4E03E1FA8B4A0D7A4A5FAB67E9A681FB75FC28D6768B9D4AFF
          004666ED7F62E71F531EF15EADE16F8B9E0AF1B6C1A1F8A74AD4A57E9043749E
          6FE284EE1F88AFC75A5562A7209047715DB4F3DAF1F8E29FE07CF62BC33CB6A2
          BE1AB4E0FCED25F927F89FB6D9CD2D7E48781FF68DF88DF0F5E31A478AAF8DB2
          702D2F1FED1063D023E40FC306BE98F869FF0005138A578AD7C75A07919C03A8
          E9192A3DDA2639FA90C7D857B3433AC355D27EEBF3DBEF3F3DCCBC3CCDB049CF
          0F6AD1F2D25F73FD1B3ED7A2B99F027C4AF0C7C4CD2C6A1E19D66D756B718DE2
          16C49193D9D0E194FB102BA6AF76328CD7345DD1F9A55A55284DD3AB17192DD3
          566BE4C28A28AA320A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A2BCBFE25FED29F0FBE150962D635E8
          A6D45323FB3AC3F7F719F42ABC21FF007CAD7CA9F123FE0A1DE20D57CDB6F066
          8D06876E7216F6FF0013DC1F709F714FB1DF5E6E2330C361B49CB5ECB567D765
          7C299BE6F6950A2D41FDA97BABF1D5FC933EF1D4B54B2D1ACE4BBD42EE0B1B58
          865E7B99046883D4B13815E0DF103F6E1F86BE0B32C1617B3F89EF538F2F4B4C
          C40FBCAD8523DD7757E7678C7E22F89FE20DEFDABC47AEDF6AF2839517331644
          FF00757EEA8F600573B5F3B5F3DA92D28C6DE6F5FEBF13F5ACB7C33C352B4F31
          ACE6FB4745F7EEFF0003EA4F1EFF00C140FC73E203243E1CB1B1F0BDB1CED902
          FDAAE07FC09C6CFF00C73F1AF9F7C5BF117C51E3CB8F3BC43AFEA1ABBE7216EE
          E19D13FDD5CE17F002B9DA2BC0AD8AAF88FE24DBFCBEE3F4FC064996E5897D4E
          8462FBDAEFEF777F88514515CA7B814514500145145001451450014514500145
          1450014514500145145006A786FC51ABF83F568753D1352B9D2EFE2394B8B590
          A30F6E3A8F507835F6A7C07FDBDA2D425B6D17E23471DACCD844D76DD311B1ED
          E720FBBFEF2F1EC0735F0BD15DB86C656C24AF4DE9DBA1F399C70FE033CA5C98
          B87BDD24B492F47FA3BAF23F6C6CAF6DF52B486EAD278EEAD6641247342E1D1D
          48C8208E083EA2A7AFCBCFD9CBF6A8D73E09EA1169D7AD2EADE1195FF7D60CD9
          7B7C9E5E127A1EE57A1F62735FA57E12F16E93E39F0FD9EB7A1DEC5A8699769B
          E29E23C1F50475041E083C82306BEF7058FA78D8FBBA496EBFAE87F3071170CE
          2F87AB5AA7BD4E5F0C96CFC9F67E5F71B1451457A67C70514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          451400514514005145140051451400514551D6B5CD3BC39A74DA86AB7D6FA6D8
          C23325CDD4AB1C683DD890293692BB2A3194DA8C55DB2F5417B7D6DA6DA4B757
          77115ADB44A5E49A670888075249E00AF94FE2CFFC1403C39E1CF3AC7C1362DE
          23BE5CAFDBAE03456887D40E1E4FFC747A135F1AFC4BF8E3E34F8B77664F126B
          73DCDB86DD1D8C47CBB68FD311AF19F7393EF5E162738A143DDA7EF3F2DBEFFF
          0023F4CC9B80333CC6D5315FB9879FC4FD23FE763EE9F8A5FB767817C11E75A6
          8024F176A6B91FE88DB2D54FBCA47CDFF000C3DC57C83F13BF6B7F88BF138CD0
          4DABB689A5BE47D8349CC2A57D19F3BDBDC138F615E33457CAE2733C4E27472B
          2ECB43F6ECA783B28CA2D2853E79AFB52D5FC96CBE4AFE60CC58924924F73451
          457947DB85145140051451400514514005145140051451400514514005145140
          05145140051451400514514005145140057B67ECC7FB46DFFC0DF13882E9A4BB
          F0A5FC805F5A039311E9E7463FBC0751FC4063A804789D15AD2AB3A135529BB3
          47063B0387CCB0F3C2E263CD092D7FCD79AE8CFDADD2B55B4D734CB5D42C2E23
          BBB2BA896686789B72C88C32181F420D5BAF847F60FF008FCDA6EA03E1CEB972
          4DA5D3349A44B23711CBD5A1FA372CBFED647F10AFBBABF4BC1E2A38BA4AA47E
          7E4CFE3DCFF25AD9163A784ABAADE2FBC5ECFF0047E6145145769F3A14514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          14514500145145001451515D5D43656F25C5C4A90411A97796460AAAA3A924F4
          140D26DD912D53D5F58B0D034E9EFF0053BC834FB281774B7173208E341EA58F
          02BE63F8CBFB797867C1CD71A6F83605F146AA99537658AD946DFEF0E64FF80E
          01FEF57C4BF12FE3378BFE2E6A3F6AF12EB135E46ADBA2B443B2DE1FF7231C0F
          AF53DC9AF07159C50A1EED3F7A5F87DFFE47E9B9270166399DAAE2BF734FCD7B
          CFD23D3E76F467D8FF0018BF6FFD1741F3F4EF01D98D76F8657FB4EED592D50F
          AAAF0D27FE3A3DCD7C5DF103E2AF8AFE28EA46F7C4DAD5CEA6E0931C4EDB618B
          D9231855FC05727457C7E271D5F16FF792D3B2D8FDF327E1ACB7248AFAAD3F7F
          F99EB2FBFA7A2B20A28A2B80FA90A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A5DA4F63F95002514F58647FBB1B37D0537630FE1
          3F9502B89450411DA8A061451450014514500145145001451450058D3F50B9D2
          6FEDAF6CE67B7BBB691668668CE191D4E5581F504035FAD9F00BE2AC3F18FE18
          693E215DAB7ACBF67BE897FE59DC26038F6078603D1857E45D7D5BFF0004FDF8
          9CFE1FF8857DE0FB997163AE4465B7563C2DCC609E3FDE4DD9F52AB5EEE4F897
          4311ECDED2D3E7D3FC8FCCB8FB27598E56F1305FBCA3EF7FDBBF697DDAFC8FD0
          BA28A2BF403F96428A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028AE2FE277C61F0A7C21D1CEA1E25D523
          B4DC0986D53E7B89C8EC88393F5E00CF2457C11F1BBF6D6F16FC4B6B8D374069
          3C2DE1E6CAECB77FF4A9D7FE9A483A03FDD5C75C12D5E662F30A184569BBCBB2
          FEB43EC722E15CC73E973518F2D3EB37B7CBBBF4F9B47D77F1ABF6B8F057C201
          3D8ACFFF000907885323FB36C5C111B7A4B27213E9CB7B57C15F187F692F1AFC
          68B874D5AFCD9E8FBB31E93644A5BAFA1619CB9F7627DB15E58CC58924924F52
          68AF8BC5E655F17EEB768F65FAF73FA2722E0FCB7234AA463CF57F9A5FFB6AD9
          7E7E61451457927DC85145140051451400514514005145140051451400514A91
          B4AE1114BB31C0551924D7AFFC3FFD937E267C4311CB69E1E934BB17C62F3573
          F664C7A85237B0F75535AD3A552B3E5A716DF91C38BC7617010F698AA8A11EED
          A5F99E3F4019AFBBFC07FF0004E8D26D0473F8BFC4971A849C1369A52086307D
          0C8D92C3E814D7D09E09FD9E3E1D7C3E11B68DE14B08EE13A5D5CC7F68981F50
          F26E23F0C57B74724C4D4D6768AFBDFE1FE67E738FF11729C2DE38652AAFC959
          7DEF5FB933F2FF00C1FF00067C73E3ED8741F0B6A7A844FD2E16DCAC3FF7F1B0
          A3F3AF69F0A7FC13F7E22EB3B1F57B9D2BC3F11FBC92CE67947D163054FF00DF
          55FA36005180001ED4B5ECD2C8A847F89272FC3FAFBCFCF719E256675AEB0B4E
          34D7CE4FEF765F81F1F786FF00E09C7E1DB5DADAEF8B352D44F52B61025B0FA6
          5BCCAF4CD0BF628F849A2ED2FE1E9753957A497D792B7E6AAC14FE55EEB457A9
          0CBF0B4FE1A6BE7AFE67C6E278AB3BC5FF0013152F93E5FF00D26C709A57C08F
          875A2E3EC9E08D06361D1DB4F89DC7FC09813FAD74F65E16D174EC7D9348B1B5
          C74F26D9131F90AD4A2BB234E11F86291F3F571788ADAD5A9297AB6C62C48A30
          A8A07A0150CFA6DA5D7FAEB5865FF7E30DFCEACD157639949A774CE7353F86FE
          12D6948D43C31A3DF03C117161149FCD6B82F117EC91F09FC488DE77842D6CE4
          3D24D3E47B72A7D82305FCC57B05158CE852A9F1C13F91E850CCF1D8577A15E5
          1F4935F933E3CF19FF00C139F41BC5925F0BF89AF74D97AAC1A8C6B71193E9B9
          76951EF86AF9C7E23FEC89F12BE1BA4B713E8DFDB5A72649BCD1C99D40F52980
          E07B95C7BD7EA8D15E556C9F0B57E15CAFCBFC8FB7CBB8FF0039C134AB49558F
          692D7EF567F7DCFC48652A4820823A83495FAADF187F657F037C618A6B8BAB05
          D1F5C6C95D574F509216F5917A483EBCFA115F9F9F1B7F673F15FC0ED431AADB
          8BDD1E57DB6FAB5AA930C9E8ADDD1B1FC27DF04819AF94C66595B09EF3D63DD7
          EBD8FDBF21E30CBF3D6A945FB3ABFCAFAFF85F5FC1F91E59451457927DD85145
          140056C7837C4F75E0BF16691AF5936DBAD3AEA3BA8F9C025581C1F638C1F635
          8F4534DC5A68CE708D58384D5D3567E8CFDABD1755B7D7747B1D4AD1FCCB5BC8
          12E227FEF23A8653F911576BC43F633F16B78B3F67EF0F79AFE65C69BE669D21
          CF411B1D83F08CA57B7D7EAD42A2AD4A35175499FC4398E11E03195B0B2FB126
          BEE760A28A2B63CE0A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28AF27F8DBFB4A7847E08D9326A373FDA3AE32EE8747B460666F42
          E7A46BEE7F006B2A9561462E751D91D984C1E231F5961F0B0739BD92FEB6F3D8
          F4FD4751B4D22C67BDBEB986CED2052F2CF3B844451D4B31E00AF8FBE3A7EDF1
          67A5FDA347F87512DFDD0CA3EB7729FB943FF4C90FDF3FED371ECC2BE61F8CFF
          00B4578BFE36EA0C757BC369A42B6E8348B4256DE3F42C3F8DBFDA6F7C60715E
          5F5F1D8CCEA752F0C3E8BBF5FF00807EFF00C3FE1E50C372E23367CF3FE45F0A
          F5FE6FCBD4D4F12F8A357F18EB13EABADEA371AA6A339CC9717321763EDCF403
          B01C0ED5974515F32DB6EECFD96108D38A841592D920A28A2916145145001451
          450014514500145145001457AEFC2CFD963E20FC5730DC58E90DA6693260FF00
          69EA798622BEA831B9FEAA08F715F62FC2BFD84BC0FE09F26EFC44CFE2ED4D70
          D8B95F2ED54FB4409DDFF03241F415EA61B2DC462758C6CBBB3E2B37E2FCA727
          BC2A54E79AFB31D5FCFA2F9BBF91F04F813E1478BBE265DFD9FC35A05E6AA436
          D69A38F6C287FDA91B0ABF8915F537C35FF82765D4FE55D78E75E5B64E09D3F4
          8F99FE8D2B0C03EC14FD6BEDEB0D3ED74AB48AD6CADA1B4B5886D8E18102220F
          400700558AFA7C3E494296B55F33FB91F8C66BE22E678CBC30715463F7CBEF7A
          2F92BF99C17C3DF815E05F85F147FF0008F7876CED6E5063EDB2A79B707D7F78
          D961F4040F6AEF68A2BDF84234D72C159791F98623135B1551D5C44DCE4FAB6D
          BFC428A28AB39C28A28A0028A28A0028A28A0028A28A0028A28A0028A28A002A
          86B9A169FE26D26EB4BD56CE1BFD3EE90C735BCE8191D4F620D5FA29349AB32A
          329424A517668FCD1FDA9FF656BAF8357CDAF682B2DEF83AE64C066F9A4B1727
          88DCF753FC2DF81E705BE75AFDAAD6F44B1F1269177A5EA76B1DEE9F7713433D
          BCA32AE8460835F957FB487C0FBAF81BF1026D346F9B44BC06E34DBA6EAF1679
          463FDE43C1FC0F19AF85CD72E5877EDA92F75FE1FF0000FE97E08E2C966D0FA8
          635FEFA2B47FCC97FEDCBAF75AF73CA68A28AF9D3F5A0A28A2803EEFFF00826F
          EBED3F86BC65A233FCB6D7705E221F5911958FFE425AFB26BF3E7FE09CFAA343
          F143C47A7EEC25C6906623D4A4D181FA486BF41ABF45CA27CF838795D7E27F26
          71DD05433FACD6D2E57F7C55FF0014C28A28AF60FCFC28A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A002A96B3AD58787B4CB8D4753BC834FB0B752F
          2DCDCC811117D493C0AF3BF8D9FB44F853E07E985F55B9FB66B1226EB6D22D98
          19A5F42DFDC4CFF11F7C0278AFCE4F8D1FB4178AFE376AA66D62ECDB6971B66D
          B49B6622087D091FC6DFED1E7AE3038AF1F1B99D2C27BAB5976FF33EFF008778
          3B1B9EB5565FBBA3FCCD6FFE15D7D76FC8FA1BE3E7EDE735DFDA744F8701A087
          94935E9930EDEBE4A1FBBFEF373E80706BE34BFD42EB55BD9AF2F6E25BBBB9DC
          BCB3CEE5DDD8F5258F24FBD41457C2E271757152E6AAFE5D11FD2D9464781C92
          8FB1C1C2DDDBD64FD5FE9B2E8828A28AE43DE0A28A2800A28A2800A28A2800A2
          8A2800A0024E0726BDABE0D7EC9BE37F8C0D05E25AFF0061680F82754D410A87
          5F5893EF49F5E17FDA15F737C22FD933C05F09443750D87F6E6B6983FDA7A928
          9195BD634FBA9EC40DDEE6BD7C2E575F15EF5B963DDFE87C1677C679664D7A7C
          DED2AAFB31E9EAF65F8BF23E23F845FB1E78F3E29F937935A7FC237A23E0FDBF
          5242ACEBEB1C5F79BD89C29F5AFB63E12FEC8DE00F85490DC8D3C6BFACA609D4
          754512156F58E3FBA9EC705BDCD7B6515F5F85CAF0F86D6DCD2EECFC173AE33C
          D338BC39FD9D37F663A7DEF77F97908060714B4515EB9F061451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          15E47FB4F7C1E8BE31FC2CD42C21803EB762A6F34D7C7CDE6A8E63CFA38CAFA6
          483DABD728ACAAD38D683A73D99DB82C5D5C06269E2A83B4A0D35F2FD1ECFC8F
          C4874689D91D4ABA9C1523041A4AF70FDB1FE1B8F877F1BB5536F1F97A76B206
          A76E00E01727CC5FC240FC76045787D7E5B5A93A35254E5BA67F6B65F8DA798E
          12962E97C3349FDFD3E5B051451589E81F477EC0D74D6FF1F238C1C09F4DB88C
          FD3E56FF00D9457E9557E647EC2CC57F686D240E86D2E81FFBF46BF4DEBEF723
          7FECAFD5FE87F3078911B67517DE11FCE41451457D01F9585145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          51451400514514005145731F10FE24F87BE16F8766D6BC47A8C761669C229E64
          99FB246BD598FA0FA9C0C9A994A304E527648D6951A95EA2A54A2E527A24B56C
          E9279E3B685E59A458A2452CEEE70AA07524F615F1EFED0BFB74DA689F69D07E
          1D3C77F7E331CBAE300D0427A1F241E243FED1F97D37678F04FDA0FF006B3F11
          FC68B89B4DB269343F0A06C2D844FF003DC0ECD330FBDEBB47CA3DC8CD783D7C
          763B3972BD3C368BBFF91FD01C35E1F428F2E2B375CD2DD43A2FF1777E5B77B9
          7359D6AFFC43A9DC6A3A9DE4F7F7F70E5E6B9B872EEEC7B9279354E8A2BE55B6
          DDD9FB6462A29462AC90514514141451450014514500145145001456CF84BC1B
          ADF8EF5A8749D034CB8D575097EEC36E9B881EA4F4503B93803D6BEDBF821FB0
          369FA37D9F56F8873AEA97830EBA35B3916F19FF00A68E3973EC30BEEC2BBB0B
          82AD8B76A6B4EFD0F9ACE788B2FC8A9F362E7EF748AD64FE5D3D5D91F297C25F
          D9FF00C67F19AF02E81A632E9EADB65D52EB31DB47EBF363E63FECA827DABEEA
          F833FB157833E19882FF005845F15EBC986F3AF231F6789BFD88B91C7AB64F19
          18AF7ED3B4DB4D1EC60B2B1B686CECE050915BDBC611114740AA3802ACD7DA61
          329A186B4A5EF4BCFF00447F3C67BC739966F7A545FB2A4FA45EAFD65BFC9597
          A88AA140000007402968A2BDB3F380A28A2800A28A2800A28A2800A28A2800A2
          8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
          8A2803E46FF828A7831751F01787BC4D1A667D36F4DAC8C07FCB2957393F468D
          47FC0ABE00AFD60FDAAFC3E3C49FB3F78CED8A6F686CFED8BEA0C2CB2E7F2435
          F93F5F059DD3E4C4F32FB4BFE01FD3FE1CE2DE23277464FF008726BE4ED2FCDB
          0A28A2BE7CFD50FA23F60E80CDFB40D9B81C456172E7FEF903FAD7E9857E74FF
          00C13C6C0DCFC68D52E48F96DF4594E7FDA696103F4CD7E8B57DF648AD84BF9B
          3F973C469F36776ED08AFCDFEA1451457BE7E5E1451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145657887C57A27846C4DEEB9AC5868D663ADC6A17290463FE04C40AF
          05F1C7FC142FE03F8159E297C7106B372BFF002C745824BB0DF4910797FF008F
          503B1F47D15F9FDE2DFF0082C37812C0BAF873C0FAF6B25780DA84D0D9AB7D0A
          994E3F0FC2BCA7C43FF058BF195CEEFEC3F87FA269FF00DDFB7DD4D758FAEDF2
          F34AE87CACFD57A2BF1B353FF82B0FC6EBFDDE445E19D3B3FF003EDA739C7FDF
          C95AB9D9FF00E0A75FB404D9D9E28B187FDCD26D8FF3434B990F959FB6B457E2
          1C7FF0531FDA111B27C656F20F46D22CF1FA455A563FF0546F8F568E1A5D6B4A
          BC1FDD9B4A8803FF007C85A399072B3F6AA8AFC82D1FFE0AEDF176C9D45F681E
          13D4621F7BFD12E2273F889B03F2AF47F0E7FC164E75289AF7C318DC7F14DA7E
          AC571F44788E7FEFAA2E85CACFD36A2BE2CF087FC158FE0CEBDB1357B6F10F86
          A43C33DD592CD10FA189D988FF00808AF7EF027ED53F08FE25796BE1EF883A15
          DCF27DCB59AED6DE76FA452ED7FD29DC5667AAD14D575750CAC181E410734EA6
          20A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A29B24890C6D248C111412CCC7000F526BE30FDA4BF6E14D3DAEBC35F0E674
          9AE0663B8D7C61910F42B00E8C7FDB3C7F773C30E4C4E2A96121CF51FF009B3D
          DC9F25C667988F61838DFBB7B45776FF00A6FA1EC9FB40FED4FE1BF821672592
          326B3E2974CC5A642FC4591C34CC3EE0EF8FBC7B0C723F383E25FC53F127C5AF
          1149ACF893507BCB83911423E586DD3FB91A7451FA9EA493CD7337B7B71A95DC
          D75773C973753399259A672EEEC4E4924F2493DEA1AF81C6E615718ECF48F6FF
          0033FA8787785705C3F4F9A0B9EABDE6F7F45D97E2FAB0A28A2BCB3ED428A28A
          0028A28A0028A28A0028A2BB5F85DF073C55F187591A7F86F4D7B90A479F7727
          C96F6E0F777E83E8324F606AE10954928C15DB39EBE2296169CAB57928C56EDB
          B247140162001927A015F4DFC08FD88BC45F113ECFABF8ACCDE19F0FB61D6265
          C5E5CAFF00B2A7EE03FDE619F4520E6BE9EF811FB1E7853E118B7D4F5254F11F
          89D30DF6CB88FF00736EDFF4CA33D08FEF1CB7A6DE95EFF5F5B82C952B4F13F7
          7F99F85710F888E5CD86C9D59759B5FF00A4A7F9BFBBA9CAFC3CF85FE18F859A
          2AE99E1AD260D3A0C0F32451996623F8A473CB1FA9E3B6057554515F5718C609
          462AC8FC3EB56A988A8EAD693949EEDBBB7F30A28A2A8C428A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A00C1F1F69DFDAFE05F115891BBED3A75C43
          8F5DD1B0FEB5F8CADC135FB6577179D6B3467F8D0AFE62BF139C61DBEB5F1D9F
          AD69BF5FD0FDFBC2E9B74F190ECE0FEFE6FF002128A28AF933F753ECEFF826E6
          9065D6FC6DA991C436F6D6E0FAEF6918FF00E8B15F7557CA5FF04EDF0F9B1F85
          5AE6ACEBB5EFF5431AFBA471A807FEFA671F857D5B5FA3E550E4C1C177D7EF67
          F2271B57FAC67F896B64D2FBA293FC6E1451457AC7C385145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          514005145140051451400514514005145140051451400514514005145709F167
          E38F81BE07E86755F1AF88ECF448082628A56DD3CE4768E25CBB9FA038EF8A00
          EEEB03C67E3EF0DFC3BD1E4D57C4FAEE9FA069C9D6E750B948509F40588C9F61
          C9AFCCDF8F3FF056DD7B597B9D33E15E8A9A0D9F2ABAD6AC8B35D30FEF243CC6
          9FF02DFF00415F08F8E3E21F89BE25EB72EAFE2AD76FF5FD4A4EB717F3B4AC07
          F757270ABE80600F4A9722D45F53F55BE2EFFC159FE1C7841E7B3F04E917FE36
          BD4C8174DFE85679F50CE0C8D8FF007003D8D7C6BF143FE0A61F1B7E223CD158
          6B56FE0ED39F205B6850047C76CCCFBA407DD597E95F295153765A8A46AF88FC
          59ADF8C7517D435ED62FF5ABE7FBD73A85CBCF21FAB3926B2A8A291414514500
          145145001451450014514500140247438A28A00F48F871FB487C4FF848D18F09
          F8DF58D22DE3E56CD6E4C96DF8C2FBA33F8AD7D71F0A3FE0AF1E33D0BC9B5F1F
          7866C3C4F6C30AD7DA737D8EE71DD9970D1B1F6013EB5F9FF451713499FBB1F0
          6BF6F6F839F1A0C36D63E254F0FEB12600D2F5F02D2524F65624C6E7D95C9F6A
          FA1D583A8652181E8457F3400E2BDCFE077EDA5F15FE01BC10681E2392FF0044
          8C8CE89ABE6E6D36FA2827747FF6CD96AB98870EC7EF6D15F16FECF9FF000543
          F877F144DB697E344FF84035F7C2092EA4DFA7CCDED360797EB890003FBC6BEC
          CB4BC8350B58AE6D668EE6DE550F1CD130647523208238208EF57B90D589A8A2
          8A04145145001451450014514500145145001593E29F15693E0AD0AEB58D72FE
          1D374DB55DF2DC4ED803D00EE49E800E49E0572DF187E36786BE0A7875B52D7A
          E81B890116BA7C2419EE587655EC3D58F03EA403F9A3F1BBE3F7897E396BBF6A
          D5A6FB2E970B1367A540C7C9807A9FEF3E3AB1FC3038AF1F1D9953C1AE55ACFB
          7F99F7DC33C238ACFE6AACBDCA0B7977F28F77E7B2F5D0F44FDA4BF6C0D5BE2D
          4971A17874CDA3784B2558676CF7C3D6423A27FB03F1CF007CE14515F035EBD4
          C44DD4A8EECFEA1CBB2CC2E5387586C1C3962BEF6FBB7D5851451581EA051451
          400514514005145140052A2348EA88A5998E0281924D75BF0D3E14F89BE2DEBC
          BA5786B4D92F66E0CB39F961814FF148FD147EA7B026BF437E017EC85E19F83A
          96FAA6A223F1078A400DF6D993F756CDE90A1E9FEF9F9BD36E715E9E0F2FAD8C
          778AB47BFF005B9F1B9FF14E032085AABE6ABD20B7F9F65E6FE499F3AFECFF00
          FB0D6ABE30FB36B9E3C13689A31C3C7A62FCB77703FDBFF9E4A7DFE63E8BC1AF
          BC7C2FE14D23C17A2DBE93A1E9D6FA5E9D00C476F6E9B547B9F527B93C9EF5AD
          457DDE130547071B535AF7EA7F32E77C458FCFAAF3E2A568ADA2BE15FE6FCDEB
          F20A28A2BBCF980A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2802AEA93FD9B4CBB9BA7970BBFE409AFC527FBEDF5AFD94F893A
          90D1BE1DF8A2FC9C0B5D2EE67CFF00BB131FE95F8D44E49AF8ECFDFBD4D7AFE8
          7EFF00E1741AA58B9F7705F7737F98514559D334F9B56D4AD6C6D93CCB8B9952
          18D3FBCCC4003F335F27B9FB936A29B7B1FA9FFB24787BFE11BFD9EFC21095DB
          25C5BB5E31FEF79B2348A7FEF965FCABD82B33C31A1C3E19F0DE95A3DBFF00A8
          D3ED22B58FFDD440A3F415A75FABD187B2A51876491FC3D98627EB98CAD89FE7
          94A5F7B6C28A28AD8F3C28A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A002B3F5FF10E99E14D1EEF56D6750B6D2B4CB44324F797
          92AC5144A3BB331000AF21FDA5FF006B9F037ECC5A109B5EBA3A86BF71196B1D
          06CD81B99FB066ED1C79FE36F4380C462BF1DBF68FFDAD3C7BFB4C6BAD71E22B
          F367A1C4E5ACF41B262B6B6E3B123FE5A3E3ABB64F27181C526EC528DCFB3BF6
          9BFF0082AEA5AC977A07C1DB559DC6637F146A117CA0FADBC2C39F669063FD83
          C1AFCE2F18F8DB5FF883AFDCEB7E25D5EF35BD5AE4E65BBBD98C8EDE8327A01D
          80E076AC5A2B36EE6A924145145030A28A2800A28A2800A28A2800A28A2800A2
          8A2800A28A2800A28A2800A28A2800A28A2800AF74FD9E3F6CBF893FB37DDC71
          683AA9D47C3DBF74BA06A44CB6AD93C9419CC4C7D508C9EA1BA5785D1401FBA5
          FB327EDD1F0FBF693821B0B7B81E1BF17EDFDE681A84A37B9C7260938128EBD0
          061824A81CD7D1D5FCD1DB5D4D657115C5BCAF04F13078E58D8AB230390411C8
          20F7AFD08FD923FE0A85A8F85BEC7E15F8BD24FABE9031141E26452F756E3A0F
          B428E6551FDF1F3F5CEFCF169F73371EC7EAA5159DE1EF11697E2DD12CF58D16
          FEDF54D2EF23135BDE5A48248A543D0AB0E0D68D519851451400514514005788
          7ED17FB51687F03B4E7B283CBD5BC593266DF4E56F96207A49311F757D0756ED
          81C8E1FF0069EFDB22CFE1D8BAF0C783668B50F1360C7717A30F0D81EE3D1E41
          E9D14F5C9056BF3E355D56F35CD46E750D42EA5BDBDB97324D713B977918F524
          9E49AF9ACC736546F4A86B2EAFB7FC13F62E13E069E61CB8ECCD38D2DD47672F
          37DA3F8BF25A9ABE39F1E6B9F123C4773AE7886FE4D43509CF2EE7E545EC88BD
          1547602B028A2BE2252726E52776CFE8CA74E1460A9D38A515A24B4490514514
          8D428A28A0028A28A0028A2AEE89A1EA1E24D56DB4DD2ACE7D4350B9711C36D6
          E85DDDBD001424DBB22652504E527648A55F447ECF3FB1EEBFF175EDF58D6FCE
          D03C2848613B2E27BB5F4894F41FED9E3D03738F75FD9DBF61CB1F0BFD9BC41F
          10238B53D586248747043DBDB9EBFBC3D246F6FBA3FDAE08FAE5116350AAA154
          0C00060015F5780C99CAD5313B76FF003FF23F0FE26F10234F9B0993BBBD9CFA
          2FF0F7F57A76BEE607817C01A07C36F0FC1A2F8774D8B4DB08B9DB18CB48DDD9
          D8F2CC7D4D7434515F6118A8A518AB23F03AB5675A6EA5593949EADBD5BF50A2
          8A2A8C828A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A00F2CFDA8F595D0BF67FF001BDC336D125835B67DE561163FF1
          FAFC9AAFD1FF00F82816BFFD95F0420B056C3EA7AA43095F54557909FCD17F3A
          FCE0AF84CF27CD8951EC8FE9AF0DB0FECB289D57F6E6FEE492FCEE15EBBFB26F
          84FF00E130F8FDE12B764DF05A5C1BF909190042A645CFD59547E35E455F66FF
          00C1393C1267D6BC53E2C963F96DE14D3ADD88E0B39DF263DC048FFEFAAF372F
          A5EDB1508F9DFEED4FAFE28C6ACBF26C4D6BD9F2B4BD65EEAFCEE7DD7451457E
          9A7F1B0514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1451400514514005145140051451400514514005145140051451400514514005
          1452138A005AF8A3F6D6FF008286E95F0396F3C1FE0592DB5BF1E60C77170712
          5B6947FDBECF28EC9D07F174DA781FDBD7FE0A1ABE18FED0F873F0BB510DAC7C
          D06ADE21B67C8B4ECD0DBB0EB276671F73A0F9B95FCB69667B895E595DA491C9
          6676392C4F524D4366918F566AF8B7C5DAD78EFC437DAEF88353B9D5F57BD90C
          B7179772179246FA9EC07000E00000E0564514549A0514514005145140051451
          4005145140051451400514514005145140051451400514514005145140051451
          4005145140051451401F417ECA9FB66F8CBF660D7122B395B59F085C4A1AF740
          B890F967D6484F3E5C98EE383C6E07031FB43F05FE37784BE3E782ADBC4FE10D
          496F6CA4F96681F0B3DAC98C98A54CFCAC3F223904820D7F3B95E95F00BF681F
          16FECE7E3AB7F127856F4A7212F34F94936F7B16798E45EFDF07AA9E41A69D89
          71B9FD0B515E4FFB387ED25E13FDA5FC0B16BFE1C9FC9BB8B6C7A8E9333033D8
          CA47DD61DD4E0ED71C301D88207AC5686215F317EDC9F143C6BF0F7C1FA7DBF8
          723363A56A8CD05DEB30B1F3A26C6444BFDCDC3277673C10318C9FA76B9EF1FF
          0081F4BF891E10D4FC39AC43E758DF44636C7DE46EAAEBE8CA4023DC572E2A9C
          EB519429CACD9ED64B8CA180CC28E27154D4E117AA7F9F9B5BABE9A1F8D0CC59
          8924927924D15D57C50F873AA7C29F1BEA7E1AD5931716926125030B3C679491
          7D9860FB720F20D72B5F974A2E127192D51FDA746B53C4538D6A4EF1924D35D5
          3D828A28A9360A28A2800A28A2800A28AFA03F674FD9275DF8CB3C1AB6ABE6E8
          9E110D9376CB896E80EAB083DBB6F3C0EDB8822B6A346A6226A9D357679B9866
          385CAE83C4E2E6A315F8F925D5F923CDFE12FC1AF137C66F10AE97E1EB2322A1
          06E6F65CAC16CA7F89DBF3C019271C0AFD28F813FB38F867E06692058C4350D7
          6640B75ABCE83CC7F5541FC099FE11D78C93815DC781FC07A17C38F0F5BE89E1
          ED3A2D3B4F8470918F99DBBB3B75663DC9E6BA0AFBCC06594F08B9E5ACFBF6F4
          FF0033F98F89B8CB159EB7428DE9D0EDD65E72FF002DBD770A28A2BDB3F3A0A2
          8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
          8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
          8A2800A28A2800A28A2803E0FF00F828EF8ABED1E25F0978711F8B5B596FA550
          7A991822E7E9E537FDF55F1BD7B0FED71E301E33F8FBE289E37DF6D6532E9D17
          3903C9508FFF008F873F8D78F57E639855F6D8AA92F3B7DDA1FD95C2F83FA864
          D86A2D59F2A6FD65EF3FCC2BF533F63AF04FFC213F00FC3EB247E5DD6A81B549
          B8C67CDFB87FEFD88EBF35BE1C783E7F881E3CD07C3B6F9126A5791DB965FE04
          2DF337FC05727F0AFD8DD3AC20D2EC2DACADA3115B5BC6B0C51AF45551803F00
          2BDBC868DE73ACFA687E73E26E61C987A1808BD64DC9FA2D17DEDBFB8B145145
          7D99FCF614514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          1451450014514500145145001451450014514500145145001451450014514500
          15F9DBFF00050EFDBD1BC24351F85BF0EAFF006EB6C0C1AD6B76CFCD983C35BC
          2C3FE5AF6661F73A0F9B3B7D0FFE0A17FB690F80FE1B3E0BF08DDA9F1EEAD012
          F7119C9D2EDDB8F30FA4ADCEC1DB963FC3BBF1C679E4BA9E49A691A596462EEE
          E72CC4F2493DCD437D0D231EAC61258924E49EF4514549A05145140051451400
          51451400514514005145140051451400514004F4A5F2D8FF0009FCA80128A779
          6FFDC6FCA90A30EA08FC280128A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A00F42F815F1CFC51FB3E7C40B2F15F85AECC57111D97369212
          61BC8491BA295475538FA8201182057EE7FECEFF00B417867F690F87569E29F0
          ECBE5B1FDD5F69D2B033594E065A37F5F50DD181078E40FE7BABD7FF0065FF00
          DA4FC43FB327C48B7F11690CD75A64FB61D574A67C477906791ECEBC956EC7D4
          1605A76264AE7F40345733F0D7E23683F167C11A4F8B3C357AB7DA3EA7089A19
          070CBD99187F0B290548EC4115D3568627CF1FB63FC021F167C1075AD26DF7F8
          A3458DA485507CD75075787DCF565F7C8FE2AFCCE20A9208C11DABF6E2BF3A3F
          6DDF803FF0AFBC59FF0009868B6DB3C3FACCA4CF1C6BF2DADD1C923D95F961EF
          B870315F259D60AFFED34D7AFF0099FBB7879C47CAFF00B1F132D1EB06FEF71F
          D57CD763E5EA28A2BE3CFDF428A28A0029638DA5754452EEC7015464935A1E1E
          F0EEA7E2CD66D749D1ECA6D4751BA711C36F02EE673FE1DC9E80726BF43FF668
          FD8F34DF85696DE21F142C3AB78B301E38FEFC1607FD8FEF3FFB7DBF87D4FA18
          3C155C64ED0D17567CA67FC4783E1FA1CF5DDE6FE18ADDFF0092EEFF0037A1E6
          7FB327EC4AD75F64F147C45B5290F12DAE8120C33F70D703B0FF00A67FF7D775
          3F70410456B0470C31AC50C6A1123418550380001D0549457E8385C252C24392
          9AF57D59FCAF9D6798CCF711EDF172D3A456D15E4BF37BB0A28A2BB0F9F0A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800AC2F1DF8A21F05782F5CD7E7C18B4DB296E8A93F78A2
          1217F1200FC6B76BE64FDBF3C7BFF08D7C208341864D975AFDD2C4CA0E0F9116
          1DCFFDF5E58FA31AE5C556F6146753B2FF00863D9C9B00F33CC6860D7DB924FD
          377F85CFCE9BFBD9B52BEB8BBB8732CF3C8D2C8EDD5998E49FCCD414515F966E
          7F6CA492B23EB1FF00827A7C3FFEDAF887AB78AE78F36FA2DB7930311FF2DE6C
          8C8FA20707FDF15FA0F5E25FB1EFC383F0EBE07E8EB3C7E5EA1AB6754B904608
          F300F2C7E1184E3D735EDB5FA4E5B43EAF858C5EEF57F33F9038C332FED4CE6B
          558BBC62F963E91D3F1777F30A28A2BD43E3028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A002BC67F6AEFDA3F4AFD99BE145F7892EFCBB9D667CDB
          691A7337373724719039D8BF798FA0C75233EB5AC6AF65E1FD26F753D46E63B3
          D3ECE17B8B8B899B6A451A82CCCC7B000135F83FFB62FED297DFB4C7C5EBED6C
          492C7E1BB12D69A2D93F022B707FD611D9E423737E0B9214526EC5455CF25F1A
          78CB58F885E2AD53C47E20BE9352D63529DAE2E6E653CBB1FE4070001C00001C
          0AC5A28ACCD828A28A0028A28A0028A28A0028A28A0028A3AD7D3FFB397FC13E
          7E25FC7F4B6D526B61E10F0A4B861ABEAB1B06990F7821E1A4F6276A9ECD405E
          C7CC0066BD93E11FEC83F16FE360867F0CF83AF9F4C97046A97C05ADAE3FBC24
          9301C7FB9B8FB57EB4FC0BFF00827FFC24F81E96F771E88BE29D7E3009D5B5D5
          59D95BD638B1B23E7A10370FEF1AFA4954200140007402AB94CDCBB1F98BF0DF
          FE08EF7B32C73F8F7C790DB74DF65A05B990FF00DFE9718FFBF66BE90F05FF00
          C132FE03784923373E1DBDF125C2749F58D424624FBA44510FE2B5F55D155644
          F333CDFC3DFB36FC29F0A85FECAF871E17B375E04A9A4C064FC5CA963F9D76D6
          3E1AD234C40967A5595AA0E8B05BA20FD0569514C92192CEDE55DAF046EBE8C8
          0D60EADF0DBC25AF2B2EA7E17D1B5056E185D5845203F5DCA6BA4A2803C4FC53
          FB14FC0DF18232DFFC33D061DDD5B4DB7362DF9C050D784F8F3FE0925F0A3C40
          2493C37ABEBBE15B839D88265BBB75FF0080C8379FFBF95F71514AC87767E3C7
          C51FF82507C57F074735CF85AF74BF1BDA26488ADE4FB25D103BF9721D9F8090
          9F6AF91BC6BF0FBC4DF0E3577D2FC53A0EA3E1FD417FE5DF51B678588F51B80C
          8F71C57F481583E32F01F873E21E8D2E93E27D0EC35ED364FBD6DA85BACC99F5
          018707D08E452E5294BB9FCDED15FAABF1FF00FE092FE1ED7E3B8D53E156AADE
          1DBFE5FF00B175491A6B373E892F3247FF0002DE3E95F9BDF157E0CF8CFE09F8
          89F44F19E8177A25E8CF96665CC53A8FE28A419575F7526A5AB1A2699C5D1451
          486145145001451450014514500145145007D77FF04F6FDAF65FD9FF00C7C9E1
          8F115E11E01D7A6559CC8DF2E9F7070AB703D14F0AFED86FE1C1FDA38E459635
          7460E8C32ACA7208F5AFE686BF5BBFE097FF00B55B7C45F0737C30F12DE993C4
          5A0401F4C9A66F9AEAC4606CC9EAD1703DD0AFF758D527D0CE4BA9F79560F8EB
          C17A5FC43F096A7E1DD621F3F4FBF84C520FE253D55D4F66520107D40ADEA29C
          A2A49C5ECC29D49D19C6A537692774D7468FC74F8ADF0D754F84BE3AD4FC35AA
          AE66B57CC5381859E23F7245F623F2391D41AE4ABF4DBF6C2F8063E2F7818EA9
          A55B87F14E8C8D2DB041F35CC5D5E1F73DD7DF8FE235F994CA518AB02083820F
          6AFCDF30C1BC1D6715F0BDBFAF23FAF785B3F867F80555FF00163A4D79F7F47B
          AF9AE825757F0D3E187883E2D789E0D0FC3B64D7572FF3492B7114099E5E46FE
          151F99E801240AE83E077C04F117C73F110B2D2A236DA640C3EDBAA4AA7CAB75
          F4FF0069C8E8A3AF7C0C91FA71F09FE117877E0DF8623D1BC3F6A23070D71772
          60CD72F8FBEEDDFD8741D80ADF2FCB678B7CF3D21F9FA1E5F14F1850C8A0F0F4
          2D3AEFA748F9CBF45BBF24737F013F673F0EFC0AD142DA22EA1AFCE805E6AD2A
          7CEFEA883F8133D875C0C93C63D668A2BEFA9D2851828535648FE5EC6633118F
          AF2C4E266E5396EDFF005B765B20A28A2B538C28A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A002BF34BF6EAF8823C63F1A65D2EDE5DF65A040B64003F2998FCF29FAE48
          53FEE57E85FC43F18DB7C3FF0003EB9E23BBC1874DB492E36938DEC07CA9F566
          C01F5AFC74D6355B9D7756BDD4AF65335E5E4CF713487ABBB31663F8926BE5F3
          DAFCB4E34575D5FA2FEBF03F69F0D32CF6B8AAB98CD6905CABD5EFF72FCCA95E
          81F013E1D37C54F8B3E1EF0F142F6935C096EC8ED027CF273DB2A081EE4579FD
          7DD7FF0004EFF8626CB48D6FC7577161EF0FF67D8B30E7CB521A561EC582AFFD
          B335F3580C3FD67111874DDFA23F60E27CD3FB232AAD894ED2B5A3FE27A2FBB7
          F91F65C71AC31AC68A11140555518000ED4EA28AFD34FE360A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28AE4BE2C7C49D2BE107C39F1078C7
          5A7D9A7E9168F70EA0E1A461C246BFED3B1551EEC2803E17FF0082ADFED30743
          D0ED3E116817656FB5155BCD72489B98EDF398A024777237B0FEEAAF50F5F969
          5D27C48F1F6ADF14BC77AEF8B35C9CCFAA6AF76F753367852C7845F45518503B
          000573759377374AC828A28A0614514500145145001451450015D4FC35F861E2
          7F8BFE2DB4F0D7847489F59D5EE4FCB0C23845EEEEC784419E598802BB1FD9BF
          F669F16FED33E384D0BC390791650ED7D47579D4FD9ECA227EF31EEC7076A0E5
          88EC0123F6C7F67AFD9B7C1BFB3678363D0FC2F620DCC8AA6FB569D41BABD907
          F13B76032708385CF1C924B4AE4B958F03FD94FF00E09AFE11F8371D9F883C72
          96DE31F192E2458E44DD6162DDBCB461FBC61FDF71E98552327ED00028C0181E
          82968AD36326EE145145020A28A2800A28A2800A28A2800A28A2800A28A2800A
          E5FE22FC32F0B7C5AF0CDC787FC5DA25AEB9A4CFF7A0BA4C956ECC8C3E64619E
          194823D6BA8A2803F1FF00F6B9FF00826A7883E1125EF8A7E1E7DA7C51E108C1
          967B1237DF582F524803F7B18FEF28DC0751805ABE1F2315FD2F91915F017EDB
          FF00F04E5B2F1FC37FE3AF85D65169FE2750D35F683080906A3DCBC43A24DEDF
          75FD9B25A1AEC68A5DCFC9DA2A6BDB2B8D36F27B4BB824B5BA81DA2960990A3C
          6E0E0AB29E41041041A86A4D028A28A0028A28A0028A28A002BA5F86BF10B58F
          853E3CD13C5BA05C1B6D5B49B95B885BB363EF230EEACA4A91DC3115CD51401F
          D157C18F8ADA47C6DF865A078CF447CD96A96E243116CB4128E2489BFDA470CA
          7E99E86BB6AFC9CFF82517ED0E7C23E3DBFF0085DABDD6DD2BC424DD699E637C
          B15EA2FCC83D3CC45FFBEA350396AFD63AD13B98356615F227C50FD85E1F1C7C
          695D6B4EBC8F49F0AEA39BAD4A28BFD6C7367E6588631FBCCE727853BB8E80FD
          7745736230D4B15151AAAE96A7B395E718DC9AA4AAE0A7CAE49A7D77FD56E8C3
          F06782F45F87FE1DB4D0F40B08B4ED36D97091463A9EECC7AB31EE4F26B728A2
          BA5251564B43C9A9527566EA547793D5B7BB61451453330A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2803E3FFF0082867C4EFECAF0B691E08B497171A9BFDB
          6F154F2208CFC8A7D99F9FFB655F03D7D55F1EBE027C62F8BFF1635DF1047E11
          9DAC649BC9B2125EDBAEDB74F963E0C9C640DC47AB1AE1E2FD8A3E3149F7BC2A
          91FF00BDA95AFF00490D7E7D8FA789C56225354E56D968F65FD5CFEA9E18C565
          192E554B0D3C553536B9A5EFC7E27ABEBD345F23C7BC37A05E78ABC41A768DA7
          C466BEBFB84B6850777760A3F0E6BF61BE1F7832CFE1E782746F0E5801F66D3A
          D9200D8C17603E673EECD963EE4D7C9FFB267EC97E27F87FF121BC4DE34D3E0B
          45B0B76161125C24C5A67F94B1DA4E36A96EBDD811D2BED1AF7B26C1CA842552
          A2B49F7EC7E65E20E7D4B32C453C1E126A54E0AEDA774E4FCD765F9B0A28A2BE
          8CFC8C28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002BF32BFE0A
          E7F1DCC93F87FE1469973F2C606AFAB846EA4E56DE23F41BDC83EB19AFD25F10
          EBD65E16D0352D67529D6DB4ED3EDA4BBB999BA471A296663F4009AFE78BE32F
          C4ABEF8C3F14FC4FE32D40B7DA358BE92E163639F2A3CE238C1F4440AA3D96A6
          45C56A7194514541A851451400514514005145140057AA7ECDFF00B3BF893F69
          4F88F6BE18D050C16EB89B51D4DD098ACA0CF2EDEA4F455EAC7D0648E27C09E0
          7D67E24F8C349F0C787ECDEFF58D52E16DEDA04EEC7B93D940C924F00024F02B
          F787F65BFD9BF43FD997E185A786F4D0973AACD89F55D536E1EF2E31C9F508BD
          157B0F7249695C993B1D2FC15F82DE17F809E01B0F09F856C85B595B8DD2CEE0
          19AEA5206E9656FE2638FA0000000000EF28A2B4310A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803E19FF0082817E
          C2507C5ED32F3E20F816C561F1C5A4664BDB081703568D475007FCB700707F8C
          0DA79DB5F90F2C4F04AF1C88D1C884AB230C104750457F4BD5F981FF000539FD
          8DD34A96EBE30F836CB6DACCE0F88AC204E237638176A07662407F721BBB110D
          75348BE87E6F5145152681451450014514500145145005FF000F6BD7DE16D7B4
          ED674BB87B4D4B4FB88EEADAE233868E4460CAC3DC100D7F423F013E2CD8FC70
          F843E18F1AD8EC55D52D15E7850E7C99D7E59A3FF80BAB0F7001EF5FCEFD7E94
          7FC1213E3418AF3C55F0BEFEE3E4947F6CE98AE7A30DA97083EA3CA6007F75CD
          526449687E9C5145156641451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145007C79FF0547F8B47E1F7ECDF2E816B3F95A978AEED34
          F50A70C2DD7F793B0F621510FB4B5F8C55F6BFFC157FE261F177ED116BE18826
          DF67E17D3A385A307205C4D89643FF007C1847FC06BE28ACDEE6D15641451452
          2828A28A0028A28A0028A2BDC7F634F80327ED15F1D745F0F4F13B6836A7FB43
          58917236DAC646533D8BB1541E9BF3DA803EF8FF00825CFECB29E04F05FF00C2
          D3F10DA0FEDFD7E1DBA5472AFCD6B647FE5A0CF4697839FEE05E7E622BEF7A86
          D2D20B0B486D6DA2482DE1411C7146A155140C0000E0003B54D5A2D0C1BB8514
          514C414514500145145001451450014514500145145001451450014514500145
          1450014514500155355D2ECF5CD32EF4ED42DA2BCB1BB89E09EDE650C92C6C0A
          B2B03C1041208AB745007E0BFED9BFB36DCFECD1F192FB45896493C35A866F74
          5B97C9DD6E58FEED8F778CFCA7B91B5B8DC2BC1EBF743F6F4FD9DD3F682F813A
          8C3636A26F14E841B52D259572EECA3F7900FF00AE883007F7821ED5F85ECA54
          904608E08ACDAB1B45DD05145148A0A28A2800A28A2800AF46FD9D7E294BF05F
          E36F83FC628EC90E9B7F1B5D04EAD6CDF24CBF8C6CE2BCE68A00FE96EDAE23BB
          B78A786459619543A3A1C865232083DC54B5F3DFEC11F130FC51FD967C177B34
          DE75FE9B01D22EB27243DB9D8993EA6311B7FC0ABE84AD4E73CC7E357ED29F0E
          FF00679FEC7FF84F75E6D13FB5FCEFB162CE7B8F37CAD9E67FAA46C63CC4EB8C
          E78E86BCC3FE1E51FB3BFF00D0F8FF00F826BEFF00E335F367FC166FA7C22FFB
          8B7FED9D7E67D437634514D1FB87FF000F28FD9DFF00E87C7FFC135F7FF19A3F
          E1E51FB3BFFD0F8FFF00826BEFFE335F879451CCC7C88FDC3FF87947ECEFFF00
          43E3FF00E09AFBFF008CD1FF000F28FD9DFF00E87C7FFC135F7FF19AFC3CA28E
          661C88FE80FE0DFED5FF000BFE3F6B77BA47817C48DAD6A1676FF6A9E2361716
          FB23DC1776658D41E580C039E6BD76BF25FF00E08F7FF25AFC67FF00600FFDB8
          8ABF5A2A93B99B5661451453105145140057CF3E2FFDBF3E05F813C53AAF8775
          BF19BD9EB1A5DCC969776E34ABC93CB9518AB2EE588A9C1079048AFA1ABF9F8F
          DADBFE4E7BE29FFD8C77DFFA39A93762A2AE7EB57FC3CA3F677FFA1F1FFF0004
          D7DFFC668FF87947ECEFFF0043E3FF00E09AFBFF008CD7E1E5153CCCBE447EE1
          FF00C3CA3F677FFA1F1FFF0004D7DFFC668FF87947ECEFFF0043E3FF00E09AFB
          FF008CD7E1E5147330E447EE1FFC3CA3F677FF00A1F1FF00F04D7DFF00C66BDF
          7C03E3CD0FE2778434CF14786EF0EA1A26A51996D6E4C4F1798B92B9DAE030E4
          1EA057F37F5FBCBFB07FFC9A3FC35FFB07B7FE8E929A77264AC7BDD737F11BE2
          2681F09FC19A978AFC517C74DD074E546B9BA10BCBB033AA2FCA80B1CB328E01
          EB5D257CE5FF00050FFF009339F88BFF005C6D7FF4B20AA20CFF00F87947ECEF
          FF0043E3FF00E09AFBFF008CD1FF000F28FD9DFF00E87C7FFC135F7FF19AFC3C
          A2A3999AF223F70FFE1E51FB3BFF00D0F8FF00F826BEFF00E3347FC3CA3F677F
          FA1F1FFF0004D7DFFC66BF0F28A39987223F70FF00E1E51FB3BFFD0F8FFF0082
          6BEFFE335A9E17FF0082827C08F19F89749D0348F1ABDD6ADAADDC5636901D26
          F13CC9A47088BB9A10065980C9200EE6BF0A2BD2FF00664FF9390F855FF63569
          7FFA57151CCC3951FD0AD145156641451450014515F0B7EDF7FB7C1F831F68F8
          7FE00B88E5F1B4B18FB76A40074D2D18642A83C198820F3C2820E092309BB0D2
          B9F42FC77FDAE3E197ECED098FC59AFA9D5CA078F45D3D7CFBD707A1D808080F
          62E541EC6BE26F1D7FC1633507B9923F077C3DB686052765CEB778D2338EC4C5
          1850BF4DE7EB5F9CFABEAF7DAFEA773A8EA7793EA17F7321967BABA90C924AE7
          92CCC49249F53552A2E68A28FB8FFE1EF5F187CEDDFF0008EF83367F73EC575F
          CFED35E83E05FF0082C6EA09711C7E31F87B6D340C46FB9D12F1A3641DC88A40
          DBBE9BC57E6DD145D8F951FBF3F027F6BCF861FB4446B178575F54D6026F9345
          D457ECF7883BE10921C0EE50B01DCD7B3D7F351A6EA779A36A16F7DA7DD4D657
          B6F20961B9B790C7246E0E432B0E4107B8AFD5AFD81BFE0A0927C50B9B3F875F
          122EE35F149023D2F5A7C28D471FF2CA5EC26C743D1FA7DEFBF4990E36D8FBF6
          8A28AA2028A28A0028A28A0028A2BE10FDBDFF006FF3F07E4BAF87DF0F2E629B
          C64C9B750D5400E9A5823844078698839E721063A93F2A6EC34AE7D1FF001CFF
          006B1F867FB3C5B95F17788234D51937C5A358AF9F7B20EDFBB1F701ECCE554F
          AD7C51E3CFF82C6DCB5CC917833E1EC49003F25D6B978599C7BC518017FEFB35
          F9C3ABEB17FE20D4EEB52D4EF27D4350BA90CB3DD5D486496572725998E4927D
          4D54A8BB345147DC6DFF00057AF8C266DC3C3BE0C11FF73EC575FCFED35DD782
          3FE0B19AC45711A78BFE1ED95D40701E7D16F1E164F522390386FA6E1F5AFCE2
          A28BB1F2A3F7C7E037ED91F0BFF688D96DE19D73ECDAD952CDA26A8A20BC000C
          9DAB92B201DCA3363BE2BDBEBF9A6B0D42EB4ABD82F2CAE25B4BB81C4914F039
          478D81C86561C820F715FAB9FB007EDFB37C51B8B4F871F11AF14F8AB6ECD2F5
          9930A351007FAA97B79D81C37F1E307E6FBF4990E36D8FBF68A28AA2028A28A0
          028A28A0028A28A0028ACAF13F8A748F0568579AD6BDA95AE91A4D9A7993DE5E
          4A238A35F52C78F6F72715F9BFFB4AFF00C15867FB4DD687F076CD1615CC6DE2
          6D4E0CB31F58206E00FF006A4073FDC1D693761A4D9FA31E2FF1D7877C01A53E
          A7E25D774FD074F4EB73A8DCA4099F40588C9F61CD7CADF10FFE0AA1F05FC1D2
          4D6FA3C9AB78C2E5095074CB4F2E02DEF24C538F7556AFC86F1C7C42F137C4BD
          766D67C55AEDF6BDA9CBF7AE2FA769180FEEAE78551D94600EC2B9EA9E63451E
          E7E8DF89BFE0B21ADCCF22F87FE1BD859AF449352D49E727DCAA2263E99FC6BC
          FAF7FE0AE1F19AE4B793A4F84AD01E9E5D84E48FFBEA735F12D14AEC7CA8FB3E
          DBFE0AC9F1B607CBDBF862E07F764D3A403FF1D945753E1FFF0082C27C46B571
          FDB5E0DF0D6A280FFCB979F6CC47D5A4907E95F03D145D8EC8FD5CF027FC1613
          C15AA3A45E2DF04EB1A03138F3B4DB88EFA31EE7708980FA035F547C27FDAC7E
          147C6BF2A2F0AF8CF4FB9BF9381A6DD39B6BBCFA08A4DACDF55047BD7F3F74AA
          EC8C19495239041A7CCC97147F4BC0E696BF107E007FC1443E2A7C0F6B5B0BAD
          40F8CFC35190A74CD664679234F48A7E5D38E003B947F76BF54BF674FDAEFE1F
          7ED2DA506F0E6A5F63D7638F7DD6837E425DC3EA40CE244CFF001AE472338271
          549DC87168F6CA28A29921484E0134B4D93EE37D0D007CD77DFF00051CFD9F74
          EBDB8B4B8F1D3A4F048D148BFD8F7C70CA7046443EA2A0FF0087947ECEFF00F4
          3E3FFE09AFBFF8CD7E2AF8D7FE472D77FEBFE7FF00D18D58D51CCCD7951FB87F
          F0F28FD9DFFE87C7FF00C135F7FF0019A3FE1E51FB3BFF00D0F8FF00F826BEFF
          00E335F879451CCC3911FB87FF000F28FD9DFF00E87C7FFC135F7FF19A3FE1E5
          1FB3BFFD0F8FFF00826BEFFE335F879451CCC3911FB87FF0F28FD9DFFE87C7FF
          00C135F7FF0019A3FE1E51FB3BFF00D0F8FF00F826BEFF00E335F879451CCC39
          11FB87FF000F28FD9DFF00E87C7FFC135F7FF19A3FE1E51FB3BFFD0F8FFF0082
          6BEFFE335F879451CCC3911FB87FF0F28FD9DFFE87C7FF00C135F7FF0019A3FE
          1E51FB3BFF00D0F8FF00F826BEFF00E335F879451CCC3911FB87FF000F28FD9D
          FF00E87C7FFC135F7FF19A3FE1E51FB3BFFD0F8FFF00826BEFFE335F879451CC
          C3911FB87FF0F28FD9DFFE87C7FF00C135F7FF0019A3FE1E51FB3BFF00D0F8FF
          00F826BEFF00E335F879451CCC3911FBEBF09FF6C9F847F1BFC58BE1AF0678A5
          B57D69A17B816C74EBA83E44C6E3BA48D578C8E335ED75F8C3FF0004AAFF0093
          ADB6FF00B03DE7F24AFD9EAA4EE4356614514532428A28A0028A28A0028AE2BE
          24FC69F02FC1FB0177E32F15699E1F8D94B471DDCE04B281D764632EFF00F010
          6BE3DF8A1FF0576F01787A596DBC13E1AD4BC5D2AE40BBBB71636C7D0AE43487
          E851695EC349B3EF7A4240EA715F8D1E3EFF0082AAFC69F15B489A249A3F83ED
          CF0BFD9F6426971EEF39719F70A2BC13C5DFB4EFC59F1DEF1ADFC44F115E44FF
          007ADC6A124709FF00B66842FE94B98AE567EFFEB3E29D1BC3B1F99AAEAF63A6
          478CEFBCB948863EAC45703AAFED4DF07744764BCF89FE134917EF469AC40EC3
          EA1589AFE7D67BA9AE65692695E5918E59DD8924FB9A8E9730F90FDE4D43F6F1
          F809A61226F895A5BE3FE7DE39A6FF00D010D64CBFF0518FD9E21CEEF88911FF
          00774BBD6FE50D7E18D147331F223F714FFC149BF677DD81E3D76F71A35FFF00
          F18AFA5EDE74BA8239A23BA39143A9C63208C8AFE6963FF58BF515FD27E83FF2
          03D3BFEBDE3FFD04534EE4C958BF451455101451450014514500145155354D5A
          CB43D3E7BED46F20B0B2814BCB737322C71C6A3A96662001EE6802DD15F29FC5
          8FF82967C15F869E75BD86B13F8D3534C816FA047E6459ED99D8AC647BA96FA5
          7C99F107FE0B01E37D5BCD8BC1FE0ED23C3F09E167D4657BD980F518F2D41F62
          1852BA2945B3F57EA1B8BB82D2269679A386351967918281F526BF077C63FB75
          7C76F1B9905EFC46D56CE37FF967A494B10A3D018554FE66BC735DF166B9E28B
          9371ACEB17FAB4E4E4CB7D72F3313F5624D2E61F21FD07EBBF1EFE1A786095D5
          FE20F8634D71FC175AC5BC6DF917CD71DA8FEDAFF0334BCF9DF13B407C7FCFBD
          C79DFF00A0035F818493D4E68A5CC5721FBA737FC143BF67B8090DF116DCE3FB
          9A7DE37F286A9C9FF0523FD9DA3FF9A81BCFFB3A3DF9FF00DA15F871451CCC39
          11FD107C1BF8F1E08F8FDA15EEB1E05D60EB5A759DC7D92798DACD6FB25DA1B6
          E254527860720639AF40AF823FE08F7FF2443C63FF006309FF00D2786BEF7AA4
          66D598514514C414514500145145001451450014514500145145001451450014
          5145001451450014514500145145001451450014514500145145001451450014
          5145001451450014514500145145001451450014514500145145001451450014
          5145001451450014514500145145001451450014514500145145001451450014
          5145001451450014514500145145001451450014514500145145001451450014
          5145001451450014514500145145001451450014514500145145001451450014
          5145001451450014514500145145001451450014514500145145001451450014
          51450014514500145145001451450014514500145145001451450014C9A54821
          796460888A59998E0003A934FAF25FDACFC66DF0FF00F66CF88DADC727953C5A
          34F0C3267959655F2A323DC348B401F857F19FC7527C4DF8B3E2FF001548ECFF
          00DAFAA5C5DC7BBF863690945FA05DA3F0AE36827268AC8E80A28A2800A28A28
          00A28A2800AFD8FF00F825A7C0F5F873F025BC617B06CD6BC5F28B905970C967
          192B0AFF00C089793DC3AFA57E4D7C2AF015DFC51F893E19F0958E45C6B3A843
          641C0CF961DC0673ECAB963EC2BFA26F0FE8767E18D0B4ED1F4E856DB4FD3EDA
          3B5B7857A2468A15547D0002AA2449F43428A28AB320A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          280108C8AFC34FF82827C105F827FB476B715941E4E85AF0FED9B00A30A82463
          E6C63B0DB207C0ECA56BF732BE1EFF0082B1FC261E2FF813A778CADA00F7FE15
          BD532B81CFD96722371F849E49F61BAA5EC545D99F9014514541B05145140051
          45140051451401FA6BFF000473F880CD6DF107C1334BF2A3C1AC5AC59F506298
          FF00E3B057E95D7E257FC132BC68DE12FDAD3C3D6A64F2EDF5CB4BAD32539E0E
          6332A0FC5E141F8D7EDAD5AD8C65B9F99FFF00059BE9F08BFEE2DFFB675F99F5
          FA61FF00059BE9F08BFEE2DFFB675F99F52F7348EC14514522828A28A00FBE3F
          E08F7FF25AFC67FF00600FFDB88ABF5A2BF25FFE08F7FF0025AFC67FF600FF00
          DB88ABF5A2AE3B18CB70A28A2A890A28A2800AFE7E3F6B6FF939EF8A7FF631DF
          7FE8E6AFE81EBF9F8FDADBFE4E7BE29FFD8C77DFFA39AA645C373C9A8A28A835
          0A28A2800AFDE5FD83FF00E4D1FE1AFF00D83DBFF47495F8355FBCBFB07FFC9A
          3FC35FFB07B7FE8E92AA3B913D8F7BAF9CBFE0A1FF00F2673F117FEB8DAFFE96
          415F46D7CE5FF050FF00F9339F88BFF5C6D7FF004B20AA7B19ADCFC2CA28A2B3
          370A28A2800AF4BFD993FE4E43E157FD8D5A5FFE95C55E695E97FB327FC9C87C
          2AFF00B1AB4BFF00D2B8A803FA15A28A2B539C28A28A00F13FDB03F68383F66F
          F825ABF8991A37D727FF0041D22090644974E0ED247754019CFA84C7715F82FA
          C6B17BE20D5AF754D4AEA5BDD42F267B8B8B999B73CB2312CCCC4F524926BED5
          FF0082B07C5F93C63F1CEC7C136D396D37C2B68A258C1F94DDCE16473EF88FC9
          1EC777A9AF87AB36CDA2AC828A28A4505145140054B67793E9F770DD5ACD25BD
          CC0EB245344C55D181C86047208233915151401FBA7FB0AFED2C3F691F8316D7
          7A8CA87C5BA295B0D5D060191F1FBB9F1D848A09F4DCAE0702BE8DAFC40FF827
          3FC6B93E107ED25A2DA5C5C18B43F1391A35EA93F28773FB87F4C89768CF6576
          AFDBFAD13B98C9598514514C90A28A2803E7FF00DB67F6918FF66BF82F7BAB5A
          4919F146A64D868D0BE0FEF987CD291DD635CB7A13B41FBD5F84FA96A375AC6A
          1737F7D712DDDEDCCAD34F713397791D8E59989E49249249AFAA7FE0A59F1AE4
          F8ADFB46EA3A3DB5C19344F0903A4DBA03F299C1CDCBE3D7CCF93E912D7C9D59
          B66D156414514522828A28A002A7D3EFEE74ABFB7BDB39E4B5BBB69166867898
          ABC6EA72ACA4720820106A0A2803F797F62AFDA253F690F821A6EB777227FC24
          9A79FECFD6225007FA42018900EC2452AFE809603EED7BDD7E37FF00C12B7E2F
          C9E04FDA0DFC2973394D2BC5B6AD6DB09C28BA88192163EF812A0F79057EC856
          89DCC64ACC28A28A648514514005711F18FE31F863E057812FFC59E2CBF5B3D3
          AD861235C196E6520ED8A25FE276C703B609240048DCF1A78CB47F87BE15D53C
          47E20BE8F4DD1F4D81AE2E6E653C220FD49270001C92401C9AFC2BFDADFF006A
          3D6FF6A0F8933EAD72D359F86EC99A1D1F4966F96DE2CFDF6038323E0163F400
          E14526EC525727FDA9BF6C1F197ED41E222FA9CCDA5785EDA42D61A05B487C98
          BB0790F1E6498FE23D32428504D783D145666C14514500145145001451450014
          51450015A7E1AF136ADE0DD7ACB5AD0F50B8D2B56B2904B6F7969218E4898770
          47F9359945007EC67EC33FB7F5A7C798E0F06F8E24B7D33C7B1262DEE1711C3A
          B281C951D1650064A0E0F2578CAAFDA95FCD3585FDCE957D6F7B65712DA5DDBC
          8B2C33C2E51E3753956561C820804115FB49FB027ED8F07ED19E0BFF00847BC4
          37091FC41D1611F6A070BFDA100C28B951EB920381D0904603002D332946DAA3
          EB5A6C9F71BE869D4D93EE37D0D5107F375E35FF0091CB5DFF00AFF9FF00F463
          56356CF8D7FE472D77FEBFE7FF00D18D58D591D0145145001451450014514500
          145145001451450014514500145145007D85FF0004AAFF0093ADB6FF00B03DE7
          F24AFD9EAFC61FF82557FC9D6DB7FD81EF3F9257ECF55C763296E14514551014
          515F247ED8BFB7FF00873F67486E7C39E1E583C49E3F64FF008F4DD9B7D3F238
          6B820E4B771183923A9504120D2B9EF7F183E38F82BE047869B5CF1A6B906916
          A72B0C4DF3CF72E07DC8A319673D3A0C0CE49039AFCC8FDA1FFE0AA9E34F1CDC
          5C697F0D6DCF82F433941A84CAB26A13AFAE79487E8B961FDFAF8F7E267C54F1
          57C61F155CF88BC5FAD5CEB5AACFC79B3B7CB1AE7212341F2A28CF0AA00AE52B
          36EE68A363435EF10EA9E2AD56E353D6752BBD5B51B86DD35DDECED34B21F566
          6249FC6B3E8A29161451450014514500145145003A3FF58BF515FD27E83FF203
          D3BFEBDE3FFD0457F3611FFAC5FA8AFE93F41FF901E9DFF5EF1FFE822AA26732
          FD1451566614514500150DDDDC1A7DACD73753476F6D0A19249A560A88A064B1
          278000EF5C6FC62F8D1E12F813E0BBAF13F8C3534D3B4F8BE58E31F34D732638
          8A24EAEE7D3B0C9240048FC70FDABFF6EBF1A7ED297F71A65BC92F86FC0C8FFB
          9D12DA5E6700F0F70E3FD63743B7EEAF18048DC5376292B9F69FED27FF000551
          F0B7810DDE89F0C2DA2F17EB6998DB579B234E81BD57186988F6DABD0866E95F
          9B5F177F689F889F1D350373E33F14DF6AD106DF1D96FF002ED613FEC42B8407
          B67193DC9AF38A2A1BB9AA490514514861451450014514500145145007EB4FFC
          11EFFE48878C7FEC613FFA4F0D7DEF5F047FC11EFF00E48878C7FEC613FF00A4
          F0D7DEF5A2D8C65B8514514C90A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00AF8E3FE0AB3E296D03F657934F46C7F6D6B36964CB9EAABBE7FE702D7D8F5F
          9CFF00F0591D79ADFC21F0D74507E5BBBEBCBB23DE28E351FF00A38D27B151DC
          FCB7A28A2B3360A28A2800A28A2800A28A2803ED0FF8251FC3C5F167ED2536BF
          3C5BEDFC35A5CD748C46409E5C4283FEF9794FFC06BF642BF3DBFE08EDE10165
          F0D7C79E2768C06D4355874F57239DB045BF8F6CDC7E9ED5FA1356B63196E145
          1455121451450014514500145145001451450014514500145145001451450014
          51450014514500145145001451450015C7FC60F0243F13BE1678B3C293AA94D6
          34CB8B352DFC2EC84237D55B047D2BB0A43C8A00FE692EADA4B3B996DE6468E5
          89CA3A30C1520E08351D7AE7ED71E101E05FDA63E24690A8228935AB8B88A303
          016399BCE403D82C8B5E47591D014514500145145001451450077FFB3F78A1BC
          15F1CBC03AE2B6C5B1D72CE6739C6504CBBC7E2B91F8D7F4400E403EB5FCD25B
          CAD05C47223147460CAC3A820F5AFE91BC23AC8F11785346D54702FACA1B918F
          F6D037F5AA899CCFCE5FF82CDF4F845FF716FF00DB3AFCCFAFD30FF82CDF4F84
          5FF716FF00DB3AFCCFA4F72A3B05145148A0A28A2803EF8FF823DFFC96BF19FF
          00D803FF006E22AFD68AFC97FF00823DFF00C96BF19FFD803FF6E22AFD68AB8E
          C632DC28A28AA2428A28A002BF9F8FDADBFE4E7BE29FFD8C77DFFA39ABFA07AF
          E7E3F6B6FF00939EF8A7FF00631DF7FE8E6A99170DCF26A28A2A0D428A28A002
          BF797F60FF00F9347F86BFF60F6FFD1D257E0D57EF2FEC1FFF00268FF0D7FEC1
          EDFF00A3A4AA8EE44F63DEEBE72FF8287FFC99CFC45FFAE36BFF00A59057D1B5
          F397FC143FFE4CE7E22FFD71B5FF00D2C82A9EC66B73F0B28A28ACCDC28A28A0
          02BD2FF664FF009390F855FF00635697FF00A571579A57A5FECC9FF2721F0ABF
          EC6AD2FF00F4AE2A00FE8568A28AD4E70A6C8E238D9D880AA0924F6A75709F1E
          7C487C1FF04BC7DADABEC92C342BDB88CFFB6B03951F89C0A00FC0CF8CBE3793
          E24FC59F1878A647327F6B6AB737685BB46D23145FA05DA07D2B8DA09C927D68
          AC8E80A28A2800A2B63C27E19B9F176AEDA7598CDC0B5B9BA55032584303CC40
          F722323F1AC7A0028A28A009AC6F66D36F6DEEEDA4686E2091658E443828CA72
          08F70457F44FF067C7F0FC54F851E13F16C0571AC69B05DBAAF4491907989FF0
          17DCBF857F3A55FB2BFF0004A8F1EFFC255FB318D1249375C787354B8B3084E4
          88A4C4EA7E9BA5900FF76AA244B63ECBA28A2ACC82B98F89FE37B6F86BF0E7C4
          DE2BBCC1B7D1B4E9EF9958E37F968582FD49000F735D3D7C8BFF000546F1F7FC
          21DFB2BEA3A6C726CB9F116A16DA6AED3F36C0C667FC310ED3FEF7BD2635AB3F
          19358D56E75DD5EF752BD94CF79793BDC4D2B7577762CC4FD4935528A2B3370A
          28A2800A2B6BC5BE16BAF07EA9058DE0C4B358D9DFAF18F92E2DA3B84FFC7655
          AC5A0028A28A00E97E19F8C27F87DF117C33E26B66659B48D4ADEF976F53E5C8
          AD8FC718FC6BFA35B3BA8EF6D21B885C490CC8B223AF4652320D7F34A0E0E6BF
          A15FD99FC487C5FF00B3D7C38D599F7CB73A059195BD6410AABFFE3C1AAA2673
          3D2E8A28AB330A28AF35FDA3BE2FDBFC09F82DE29F1A4C11E6D3AD48B48643C4
          B72E424287D8BB2E71DB27B5007E787FC1543F6A193C51E295F847A05C91A468
          F22CFAD491B7171758CA43C7558C1C91FDF3C8CA0AFCF8ABBADEB37BE23D66FB
          55D4AE1EF350BE9DEE6E2E25396964762CCC4FA9249AA5593D4DD2B05145140C
          28A28A0028A28A0028A28A0028A28A0028A28A002BB0F847F14B5BF82FF11744
          F18F87E7F2752D2E7128524EC993A3C4F8EAAEA4A9F63EB5C7D1401FD17FC20F
          8A3A47C68F86DA078CF4372DA7EAD6C2658D882D0BF4789B1FC48E194FBAD75F
          27DC6FA1AFCB9FF82487C79974FF0011EB7F0A352B8CD9DFA3EA9A4876FB93A0
          0268D7FDE401F1D0796C7F8ABF51A4FB8DF435A277306ACCFE6EBC6BFF002396
          BBFF005FF3FF00E8C6AC6AD9F1AFFC8E5AEFFD7FCFFF00A31AB1AB3370A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803EC2FF82557FC9D
          6DB7FD81EF3F9257ECF57E30FF00C12ABFE4EB6DBFEC0F79FC92BF67AAE3B194
          B70A28AF913FE0A03FB63C7FB3BF830786FC35748DF1035A84F90461BFB3ADCE
          41B861FDE241080F704F45C1A252B9C57EDF7FB7E27C278EF7E1E7C3DBC597C6
          722F97A8EAB110CBA5A91F713B19883FF00CFF007BEEFE4ADEDEDC6A5793DDDD
          CF25CDD4EED24B34CE5DE472725989E4924E49345E5E4FA8DDCF757534973733
          BB492CD2B167772725989E4924E49350D64DDCD92B05145140C28A28A0028A28
          A0028A28A0028A28A00747FEB17EA2BFA4FD07FE407A77FD7BC7FF00A08AFE6C
          23FF0058BF515FD27E83FF00203D3BFEBDE3FF00D045544CE65FA28A2ACCC2BC
          CBF683FDA0BC2FFB387C3EBAF1478967CF58ACB4F888F3EF67C644683F52DD14
          727D0F51F11FE22685F0A3C13ABF8AFC497AB61A3699099A794F24F65451FC4C
          C48503B92057E10FED3BFB487883F699F89577E23D5DDEDF4D88B43A56941F31
          D95BE7851EAE782CDDCFA00004DD8A8AB947F682FDA1FC5BFB47F8E67F1178A2
          F098D4B258E9B131FB3D8C44F091AFAF032C7962327B01E61451599B05145140
          051451400514514005145140051451401FAD3FF047BFF9221E31FF00B184FF00
          E93C35F7BD7C11FF00047BFF009221E31FFB184FFE93C35F7BD68B63196E1451
          4532428A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A002BF2CBFE0B21A9997C7
          1F0E34FCF1069F773E3FDF9117FF0069D7EA6D7E4C7FC16167DDF1ABC170E7EE
          E81BBF3B8947F4A97B151DCF81A8A28A8360A28A2800A28A2800A28A2803F6BF
          FE097FA1AE93FB22787EE82E0EA77D7B76C7D489DA2FE510AFAC6BE7AFF827ED
          B0B4FD8FFE1C228C03693C9FF7D5CCADFD6BE85AD16C60F70A28A298828A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A00FC52FF82A1E86BA4FED71AEDCAAE3FB4B4FB2BB
          3C75221117FED2AF932BEDFF00F82BB5B2C1FB4AE85228C79DE17B6727D48B9B
          A1FC80AF882B37B9BAD828A28A430A28A2800A28A28001C1AFE863F66BD48EB1
          FB3CFC32BD272F3786B4E6627FBDF668F3FAE6BF9E7AFDFEFD8EE7FB47ECB7F0
          BDBAE340B54FC900FE95512267C63FF059BE9F08BFEE2DFF00B675F99F5FA61F
          F059BE9F08BFEE2DFF00B675F99F49EE38EC14514522828A28A00FBE3FE08F7F
          F25AFC67FF00600FFDB88ABF5A2BF25FFE08F7FF0025AFC67FF600FF00DB88AB
          F5A2AE3B18CB70A28A2A890A28A2800AFE7E3F6B6FF939EF8A7FF631DF7FE8E6
          AFE81EBF9F8FDADBFE4E7BE29FFD8C77DFFA39AA645C373C9A8A28A8350A28A2
          800AFDE5FD83FF00E4D1FE1AFF00D83DBFF47495F8355FBCBFB07FFC9A3FC35F
          FB07B7FE8E92AA3B913D8F7BAF9CBFE0A1FF00F2673F117FEB8DAFFE96415F46
          D7CE5FF050FF00F9339F88BFF5C6D7FF004B20AA7B19ADCFC2CA28A2B3370A28
          A2800AF4BFD993FE4E43E157FD8D5A5FFE95C55E695E97FB327FC9C87C2AFF00
          B1AB4BFF00D2B8A803FA15A28A2B539C2BE72FF8286788FF00E11AFD907C7F2A
          B6D96EA182C907F7BCDB88D187FDF258FE15F46D7C43FF00056FF11FF65FECE1
          A46988F89353D7E0465F58D2299C9FFBE827E749EC35B9F8FB45145666E14514
          5007D05FB0368B0788FF006B2F0369B751F9B6D73F6D8E543FC4BF629F23F2AF
          14F18F8767F0878BB5BD0AE81173A65ECD652E463E78DCA1FD56BE90FF008265
          69A6FBF6C3F094C071676D7D39FA1B5963FF00D9EB9EFF008280782FFE108FDA
          D7C7D6E89B20BFBA4D4E338C6EF3E3591CFF00DF6CE3F0A7D09EA7CF34514522
          82BF417FE08F9E3EFECCF899E36F07CB26D8F56D363BF8958F064824DA40F72B
          393F44F6AFCFAAF76FD873C7BFF0AEBF6A9F87BA93C9E5DBDCEA034D9F270A52
          E14C3CFB0322B7FC0685B89EC7EF5514515A98057E5AFF00C1627C7BF6BF1878
          07C19149F2D9594DAACE80F532B88E3CFB810BFF00DF55FA955F84BFB7EF8FBF
          E160FED61E3BB9493CCB5D3AE574984672145BA08DC0FF00B68B21FC6A65B171
          DCF9E68A28A8350AB7A469B3EB3AAD9D85AA79973753241127F79998003F3355
          2BDA7F630F077FC277FB52FC36D2CA7988BABC77B22E320A5B833B03ED888D00
          765FF0513F0841E07FDA4AE74AB55DB6D068BA6431718CAC76B1C23F48C57CC9
          5F6B7FC15B34D365FB4E69B3EDC2DDF872D65CFAE269D3FF0064AF8A687B896C
          145145030AFDC2FF00826D788FFE121FD907C1A8CFBE6D3DEEECA43E9B6E242A
          3FEF864AFC3DAFD70FF8241788FEDFF027C53A3336E7D3F5F69947F7525822C0
          FF00BEA373F8D38EE44B63EF0A28A2B4320AFCD2FF0082C27C579638FC15F0E2
          D66DB1C81F5BBF8C1E5B05A2801F6CF9E71ECBE95FA5B5F84DFB7FF8F64F1FFE
          D61E3B9CC9BEDF4CBA1A440B9C8416EA23703FEDA090FD49A996C5C56A7CF145
          14541A85145140051457D69FF04F2FD9421FDA23E24CFAC788AD8CBE09F0EB24
          B771370B7B39C98EDF3FDDE0B3E3B0038DE0804DD8C6FD9A3F601F88BFB465AC
          1ACAAC7E14F08C87E5D63528D89B81DCC110C1907FB44AAF5F9B2315F71F843F
          E091FF0009B47B58FF00B775AF117886EF1F3B09E3B6849F64542C3F1735F6ED
          A5A41616B0DB5B431DBDBC28238E28942A228180A00E00038C54B576464E4D9F
          1E6A7FF04AAF8197F6E6382DB5ED39C8C79B6DA992C3DFE7561FA57CE1F1B3FE
          0917AF6836371A97C34F12AF88D6305BFB1F564582E580EC928F91DBD9820F7A
          FD52A29D907333F9B0F10F87754F096B779A3EB5A7DCE97AA59C862B8B3BB88C
          72C4E3A8653C8ACEAFDACFDBE3F63AB0FDA0FC0775E23D06C922F885A340D25A
          CB12E1B50894126D9FD4919D84F46E380C6BF15244689D91D4ABA9C1523041A8
          6AC6A9DC4A28A290C28A28A00EC3E0FF00C45BDF849F143C31E30D3CB7DA347B
          F8AEB629C79880FCF19F6642CA7D98D7F44BA5EA56DAE693697F672ACF69770A
          4F0CABD1D1941523EA08AFE6AABF75FF00E09FDE3E93E20FEC9DE06B9B897CCB
          BD3ADDF49979CE05BBB4718FFBF6233F8D544CE67CEBACFF00C11EF4AD6357BE
          BF3F136F223753BCC5068EA76EE62719F3BDEA9FFC39AB49FF00A2A379FF0082
          64FF00E3D5FA3F4555913CCCFCE0FF008735693FF4546F3FF04C9FFC7A8FF873
          5693FF004546F3FF0004C9FF00C7ABF47E8A2C83999F9C1FF0E6AD27FE8A8DE7
          FE0993FF008F57C41FB577C0383F66CF8BF77E0AB7D664D76382D60B817925B8
          849F31738DA19BA7D6BF7FABF163FE0A95FF002769AAFF00D832CFFF0045D4B4
          8A8B6D9F235145152681451450015F5E7EC63FB09597ED5BE0AD735EB9F17CFE
          1C6D3750164208AC56E0483CB57DD92EB8FBD8C7B57C875FAC9FF0479FF9235E
          36FF00B0E8FF00D278E9ADC993B239CFF8735693FF004546F3FF0004C9FF00C7
          A8FF008735693FF4546F3FF04C9FFC7ABF47E8ABB233E667E707FC39AB49FF00
          A2A379FF008264FF00E3D47FC39AB49FFA2A379FF8264FFE3D5FA3F451641CCC
          F8F3F65EFF008276587ECD1F14A3F19DBF8DEE35E912D25B4FB1CBA72C0087C7
          CDB848DD31D315F61D14531377386F8DBF17347F819F0C35EF1A6B6FFE89A6C0
          5D200DB5EE263C4712FBB3103DB249E01AFC03F8A9F1335CF8C5F1035AF17F88
          AE4DCEABAA4E669319DB1AF448D0765550140F402BEC6FF82AC7ED0CDE37F895
          67F0D349BA2DA37864F9D7E11BE59AF9D7A1F5F2D0E3D99E41DABE0EACDB348A
          B05145148B0A28A2800A28AF46F81DFB3FF8D7F686F16AE83E0DD29AF255C35C
          DE4A765B5A213F7E5931851D700658E0E013401E735E91F0BFF670F899F19994
          F83BC19AA6B16E4EDFB62C5E55B03E86672B183EDBABF563F677FF008268FC35
          F8436F6DA8F8A2DE3F1EF89940669B51887D8A16F48E03907FDE9371E3202F4A
          FAEEDEDA1B3823860892186350A91C6A15540E8001D0552899B9763F243C0DFF
          000489F89BAE24537897C47A0F86627FBD144CF793A7D5542A7E4E6BDABC3BFF
          000473F075B228D77E206B7A8BFF0011D3ED21B507E81FCDC57E855155644F33
          3E2CB3FF00824BFC14B655125EF8AAEC8EA66D42219FFBE6115AF6FF00F04B3F
          81108C3E99ACCE7D64D51C7FE838AFAF28A2C85767C893FF00C12D3E044AB84D
          335981BFBD1EA8E4FEB9AFADAD6DD2CEDA1823CEC89022E7AE00C0A968A2C17B
          851457CF7FB737ED023F67AF80BAB6A76571E5789355CE99A4053F324CEA774A
          3FEB9A066CF4DC141EB4C5B9F017FC14DBF6A893E29FC427F875A05DE7C29E1A
          9CADDBC4DF2DE5F0CAB93EAB1E4A0FF6B79E78C7C414E92469A4691D8BBB12CC
          CC7249F5A6D65B9BA560A28A28185145140051457D37FB337EC07F113F68B8ED
          B57312F857C1F21CFF006CEA319CCEBDCC117064FF0078955EBF3646280D8F99
          2BBEF87DF007E23FC550AFE13F056B5ADDBB1DBF6AB6B37FB383E8652020FC4D
          7EC7FC14FF00827DFC1EF8311C3709E1F4F156B48013A9F8802DCB06F54888F2
          D39E842EE1FDE35F48430476F1245146B146802AA20C0007400557299B9F63F1
          93C27FF04ACF8E5E2248DF50B6D0FC34ADC95D4B510ECA3E902C9CFE35EA1A47
          FC11C3C4D305FED4F88FA5599FE2FB269D24F8FA6E74CD7EA7514F9513CCCFCD
          683FE08CF6AB8F3BE2BCD27AECD002FF003B8353B7FC11AB4C3F77E295D8FAE8
          AA7FF6BD7E91514EC83999E0BFB207ECB23F651F056B5E1E5F129F132EA3A89B
          F1706C7ECA63FDDA26CDBE63E7EE67391D7A57BD514532770A28A2800A28A280
          0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280
          0A28A2800A28A2800A28A2800AF1BFDAA3E306B5F04BE1C5B6BFA14165717B2E
          A31DA14BF8D9E3D8C92313856539CA0EFEB5EC95F317FC1427FE487587FD86A0
          FF00D153570E3A72A7869CE0ECD23E8F8730F4B159BE1A8578F3465249A7D51E
          0BFF000F0FF893FF0040BF0DFF00E024FF00FC7A8FF8787FC49FFA05F86FFF00
          0127FF00E3D5F2F515F03FDA38BFF9F8CFEA3FF54F23FF00A048FDC7D43FF0F0
          FF00893FF40BF0DFFE024FFF00C7A8FF008787FC49FF00A05F86FF00F0127FFE
          3D5F2F5147F68E2FFE7E30FF0054F23FFA048FDC7D43FF000F0FF893FF0040BF
          0DFF00E024FF00FC7A8FF8787FC49FFA05F86FFF000127FF00E3D5F2F5147F68
          E2FF00E7E30FF54F23FF00A048FDC7D44BFF00050EF892580FECBF0DF5FF009F
          49FF00F8F57E87D94CD736704AD80CF1AB1C74C919AFC4F4FBEBF5AFDADD2BFE
          41969FF5C53F90AFA5C97135B10EA7B595ED6FD4FC7BC43CA70195C70AF05494
          39B9EF6EB6E5B7E6CB5451457D39F8D05145140051456378BBC61A3F80FC3F77
          ADEBD7F169DA6DAAEE92794FE400EA49E800E4D26D455DEC5D3A73AB350A6AED
          E892DDB366BCEBE23FED07E02F857BE3D7FC436F15F28CFD82DB335C1F405172
          573EAD81EF5F14FC77FDB7FC49E3D9AE34AF083CDE1AF0FE4A79F1B6DBCB95F5
          661FEAC1F4539F563D2BE6492579A4679199DD892CCC7249F535F2D8ACF2306E
          38757F37B1FB564BE1BD5AF155B359F227F6636E6F9BD52F449FC8FB93C63FF0
          51DB289A48BC2DE129AE07F0DCEAB7023FFC869BB3FF007D8AF27D7BF6F7F8A5
          AB6E1692E95A303D3EC7641C8FFBFA5EBE71A2BC0A999E2EA6F36BD343F52C2F
          076458449470CA4FBCAF2FCEEBF03D72EBF6B3F8B5799F33C6B7AB9FF9E51C51
          FF00E8282AAC3FB50FC5580E57C6FAA1FF007DD5BF98AF2DA2B93EB55DFF00CB
          C7F7B3DC59365895961A16FF00047FC8F6BD2BF6CBF8BBA53823C56D749DD2EA
          CE0707F1D99FD6BD07C33FF0510F1C69CEABAD689A46B308EA620F6D29FF0081
          02CBFF008ED7CA7456B0C7E2A9FC351FDF7FCCE0C470C64B8956A98487C928BF
          BE3667E8EF803F6FAF00F8A244B7D760BCF0ADCB1C6F9D7CFB7CFF00BE8323EA
          540F7AFA2B40F11E95E2AD322D4746D46D754B197EE5C5A4AB221F6C838CFB57
          E2C5751E02F89DE28F863AA8D43C33ACDCE973E417489B31CA0767439561F506
          BD9C3E79522ED5E375DD68FF00CBF23F3ECD7C35C2568B9E5B51D397696B1FBF
          75F89FB21457CC9FB3D7EDA9A37C4E9ED740F14471683E24930914C1B16B76DE
          8A49CA39ECA720F63938AFA6EBEBA86229E261CF49DD1F84E6595E2F28AEF0F8
          C872CBF06BBA7D50514515D079414514500145145001451450014554D5B56B2D
          0B4DB8D4351BA86C6C6DD0C935C4EE112351D4927815F0FF00C76FDBDAF2F66B
          8D1FE1C2FD92D4651F5CB88F32C9FF005C91B851FED30CFB2D7162B1947091E6
          A8FE5D59F45936418FCF6AFB3C1C345BC9E915EAFF004577E47D8DE35F895E16
          F873642EBC49AED96911302516E2501E4FF7507CCDF8035F3CF8C3FE0A19E08D
          1DE48B40D2353F1048A7895C0B585BE85B2FF9A0AFCFFD675BD47C45A8CD7FAA
          5F5C6A37B31DD25C5D4AD248E7DD89C9AA55F275F3CAF376A49457DEFF00C8FD
          CB2EF0DB2EA1152C74DD59765EEC7F0D7F1F91F5CEB3FF00051BF164EEDFD95E
          16D1EC93B0BB925B823F1529FCAB9C9BFE0A05F13E439587438BD92CDFFAC86B
          E69A2BCC96658B96F519F614F84722A4AD1C2C7E777F9B67D3B6FF00F050AF89
          70E37D8787A7FF00AE96928FE528AE9345FF00828F788E065FED6F0869978BFC
          5F63B892DC9FA6EDF5F1F514E39962E3B5464D4E10C86AAB4B0B1F95D7E4D1FA
          33E0DFF8281FC3FD7A48E1D6ECF52F0DCADF7A592317102FFC093E6FFC72BE83
          F09F8E3C3FE3AD385F787F58B3D62D4E32F6932BED3E8C072A7D8E0D7E31D6A7
          86BC55AC783B548B52D0F53BAD2AFA3FBB3DA4A636C7A1C751EC7835E9D0CF2B
          41DAB45497DCFF00C8F8DCCBC35C0578B9602A3A72ECFDE8FF009AFBDFA1FB49
          457C37F05BFE0A033C4F6DA57C45B41344484FEDBB24C32FBCB10E0FB94C7FBA
          6BED5D0F5DD3BC4DA55B6A7A55EC1A869F7281E1B9B770E8E3D4115F5786C651
          C5C6F49FCBA9F886719066191D4E4C642C9ED25AC5FA3FD1D9F917E8A28AED3E
          7828A28A0028AAF7F7F6DA5D9CD77797115A5AC2A5E59E770888A3A92C7803DC
          D7CE1F107F6F6F00784EE25B5D162BCF155D21C192D008ADF3E9E63727EAAA47
          BD73D6C452C3ABD59247AD97E538ECD66E182A4E6D6F6D97ABD97CD9F4BD15F0
          8DEFFC148B577949B4F04D9431F659AF9E43F9845FE55634BFF82925E24806A3
          E068258C9E5ADB502847E06339FCC579DFDAF83BDB9FF07FE47D5BE03E2051BF
          B05E9CD1FF0033EE6A2BC07E1AFEDB1F0E7E20DD456573753F8675190ED58B56
          0A91337A09412BFF007D6DAF7D560EA1948653C823BD7A54ABD2AF1E6A524D1F
          218ECB71996D4F658CA4E0FCD6FE8F67F2168A28ADCF3428A29AEEB1A33BB055
          5192C4E001400EA2BE7BF897FB6F7C3BF00DCCD65633CFE29D423CA94D2C2981
          5BD0CA4ED3F55DD5E33A8FFC148F52795BEC1E08B5862EDF68BF690FE88B5E65
          5CCF0945F2CA7AF96BF91F6783E0FCF31D0552961DA8BFE66A3F8369FE07DD54
          57C3BA37FC148EE04CABAAF82237889E5ECEFCAB28FF007590E7F315EF5F0B7F
          6B8F879F14EE21B1B6D49F46D5A52152C35551133B7A2382518FA00727D2AA8E
          6385AEF9613D7CF4FCCCB1DC279D65D0752BE1DF2AEAAD2FBF95BB7CCF68A28A
          2BD13E4428A28A0028A64D325BC4F2CAEB1C680B33B9C0503A926BE78F891FB7
          2FC3CF035CCB65A6C971E2ABE8F83FD9B8FB383E8656383F540C2B0AD5E961D7
          355958F4F019663734A9ECF0749CDF92DBD5ECBE67D15457C27A87FC148F5479
          9BEC3E09B4862EC2E2F9A43FA22D5BD17FE0A4730995757F0423444F3259DF90
          CA3D95939FCC579CB37C1B76E7FC1FF91F58F80F881479BD87CB9A37FCCFB868
          AF1DF857FB57FC3DF8B13C36563A9B695ABCB80BA76A8A2191DBD11B255CFB03
          9F6AF62AF4E9D5A75A3CD4E5747C76330389CBEAFB1C5D3709766ADFF0E14514
          56A708514514005148480093C015F3B78A7F6ECF86BE16F10DF69246ADAA35A4
          8626BAD3E08DE0761D763348A5803919C60E38C8E6B0AD5E95049D592573D3C0
          E598DCCE52860E939B5ABB2D8FA2A8AF9DFC21FB727803C6BE29D2740B0B0D75
          2F752B98ED2169EDA2540EEC1416225240C9F435F445146BD2AE9BA52BD831D9
          66332C9A863293837AABF60A28A2B73CC0A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800AFC97FF82C2C1B7E35F8326C7DFD0367E57129FF00D9AB
          F5A2BF2CBFE0B1FA618BC71F0E350C713E9F75067FDC911BFF006A54BD8A8EE7
          E7651451506C1451450014514500145145007EEDFF00C13FAE45DFEC7FF0E1D4
          EE02D274FF00BE6E655FE95F42D7C9FF00F04C0D71756FD90FC3B6AAD93A6DF5
          EDAB0F4267697F94A2BEB0AD16C60F70A28A298828A28A0028A28A0028AE2FE2
          C6B7E2EF0DF84E7D4FC1DA4DA6BBA85B65E4D3AE5995E58C0E7CB2A7961FDD3D
          7B73807E3A97FE0A31E2A82478E4F086971C884AB2B4B28208EA08AF3F118EA3
          85928D56D5FC99F539570D6639D5275704A324B47EF24D7AA6EFAF43EF9A2BE0
          4FF878EF89FF00E853D27FEFF4947FC3C77C4FFF00429E93FF007FA4AE4FED8C
          1FF33FB99EE7FA819FFF00CFA5FF008147FCCFBEE8AF813FE1E3BE27FF00A14F
          49FF00BFD251FF000F1DF13FFD0A7A4FFDFE928FED8C1FF33FB987FA819FFF00
          CFA5FF008147FCCFBEE8AF813FE1E3BE27FF00A14F49FF00BFD251FF000F1DF1
          3FFD0A7A4FFDFE928FED8C1FF33FB987FA819FFF00CFA5FF008147FCCFBEE8AF
          813FE1E3BE27FF00A14F49FF00BFD251FF000F1DF13FFD0A7A4FFDFE928FED8C
          1FF33FB987FA819FFF00CFA5FF008147FCCFBEE8AF813FE1E3BE27FF00A14F49
          FF00BFD251FF000F1DF13FFD0A7A4FFDFE928FED8C1FF33FB987FA819FFF00CF
          A5FF008147FCCFBEE8AF81A2FF00828F78904A864F08E96D1E46E0B3C8091DF0
          7B57D8BF09FE2CE81F18FC2706B9A0DCEF4385B8B57204B6D2639471D8FA1E84
          722BAF0F8FC3E2A4E34A5A9E1E6BC319A64B4D56C652B45E974D357F3B6DE476
          9451457A07CB05145140051451401F8FBFF0575B9F3BF696D0E3CFFA9F0C5B26
          3EB73727FAD7C435F59FFC150F5BFED5FDAE75DB6DDBBFB374FB2B5C7A66112E
          3FF22D7C9959BDCDD6C145145218514514005145140057EFFF00EC7B6FF66FD9
          73E1726319D02D1FFEFA8C37F5AFC00EB5FD0C7ECD7A6B68FF00B3C7C32B2718
          921F0D69C8E3FDAFB3479FD735512267C2FF00F059BE9F08BFEE2DFF00B675F9
          9F5FA61FF059BE9F08BFEE2DFF00B675F99F49EE38EC14514522828A28A00FBE
          3FE08F7FF25AFC67FF00600FFDB88ABF5A2BF25FFE08F7FF0025AFC67FF600FF
          00DB88ABF5A2AE3B18CB70A28A2A890A28A2800AFE7E3F6B6FF939EF8A7FF631
          DF7FE8E6AFE81EBF9F8FDADBFE4E7BE29FFD8C77DFFA39AA645C373C9A8A28A8
          350A28A2800AFDE5FD83FF00E4D1FE1AFF00D83DBFF47495F8355FBCBFB07FFC
          9A3FC35FFB07B7FE8E92AA3B913D8F7BAF9CBFE0A1FF00F2673F117FEB8DAFFE
          96415F46D7CE5FF050FF00F9339F88BFF5C6D7FF004B20AA7B19ADCFC2CA28A2
          B3370A28A2800AF4BFD993FE4E43E157FD8D5A5FFE95C55E695E97FB327FC9C8
          7C2AFF00B1AB4BFF00D2B8A803FA15A28A2B539C2BF33FFE0B27E23E3E18E828
          DFF3FD7B2AE7FEB8A21FFD195FA615F8FDFF000570F11FF6A7ED1BA36988F98F
          4CD020565F491E699CFF00E3A52A5EC54773E20A28A2A0D828A28A00FB5BFE09
          29A57DBFF69CD46E48C8B2F0EDCCC0FA133409FC9CD755FF000584F05FF66FC5
          7F04F8A123DB1EABA4C964CC070CF6F2EE24FBED9D47E02A7FF823A693E77C4E
          F1FEA7B7FE3DF4886DF3E9E64DBBFF006957B9FF00C15CBC17FDB7F00343F104
          71EE9B44D6903B63EEC3346E8DFF008F88AABA19DFDE3F2168A28A9340AB1A6D
          FCFA56A16B7B6D2186E6DE559A2917AAB290411F422ABD1401FD1EFC38F1741E
          3FF87FE1AF135B63C8D634DB7BF40A780248D5F1F86715D1D7CABFF04CDF1F7F
          C26FFB27E816D249E6DD6817371A4CA49E70AFE6463F08E58C7E15F555688C1E
          863F8CBC4B6DE0DF086B7AFDE1C5A695633DF4C738F9238CBB7E8A6BF9C5D7F5
          9B9F116B9A8EAB78FE65E5F5C497333FF79DD8B31FCC9AFDB8FF00828DF8F7FE
          104FD937C5C2393CBBBD64C3A443CE3779AE3CC1FF007E965AFC39A991A4028A
          28A92C2BEE4FF8247F81FF00B77E3FEB7E22963DD0685A3BEC7C7DD9A67545FF
          00C704D5F0DD7EB3FF00C1207C0FFD93F077C5DE29923D92EB3ABADAA123968A
          DE3041FA6E9A41F81A6B7265B1E3DFF058AD27C9F8A1E01D4B6FFC7C69135BEE
          F5F2E62DFF00B56BF3E6BF4E7FE0B2DA56FD3BE16EA407FAB9751B763EBB85BB
          0FFD01BF3AFCC6A1EE11D828A28A45057E8F7FC11BBC47E4F88BE25E82CD9FB4
          5AD95EA293D3CB795188FF00BFABF90AFCE1AFB33FE0941E23FEC6FDA8E4B12D
          85D5B43BAB50A7BB2B4730FC7111FD69ADC996C7ECA514515A18915D5C25A5AC
          D3C8C1238D0BB31E8001926BF9BBF1878827F1678B75AD6EE49373A95ECD7929
          3FDE91CB9FD4D7F42BF1B3567D07E0DF8EF528CE1ECF42BEB853EE96EEC3F957
          F3A6C7249A891A4028A28A9340A28A2800AFDD8FD80FE1841F0BBF65AF0640B1
          04BDD66DC6B778E060BBDC00E99F711794BFF01AFC2CB381AEAEE185065E4754
          03DC9C57F495E1CD1ADFC39E1FD334AB51B6D6C6D62B6887A222851FA0155133
          99A34514559985145140075AFC32FF008285FC2687E12FED41E2582CA116FA5E
          B6135BB58D570144D9F300F612ACB803A0C57EE6D7E59FFC1643478E0F1B7C37
          D5420125CE9F776CCFDC88E44603F0F34FE7532D8B8EE7E75D1451506A145145
          0015FAC3FF00047AF143DF7C24F1B787DDF72E9DACA5DA027951342171F4CC04
          FE26BF27ABF46BFE08DBABBC5E29F899A667F777167657247BC6F2AFFED5A6B7
          265B1FA8D4514568621451450015F8B1FF00054AFF0093B4D57FEC1967FF00A2
          EBF69EBF163FE0A95FF2769AAFFD832CFF00F45D4CB62E3B9F2351451506A145
          1450015FAC9FF0479FF9235E36FF00B0E8FF00D278EBF26EBF593FE08F3FF246
          BC6DFF0061D1FF00A4F1D38EE4CB63EFCA28A2B4310A28A2800AE2FE33FC49B4
          F841F0ABC53E32BD0AD168F6125CAC6E7025900C471E7FDA72ABFF0002AED2BE
          08FF0082BBFC4D6F0FFC20F0D782EDE6293F88751373708A7EF5BDB807691E86
          492223FDCA4C695D9F94DE22D7EFBC55AFEA5AD6A73B5D6A3A8DCC977733BF59
          25762CCC7EA49359F451599B85145140051452A29760AA09627000EF401EA7FB
          367ECF5E20FDA53E26597857441F67B71FBFD475175CC7656E080CE7D4F3855E
          E48E83247EE97C19F82FE15F80FE05B2F0AF84F4F5B3B0B71BA599B066BA971F
          34B2B63E673F90180000001E5BFB0AFECDD07ECEDF04F4F82F2D953C59ADA26A
          1AC4A57E7576194833E91A9DB8E9B8B9EF5F4655A4632770A28A2A890A28A280
          0A28A2800A28A2800AFC69FF0082A47C687F88BFB413785AD67DFA3F8421FB1A
          AA9CAB5D4803CEDF51F2467DE33EB5FAF3E3AF165A780FC15AF7892FCE2CB48B
          19EFA6E71F24685C8FC857F39FE27F10DE78B7C49AAEB9A8CA67D4352BA96F2E
          253D5E491CBB1FC4935322E28CCA28A2A0D428A28A0028EB457D7FFF0004E0FD
          96A1F8EFF13E5F127882D84DE0FF000BBC734D0C8B94BDBA3CC509CF054637B8
          F40A08C3D026EC7B2FEC0DFF0004F3B7D6ECB4DF895F146C3CEB3940B8D23C39
          729F2CABD567B853D54F558CF0460B641C1FD398618EDA148A2458A2450AA883
          0140E800EC29CAA14000600E8052D68958C5BB8514514C414514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450015F317FC1427FE487
          587FD86A0FFD15357D3B5F317FC1427FE487D87FD86A0FFD153579D98FFBA54F
          43EAF853FE47984FF1A3F3928A31462BF333FB2028A31462800A28C518A0054F
          BEBF5AFDADD2BFE41969FF005C53F90AFC5241F3AFD6BF6B74AFF9065A7FD714
          FE42BEB787F7ABF2FD4FC23C52F8707FF6FF00FED85AA28A2BEC0FC0C28A28A0
          0A7AC6AF67E1FD26F353D42E12D2C6D2269E79E438544519627E8057E59FED23
          FB426A7F1CFC5B23ABC96BE1AB3765D3EC09C71D3CD71DDDBF41C0EE4FD25FF0
          507F8B52693A2E97E02D3E6292EA23EDBA86C383E4AB62343ECCE093FF005CC7
          AD7C1B5F159CE35CA7F5683D16FE6FFE01FD13E1EF0F428E1D66F888DE73BF25
          FA476BFABFCBD428A28AF973F6A0A28A2800A28A2800A28A2800A28A280004A9
          041C11D08AFBCFF631FDA965F129B6F00F8B6EDA5D51548D33519DB2D70A067C
          9727AB803E53DC0C1E40CFC1953D85FDC6977D6F796933DB5D5BC8B2C5344DB5
          91D4E4303D882335DB84C5CF09555486DD57747CE67D9261F3EC1CB0D5D6BBC6
          5D62FBFA775D51FB63457977ECE1F17E2F8CFF000BF4ED65D946AB07FA26A31A
          F1B675032C0760C0861E9BB1DABD46BF4CA7523560AA43667F1D62F0B5703889
          E1ABAB4A0DA7F20A28A2B439028A28A002A86BBAED8786747BCD5754BA8ECB4F
          B389A69EE253854403249FF0ABF5F9FBFB757C7D93C4DE227F87FA2DC91A4699
          203A93C678B8B91FF2CCFAAC7E9FDECFF741AE1C6E2A383A4EA3DFA2F33E9B87
          B24AB9F63A385A7A47793ED1FF003E8BCCF3CFDA5FF69CD57E37EB5258D93CBA
          7F842D64FF0045B2CE1A723A4B2FAB7A2F45FAE49F0CA28AFCDAB569D79BA951
          DDB3FAF70180C3E59878E170B1E5847FABBEEDF56145145627A0145145001451
          45001451450015EB7FB3F7ED17AEFC0BF102BC2F26A1E1DB871F6DD29DFE561F
          DF8F3C2B8F5EFD0F6C792515AD2AB3A3353A6ECD1C58CC1D0CC284B0D8982942
          5BA7FD6FD9F43F66FC11E35D23E21F85EC3C41A1DD0BBD36F63DF1B8E0A9E855
          876607208EC456ED7E68FEC6DF1FA5F859E378F40D56EB6F85B59944727987E5
          B59CF0928F407856F6C1FE1AFD2D0735FA3E03191C652E7EAB747F23F1364153
          87F1CE83D69CB583EEBB3F35B3FBFA8B484E06696B85F8E9E2097C2DF077C65A
          9C0E63B8834B9FCA707957642AA7F0241AEE9C9422E6FA1F3387A32C4D68508E
          F2697DEEC7C0DFB5AFED1F7FF15FC5B77A169378F1783F4E98C514713616F245
          38333E3EF0C8F9476183D49AF9EA827268AFCB2BD69E22A3A937AB3FB632ECBF
          0F95E16184C346D18AFBDF56FCDF50A2BEBBFD803E15E81E32D47C4DAFEBBA65
          BEAAFA69820B48AEE312468CFBCBBED3C1202AE3238C9ACBFDBEFE1A68BE09F1
          AF87B55D174FB7D322D5EDA513DBDAC6238CCB132E5F68E012245071FDDCF526
          BB1E026B09F5BBE9DBE76FCCF063C4D869678F23507CE97C5D2FCBCD6FBBAF7D
          0F962BEC3FD897F694BDD375DB3F87BE24BC7B9D32F0F95A55C4CD96B797B439
          3FC0DD1476380383C7C7953E9F7D3E997F6D796D2B43736F22CB148A705194E4
          11F422B9B0B899E16AAA90F9F9A3D5CE729A19D60A784AEB75A3ECFA35FD6AB4
          3F6C68AC8F07EB7FF093784F45D5F685FB7D9437581D06F40DFD6B5EBF524D49
          5D1FC57383A737096EB40AFCFEFDB57F694D435FF11DFF00807C3D76F6BA2583
          987519A16C35DCC3EF4648FE053C11DD81CE4015F7578BF5B1E19F09EB5AC360
          AE9F6535D1DDD3E442DCFE55F8C97D7936A17B3DD5C48659E791A49246EACC4E
          493F89AF9ACEF132A54E34A0EDCDBFA1FAFF0087193D1C662AAE3ABC6FECACA2
          9EDCCEFAFC92D3D6FD0868A2BEB5FF00827D7C3BD17C5DE24F156ADAC69B6BA9
          9D2E0B78ADE3BB8848A8D2990960A72320478CF6C9AF91C350789AD1A3176B9F
          BC67199D3C9B03531D563CCA16D175BB497E2CF92A8048391C1AFA57F6F2F026
          91E0CF8AFA6CDA369F6FA65BEA3A6ACD2C16B188D0CA24752DB4703202F4EE09
          EF5F3552C451787AB2A4DEC6995E610CD7054B1B4D594D5ECFA791F74FEC3FFB
          49DFEBF763E1FF008A2F9AEEE1622FA4DE5C366460A32D0331FBD851B949E701
          867A0AFB3EBF18FC0DE28B8F0578CB44D7AD18ADC69D7915CAE3BED60483EC46
          41FAD7ECCC32ACF0A4884323A86047706BED326C54ABD174E6EEE3F933F9DFC4
          2C9A8E5B8F86270F1E58D64DB4B6E656BFDF74FD6E3E8A2B9DF889E226F08F80
          7C49ADA101F4ED3AE2E93774DC91B301F9815EFCA4A29C9F43F2EA54E55AA469
          C376D25F33E11FDB37F694D43C61E27BFF000468376F6DE1CD3A4305E3C2D837
          B3A9C30623AC6A7803A120939F971F2BD3E695E799E5918BC8EC59998E4927A9
          34CAFCB711889E26A3A937BFE07F6B65395E1F27C243098756496AFAB7D5BF37
          FF000028AFB0BFE09F1F0E343F145EF8B35BD674BB4D4E4B216F6F6AB7708956
          32FBCBB00C08CFCAA33D7AFAD709FB73F81B4AF047C6785747B1B7D3AD751D36
          2BC782D6311C624DF22310A3819D809C7726BA25829C70AB157D1BD8F269711D
          0AB9DCF25507CD157E6E97B276B7A3DCF9E558A302A482390457DEDFB10FED25
          7DE2F77F01F8A2F5AEF5282232699793B6649A351F344C4FDE651F303D480D9E
          82BE08AEA3E1778AE6F037C45F0E6BD03EC6B1BE8A563D8A6E01D4FB152C0FD6
          A7038A9616B4669E9D7D0DB88F26A39D65F5284E3EFA4DC5F5525B7DFB3F23F6
          428A453900FAD2D7E9C7F1A056078CBC7BE1EF87DA4BEA5E22D5ED749B3507E7
          B89305CFA2AF563ECA09AF93BF6D3FDA1FC73F0D3C7D69E1BF0CEACBA4D84FA6
          47752491408D3176924538760703083A60FBD7C53AFF0089757F15EA0F7DAD6A
          777AADE3F59EF27695CFB658938AF9CC66711C3CE54A11BC977DBFAFB8FD6F20
          F0FEB669429E331359469CD5D25ACADF3B25F89F4CFED1FF00B6C5EFC41B5BAF
          0E782D67D27409418EE2FDFE5B8BB5E85401FEAD0FFDF4475C0C83F2A51457C7
          6231157133E7AAEECFE80CAF29C1E4D87586C1C3963D7BB7DDBEAFFA47A07ECF
          BFF25C7C07FF0061AB5FFD1AB5FAF15F90FF00B3EFFC971F01FF00D86AD7FF00
          46AD7EBC57D6643FC19FAFE87E19E27FFBF61FFC0FF30A28A2BEA0FC5C28A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A002BF39FFE0B23A0B5C7847E
          1A6B407CB697D79684FBCB1C4C3FF449AFD18AF8DFFE0AB5E176D7BF6587D411
          33FD8BACDA5EB363A2B6F83F9CEBFA527B151DCFC67A28A2B3360A28A2800A28
          A2800A28A2803F567FE08EFE2F17BF0CBC79E186705F4ED562BF552790B3C5B3
          8F6CDBFEBEF5FA0F5F8E3FF04A1F886BE14FDA42E3C3F3CBB2DFC4BA5CD6C884
          E019E2C4C87FEF84947FC0ABF63AB45B18CB70A28A2992145145001451450015
          F297ED61FB22C5E3F8AEBC5DE0EB6483C4AA0C97760802A5F81D597B097FF42E
          FCF27EADA2B9B1187A78AA6E9D45A1EC6559AE2B26C547158495A4B75D1AECD7
          55FF000EB53F12EE6DA5B3B89609E27867898A3C722956460704107A107B5475
          FA33FB567EC936FF0013EDEE3C51E15823B5F1646BBA7B71854D4001D0F6127A
          377E87B11F9D97D6371A65E4F69770496D750398E586652AE8C0E0A9079041ED
          5F9D6330553073E59EDD1F73FACF87F8830BC4186F6D41DA6BE28F58BFD53E8F
          F5BA21A28A2B80FA80A28A2800A28A2800A28A2800AEDFE117C5FD7FE0C78B21
          D6F429F00E12E6CE427C9BA8F3CA38FE47A83D2B88A2AE13953929C1D9A39F11
          87A58AA52A15E2A5192B34F667EBE7C1DF8C9A07C6AF0A45ACE8936D91709776
          3211E6DAC98FBAC3D3AE1BA11F881DE57E3B7C2CF8A9AFFC20F165BEBDA05D18
          A64F966B77C98AE63CF31C8BDC1FCC1E4608AFD45F825F1BF40F8E1E154D5748
          93C9BC8805BDD3A46065B590F63EAA7070DD0FB1040FBECBB328E2D724F49AFC
          7D0FE5CE2CE11AB9154788C3DE5876F7EB1F27FA3F93D77F44A28A2BDC3F370A
          43C0A5AC5F1AEA37FA4783B5DBED2ACDF51D52D6C679AD6CE21979E558D8A201
          DCB3003F1A00FC15FDAE3C5BFF0009C7ED31F12756593CD89F5BB8B78A40721A
          385BC9423DB6C62BC8EAD6AC9789AA5E2EA092C77E26717093A959164DC77060
          790739CE7BD55AC8E80A28A2800A28A2800A28A2801F046D34D1A22967660A14
          0C9249AFE91FC27A48D07C2DA3E980002CECE1B7C0FF006102FF004AFE7D7F67
          CF0CFF00C267F1D7E1FE88537C77DAED94320FFA66665DE7F05C9AFE87C0C003
          D2AA26733F343FE0B37D3E117FDC5BFF006CEBF33EBF4C3FE0B37D3E117FDC5B
          FF006CEBF33E93DCA8EC14514522828A28A00FBE3FE08F7FF25AFC67FF00600F
          FDB88ABF5A2BF25FFE08F7FF0025AFC67FF600FF00DB88ABF5A2AE3B18CB70A2
          8A2A890A28A2800AFE7E3F6B6FF939EF8A7FF631DF7FE8E6AFE81EBF9F8FDADB
          FE4E7BE29FFD8C77DFFA39AA645C373C9A8A28A8350A28A2800AFDE5FD83FF00
          E4D1FE1AFF00D83DBFF47495F8355FBCBFB07FFC9A3FC35FFB07B7FE8E92AA3B
          913D8F7BAF9CBFE0A1FF00F2673F117FEB8DAFFE96415F46D7CE5FF050FF00F9
          339F88BFF5C6D7FF004B20AA7B19ADCFC2CA28A2B3370A28A2800AF4BFD993FE
          4E43E157FD8D5A5FFE95C55E695E97FB327FC9C87C2AFF00B1AB4BFF00D2B8A8
          03FA15A28A2B539C2BF0B7FE0A1DE23FF8493F6BEF1F4AADBA2B59ADEC907F77
          CAB78D187FDF41BF3AFDD127009AFE777E3F788BFE12DF8E3F103590DBD2FB5E
          BE9D0FFB0D3B951F80C0A99170DCE0A8A28A8350A28A2803F4F7FE08D5A4797A
          37C51D50AFFAE9F4FB656F4D8B3B1FFD182BEBDFDB23C0FF00F0B0FF00660F88
          DA3AC7E6CDFD9325E4298E5A4B7C4E807B96880FC6BE78FF008241691F66F803
          E29D44AE1AEBC472460FAAA5BC18FD5DABEE7BCB48AFECE7B69E312C132346E8
          DD1948C107F0AD16C62F73F9A5E945749F12BC252F807E22789FC35303E6E8FA
          9DCD8316EA7CB95933F8EDAE6EB3360A28A2803F49BFE08E7E3DD9A97C41F05C
          B267CD8ADF57B68F3D369314C7FF001F87F2AFD3AAFC35FF00827478F7FE104F
          DACFC1E5E4F2ED75832E913F38DDE6A1F2C7FDFD58ABF72AAE3B194B73F357FE
          0B19E3ED965F0F7C151499DF25C6AF731E7A6D02284FFE3D3FE55F9935F53FFC
          14BBC7BFF09BFED63E22B7493CCB5D0ADEDF4984E7A6D4F3241F8492C83F0AF9
          62A5EE5C760A28A291415FBD3FB0D781FF00E100FD94FE1DE9ED1F9735CE9C35
          2972392D72CD3F3EE04807E15F85DE0DF0E5C78C7C5FA2683683375AA5F41651
          0033F3C92045FD5857F479A36976FA1E9163A75A27956B67025BC49FDD4550AA
          3F202AA26733E18FF82C0E91F68F815E11D482E4DAF8856027D0496F31FE718A
          FC92AFDA3FF82A7691FDA5FB26EA371B73FD9FAAD9DCE7D32E62FF00DA95F8B9
          4A5B8E3B05145148B0AF7BFD843C47FF0008BFED6FF0DAEF76D12EA06C8FBF9F
          13C38FCE4AF04AEABE14788BFE110F8A3E10D7776CFECCD62D2F777A797323E7
          F4A019FD1B5148A72A0FA8A5AD4E73CBBF6A5B8FB2FECD5F151C75FF00845F52
          51F8DB483FAD7F3E15FD04FED63FF26C9F14FF00EC5ABFFF00D10F5FCFB5448D
          61B051451525851451401BBE02856E7C73E1D85C6524D46DD587B191457F4800
          ED881F415FCE1FC3AFF9281E19FF00B09DB7FE8D5AFE8F0FFA9FF80D544CE67E
          5EEB1FF0580F14699ABDED9AFC3CD25D6DE778831BE93242B119FBBED553FE1F
          1DE29FFA275A47FE07CBFF00C4D7C09E2CFF0091A758FF00AFC9BFF4335954AE
          CAE547E887FC3E3BC53FF44EB48FFC0F97FF0089A3FE1F1DE29FFA275A47FE07
          CBFF00C4D7E77D145D872A3F443FE1F1DE29FF00A275A47FE07CBFFC4D7CEFFB
          5C7ED8FAA7ED663C2DFDA7E1CB3D00E83F6AF2CDACED2F9BE77959CEE0318F24
          7E75F3BD14AE3B24145145030A28A2800AFBF7FE08F371B7E3178DE0ECFA12BF
          E53A0FFD9ABE02AFBDBFE08F7FF25BFC65FF0062F9FF00D28869ADC996C7EB55
          14515A1885145140057E2C7FC152BFE4ED355FFB0659FF00E8BAFDA7AFC58FF8
          2A57FC9DA6ABFF0060CB3FFD17532D8B8EE7C8D4514541A85145140057EB27FC
          11E7FE48D78DBFEC3A3FF49E3AFC9BAFD64FF823CFFC91AF1B7FD8747FE93C74
          E3B932D8FBF28A28AD0C428A28A002BF1CBFE0AC5E356F10FED2D6FA22BFEE34
          0D1EDEDCA67A4B216998FE2AF18FC057EC6D7E097EDC5AF3F88FF6B1F89976ED
          BCC7AAB5A67DA145840FC0475322E3B9E194514541A85145140054D637B3E9B7
          B6F776B2B4173048B2C52A1C147539047B822A1A2803D7FF00E1AFFE360FF9AA
          3E28FF00C1949FE347FC35FF00C6CFFA2A3E28FF00C1949FE35E414502B23D7F
          FE1AFF00E367FD151F147FE0CA4FF1A3FE1AFF00E367FD151F147FE0CA4FF1AF
          20A280B23D7FFE1AFF00E367FD151F147FE0CA4FF1A3FE1AFF00E367FD151F14
          7FE0CA4FF1AF20A280B23D7FFE1AFF00E367FD151F147FE0CA4FF1A3FE1AFF00
          E367FD151F147FE0CA4FF1AF20A280B23D853F6BFF008D65D47FC2D1F14751FF
          0031293FC6BF7CB4595E6D1EC64918BBBC08CCC7A925464D7F35D1FF00AC5FA8
          AFE93F41FF00901E9DFF005EF1FF00E822AA2448F9BBFE0A4BE356F06FEC93E2
          B489F65C6B125BE971B67B3C81A41F8C6920FC6BF0FEBF583FE0B0FAF3DB7C23
          F03E8C1B0B79AD3DD32FAF950328FF00D1D5F93F4A5B8E3B05145148B0A28A28
          0003240AFDF1FD8C7E0EC7F043F675F09682F02C3AA5C5B8D475238C335CCC03
          B06F5280AC7F48C57E26FECFFE0D8FE217C70F01F87274F32D752D6AD2DEE171
          9FDC9957CCFF00C77757F44006D000E82AA26737D05A28A2ACCC28A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002B3F
          5BF0F697E25B45B4D5F4DB4D52D55C4820BD816640C0101B6B0233C9E7DCD685
          79B7C7BF8D107C0AF05C1E21B8D2E4D5925BC4B3F2229844416576DD920FF73A
          7BD655670A7072A9B2DCECC1D0AF8AC4428E155EA49D959DB5F5D0DCFF008545
          E06FFA133C3FFF0082C83FF89A3FE151781BFE84CF0FFF00E0B20FFE26BE5FFF
          008791E97FF423DDFF00E0C17FF88A3FE1E47A5FFD08F77FF8305FFE22BCAFED
          0CBFF997DCFF00C8FB9FF5578ABFE7D4FF00F038FF00F247D41FF0A8BC0DFF00
          426787FF00F05907FF001347FC2A2F037FD099E1FF00FC1641FF00C4D7CBFF00
          F0F23D2FFE847BBFFC182FFF001147FC3C8F4BFF00A11EEFFF00060BFF00C451
          FDA197FF0032FB9FF907FAABC55FF3EA7FF81C7FF923EA0FF8545E06FF00A133
          C3FF00F82C83FF0089A3FE151781BFE84CF0FF00FE0B20FF00E26BE5FF00F879
          1E97FF00423DDFFE0C17FF0088A3FE1E47A5FF00D08F77FF008305FF00E228FE
          D0CBFF00997DCFFC83FD55E2AFF9F53FFC0E3FFC91F507FC2A3F037FD099A07F
          E0B20FFE26BAC5508A15405503000ED5F1A0FF008291E96481FF00083DDF3FF5
          105FFE22BEC7B59C5CDB45301B44881B1E9919AEDC36230F5EFEC1A76DF4B1F3
          B9BE559AE58A1FDA716B9AFCB7927B5AFB37DD12D14515DA7CE0514567F88353
          5D1341D4B51700ADA5B493907D154B7F4A4DD95D9518B9C9456ECFCA8FDA73C6
          4DE39F8E7E2DD43CCF32086F1ACA0C1E3CB87F7608F63B4B7FC0ABCBAA5BBB99
          2F2EA69E562F2CAE5DD8F724E49A8ABF27AB3756729BEAEE7F72E0F0D1C1E1A9
          E1A1B42297DCAC1451456676051451400515EFBFB267ECE11FC72F105E5EEB2F
          2C1E18D2CA89FC93B5EE656E444ADD8606588E40200C6723EE23FB297C276D3F
          EC5FF08558795B76EF0D2799FF007F376ECFBE6BD9C2E555F154FDA45A4BA5FA
          9F9EE75C6D976498AFAA548CA735BF2DB4BFAB5AD8FCA0A2BDA3F6ABF81D6DF0
          3BE224765A6492CBA1EA307DAACFCE3B9A3F98AB464F7DA4707D18672735E2F5
          E5D5A52A151D39EE8FB3C0E368E6386862F0EEF09ABAFEBBAD9851451591DE14
          5145007D57FF0004F6F1D4BA37C4ED4FC3324B8B3D66CCC89193FF002DE2F981
          1FF003267E83D2BF436BF26FF65AD55B46FDA07C1170ADB4BDF8B7CFB4AAD19F
          FD0EBF592BEF323A8E786717D1FF00C13F98BC48C2C6866F1AD15FC4826FD536
          BF24828A28AFA13F290A28A2803CFBE3D7C4A4F84DF0AB5EF11023ED90C3E559
          A9FE2B87F963E3B804EE3ECA6BF236EAEA5BDB99AE2E2469A795CC9248E72CCC
          4E4927B926BED7FF00828E78DD87FC229E11864214EFD4EE63CF5EB1C47FF475
          7C475F039D5775711ECD6D1FCFA9FD41E1DE591C1E55F5B92F7AB3BFFDBAB44B
          F37F30A28A2BC03F530A28A2800A28AFAA3F65EFD8E6DBE2E786BFE12AF14DF5
          D5968D348D1D9DAD915596E029219CB30202EE0400064E0F4E33D387C3D4C54F
          D9D25767919A66B84C9B0CF158C95A3B776DBE891F2BD15F717C6BFD82744D1F
          C1BA86B3E09BEBF1A85842D70D617B22CA93A28CB2A10A0AB601C6720F4E3AD7
          C3BD2AF1384AB84928D55B9CD93E7982CF68BAD8295D45D9A6ACD7AA0A28A2B8
          CFA00A28A2800E95FA83FB1C7C5D3F14BE12DAC17B31975BD0CAD85D96396750
          3F7521FAA8C13DCA31AFCBEAFA2BF616F882FE0FF8D76FA4C926DB0D7E16B390
          13C09541789BEB90547FBE6BD8CAB10E862527B4B47FA7E27E7FC6F94C733CA2
          A4D2F7E97BEBE5F12F9ABFCD23F4BABC97F6B093CAFD9E7C6ADFF4E8ABF9C883
          FAD7AD578FFED75FF26EBE34FF00AF78BFF47475F778AFF77A9E8FF23F99B245
          7CD30ABFE9E43FF4A47E53D14515F961FDB27DEDFF0004E01FF14678C0F7FB7C
          3FFA2CD637FC14A40D9F0F4E39CDFF003FF80F5B3FF04E0FF912FC61FF005FF1
          7FE8B358FF00F0529FF57F0F7EB7FF00FB6F5F652FF9137DDFFA51FCFD47FE4E
          03F57FFA699F10D14515F1A7F409FAF9F01AE0DD7C13F01C8DD7FB0ECD4FE10A
          8FE95DE579DFECECDBFE05F810FF00D41ED87FE382BD12BF56A1AD287A2FC8FE
          1ECC972E3ABAFEFCBF3679DFED1174D67F02FC76EBD4E8F731FE0D1953FCEBF2
          2EBF5ABF69A38F807E38FF00B06C9FD2BF256BE433E7FBE82F2FD4FDEFC314BF
          B3F10FFBFF00FB6A0AFB93FE09B2A069FE3D3DCCB643F49ABE1BAFB97FE09B3F
          F20DF1E7FD75B3FE53570651FEFB0F9FE4CFA7E3CFF927B11FF6E7FE971397FF
          00828E81FF0009E784CF7FECE93FF461AF90ABEBDFF828EFFC8F5E12FF00B074
          9FFA32BE42ACF34FF7CA9EBFA23AB833FE44185F47FF00A5305FBC2BF66FC073
          9BAF03F87A627264D3EDDC9F5CC6A6BF19075AFD90F85C49F867E122793FD936
          9FFA256BD7C83E3A9E8BF53E13C505FB8C2BF397E48EA2BCB7F6A1BA6B3F801E
          377538274F68FF0006214FF3AF52AF23FDACF8FD9E3C69FF005EA9FF00A352BE
          A715A50A8FC9FE47E2993252CCF0C9FF00CFC87FE948FCA3A28A2BF2B3FB6CFB
          CBFE09BEA0784FC64DDCDEC03FF1C6AF3CFF00828BA8FF0085ADE1E3DCE8CA3F
          F23CB5E89FF04DFF00F9147C63FF005FB0FF00E806BCF3FE0A31FF002557C3BF
          F6065FFD1D2D7D655FF913C7FAEACFC3305FF25ED6F47FFA423E4FA54FBC3EB4
          94ABF787D6BE4CFDC8FDA8D027375A169D313B8C96F1B927BE541ABF58BE0B39
          F076844F5FB0C1FF00A2D6B6ABF5B8EB14CFE13ACB96A492EECF96BF69FF00D9
          2FC41F1CBC7F6BE20D2B58D3AC21874F8ECCC37824DC595E4627E553C7CE3F2A
          F01F13FEC07F12741D3A6BBB39B48D70C4A5BECD6570E266C7A074504FB6735F
          A47457935B2AC357939C93BBF33EE72EE37CDF2DA34F0D49C5C21A24E3D3D559
          9F895716F25ACF243346D14D1B1478DC619581C1047634CAF48FDA46C934FF00
          8EFE398A30154EAB3498031CB36E3FAB579BD7E7D521ECE72876763FAA7095FE
          B587A75D2B73C53FBD5CF40FD9F7FE4B8F80FF00EC356BFF00A356BF5E2BF21F
          F67DFF0092E3E03FFB0D5AFF00E8D5AFD78AFB1C87F833F5FD0FE7FF0013FF00
          DFB0FF00E07F98514515F507E2E1451450014514500145145001451450014514
          5001451450015E49FB5AF831BC7FFB357C46D1638FCD9E5D1A79E18F1F7A5887
          9B181EE5A35AF5BA8E7852E219229143C6EA5595864107A83401FCD191834576
          3F197C0B2FC33F8B1E2EF0ACA8C9FD91AA5C5A26EFE28D64211BE85769FC6B8E
          AC8E80A28A2800A28A2800A28A2803ABF84FE3EBBF85BF12FC31E2EB2C9B8D1B
          5086F02038F3151C1643ECCB953EC6BFA26D075BB3F12E87A7EAFA7CCB73617F
          6F1DD5BCC9D248DD432B0FA820D7F35D5FB25FF04B7F8E0BF123E031F08DECFB
          F5AF084A2D70C72CF66F9681BFE03878FD846BEB551224BA9F67514515664145
          14500145145001451450015F36FED4FF00B285A7C5CB39BC45E1C8A2B2F18429
          965E163D4140E11CF40F8E15FF0003C60AFD254573D7A14F13074EA2BA3D4CB7
          33C4E53898E2B092B497DCD766BAA7FD6A7E286A9A5DDE89A8DCD85FDB4B677B
          6D218A6B7990ABC6E0E0820F4355ABF4CFF6A2FD95EC3E33E9D26B5A2A4561E3
          1B78FE497854BD50388E43FDEECAFDBA1E318FCD9D6F44BFF0E6AD77A66A7692
          D8EA16B218A6B79D76BA30EA08AFCEF1B81A9829DA5AC5ECFF00AEA7F58F0EF1
          1E178870FED29FBB523F147AAF35DD3E8FEFD4A54514579C7D70514514005145
          1400514514005751F0DBE256BDF0A7C556BAFF0087EECDB5E4270E8798E74EF1
          C8BFC4A71FC88C100D72F45546528494A2ECD18D6A34F114E54AAC54A325669E
          CD1FAD7F027E3CE83F1D3C2EB7FA738B5D560016FF004C76CC96EE7B8FEF21E7
          0DF9E0822BD36BF1A7C01E3FD6FE19F89ED35FF0FDE359DFDB9EA394917BA3AF
          F129EE3FA806BF4FFF0067EFDA1344F8EDE1B13DB15B1D76D940BFD2D9B2D19F
          EFA7F7909E87B743CF5FBDCB7328E297B3A9A4FF0033F9878BB83EA64B378BC2
          272C3BFBE1E4FCBB3F93D757EAF451457BC7E607C4BFB767EC0767F1BAD2EFC6
          FE05B686C3C7B0A17B9B45C245ABA81D0F659B1D1CF0DD1BB30FC83D574ABCD0
          F52BAD3F51B59AC6FED656867B6B8429244EA70CACA7904104106BFA56AF8F3F
          6E3FD83F4DFDA174D9FC57E138A0D33E225B47927848B55451C4729E82400616
          43ECADC60ACB45C656D19F8C545687883C3FA978535BBDD1F58B19F4DD52CA56
          82E6D2E50A4913A9C15607A1ACFA8350A28A2800A28A2803EABFF82657823FE1
          30FDACFC3F72F1F996FA15A5CEA920C71C279487F07990FE15FB6B5F9A7FF047
          4F878C96FE3FF1CCD1FC8ED0E8D6AF8EE3F7B30FD60AFD2CAB5B18CB73F33FFE
          0B37D3E117FDC5BFF6CEBF33EBF4C3FE0B37D3E117FDC5BFF6CEBF33EA5EE691
          D828A28A45051451401F7C7FC11EFF00E4B5F8CFFEC01FFB71157EB457E4BFFC
          11EFFE4B5F8CFF00EC01FF00B71157EB455C763196E1451455121451450015FC
          FC7ED6DFF273DF14FF00EC63BEFF00D1CD5FD03D7F3F1FB5B7FC9CF7C53FFB18
          EFBFF47354C8B86E79351451506A1451450015FBCBFB07FF00C9A3FC35FF00B0
          7B7FE8E92BF06ABF797F60FF00F9347F86BFF60F6FFD1D255477227B1EF75F39
          7FC143FF00E4CE7E22FF00D71B5FFD2C82BE8DAF9CBFE0A1FF00F2673F117FEB
          8DAFFE964154F6335B9F85945145666E1451450015E97FB327FC9C87C2AFFB1A
          B4BFFD2B8ABCD2BD2FF664FF009390F855FF00635697FF00A5715007F42B4514
          56A7398DE33D753C2FE10D735990809A758CF76D9E988E3663FCABF9BCB899EE
          2E2596462EEEC5998F5249E4D7EFB7ED97E23FF845BF659F89B7DBB617D127B4
          0DE8671E48FD64AFC05A891A4028A28A9340A28A2803F6A7FE0971A47F66FEC9
          1A35C6DC7F686A37B739F5C4A62FFDA75F5BD7CFFF00B03691FD89FB21FC37B7
          C6DDF6525CE3FEBACF249FFB3D7D015A2D8C1EE7E207FC149FC0FF00F085FED6
          9E299238FCBB6D6A2B7D56118EBBE30B21FC648E435F2F57E927FC1637C0FE5E
          AFF0EFC611479F3A0B9D2AE24C74D8CB2C43F1DF37E55F9B750F7365B0514514
          866D7823C4D71E0BF19E83E20B4CFDAB4ABF82FA2C1C7CF1C8AE3F55AFE8DED3
          5AB4BCD0A1D5A3987D865B6174B29E079657706FCB9AFE6BABF6CF41F8ABB7FE
          09B7178B7CDFF4983C0EF6AB2E7ADC2406D813FF006D145544891F8E3F137C5D
          2F8FFE2378A3C4D36EF3358D4EE6FC86EA3CC959F1F86715CD504E4E68A92C28
          A28A00FA3BFE09E9E07FF84E7F6B4F03C4F1EFB6D325935594E33B7C98D9E33F
          F7F3CB1F8D7EE957E57FFC11D7C11F6CF1D78FBC5D247F2D869F06991391D4CD
          2191B1EE040BFF007D7BD7EA855C763296E7CF3FF0503D23FB6FF63FF88D06DD
          C63B582E47B79573149FC96BF096BFA10FDA8F48FEDDFD9BFE275905DCEFE1CB
          F641EAEB03B2FEA057F3DF4A454360A28A2A4B0A5538607D0D251401FD1B7C28
          F117FC25FF000BFC21AEEEDFFDA7A3DA5EEEF5F32147CFEB5D557827EC21E23F
          F84A3F649F86D77BB71874E3647DBC895E1C7E51D7BDD6A60CF28FDAC7FE4D93
          E29FFD8B57FF00FA21EBF9F6AFE827F6B1FF009364F8A7FF0062D5FF00FE887A
          FE7DAA24690D828A28A92C28A28A00E87E1D7FC940F0CFFD84EDBFF46AD7F478
          7FD4FF00C06BF9C3F875FF002503C33FF613B6FF00D1AB5FD1E1FF0053FF0001
          AA899CCFE6DFC59FF234EB1FF5F937FE866B2AB57C59FF00234EB1FF005F937F
          E866B2AA4D028A28A0028A28A0028A28A0028A28A002BEF6FF00823DFF00C96F
          F197FD8BE7FF004A21AF826BEF6FF823DFFC96FF00197FD8BE7FF4A21A6B7265
          B1FAD54514568621451450015F8B1FF054AFF93B4D57FEC1967FFA2EBF69EBF1
          63FE0A95FF002769AAFF00D832CFFF0045D4CB62E3B9F2351451506A14514500
          15FAC9FF000479FF009235E36FFB0E8FFD278EBF26EBF593FE08F3FF00246BC6
          DFF61D1FFA4F1D38EE4CB63EFCA28A2B4310A28A28010D7F3C9FB46DC9BCFDA0
          FE26CE4EE32789B527CFD6EA4AFE86CD7F3C9FB46DB1B3FDA0BE264046D31F89
          B524C7D2EA4A991A40F3BA28A2A0D028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A00747FEB17EA2BFA4FD07FE407A77FD7BC7FFA08AFE6C23FF58B
          F515FD27E83FF203D3BFEBDE3FFD045544CE67E6FF00FC1666E485F84D6E0F04
          EA9230FF00C0403FAD7E6757E98FFC1666D895F84D700703FB5118FF00E0211F
          D6BF33A93DCA8EC14514522828A28A00FA2FFE09E760BA8FED8BF0EA2650E167
          BA9B07D52D26707F35AFDD5AFC2AFF0082795F2E9FFB62FC3A95982069EEA2C9
          F57B49900FFC7ABF756AE2653DC28A28AA2028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A002BE62FF8284FFC90EB0F
          FB0D41FF00A2A6AFA76BE62FF8284FFC90EB0FFB0D41FF00A2A6AF3B31FF0074
          A9E87D5F0A7FC8F309FE347E72514515F999FD9014514500145145002A7DF5FA
          D7ED6E95FF0020CB4FFAE29FC857E2927DF5FAD7ED6E95FF0020CB4FFAE29FC8
          57D6F0FEF57E5FA9F8478A5F0E0FFEDFFF00DB0B5451457D81F8185705F1EF53
          FEC8F829E39BACED61A3DD229F4668D947EA4577B5E4FF00B564BE4FECF7E366
          E99B20BF9C8A3FAD73E21F2D19BF27F91EAE55055330C3C1F59C57FE4C8FC9FA
          28A2BF2A3FB7828A28A0028A28A00FD31FD843468B4CFD9FAC2E91407D42F6E6
          E5C81C921FCA1FA462BE87AF08FD88A6F33F670F0DAFFCF396ED7FF26243FD6B
          DDEBF4FC0A4B0B4EDD97E47F17F124A52CE716E5FF003F27F83697E07C57FF00
          0525B056D3FC097B8C3A4B77093EA0888FFECBFAD7C375F7BFFC147A1DDE0AF0
          84BFDDD4255FCE3FFEB57C115F139C2B6327F2FC91FD1DC05272E1FA09F472FF
          00D298514515E31FA1051451401D9FC1498DB7C63F02CA0E366B9647FF0023A5
          7EC2D7E36FC2F97ECFF12FC272FF007356B56FCA65AFD911D057D9E40FF77517
          9A3F9E7C508FFB56165FDD97E685A28A2BEA8FC4828A2909C026803F2F3F6D6F
          1137883F686F1047BF7C3A74705945EC1635661FF7DBBD785D75DF1835C3E24F
          8ABE2FD4F76E5BAD56E6443FEC79ADB47E58AE46BF2AC4CFDA579CFBB67F6E65
          187FAA65D87A1FCB08AFC15C28A28AE73D70A28A2800AFD7BF809A32681F057C
          1164A810AE916D23A8FEFBC61DFF00F1E635F908BF787D6BF673C0B6E2D7C13E
          1F80748F4FB741F846A2BEAB208FEF2A4BC91F8978A151AC2E169F47293FB92F
          F3366545923746019581041E8457E2F78A74D1A3789B57D3C0C0B5BB96003FDD
          723FA57ED19E95F8E7F1662F23E29F8C63E9B358BC5FCA67AE8CFD7B94DFAFE8
          795E174DAAD8B8746A2FEE6FFCCE528A28AF8D3FA0828A28A002B57C27AF4DE1
          6F14691ACDB92B3E9F7715D21079DC8E187F2ACAA29A6E2EE889C23522E12574
          F43F6CACEEA3BEB482E6171243322C88C3A152320D7997ED4766D7DFB3FF008D
          E355DC56C1A4C7B23063FF00A0D6CFC0AD57FB6FE0C7822F0B6E77D1ED439F56
          58955BF506BA3F18787A2F17784F59D0E76DB0EA567359BB63381221527F5AFD
          4E5FBFA0EDF697E68FE26A2D65B9945CBFE5D4D5FF00EDD97FC03F17A8AD5F15
          F86351F05F89351D0F56B76B5D42C2668268DBB107A8F507A83DC106B2ABF2C6
          9C5D99FDB309C6A454E0EE9EA9F91F717FC137B5CB7FB0F8D74869916E8496F7
          49113F33261D5881DC02173FEF0F5AC7FF008290EBB6D75E20F056911CC8F736
          96F73712C60E4A091A30B9FAF94D5F20E91AD6A1E1FBF8EFB4BBEB9D3AF63FB9
          71692B4522FD1948229353D4AFB5ABC92FF51BAB8BEBA99BE7B9B991A4772077
          63924E315EBBCC2F82FAA72FCFE773E0E1C2CA1C44F3CF6BA5BE1B75E5E5DEFB
          5B5F52A514515E39F7E7EB87ECE1FF002423C0BFF60983FF0041AF48AF38FD9C
          463E047817FEC1307FE822BD1EBF56C3FF00061E8BF23F88334FF7FC47F8E5FF
          00A533CC7F69AFF9207E38FF00B06C9FD2BF256BF5ABF69AFF009207E38FFB06
          C9FD2BF256BE3F3EFE3C3D3F53F7BF0C7FE45D5FFC7FFB6A0AFB97FE09B3FF00
          20DF1E7FD75B3FE5357C355F72FF00C1367FE41BE3CFFAEB67FCA6AE1CA3FDF6
          1F3FC99F49C79FF24F623FEDCFFD2E272FFF00051DFF0091EBC25FF60E93FF00
          4657C855F5EFFC1477FE47AF097FD83A4FFD195F215679A7FBE54F5FD11D7C19
          FF00220C2FA3FF00D2980EB5FB21F0B7FE499784BFEC1169FF00A256BF1BC75A
          FD90F85BFF0024CBC25FF608B4FF00D12B5EB641F1D4F447C2F8A1FEED85FF00
          14BF247515E47FB59FFC9BC78D3FEBD53FF46A57AE5791FED67FF26F1E34FF00
          AF54FF00D1A95F538AFF0077A9E8FF0023F15C93FE46985FFAF90FFD291F9474
          51457E587F6C9F79FF00C137FF00E451F18FFD7EC3FF00A01AF3CFF828C7FC95
          5F0EFF00D8197FF474B5E87FF04DFF00F9147C63FF005FB0FF00E806BCF3FE0A
          31FF002557C3BFF6065FFD1D2D7D655FF913C7FAEACFC2F05FF25ED6F47FFA42
          3E4FA55FBC3EB494ABF787D6BE4CFDCCFD9DF057FC89BA17FD7841FF00A2D6B6
          AB17C15FF226E85FF5E107FE8B5ADAAFD6A1F0A3F85311FC69FABFCC28A28AB3
          03F273F6A750BFB4178D80FF009FECFF00E38B5E555EADFB54FF00C9C1F8DBFE
          BF7FF645AF29AFCAF13FC7A9EAFF0033FB6F26FF0091661BFC10FF00D251E81F
          B3EFFC971F01FF00D86AD7FF0046AD7EBC57E43FECFBFF0025C7C07FF61AB5FF
          00D1AB5FAF15F5990FF067EBFA1F86789FFEFD87FF0003FCC28A28AFA83F170A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803F1D3FE0AB
          DF0CCF847F689B6F13C30ECB2F1469D1CECE0601B887114807FC00424FFBD5F1
          557ECDFF00C1523E131F881FB3849E20B583CDD4BC297697E0A8CB1B77FDDCCA
          3D86E473ED157E32566F7368BBA0A28A2914145145001451450015EE9FB187C7
          F93F675F8EBA2EBF7133A787EF0FF67EB118C906DA4232F8EE5182B8EE7691DE
          BC2E8A00FE96ED6EA1BEB586E6DE549EDE6412472C6C195D48C8208EA08EF52D
          7C17FF0004BBFDA997C7FE09FF00855BE21BB07C43E1F87769724ADF35D588E0
          20CF568B818FEE15FEEB1AFBD2B45A983560A28A298828A28A0028A28A0028A2
          8A002BC1BF69BFD97F4DF8DDA4B6A5A708B4FF0017DAC7882EC8C25CA8E914B8
          EDE8DD57DC715EF345635A8C2BC1D3A8AE99E8E5F986272CC4471585972CE3FD
          59F74FAA3F163C47E1CD4BC25ADDE691AC59CBA7EA569218E6B79970CA47F31D
          C11C1041159D5FA97FB49FECD1A4FC74D10DCDBF95A778AED2322D350C60483A
          F952E3AA9EC7AA9391DC1FCCAF15F84F56F047882F344D6ECA5D3F53B47D92C1
          28E41EC41E8411C823820822BF3BC76027829EBAC5ECFF00AEA7F57F0D71361B
          88685E3EED58FC51FD5775F96CFCF268A28AF30FB30A28A2800A28A2800A28A2
          800ADCF0578D759F87BE24B3D7741BD92C352B56DC9221E08EEAC3A3291C1078
          35874538C9C5A945D999D4A70AB074EA2BC5E8D3D9A3F55FF675FDA3B46F8EFE
          1FE3CBD3FC4B6883EDDA616FC3CC8F3CB213F8A9383D89F61AFC5DF09F8B356F
          03F882CF5BD12F65D3F53B47DF14F11E47A823A1047041E08241AFD36FD9B7F6
          97D27E3A6882DE7F2F4EF15DA460DDE9FBB89074F362CF254F71D549C1CF04FD
          DE5B99AC4A54AAE93FCFFE09FCCDC5FC1B3CA24F1B8157A0F75D61FF00DAF67D
          367DDFB6514515F427E527CA5FB6C7EC39A3FED2BA2C9AEE86B0691F10ECE2C4
          17A46D8EFD40E219F1F92BF55E872381F8C7E2DF08EB3E03F126A1A078834E9F
          4AD62C2530DCDA5CAED78D87F3078208E08208C835FD24D7CD1FB657EC59A07E
          D3FE1B37B6821D1FC796311161AB6DC2CCA39104F8E5909E8DC942723232A65A
          2E32B6E7E1B515BFE3CF016BFF000CBC59A8F86BC4DA64DA4EB561218A7B69C6
          083D883D1948C10C3208208241AC0A8350A28AF47FD9CBE16CBF19FE37F83BC1
          E88CF06A37E82E8A755B64F9E66FC23573401FB2BFB047C336F85BFB2CF82EC6
          787C9D435280EAF7408C12D7077A647622331A9FF76BE84A8EDEDE3B4B78E085
          1628A35088883014018000F4A92B539CFCCFFF0082CDF4F845FF00716FFDB3AF
          CCFAFD36FF0082CCDB96B3F84F3F6493544FCC5A9FFD96BF326B37B9B4760A28
          A2914145145007DF1FF047BFF92D7E33FF00B007FEDC455FAD15F929FF00047C
          9547C70F18C64FCEDE1E2C07B0B9873FCC57EB5D5C763196E145145512145145
          0015FCFC7ED6DFF273DF14FF00EC63BEFF00D1CD5FD03D7F3EDFB58CAB37ED37
          F14D94E40F12DFAFE227707F515322E1B9E514514541A85145140057EF2FEC1F
          FF00268FF0D7FEC1EDFF00A3A4AFC1AAFDEAFD866036DFB267C3443DF4C0FF00
          F7D48E7FAD54489EC7BB57CE5FF050FF00F9339F88BFF5C6D7FF004B20AFA36B
          E72FF8287FFC99CFC45FFAE36BFF00A590553D8CD6E7E1651451599B85145140
          057A5FECC9FF002721F0ABFEC6AD2FFF004AE2AF34AF4BFD993FE4E43E157FD8
          D5A5FF00E95C5401FD0AD14515A9CE7C8FFF000547F11FF61FEC95ABD9EFDA75
          7D4ACEC87BE24F3B1FF906BF15EBF55FFE0B17E23FB2FC33F00683BB1F6DD5A6
          BDDBEBE4C3B33FF931FAD7E54566F7368EC145145228281C9A29D1A969140192
          48181401FD0A7ECCFA47F617ECEFF0CEC4AED787C39A7871FED9B742DFA935E9
          5593E12D24683E15D1B4D0302CECE1B7C7A6C40BFD2B5AB539CF91BFE0A8BE07
          FF0084B7F653D4F5048F7CFE1FD42D7525C0E76963037E1B6624FF00BBED5F8B
          15FD14FC6FF048F88FF07BC69E18D9E649AAE91756B10F491A26119FA86DA7F0
          AFE75DD0A3B291820E0835123586C251451525857E84693F10367FC122752D3C
          49FBD8F573A3A9CF2375F25C91FF007CB37E75F9EF5EFD69E3131FEC25A87869
          64F9DBE20C374573FC074F707FF1E8D7F2A1099E0345145030A28A00C903D680
          3F64FF00E0949E07FF008467F6633AD491E26F10EAD7176AE472628F6C0A3E81
          A290FE26BECDAF33FD9A3C11FF000AE7E007803C3CD1F95359E8D6DE7AE31899
          903CBFF8FB357A65688C1EACC4F1C691FDBFE0BD7F4CDBBBEDB613DBE3D77C6C
          BFD6BF9BB718761EF5FD2EB8CA30F6AFE6FF00C7DA47F6078EBC45A6636FD8B5
          1B8B7C7A6C9197FA54C8B81834514549A051451401FB27FF0004A0F11FF6CFEC
          B8F625B2DA4EB9756A149E8ACB1CDF96653FAD7D9B5F9C1FF046EF11F9DE1DF8
          97A0B3E3ECF75677A8A7BF9892A311FF007E97F315FA3F5A2D8C65B9E51FB58F
          FC9B27C53FFB16AFFF00F443D7F3ED5FD04FED63FF0026C9F14FFEC5ABFF00FD
          10F5FCFB54C8B86C14514549614514500743F0EBFE4A07867FEC276DFF00A356
          BFA3C3FEA7FE035FCE1FC3AFF9281E19FF00B09DB7FE8D5AFE8F0FFA9FF80D54
          4CE67F36FE2CFF0091A758FF00AFC9BFF4335955ABE2CFF91A758FFAFC9BFF00
          43359552681451450014514500145145001451450015F7B7FC11EFFE4B7F8CBF
          EC5F3FFA510D7C135F7B7FC11EFF00E4B7F8CBFEC5F3FF00A510D35B932D8FD6
          AA28A2B4310A28A2800AFC58FF0082A57FC9DA6ABFF60CB3FF00D175FB4F5F8B
          1FF054AFF93B4D57FEC1967FFA2EA65B171DCF91A8A28A8350A28A2800AFD64F
          F823CFFC91AF1B7FD8747FE93C75F9375FAC9FF0479FF9235E36FF00B0E8FF00
          D278E9C77265B1F7E514515A1885145140057E08FEDC3A0BF873F6B1F89968EB
          B0C9AAB5DE3DA645981FC4499AFDEEAFC72FF82B17829BC3DFB4B5BEB6A9FB8D
          7F4782E0BE3ACB1968587E0A919FF810A99171DCF8B28A28A8350A28A2800A28
          AE8FE1CF81AF3E26F8EB43F0A69F756765A86B1749676D35FC8C90895CE10330
          562327007079228039CA2BED7FF87497C68FFA09F84BFF0003E7FF00E3147FC3
          A47E347FD04FC25FF81F3FFF0018A7662BA3E28A2BED7FF8748FC68FFA09F84B
          FF0003E7FF00E3147FC3A47E347FD04FC25FF81F3FFF0018A2CC2E8F8A28AFB5
          FF00E1D23F1A3FE827E12FFC0F9FFF008C51FF000E91F8D1FF00413F097FE07C
          FF00FC628B30BA3E28A2BED7FF008748FC68FF00A09F84BFF03E7FFE3147FC3A
          47E347FD04FC25FF0081F3FF00F18A2CC2E8F8AA3FF58BF515FD27E83FF203D3
          BFEBDE3FFD0457E43A7FC124FE342B03FDA7E12E0FFCFF00CFFF00C62BF5F74B
          B67B3D36D2DDF05E28911B1D320006A92224D33E08FF0082C3E82F73F097C0DA
          C84CA59EB4F6ACDE9E6C0CC3FF0044D7E5057EDFFF00C149FC14DE31FD927C55
          2449BEE34796DF548D71D9240AE7F08DE43F857E2054CB71C760A28A29161451
          45007A17ECF3E318FE1FFC75F00F886793CAB5D3F5BB49AE1B38C43E6A893FF1
          C2D5FD0E83900FAD7F3400E083E95FBF3FB1EFC608FE377ECF1E10F11B4EB36A
          496A2C75219CB2DD43F2485BD0B60381E8E2AA267347B3D14515666145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          5F317FC1427FE487587FD86A0FFD15357D3B5F317FC1427FE487587FD86A0FFD
          153579D98FFBA54F43EAF853FE47984FF1A3F3928A28AFCCCFEC80A28A2800A2
          8A280153EFAFD6BF6B74AFF9065A7FD714FE42BF1493EFAFD6BF6B74AFF9065A
          7FD714FE42BEB787F7ABF2FD4FC23C52F8707FF6FF00FED85AA28A2BEC0FC0C2
          BC77F6BC0C7F673F19EDEBE445F979F1E7F4AF62AF2DFDA86D1AF7E0078DE355
          DC574F6931ECA431FD05736295E8545E4FF23D9C964A399E164FA5487FE948FC
          99A28A2BF2B3FB6828A28A0028A28A00FD27FD817564D43E0325B2B02F63A95C
          40C3B8CED907FE875F48D7E6C7EC51F1DADFE16F8DAE342D6A710681AEB2219D
          CE16DAE0708E4F65604AB1FF00749E01AFD26041191C835FA36555E35B0B14B7
          8E8CFE49E36CB6AE5F9CD69CD7BB55F345F7BEFF0073FD3B9F247FC146FF00E4
          9D785FFEC287FF0045357E7FD7E9D7ED85F067C47F1A7C1FA1E9DE1B8EDE4B9B
          4BE37128B9984636796CBC1EFC915F287FC3057C54FF009F6D2FFF000387F857
          CF66B84AF5714E54E0DAB2E87EA9C139DE5982C969D1C4E22309272D1B49EE7C
          E9457D17FF000C15F153FE7DB4BFFC0E1FE147FC3057C54FF9F6D2FF00F0387F
          85791F50C57FCFB7F71F79FEB364BFF4170FFC091F3A515F45FF00C3057C54FF
          009F6D2FFF000387F851FF000C15F153FE7DB4BFFC0E1FE147D4315FF3EDFDC1
          FEB364BFF4170FFC091E27F0F7FE47DF0DFF00D84ADBFF0046AD7ECC0E82BF3A
          3C25FB0E7C4ED1FC55A35FDC5BE982DED6F219E42B7A09DAAE09C0C7A0AFD171
          C015F5592D0AB42335522D5EDB9F88F8899960F31AD86783AB19A8A95ECEF6D5
          0B451457D29F9005437B70B69673CEFF007228D9DBE8066A6AE77E22DD3597C3
          FF00135C29C345A65CC80FB8898D4C9F2C5B36A30F695230EED23F1BAEE76B9B
          A9A6739791CB93EE4E6A2A0F24D15F921FDD89595828A28A06145145002AFDE1
          F5AFDA4F0BAEDF0D6923D2D221FF008E0AFC5B5FBC3EB5FB4BE1AFF91734AFFA
          F58BFF004015F59907C553E5FA9F8578A3FC3C27ACFF00F6D34ABF1F3E37C622
          F8CFE3C41D06BD7C07FE043D7EC1D7E3FF00C74FF92D7E3EFF00B0F5F7FE943D
          7467FF00C287A9E5F861FEF989FF000AFCCE1E8A28AF8B3FA2428A28A0028A28
          A00FD56FD90AEFEDBFB39F8324CE7104B1FF00DF33C8BFD2BD8ABC23F62294C9
          FB38786D49CEC96ED47B7FA4487FAD7A2FC60F1D4FF0CFE1B6BBE27B6B34BF9B
          4D844AB6F239457F9941C900E3839FC2BF4FC34D470909CB6514FF0003F8C738
          C34EB67988C3525794AAC92F573691C47ED01FB2E7873E3A40B78EE747F12429
          B22D4E140DBD47449578DEBE87208F5C715F1A7897F614F8ABA25DBC763A6D96
          BD003F2CF657B1A023FDD94A1FE75E89FF000F22D67FE84AB1FF00C0D7FF00E2
          68FF0087916B3FF42558FF00E06BFF00F135F3D89A99562A5CF2934FBA4FFC8F
          D5B27C271AE4D4950A34E3382D94A5176F46A49FCAF6387F097EC15F1375CBE8
          D35786C7C3B6991E64D717493301DF6AC45B27D8903DEB53F6C6F841A27C15F0
          57C37D074556932F7F2DD5E4A0799732916C0BB63A74000EC07D49FAA7F662FD
          A0AEBE3F68DADDEDDE910E90FA7CE908486632070CA4E4E40C74AF0FFF008294
          B0DBF0F477CDF9FF00D27A2BE130B4B013AD435BDB57EA879767B9D63389E865
          F995A1C8E578C76BFB393577777D1F7B1F11514515F227EEE7EBA7ECEE36FC0B
          F020FF00A83DB1FF00C7057A25707F016036DF04BC0687AFF61D9B7E70A9FEB5
          DE57EAD434A50F45F91FC3D993BE3ABBFEFCBF36798FED35FF00240FC71FF60D
          93FA57E4AD7EB9FED156FF0069F815E3B4C671A45C3FFDF285BFA57E4657C867
          DFC687A7EA7EF9E18BFF0084FC42FEFF00FEDA82BEE5FF00826CFF00C837C79F
          F5D6CFF94D5F0D57DC9FF04D9606C3C7ABDC49647F49BFC2B8328FF7D87CFF00
          267D371E7FC93D88FF00B73FF4B89CC7FC1477FE47AF097FD83A4FFD195F2157
          D79FF051D607C79E135CF234D738FF00B6A7FC2BE43ACF33FF007CA9EBFA1D7C
          19FF00220C2FA3FF00D2980EB5FB21F0B463E19F8481EBFD9369FF00A256BF1B
          D7A8AFD9AF00C06DBC0BE1D848C18F4EB74C7A623515EBE41F1D4F45FA9F07E2
          83FDC61579CBF246F5791FED67FF0026F1E34FFAF54FFD1A95EB95E59FB51DBF
          DA7F67FF001BA6338B067FFBE595BFA57D4E2B5A153D1FE47E29933E5CCF0CDF
          FCFC87FE948FC9AA28A2BF2B3FB6CFBCFF00E09BFF00F228F8C7FEBF61FF00D0
          0D79E7FC1463FE4AAF877FEC0CBFFA3A5AF42FF826FB03E14F19AF717B01FF00
          C71BFC2BCEFF00E0A2EC0FC57F0F2F71A2A9FF00C8F2FF00857D655FF913C7FA
          EACFC3305FF25ED6F47FFA423E51A55FBC3EB494ABF787D6BE4CFDC8FD9DF050
          C783B4207FE7C60FFD16B5B559FE1E80DB681A6C2460C76D1AE0FB2815A15FAD
          C748A3F84EB3E6AB27E6C28A28AA313F277F6A9FF9383F1B7FD7EFFEC8B5E535
          EADFB54FFC9C1F8DBFEBF7FF00645AF29AFCAF13FC7A9EAFF33FB6F26FF91661
          BFEBDC3FF4947A07ECFBFF0025C7C07FF61AB5FF00D1AB5FAF15F90FFB3EFF00
          C971F01FFD86AD7FF46AD7EBC57D6643FC19FAFE87E19E27FF00BF61FF00C0FF
          0030A28A2BEA0FC5C28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A00CEF1168165E2AF0FEA5A2EA502DCE9DA8DB4969730B74923752ACA7
          EA0915FCF17C64F86D7DF07FE29789FC1BA806FB468F7D25B091863CD8C1CC72
          01E8E85587B30AFE8BABF323FE0AE7F023CAB9F0FF00C57D32DBE5971A46AE51
          7A30CB5BCA7EA37A127D231DEA645C5EA7E6B51451506A145145001451450014
          5145006FF807C75ACFC33F19691E28F0F5E3586B1A5DC2DC5BCEBD9875047752
          32083C10483D6BF78BF65EFDA3B42FDA67E1859F8974B296DA9C588355D33765
          ECEE00E47A946EAADDC7B8207F3FD5EADFB367ED15E23FD9A7E23DAF89F42737
          16AD88751D2DDCAC57B067946F461D55B1953EA320B4EC4C95CFE82A8AE17E0B
          FC67F0C7C79F015878B3C297A2EAC2E46D9616C09AD65006E8A55FE175CFD082
          0824104F755A18851451400514514005145140051451400578EFED15FB38E8DF
          1DBC3F93E5E9FE25B443F62D4C2FE3E5C98E5909FC549C8EE0FB1515955A50AD
          074EA2BA676E0B1B88CBEBC71385972CE3B3FEB75DD1F8C7E34F056B3F0F7C49
          79A16BD652586A56ADB5E371C11D994F46523904706B0EBF583F681FD9EF44F8
          EDE1B305C85B1D7AD54FD835455CB467AEC7FEF213D476EA39EBF981E3EF006B
          7F0CFC4F77A07882C9ACB50B73D0F2922F6746FE253D8FF5C8AFCF71F97CF053
          BAD62F67FA33FAB785F8A70FC434395FBB5A3F147F58F97E2B67D1BE7A8A28AF
          24FB90A28A2800A28A2800A28A2800AD2F0E789353F08EB967AC68F792E9FA95
          A482486E216C3291FCC1E841E08241ACDA29A6D3BA22708D48B84D5D3DD1FA81
          FB32FED41A67C6FD2574ED40C5A778BED63CDC5A0385B851D658B3DBD57AAFB8
          E6BDE2BF15344D6EFF00C37AB5A6A9A5DDCB63A85AC82586E206DAE8C3A106BF
          49FF0065EFDA9EC3E33E9D1E8BACBC561E31B78FE7887CA97AA0732463D7BB27
          6EA38E9F7196668ABDA8D67EF747DFFE09FCD9C63C192CB1CB1F97C6F47AC7AC
          3FFB5FCBD0FA128A28AFA43F223E7BFDAEFF0063DF0DFED49E13C4822D27C636
          3191A66B6A9C8EFE4CD8E5A227F152723B86FC4CF89BF0C7C49F07FC67A8785B
          C55A6CBA5EB164FB5E27E55D7F85D1BA3230E430E0D7F46F5E1BFB55FEC9FE17
          FDA8BC186C35345D3BC47668C74BD6E34CC96EC7F81BFBF193D57F1183CD4B57
          2D4AC7E08D7E967FC1217E0AEF9BC51F146FE0E107F63696CE3B9DAF70E3F0F2
          9411EAE3D6BE1BF1C7ECF7E38F87DF1721F86FABE8D2A7896E6EA3B5B38A3F9A
          3BCF31F6C7244DD1918F43DB90704103F76FE04FC27D3FE07FC25F0D782B4EDA
          D1E976AB1CD328C79F39F9A593FE04ECC7DB2076A491527A1DED145156647E78
          FF00C16374A79BE1EFC3CD480FDDDBEA7716E4FBC912B0FF00D146BF2B6BF65B
          FE0ABBE19935DFD967EDF1A6E1A36B7697AEDFDD561241FCE65AFC69ACDEE6D1
          D828A28A45051451401F69FF00C125F5A8F4CFDA7EFAD646C36A3E1EBAB68C7A
          B096097F946D5FB1B5FCFC7ECA1F13E3F83BFB43F81BC55712F93636BA82C379
          21380B6F28314AC7E89231FC2BFA05475911594865619047422AE2652DC75145
          15440514514008C7009AFE757E37EB31F88BE3478F75589B7C57DAF5FDCA37A8
          7B87607F5AFDE3FDA3BE2841F06FE07F8CBC5D2CAB14DA7E9F27D97271BAE5C6
          C857F1919057F3D0EE6476627249C926A24690128A28A9340A28A2800AFE81BF
          64AD29F46FD993E17DB4830FFF0008F594A47A6F895F1FF8F57F3FD6B6F25DDD
          4304486496470888A32589380057F47FE07D07FE115F05681A2F1FF12EB082D3
          E5E9FBB8D578FCAAA2673372BE72FF008287FF00C99CFC45FF00AE36BFFA5905
          7D1B5F397FC143FF00E4CE7E22FF00D71B5FFD2C82A9EC42DCFC2CA28A2B3370
          A28A2800AF4BFD993FE4E43E157FD8D5A5FF00E95C55E695E97FB327FC9C87C2
          AFFB1AB4BFFD2B8A803FA15A28A2B539CFCA5FF82C5788FED5F147C05A16ECFD
          8B4796F76FA79D314CFF00E4BFE95F9F35F5A7FC1513C47FDB9FB5BEB769BF70
          D274FB2B21ED9884D8FCE635F25D66F7375B05145148615D27C34D27FB7FE22F
          85B4CDBBBEDBAA5ADBE3D77CAABFD6B9BAF59FD92F48FEDCFDA6FE17DAE3701E
          22B29987A88E6590FE8A68067F40A830A07B53A8A2B539C423208AFE7BBF69DF
          047FC2B9FDA0FE20F87963F2A0B4D66E0DBA631885DCC917FE38EB5FD0957E38
          7FC1583C0FFF0008DFED2F0EB71C7887C43A45BDCB381C1963DD0B0FA858E3FC
          C54C8B8EE7C5D4514541A856AC7E219E3F0ADC687C9B696F23BCEBD1951D3F93
          FE959545001451450015DCFC0CF049F88FF197C13E1829E645AA6AF6B6D28C67
          11348BE61FA05DC7F0AE1ABEB9FF00825C781FFE12CFDAB34DD45E3DF0F87F4E
          BAD49B238DC5440BF8E66C8FF77DA813D11FB4CAA11428E0018A5A28AD4C02BF
          9F2FDAA748FEC3FDA53E27DA05DAABE23BE9117D15E7775FD1857F41B5F851FF
          000508D23FB17F6C1F889085C2CB716F723DFCCB589CFEAC6A645C373E76A28A
          2A0D428A28A00FBBFF00E0905E23FB07C76F1568CCDB5350D01A651FDE78A78B
          03FEF991CFE15FAE35F87BFF0004DAF11FFC23DFB5F783519F643A825DD939F5
          DD6F2328FF00BED52BF70AAE3B194B73CA3F6B1FF9364F8A7FF62D5FFF00E887
          AFE7DABFA09FDAC7FE4D93E29FFD8B57FF00FA21EBF9F6A522A1B05145152585
          1451401D0FC3AFF9281E19FF00B09DB7FE8D5AFE8F546500F6AFE70BE1D7FC94
          0F0CFF00D84EDBFF0046AD7F47A9F717E95513399E0D73FB08FC07BCB99679BE
          1CE9D24D2B9777334F92C4E49FF5951FFC3047C02FFA26DA6FFDFE9FFF008E57
          BFD1556445D9E01FF0C11F00BFE89B69BFF7FA7FFE3947FC3047C02FFA26DA6F
          FDFE9FFF008E57BFD145905D9E01FF000C11F00BFE89B69BFF007FA7FF00E395
          F087FC1517E01F803E0827C363E07F0D5B787BFB4CEA3F6BFB3BBB79DE5FD9B6
          67731E9BDFA7AD7EB757E687FC166FEE7C23FAEABFFB6749AD0A8BD4FCCEA28A
          2A0D428A28A002BEF6FF00823DFF00C96FF197FD8BE7FF004A21AF826BEF6FF8
          23DFFC96FF00197FD8BE7FF4A21A6B7265B1FAD54514568621451450015F8B1F
          F054AFF93B4D57FEC1967FFA2EBF69EBF163FE0A95FF002769AAFF00D832CFFF
          0045D4CB62E3B9F2351451506A1451450015FAC9FF000479FF009235E36FFB0E
          8FFD278EBF26EBF593FE08F3FF00246BC6DFF61D1FFA4F1D38EE4CB63EFCA28A
          2B4310A28A2800AF827FE0AEDF0C9BC41F07FC35E34B784BCFE1ED44DB5C3A8F
          BB6F7000DC4FA0923880FF007EBEF6AE2FE337C37B4F8BFF000ABC53E0DBDDAB
          16B1612DB2C8E3222908CC7263FD970ADFF01A4C69D99FCE9D15A1E23D02FBC2
          9E20D4B45D4E06B5D4B4EB992D2E607EB1C88C5594FD0822B3EB3370A28A2800
          AB1A6EA373A46A36B7F6733DBDDDACAB34334670C8EA415607D4100D57A2803F
          A05FD967E3BD87ED13F06342F165B4918D45A316DAA5B27FCBBDE200255C7607
          21D7FD975AF5BAFC20FD8DBF6B0D57F65BF887F6C659B50F096A7B61D5F4C46E
          5941F9668C1E3CC4C9C6782095246411FB7DE02F1FF87FE27F852C3C49E18D52
          0D5F46BE8C490DCDBB641F5523AAB03C153820820815A277316AC74345145324
          28A28A0028A28A0028A28A00C2F1E784AD3C7BE08D7FC357E3365ABD84F61371
          9C2C919427EBCD7F39DE26F0FDE784FC47AA689A8C460BFD36EA5B3B888F5492
          372AC3F020D7F49D5F8CDFF0546F830FF0E7F6847F13DAC1E5E8FE2F87EDA8CA
          30AB748024EBF5276487FEBAD4C8B8BE87C714514541A85145140057D9DFF04D
          1FDA8A0F82DF12E6F077882EBC8F0A78A658E359A46C259DE8F96390E780AE0E
          C63FEE13C29AF8C68071409AB9FD2F83914B5F9B7FB037FC142ED27B0D33E1AF
          C50D445BDDC216DF49F11DDC9F24ABD120B863D1874590F04603608CB7E91AB0
          750CA41079045689DCC5AB0B4514531051451400514514005145140051451400
          5145140051451400514514005145140051451400514514005145140051451400
          5145140051451400514514005145140057CC5FF0509FF921D61FF61A83FF0045
          4D5F4ED7CC5FF0509FF921D61FF61A83FF00454D5E7663FEE953D0FABE14FF00
          91E613FC68FCE4A28A2BF333FB2028A28A0028A28A0054FBEBF5AFDADD2BFE41
          969FF5C53F90AFC524FBEBF5AFDADD2BFE41969FF5C53F90AFADE1FDEAFCBF53
          F08F14BE1C1FFDBFFF00B616A8A28AFB03F030AE73E23E8ADE23F87BE27D2953
          CC7BED32E6D9547525E2651FCEBA3A423208A99454938BEA6B4AA3A3523523BA
          69FDC7E2430C123D28AEDBE36F849BC0DF16BC59A218CC51DB6A12F92A463F74
          CDBE33F8A329FC6B89AFC9E71709383DD1FDCD87AD1C4D185786D249AF46AE14
          514541D01451450015F627ECB3FB668F0CDBD9F843C7970CFA5C604563ACB659
          ADC7411CBDCA0E81BAAF4391CAFC77457561B13530B3F694DFFC13C4CDF27C26
          7786786C5C6EBA3EA9F74FFA4FA9FB63657B6FA95A4375693C7756D3209239A1
          70E8EA4641047041F5153D7E54FC0CFDA87C59F046E12DADE5FED7F0EB3E65D2
          2E9CEC193C989B931B7D320F706BF437E0FF00ED01E10F8D5A72CBA1DF88B514
          4DD3E9574425CC3EBF2FF12FFB4B91F43C57DEE0F32A38B5CBB4BB7F9773F987
          8838431F9149D46B9E8F492E9FE25D3F2F33D268A28AF58F850A28A2800A28A2
          800A28A2800AE43E30C9E4FC25F1AC9FDDD16F5BF281EBAFAE23E3892BF05BC7
          C4751A05FF00FE93BD6557F872F46776015F17457F7A3F9A3F1F8F5A28A2BF27
          3FB9428A28A0028A28A0055FBC3EB5FB4BE1AFF91734AFFAF58BFF004015F8B4
          BF787D6BF697C35FF22E695FF5EB17FE802BEB320F8AA7CBF53F0AF147F8784F
          59FF00EDA6957E3FFC74FF0092D7E3EFFB0F5F7FE943D7EC057E3FFC74FF0092
          D7E3EFFB0F5F7FE943D7467FFC287A9E5F861FEF989FF0AFCCE1E8A28AF8B3FA
          2428A28A0028A28A00FD39FD865F77ECEDA28FEEDCDD0FFC8CD5EA7F167C2EFE
          34F865E29D0E25DD3DF69B3C308FFA6850ECFF00C7B15E55FB0BFF00C9BC691F
          F5F575FF00A35ABE81AFD3709153C1C22FAC57E47F1AE7B56587CFB13561BC6A
          C9AF552B9F893246D148C8EA55D490548C1069B5F52FED8FFB33EA1E0AF13EA1
          E34F0FD9BDCF8675090CF74902E4D8CCC72DB80E91B12483D013838E33F2D57E
          7788C3CF0D51D39ADBF13FACF2ACD30F9BE1218BC34AEA4B55D53EA9F9AFF83B
          1F587EC29F1B7C31F0DAE3C47A2F89B508F484D45A19EDAEE7C888B2060C8CDF
          C2704104F1C1E738CE77EDD5F187C39F13BC4DE1CB0F0DDFC7AADBE910CC66BC
          839899E529F2A9FE2C08C12471F37B1AF9828AE878FA8F0BF54B2B7E3BDCF1E3
          C33848E74F3B527ED2DB696BF2F2DF6BEDE7B8559D334EB9D5F51B5B1B385AE2
          EEE655861890659DD880AA3DC920556552C4000927A015F707EC5FFB2D5F695A
          95BF8FFC5F64D6924437693A75C2E240C47FAF753F7703EE83CF3BB8C2E72C26
          1678BAAA9C3E6FB23BF3CCE70F91E0E58AAEF5FB2BAC9F44BF5EC8FAFF00C1BA
          11F0C784343D1CB073A7D8C169B8743B230B9FD2B668A2BF504945248FE2FA93
          9549B9CB76EE6478BF414F15784F5AD1642163D46CA6B4627B0910A9FE75F8D5
          AD69175A06B17DA65F426DEF6CE77B79A26EA8EAC5587E041AFDACAF883F6DDF
          D9A6F2E3519BE21F85EC5AE5245CEB1696EB965603FE3E15475040F9B1D31BBB
          B11F399D61655A9AAB05771FCBFE01FAD78779DD2CBF173C0E22568D5B59BDB9
          974F9A7F7A4BA9F1357D4DFB087C5DF0DFC35D77C5361E24D520D220D521B778
          6E2E49119788B8DA5BA0C8933CF1C57CB3457C761ABCB0D563563BA3F7FCDB2D
          A59C60AA606B36A33B6AB7D1A6BF147D03FB6BFC52D17E27FC55B593C3F7A9A8
          E99A6D825AFDAA2CEC924DEEEC54F703728CFA835F3F5142A962000493D00A55
          EB4B11525565BB35CB7014B2CC1D3C1D16DC60ADAEFEA6CF833C3971E2FF0016
          E8DA25A2192E350BB8AD902FAB3019FA0CE6BF672189608638D142A22850A3B0
          15F1DFEC51FB31DE785AE23F1F78AECDAD75068CAE97613AE1E15618699C1E8C
          412141E80927A8C7D8F5F6B93616542939CD59CBF247F39F8839D51CCF1D0C36
          1E5CD1A29A6D6CE4ED7B7A592F5B8573DF10BC33FF00099F80FC45A0E42B6A5A
          7CF68ACDD159E32A0FE04835D0D15EFCA2A49C5F53F2EA552546A46A4374D35E
          A8FC4ED42C27D2AFEE6CAEA2682EADE4686589C60A3A9C107DC106A0AFB2BF6D
          BFD9AAF2D759B9F885E18B16B8B1B9CC9ABDAC0B96864EF3803F85BF8BD0E49E
          09C7C6B5F97E2B0D3C2D574E7F2F347F6964B9BD0CEF050C5D07BEEBAC5F54FF
          004EEB53EB2FD83BE317867E1D5C78AB4BF12EAD6FA3A5FF00D9E6B69EE4958D
          99378752DD01C32919C7435C17ED97F13B47F8A3F184DE6837697FA65858C563
          1DD460EC95833BB15CF519908CF7C71C735E1545692C6D49619615AD17DE71D2
          E1EC2D2CE279D293F69256B6965A257DAFB2EFDC2BA4F869E189BC69F107C3BA
          1C11195EFAFE184A81D14B8DC4FB05C93EC2B9C44691D5114B331C0503249AFB
          FBF62BFD996EFC0C3FE139F155A35B6B53C4534EB19970F6B1B0C348E0F4761C
          01D42939E4E0181C2CF1559422B4EBE81C479D51C93013AF525EFB4D457572E9
          F25BB7D8FAE146001E94B4515FA71FC6A145145007E4EFED53FF002707E36FFA
          FDFF00D916BCA6BD5BF6A9FF009383F1B7FD7EFF00EC8B5E535F95E27F8F53D5
          FE67F6DE4DFF0022CC37FD7B87FE928F40FD9F7FE4B8F80FFEC356BFFA356BF5
          E2BF21FF0067DFF92E3E03FF00B0D5AFFE8D5AFD78AFACC87F833F5FD0FC33C4
          FF00F7EC3FF81FE61451457D41F8B85145140051451400514514005145140051
          45140051451400514514005723F16BE1AE95F183E1BF883C1BAD26ED3F57B56B
          766C64C4DD5245FF0069182B0F7515D751401FCE17C46F016ADF0BBC75AE784F
          5C80DBEA9A45D3DACEBD98A9E197D5586181EE0835CE57EA4FFC1573F6673AD6
          8D69F17B40B4DD7BA7AAD9EBB1C4BCC9067114E40EE84EC63FDD64EC95F96D59
          356374EE828A28A061451450014514500145145007ADFECDBFB4C78B7F665F1B
          A6B9E1D9FED1633ED4D47479D8FD9EF6207A37F75864ED71CA93DC120FED8FEC
          F7FB48F837F692F06C7AE785AF87DA630A2FB4A9D80BAB290FF0BAFA1E70C386
          C7072081FCF9D753F0D3E2878A3E0FF8B6D3C4BE11D5E7D1B57B63F2CD09F95D
          7BA3A9E1D0E3956041A69D8971B9FD1BD15F177ECA9FF0528F087C648ACFC3FE
          387B6F0778C9B11AC923EDB0BD6EDE5BB1FDDB1FEE39F4C331381F680218641C
          8F5157B99356168A28A620A28A2800A28A2800A28A2800AF31F8EFF01741F8E9
          E186B1D4145A6AB002D63A9A2E6481FD0FF790F75FCB04035E9D4567529C2AC5
          C26AE99D785C5D7C0D68E230D2719C754D7F5F8753F1BFE247C36D77E14F8AAE
          B40F105A1B6BC84E51C731CE9DA48DBF894E3F9838208AE5EBF5CFE36FC10D03
          E387855F4BD5A3105EC40B596A31A832DB487B8F553C657A1F62011F977F14BE
          15EBFF00083C5771A0EBF6A629D3E686E13262B88F3C491B7707F30783822BF3
          ECC32E9E0E5CD1D60FAFE8CFEA8E15E2BA1C414BD954B46BC56B1EFE71F2EEBA
          7A6A7214514578E7E80145145001451450014514500156B4BD52F344D46DB50D
          3EE65B3BDB6904B0DC42C55E370720823A1AAB4509DB544B4A49A6AE99FA51FB
          2C7ED5D67F17ACA1F0F788A48ACBC6302707858EFD40E5D0767C72C9F88E3217
          E90AFC4EB1BEB9D32F60BBB39E4B5BA81C4914D0B157460721811C820F7AFD14
          FD94FF006B5B6F8A36D6FE18F14CD1DAF8B625DB0DC1C2A6A0A0751D849EABDF
          A8EE07DB6599A7B5B51AEFDEE8FBFF00C1FCCFE73E31E0B781E6CC72D8DE96F2
          8AFB3E6BFBBF97A6DF4ED14515F4E7E3473DAF7C3EF0E78A3C43A0EBBAAE8D69
          7DAC6852BCDA6DECB1E64B677428DB4FA107A1E3201EAA08E868A2800A28A280
          3C9FF6AFF02BFC49FD9C7E21787E18BCFB9B8D26696DE2C7DF9A21E6C63F178D
          6BF9F7230715FD2FB286520F208C57F3E7FB517C2C97E0C7C7BF1A7851A1F26D
          6D6FDE5B218E0DAC9FBC848FF803283EE08ED5123481E594514549A051451400
          74AFD8CFF8270FED7365F17BE1F597807C437CB1F8DF40B710C3E73FCDA8DA20
          C248A4FDE745C2B0EB801B9C9C7E39D5ED0B5ED47C31AC59EADA45F5C69BA9D9
          C8B35BDDDAC86396270721958720D34EC26AE7F4A5457E55FC11FF0082B96BFE
          1EB0B7D33E25F870789522013FB634A7582E980EEF11F91DBDD4A0F6AFA4F4AF
          F82A9FC0BD46DD64B8BCD774C72398AEB4C2CC3FEFDB30FD6AEE8CB959F60D21
          200C93815F1578A7FE0ACDF06F46B573A559F88B5FB9C7C890D9A4284FFB4D23
          8207D14D7C63FB47FF00C14A3E21FC71D36EB41D1214F037862E018E6B7B198C
          975728782B24F81F291D551573C825851740A2D9D97FC14D3F6B9B3F8ADE21B7
          F86FE11BE5BBF0CE897066D42F607CC7797832A1548FBC9182C33D1989ECAA4F
          C234139A2B37A9AA560A28A281851451401EB9FB2478124F891FB4A7C3BD0D22
          F3A27D5E1B99D31D6084F9D2FF00E391B57F40606057E537FC1213E1549ABFC4
          6F14F8FEE60CD9E8F6634DB5761C1B8988662BEEB1A107FEBA8AFD5AAB89949E
          A15F397FC143FF00E4CE7E22FF00D71B5FFD2C82BE8DAF9CBFE0A1FF00F2673F
          117FEB8DAFFE96414DEC4ADCFC2CA28A2B3370A28A2800AF4BFD993FE4E43E15
          7FD8D5A5FF00E95C55E695E97FB327FC9C87C2AFFB1AB4BFFD2B8A803FA15A28
          A8AEA74B5B69669182471A17663D000324D6A739F80FFB63788FFE129FDA8FE2
          75F6EDE175CB8B556F5585BC91F862315E395ADE2FD71FC4FE2CD6B58933E66A
          17B35D367AE5DCB1FE7593591D01451450015F47FF00C13B748FED9FDB0FE1F4
          657290CB7572C7D365ACCC0FE6057CE15F62FF00C129F48FED2FDAAE2B8DB9FE
          CFD16EEE73E99D917FED4A109EC7ECDD14515A98057E79FF00C1623C0FF6FF00
          877E04F16C71E5B4DD4A6D3A5651CED9E3DE33EC0C07FEFAF7AFD0CAF9DBFE0A
          05E07FF84EFF0064CF1E5BA47BEE74EB64D56238CEDF224591CFFDFB5907E349
          EC35B9F85145145666E145145001451450015FA79FF0471F03F95A3FC44F184B
          1E7CE9EDB4AB7931D362B4B28FC7CC87F2AFCC3AFDBEFF00826C781FFE10BFD9
          2FC2D23C7E5DCEB52DC6AB30C75DF2158CFE31C719A6B7225B1F51514515A190
          57E2F7FC154748FECDFDABEF6E36E3FB4349B3B9CFAE15A2FF00DA75FB435F92
          BFF0583D23C8F8DFE0ED4C2E05CF87C5BE7D4C77129FFDAA2A65B171DCF8268A
          28A8350A28A2803D33F664F117FC227FB447C37D54B6C8E0F105979ADFF4CDA6
          557FFC749AFE84C1C8AFE6A74CBE974CD4AD6F206D93DBCAB2A37A329041FCC5
          7F491A06AB16BBA169DA941CC1796F1DC47FEEBA861FA1AA899CCF37FDAC7FE4
          D93E29FF00D8B57FFF00A21EBF9F6AFE827F6B1FF9364F8A7FF62D5FFF00E887
          AFE7DA890E1B051451525851451401D0FC3AFF009281E19FFB09DB7FE8D5AFE8
          F53EE2FD2BF9C2F875FF002503C33FF613B6FF00D1AB5FD1EA7DC5FA5544CE63
          A8A28AB330A28A2800AFCD0FF82CDFDCF847F5D57FF6CEBF4BEBF343FE0B37F7
          3E11FD755FFDB3A4F62A3B9F99D45145666C1451450015F7B7FC11EFFE4B7F8C
          BFEC5F3FFA510D7C135F7B7FC11EFF00E4B7F8CBFEC5F3FF00A510D35B932D8F
          D6AA28A2B4310A28A2800AFC58FF0082A57FC9DA6ABFF60CB3FF00D175FB4F5F
          8B1FF054AFF93B4D57FEC1967FFA2EA65B171DCF91A8A28A8350A28A2800AFD6
          4FF823CFFC91AF1B7FD8747FE93C75F9375FAC9FF0479FF9235E36FF00B0E8FF
          00D278E9C77265B1F7E514515A1885145140051451401F91FF00F0558FD9E9BC
          11F12ECFE256936C5746F137EE6FCA2FCB0DF22F53E9E620DDEEC921EF5F07D7
          F44BF1C3E1168FF1D3E17EBDE0BD6D40B5D4A02B1CE172D6D30E63957DD5803E
          FC83C135F807F147E1AEB9F083C7DAD7843C456C6D756D2E730CA39DAE3AAC88
          7BAB290C0F704566D1AC5DCE5A8A28A4585145140057AFFECEDFB53F8EFF0066
          8F101BDF0B6A1E6E993B86BDD16EF2F697407192B9F95F1D1D707EA320F90514
          01FB6DF003FE0A35F0AFE34416B65AA6A0BE07F12C9856D3B58942C2EFFF004C
          AE38461D806DAC7B2D7D4F14C93C4B244EB246E032BA1C820F420D7F3455E9BF
          0C3F698F8A1F06C227847C6BAAE95688770B132F9D6B9FFAE32064FF00C76A94
          8CDC3B1FD09D15F919E08FF82BBFC4CD15638BC4BE1BD07C4912F5961592CE77
          FAB02C9F920AF68F0EFF00C1633C1F728BFDBBF0FB5AD39BF8869F7715D01F4D
          E22CD55D13CACFD0BA2BE30D3BFE0AC7F04AF954CD0789AC09EA2E34E438FF00
          BE256AD98BFE0A8BF0124FBDADEAB1FF00BDA54BFD01A2E85667D6D457C94FFF
          000544F80ABF775BD5643E8BA54BFD457D616D709776D14F1E4C72A075CFA119
          145C2D625AF9E3F6EBFD9FBFE1A0FE026ADA7D8DBF9DE25D233AA693B4659E54
          53BA11FF005D10B281D376C27A57D0F475A60B43F9A074689D91D4AB29C10460
          83495F6CFF00C14CBF65893E137C477F881A0DA6DF09789A72F3AC4BF2D9DF1C
          B3A1F45930CEBEFBC7000CFC4D596C6C9DC28A28A061451450015F597ECC5FF0
          515F1EFC0282D342D5C7FC267E0E87089637B291736A9E904DC90076460578C0
          DBD6BE4DA2815AE7EF37C15FDB7BE117C738E18747F1343A56B12019D1F5A22D
          6E777F75771DB21FF719ABDE4104641CD7F34009078E2BD57E1CFED53F16BE13
          C5141E18F1E6B161671636594B37DA2D97E914A1907E02AB98870EC7F417457E
          3DF84FFE0AD9F17F4548E2D5F4BF0DF88635FBD2CD69241337E31C8147FDF15E
          A1A3FF00C165A550ABAA7C2C473FC525A6B657F25680FF00E854EE89E567E9A5
          15F9E107FC163BC28D8F3BE1DEB09FEE5F44DFCD454CDFF058BF060FBBE00D70
          FD6EA114EE83959FA1345788FECA7FB50E9BFB54F83B57F10699A25D6850E9F7
          FF0061686EA55919CF968FB8151C0F9F1F857B7532428A28A0028A28A0028A28
          A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28
          A0028A28A0028A28A002BE62FF008284FF00C90EB0FF00B0D41FFA2A6AFA76BE
          62FF008284FF00C90EB0FF00B0D41FFA2A6AF3B31FF74A9E87D5F0A7FC8F309F
          E347E72514515F999FD9014514500145145002A7DF5FAD7ED6E95FF20CB4FF00
          AE29FC857E2927DF5FAD7ED6E95FF20CB4FF00AE29FC857D6F0FEF57E5FA9F84
          78A5F0E0FF00EDFF00FDB0B5451457D81F81851451401F03FF00C143FE1C49A7
          78AF45F1A5B427ECBA843F61BA751C09D32509F764381FF5CEBE3FAFD8AF8ADF
          0DF4DF8B3E04D53C33A98C45771FEEA6032D04A394917DC1C7D46477AFC96F1F
          F81357F86BE2DD43C3BADDB9B7BFB3936B63EEC8BD55D4F7561820FBD7C1E738
          4746B7B64BDD97E67F4EF87F9E431D97AC0547FBCA5A7AC7A3F96CFB69DCE7A8
          A28AF9E3F560A28A2800A28A2800AB5A5EAB7BA1EA105F69D77358DEC0C1E2B8
          B790A488C3B861C835568A13B6A89694934D5D33ED0F813FB7BDC599B7D1BE23
          A1B983844D76DA3FDE27FD768C7DE1FED28CFB1EB5F6C683AFE9BE28D2ADF53D
          22FA0D474FB85DF15CDB481D1C7B115F8AF5E81F093E39F8B3E0BEAE2EFC3FA8
          30B5760D71A74F97B6B81FED2F63FED0C11EB5F4B82CE674AD0AFEF2EFD7FE09
          F90F10F87D86C6F36232CB53A9FCBF65FA7F2BF4D3C96E7EBC515E45F01FF695
          F0C7C73D3B659BFF0066788214DD73A45C382E3D5A33FC69EE391DC0C8CFAED7
          D9D2AB0AD053A6EE99FCF38CC16232FAD2C3E2A0E335BA7FD6ABCD681451456A
          71051451400570FF001CFF00E48AF8FBFEC017FF00FA4EF5DC570FF1CFFE48AF
          8FBFEC017FFF00A4EF58D6FE1CBD19DF97FF00BE51FF00147F347E3FD14515F9
          41FDC814514500145145002AFDE1F5AFDA5F0D7FC8B9A57FD7AC5FFA00AFC5A5
          FBC3EB5FB4BE1AFF0091734AFF00AF58BFF4015F59907C553E5FA9F8578A3FC3
          C27ACFFF006D34ABF1FF00E3A7FC96BF1F7FD87AFBFF004A1EBF602BF1FF00E3
          A7FC96BF1F7FD87AFBFF004A1EBA33FF00E143D4F2FC30FF007CC4FF00857E67
          0F451457C59FD1214514500145145007E9BFEC2FFF0026F1A47FD7D5D7FE8D6A
          FA06BE7EFD85FF00E4DE348FFAFABAFF00D1AD5F40D7E9F81FF75A7E8BF23F8B
          F893FE4738BFFAF92FCD8D92349A364750E8C30CAC3208F435E15E3FFD8B3E19
          78EEE25BA4D326F0F5E4992D2E8F208949FF00AE64320FC00AF77A2BA2AD1A75
          D72D48A6BCCF370598E332E9FB4C1D5941F93B5FD7BFCCF8CAFBFE09B9A5C923
          1B3F1C5DC11F659F4F5948FC43AFF2A9B4BFF826F6870CA0EA5E33BFBA8FBADA
          D9A427F3667FE55F63D15C1FD9583BDFD9FE2FFCCFA77C6DC40E3CBF597FF80C
          7F3E5B9E47F0D3F656F873F0B6E62BCD374517DA9C47297FA9BF9F2A9EC54101
          54FBAA835EB94515E853A54E8C7969C525E47CA62F1B89C7D4F6B8AA8E72EEDD
          C28A28AD4E20A42334B450078BFC45FD90FE1A7C48B996F2E7466D23519492F7
          7A449E43313D494C1427DCAE6BC92FFF00E09C1E1F919BEC5E31D4ADD7F844F6
          B1CA47D705735F61D15E7D4CBF0B55F34E9ABFDDF91F5384E29CEB03054E8626
          492E8ED2FF00D2933E39D37FE09BFA145229BFF196A17299F985B5A24248F625
          9B1F957B4FC34FD957E1CFC2DBB8AFB4DD1BEDDA9C4414BFD4DFCF910FAA8202
          A9F75506BD768A74B0185A2F9A1057FBFF003163389F39C7C1D3C46264E2F74A
          D14FD7952B8514515DE7CB85145140084060411907B1AF13F885FB1DFC33F887
          732DDCBA43E897F2925EE747904058FA9420A67DF6E4D7B6D158D5A34EB2E5A9
          14D799DF83C7E2F2FA9ED70955C25E4EDF7F7F99F1D5FF00FC137F41919BEC7E
          32D46019F944F689263F22B4BA5FFC137F408A443A8F8C751BA407E65B6B5484
          91EC497C7E55F62515C1FD9783BDFD9FE2FF00CCFA7FF5D33FE5E5FAD3FBA3F9
          DAE793FC33FD977E1DFC2ABA8EF749D145D6A91F29A86A2FE7CCA7D573F2A1F7
          500D7AC51457A14E942947969C525E47CAE2B1989C754F6B8AA8E72EEDB61451
          456A71851451401E39E2FF00D927E1A78EBC4B7FAF6B1A3DC5C6A57D279B3C8B
          7B2A066C01D036074AC6FF00861DF845FF00401BAFFC184FFF00C557BE515C6F
          0786936DD357F447BF0CFF0036A5054E18AA892D125276497CCF15F0DFEC7DF0
          C3C25E20D3B5AD3746B88750B09D2E6DE46BE9982BA9CA9C16C1E47435ED5451
          5B53A34E8AB538A5E879F8BC7E2F1F253C5D594DAD17336EDF78514515B1C014
          5145001451450014514500145145001451450014514500145145001451450053
          D6747B2F10E917BA5EA56D1DEE9F7B0BDBDC5B4CBB9258DD4AB2B0EE082457E0
          EFED85FB365FFECCFF0017AFF43F2E597C397A5AEF45BD7E44B6E4FDC27BBC64
          ED6FA06C61857EF7578BFED63FB37E95FB4D7C27BDF0E5CF976DAD5BE6EB48D4
          5C736D72070091CEC7FBAC3D0E7195149AB951763F01E8AD9F19783F58F0078A
          753F0EEBF632E9BAC69B3B5BDCDB4A3E64753FA83D411C10411C1AC6ACCD828A
          28A0028A28A0028A28A0028A28A003A57D3FFB397FC141FE25FC004B6D2A6B91
          E2FF000A45851A4EAB2317853D209B968FD81DCA3B2D7CC145016B9FB9BF02FF
          00E0A01F08FE3825BDA47ADAF85B5F9000749D75960666F48E5CEC939E801DC7
          FBA2BE92560E0152083D08AFE6801C57B27C23FDAFBE2DFC1310C1E19F18DF26
          991600D2EF88BAB5C7F744726420FF007369F7AAE63371EC7EFE515F987F0E3F
          E0B137D0AC7078F3C070DC9E37DEE8172633FF007E65DD9FFBF82BE90F05FF00
          C14DBE03F8B523175E21BDF0D5C3F48358D3E4041F77883A0FC5AAAE89E567D5
          94579B787BF694F851E2A55FECAF88FE17BB76E444BAB4024FC50B061F9576B6
          3E29D175340F67ABD8DDA1FE282E51C7E869926A51556E355B2B44DD3DDC10AF
          5CC922A8FD4D626A3F137C1FA3C6D25FF8AB45B245EAD71A845181F896A00E96
          8AF1DD63F6C3F827A1DFC16573F137C38F3CD22C4A2D6F96E14331C0DCD1EE0A
          32792C401DF15EBF14A93C49246EB246E032BA9C820F420D003EB83F8C5F06F4
          0F8D5E149746D6E1DB2AE5ED2FA303CDB5931F794F71EABD08FC08EF28A89C23
          522E13574CE8C3E22AE12AC6BD0938CE2EE9AE87E3F7C5DF843AFF00C18F164D
          A26BB6F81CBDB5E460F93751E78743FCC7507AD7115FB09F163E13681F18FC27
          3E87AF5B6F4396B7BA4004B6D2638743D8FA8E84706BF2EFE347C15D7FE08F8A
          E4D23598BCCB6932F67A846A7CABA8F3D57D08E32BD41F50413F0198E5B2C24B
          9E1AC1FE1EA7F52F09F16D2CFA9AC3D7B471115AAE92F38FEABA7A1E7F451457
          887E8C1451450014514500145145001525B5CCD657315C5BCAF04F13078E58D8
          AB230390411C820F7A8E8A04D5F467E86FEC9FFB5CC3F1062B5F0978C2E520F1
          32011DA5F390A97E07453D84BFA376E783F55D7E24C333DBCA92C4ED1C88432B
          A9C1523A106BEFDFD933F6BD4F182DA7837C6D76B1EBA008AC75494E16F7B08E
          43DA5F43FC5FEF7DEFB3CB334E7B50AEF5E8FBF93F33F9EB8CB829E1B9B32CB2
          3EE6F282FB3E71F2EEBA74D36FAE68A28AFAA3F120A28A2800AFCDEFF82B9FC0
          996FF4DF0FFC56D32DF7FD894693AB945E446CC5A094FB0667427FDB415FA435
          CF7C42F02E95F137C11ADF8575C83ED1A56AF6B25A4E83A85618DCA7B303820F
          6201A4F51A7667F3814577FF001DFE0D6B5F013E28EB7E0CD7109B8B197F7172
          17097503731CCBECCB8E3B1C83C835C05666E145145001451450014514500145
          14500145145001451450014E8617B89522891A491D82AA28C9627A0029B5F697
          FC1337F66097E2DFC514F1DEB36C4F853C2B3ACB1F98BF2DDDF0C34718F509C4
          8DFF00001D1A8DC4DD8FD1EFD8C7E07B7C00FD9F7C39E1CBA8962D6E753A8EAB
          81CFDAA5C1653EA5142479EFE5D7B851456A6015F397FC143FFE4CE7E22FFD71
          B5FF00D2C82BE8DAF9CBFE0A1FFF002673F117FEB8DAFF00E964149EC35B9F85
          945145666E1451450015E97FB327FC9C87C2AFFB1AB4BFFD2B8ABCD2BD2FF664
          FF009390F855FF00635697FF00A5715007F42B5E7FFB41F88BFE112F815F10B5
          90DB1ECB40BE9A33FED881F68FC5B02BD02BE6EFF8289788FF00E11BFD907C7B
          22B6D9AEE3B7B241FDEF32E23561FF007C6FFCAB4660B73F0C09C9268A28ACCD
          C28A28A002BEFCFF00823CE91E77C64F1B6A9B73F66D085B67D3CCB88DBFF695
          7C075FA65FF0469D2311FC53D5197A9D3AD91BE9F6866FE694D6E4CB63F4BA8A
          28AD0C42B2BC55A05B78AFC31ABE8978375A6A567359CC319CA48851BF426B56
          8A00FE6BBC41A35C78775DD474ABC4F2EEEC6E64B6993FBAE8C5587E60D50AF7
          FF00DBCFC0A7C01FB57FC40B358BCBB7BEBD1AAC27180C2E144AC47D1DDC7D41
          AF00AC8E8414514500145145004B676B2DF5DC36F0A196699D63445192CC4E00
          15FD1B7C34F08C5E01F875E18F0D421447A3E996D6036F43E5C4A99FC719AFC2
          8FD8E7C0C7E22FED3BF0EB463179B0FF006B45793A638314199DC1F62B191F8D
          7EFD8E05544CE62D1451566615F997FF000596D2313FC2CD5157EF2EA36CEDF4
          36ECBFCDABF4D2BE01FF0082C3691E77C1EF046A9B73F66D75ADB77A79903B7F
          ED2A4F62A3B9F93B45145666C1451450015FD047EC9DE23FF84AFF00669F867A
          896DEEDA05A43237ABC7188D8FFDF486BF9F7AFDB6FF008265788FFB7BF643F0
          C5B96DF2697757964C7BFF00AF7900FC16551551227B1EA7FB58FF00C9B27C53
          FF00B16AFF00FF00443D7F3ED5FD04FED63FF26C9F14FF00EC5ABFFF00D10F5F
          CFB512086C14514549614514500743F0EBFE4A07867FEC276DFF00A356BFA3D4
          FB8BF4AFE70BE1D7FC940F0CFF00D84EDBFF0046AD7F47A9F717E95513398EA2
          8A2ACCC28A28A002BF343FE0B37F73E11FD755FF00DB3AFD2FAFCD0FF82CDFDC
          F847F5D57FF6CE93D8A8EE7E6751451599B05145140057DEDFF047BFF92DFE32
          FF00B17CFF00E94435F04D7DEDFF00047BFF0092DFE32FFB17CFFE94434D6E4C
          B63F5AA8A28AD0C428A28A002BF163FE0A95FF002769AAFF00D832CFFF0045D7
          ED3D7E2C7FC152BFE4ED355FFB0659FF00E8BA996C5C773E46A28A2A0D428A28
          A002BF593FE08F3FF246BC6DFF0061D1FF00A4F1D7E4DD7EB27FC11E7FE48D78
          DBFEC3A3FF0049E3A71DC996C7DF9451456862145145001451450015F1EFFC14
          23F6385FDA0BC1C3C55E18B45FF84FF4484F9688003A95B0C9301FF6C64943EA
          4AFF001023EC2A281A763F9A3B9B69ACEE25B7B889E09E262924722956460704
          107A107B5475FAC1FF000500FD80BFE1638BFF00893F0E6C40F150065D574581
          7035100732C43FE7B7AAFF001F6F9BEFFE515C5BCB693C90CD1BC3346C51E375
          2ACAC0E0820F4359356364EE328A28A061451450014514500145145001451450
          03A3FF0058BF515FD27E83FF00203D3BFEBDE3FF00D0457F3611FF00AC5FA8AF
          E93F41FF00901E9DFF005EF1FF00E822AA26732FD1451566672DF13BE1B683F1
          77C0BABF84BC4B662F747D4E1314A9D190F55743D9D580607B102BF07BF693FD
          9E3C43FB367C4BBDF0C6B71B4D68499B4DD4C2623BDB7CFCAEBE8C3A32FF0009
          CF51827FA0AAF29FDA3FF673F0C7ED2DF0FA7F0D78863F22E23265D3F5489419
          ACA7C603AFAA9E8C87861E840213572A2EC7F3EB457A2FC76F80DE2CFD9E7C77
          75E18F15D91865525ED6F6304DBDEC59E2589BB83DC75078201AF3AACCD828A2
          8A0028A28A0028A28A0028A28A0028A28A00FD69FF00823DFF00C910F18FFD8C
          27FF0049E1AFBDEBE08FF823DFFC910F18FF00D8C27FF49E1AFBDEB45B18CB70
          A28A299214514500145145001451450014514500145145001451450014514500
          145145001451450014514500145145001451450015F317FC1427FE487587FD86
          A0FF00D15357D3B5F317FC1427FE487587FD86A0FF00D153579D98FF00BA54F4
          3EAF853FE47984FF001A3F3928A28AFCCCFEC80A28A2800A28A280153EFAFD6B
          F6B74AFF009065A7FD714FE42BF1493EFAFD6BF6B74AFF009065A7FD714FE42B
          EB787F7ABF2FD4FC23C52F8707FF006FFF00ED85AA28A2BEC0FC0C28A28A002B
          C6BF691FD9CB4CF8EFE1C050C761E27B243F61D40AF0475F2A4C72509FC54F23
          B83ECB456556942B41D3A8AE99DD82C6E232EC4431586972CE3B3FEB74FAA3F1
          83C61E0FD63C05E22BCD0F5DB1934FD4AD1F6490C83F2607A152390470456357
          EB5FC71F801E1BF8E7A0FD97558BECBAAC0A459EAB0A8F3603E87FBC99EAA7F0
          C1E6BF353E30FC0FF147C14D74D86BD699B5909FB2EA3002D6F72A3FBADD8FAA
          9C11F4C13F9FE3F2DA9837CCB5877FF33FA9B8678BB0B9F41529DA15D6F1EFE7
          1EEBCB75E9A9E7F4514578E7DF85145140051451400514514017746D6AFF00C3
          BAA5B6A5A65DCD617F6CE2486E6DDCA3A30EE08AFD18FD963F6B1B5F8BD6F178
          77C46D15978BE14F91C6163D4140E5907670392BF5238C85FCDAAB1A6EA575A3
          EA16D7D657125ADE5B48B2C33C4C55E375390C08E84115E860B1B53073E68EAB
          AA3E4F8878770BC418674EAAB545F0CBAA7FAAEEBF53F6C28AF17FD96BE3D45F
          1C3C0624BC644F12E99B60D4615180E48F92651E8E01E3B10C3A62BDA2BF47A5
          5615E0AA41E8CFE46C760ABE5D899E1310AD383B3FEBB3DD790514515B1C215C
          3FC73FF922BE3EFF00B005FF00FE93BD7715C3FC73FF00922BE3EFFB005FFF00
          E93BD635BF872F4677E5FF00EF947FC51FCD1F8FF451457E507F720514514005
          1451400ABF787D6BF697C35FF22E695FF5EB17FE802BF1697EF0FAD7ED2F86BF
          E45CD2BFEBD62FFD0057D6641F154F97EA7E15E28FF0F09EB3FF00DB4D2AFC7F
          F8E9FF0025AFC7DFF61EBEFF00D287AFD80AFC7FF8E9FF0025AFC7DFF61EBEFF
          00D287AE8CFF00F850F53CBF0C3FDF313FE15F99C3D14515F167F44851451400
          51451401FA6FFB0BFF00C9BC691FF5F575FF00A35ABE81AF9FBF617FF9378D23
          FEBEAEBFF46B57D035FA7E07FDD69FA2FC8FE2FE24FF0091CE2FFEBE4BF36145
          145771F381451450014514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          014514500145145007C59FF050DFD8B3FE17AF874F8DFC2166BFF09E6930625B
          68970754B7519F2FDE55E761EE3E5FEEE3F1D66864B699E2951A39518ABA38C1
          523A823B1AFE976BF3A7FE0A1FFB06378A3FB47E29FC3AB0DDAC0067D6F44B64
          E6EC0E5AE2151FF2D3BB28FBDF787CD9DD0D75348CBA33F2D68A082090783454
          9A0514514005145140051451400514514005145140051451400038A5F3187F11
          FCE928A007798FFDE3F9D21763DCFE749450015F79FEC1BFF05059FE174B61F0
          FF00E23DEC973E0F6221D3F5794967D2FB0473D5A0FD53FDDE17E0CA28BD84D5
          CFE96ACEF20D42D21BAB59A3B9B69904914D13064752321948E0820E722A6AFC
          79FD84FF006FCBCF8217769E08F1D5CCD7FE0199F65B5DB65E5D2189EABDDA1C
          F541CAF55EEADFAF7A56AB67AE69B6BA8E9D750DF585D46B341736EE1E395186
          55958704107208AD13B98B562DD727F137E18E83F16BC2973A07882D44F6D2FC
          D1CAB812DBC98E248DBB30FC8F20E4122BACA294A319C5C64AE99AD1AD530F52
          35A8C9C651774D6E99F91FF1CBE056BDF033C52DA76A886E74E9896B1D4E3522
          3B941FFA0B8E32BDBDC104F9BD7EC9FC43F877A17C51F0B5DE81E20B35BBB19C
          641E8F138E92237F0B0F5FA839048AFCBEF8F9F0035CF813E263697AAD79A35C
          B1361AA22E1265FEEB7F75C0EABF88C8AF81CCB2D9615FB4A7AC3F23FA838478
          C29E770585C5351C42FBA7E6BCFBAF9AD36F2DA28A2BC23F4D0A28A2800A28A2
          800A28A2800A5476460CA4AB039047514945007DE1FB25FED80BAE8B3F05F8E6
          F02EA5C45A7EAF3B7171D845293FC7D831FBDD0FCDCB7D915F88E090723822BE
          E0FD92FF006C2F3FEC7E0AF1DDEE24E21D3B599DBEF7658A663DFB073D7A1F53
          F619666B7B50C43F47FA3FF33F02E32E09E5E6CCB2B8E9BCA0BF38AFCD7CD763
          ED8A293AD2D7D69F84851451401F2E7EDDDFB215B7ED2FE011A868F147078F74
          4899F4E9CE145D47D5AD5CFA1392A4FDD6F40CD5F897AA69779A26A575A7EA16
          B2D95F5ACAD0CF6D3A14922753865653C820820835FD2BD7C67FB73FEC1365FB
          405ACBE2FF0006476FA6FC41813F7B1B111C3AAA01C239E8B28030AE783C2B71
          82B2D17195B467E35D15A9E27F0BEADE0BD7EFB44D774EB8D2B56B290C571677
          719492361D883F9FB839ACBA8350A28A2800A28A2800A28A2800A28A2800A28A
          F52FD9F7F670F19FED23E304D0FC29604C119537BAA5C02B6B65193F7A46C753
          CE14658E0E070480087F679F807E22FDA33E2569FE13D02228B21125EDFB2131
          595B83F3CAFF00C80FE262077AFDE3F847F0A7C3FF00053E1F691E0FF0D5AFD9
          B4BD3A2D819B992673CBCAE7BBB36493EF818000AE67F670FD9C3C2DFB34F806
          1F0EF8761F3AEA4DB26A3AACA804F7D363EFB7A28C90A83851EA4927D5EB44AC
          632770A28A299215F397FC143FFE4CE7E22FFD71B5FF00D2C82BE8DAF9CBFE0A
          1FFF002673F117FEB8DAFF00E964149EC35B9F85945145666E1451450015E97F
          B327FC9C87C2AFFB1AB4BFFD2B8ABCD2BD2FF664FF009390F855FF00635697FF
          00A5715007F42B5F0EFF00C15CFC47FD99FB3AE87A5A3E24D4F5F8432FAC71C3
          331FFC7BCBAFB8ABF32FFE0B27E23CCDF0C74146FBAB7D7B2AFD7C9443FA495A
          3D8C63B9F9A745145666C1451450015FAD1FF047BD23C8F827E32D4F18373AFF
          00D9F3EBE5DBC4DFFB56BF25EBF67BFE0959A47F66FECA369718C7DBF57BCB9C
          FAE0AC5FFB4E9C77225B1F61514515A19051451401F96FFF000586F86CF6BE2A
          F03F8F2087F71796B2691752A8E15E3632459F761249F847ED5F9CF5FBD9FB6A
          FC1393E3D7ECF1E25F0F594226D6AD906A5A62E324DCC396083DDD77C63FDFAF
          C1474689D91D4AB29C104608359BDCD62F4128A28A45851450064E2803EFDFF8
          2427C367D67E2B78ABC6B3C25AD345D385941230E04F3B6723DC246E0FFBE3D6
          BF58EBE71FD813E084BF03BF671D0ECB5083C8D775963AC6A08CB86479557646
          7B82B1AC608ECDBABE8EAD16C6327761451453242BE37FF82AD691FDA5FB2B3D
          C6DCFD835BB4B9CFA644917FED4AFB22BE6EFF00828A691FDB3FB1DFC4040B97
          823B5B953E9B2EE163FF008E86A4F61ADCFC30A28A2B3370A28A2800AFD64FF8
          23DF88FED9F073C69A196DCD61AE2DD01DC2CD0228FC3309FD6BF26EBF44BFE0
          8E1E23FB378E3E236825BFE3F34EB5BD0B9FF9E323A13FF91C535B932D8FBDFF
          006B1FF9364F8A7FF62D5FFF00E887AFE7DABFA09FDAC7FE4D93E29FFD8B57FF
          00FA21EBF9F6A7214360A28A2A4B0A28A2803A1F875FF2503C33FF00613B6FFD
          1AB5FD1EA7DC5FA57F385F0EBFE4A07867FEC276DFFA356BFA3D4FB8BF4AA899
          CC75145156661451450015F9A1FF00059BFB9F08FEBAAFFED9D7E97D7E687FC1
          66FEE7C23FAEABFF00B6749EC54773F33A8A28ACCD828A28A002BEF6FF00823D
          FF00C96FF197FD8BE7FF004A21AF826BEF6FF823DFFC96FF00197FD8BE7FF4A2
          1A6B7265B1FAD54514568621451450015F8B1FF054AFF93B4D57FEC1967FFA2E
          BF69EBF163FE0A95FF002769AAFF00D832CFFF0045D4CB62E3B9F2351451506A
          1451450015FAC9FF000479FF009235E36FFB0E8FFD278EBF26EBF593FE08F3FF
          00246BC6DFF61D1FFA4F1D38EE4CB63EFCA28A2B4310A28A2800A28A2800A28A
          2800AF8D7F6CDFF827A689F1F05E78B3C1E6DFC3FE3EDA5E5046DB5D4C8ED2E0
          7CB27A483AF460782BF655146E34EC7F381E3CF87DE23F861E26BBF0F78AB47B
          AD1358B56C496B749B4E3B329E8CA7B302411D09AE7ABFA15F8E1FB3AF813F68
          6F0E8D27C67A2A5E98C1FB35FC27CBBBB527BC720E47BA9CA9C0C838AFCBDFDA
          1BFE097BF10FE18CF71A978183F8FBC3A32E23B640BA840BE8D0FF00CB4F4CC7
          927FBAB59B5634524CF8B28AB1A8E9B77A45ECD677D6B359DDC2C52582E23292
          46C3A8653C83EC6ABD22C28A28A0028A28A0028A28A00747FEB17EA2BFA4FD07
          FE407A77FD7BC7FF00A08AFE6C23FF0058BF515FD27E83FF00203D3BFEBDE3FF
          00D045544CE65FA28A2ACCC28A28A00F3CF8E1F01FC21FB41F82A7F0D78BF4E1
          756E72F6F771616E2CE5C71244F83B5BF30470411C57E347ED51FB1578DBF663
          D5E5B8B985F5DF074B26DB5F105AC47CBE4F0932F3E53FB1383FC24F207EED55
          4D574AB2D774EB9D3F51B482FEC2E63314F6D73189239508C1565208208EC693
          57293B1FCD5515FAA5FB49FF00C128B46F111BBD73E12DEA683A836646F0FDFB
          96B490F5222939688FA2B6E5E7AA0AFCE2F89FF057C71F067573A6F8D3C337FA
          05C12446F7316619B1D4C728CA38F7526A1AB1AA699C55145148614514500145
          14500145145007EB4FFC11EFFE48878C7FEC613FFA4F0D7DEF5F047FC11EFF00
          E48878C7FEC613FF00A4F0D7DEF5A2D8C65B8514514C90A28A2800A28A2800A2
          8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
          8A2800A28A2800AF98BFE0A13FF243AC3FEC3507FE8A9ABE9DAF98BFE0A13FF2
          43AC3FEC3507FE8A9ABCECC7FDD2A7A1F57C29FF0023CC27F8D1F9C9451457E6
          67F6405145140051451400A9F7D7EB5FB5BA57FC832D3FEB8A7F215F8A49F7D7
          EB5FB5BA57FC832D3FEB8A7F215F5BC3FBD5F97EA7E11E297C383FFB7FFF006C
          2D514515F607E0614514500145145001593E28F0A691E35D16E348D734F8353D
          3AE0624B7B84DCA7D08F423B11C8ED5AD4526949599709CA9C94E0ECD6CD6E8F
          CF6FDA0BF61CD57C19F69D73C0A27D6F44197934D3F35D5B0FF671FEB547B7CC
          3D0F26BE516528C55815607041EA2BF6DEBE7BFDA03F63DF0DFC5E5B8D5B48F2
          BC3DE2A6058DD469FB8BA6FF00A6C83B9FEF8E7D77702BE531D93277A986FBBF
          C8FDC386FC42953E5C2E71AAD94FAFFDBCBAFAAD7BA7B9F99745751F113E1978
          93E15EBF2691E24D365D3EE864C6E4663997FBD1B8E187D3A74383C572F5F212
          8CA0DC64ACD1FBD51AD4F114D55A52528BD535AA614514549B05145140051451
          401EB3FB2EFC5293E14FC61D1AFE498C7A5DEB8B0BF5CFCA629081B8FF00BADB
          5BFE027D6BF5781C8AFC48070735FAF5F017C60DE3DF839E12D6E490CB3DC582
          24EE7AB4B1FEEE43FF007DA357D86435DB53A0FA6ABF5FD0FC0BC4DCB631950C
          C60B57EE4BF38FEBF81DF514515F5A7E1215C3FC73FF00922BE3EFFB005FFF00
          E93BD7715C3FC73FF922BE3EFF00B005FF00FE93BD635BF872F4677E5FFEF947
          FC51FCD1F8FF00451457E507F7205145140051451400ABF787D6BF697C35FF00
          22E695FF005EB17FE802BF1697EF0FAD7ED2F86BFE45CD2BFEBD62FF00D0057D
          6641F154F97EA7E15E28FF000F09EB3FFDB4D2AFC7FF008E9FF25AFC7DFF0061
          EBEFFD287AFD80AFC7FF008E9FF25AFC7DFF0061EBEFFD287AE8CFFF00850F53
          CBF0C3FDF313FE15F99C3D14515F167F4485145140051451401FA6FF00B0BFFC
          9BC691FF005F575FFA35ABE81AF9FF00F6171FF18F1A3FFD7D5D7FE8D6AFA02B
          F4FC0FFBAD3F45F91FC5FC49FF00239C5FFD7C97E6C28A2AB6A5A95AE8F61717
          D7D7115A59DBA19669E670A91A0192C49E0002BBB6D59F3A9393B2DCB3457C51
          E31FF828B0D3FC4B7F6BE1EF0C43A96910C8520BCB9B968DE703ABEDDBC02738
          079C63383C093C07FB7F6ADE31F1C787B4193C23676D1EA9A85BD934CB78CC63
          1248A8580DBCE3766BC9FED5C2397229EBE8CFBA7C119EAA3EDE542D1B5F5946
          F6B5F6BDFE47DA7451457AC7C2051484E066BE24F147FC144EEF4BF126A967A6
          7852D2FB4EB7BA921B7BA7BC653346AC42B90178C819C7BD71E2317470A93AAE
          D73DECA723C7E7729C7030E6E5B5F54AD7DB768FB728AF83FF00E1E45ACFFD09
          563FF81AFF00FC4D1FF0F22D67FE84AB1FFC0D7FFE26B8BFB6307FCFF83FF23E
          93FD42E20FF9F0BFF028FF0099F78515F2D7ECF5FB63EA3F1AFE22C5E1AB9F0D
          DB69913DB4B3FDA22B9676050038C151D735F52D7A187C453C4C39E93BA3E533
          3CAB1793D7FAB6323CB3B5ED74F47E97EC14515E2BF1BBF6AFF077C1691F4F9D
          DF5BF1005CFF0065D8B0CC67B79AE788F3E9CB77C62AEAD6A7423CF51D91CF82
          C0E2731ACB0F84A6E737D17EBD979BD0F6AA2BF397C55FF0504F887ABCEE347B
          4D2B41B63F7024267947D59CED3FF7C8AE593F6DBF8C092EF3E2689D7FE79B69
          D6D8FD23CFEB5E2CB3CC2C5D926FE5FF0004FD129786F9D548F349C22FB393BF
          E116BF13F50E8AFCF9F067FC1443C5FA64F1A789344D3B5BB5CFCCF6BBADA7FA
          E72CA7E9B47D6BEBBF83DFB42783BE3659B1D0AF8C5A946BBE6D2EEC04B88C77
          38C90CBFED2923919C74AEEC3E6187C53E584B5ECF43E6B36E14CDB268BAB89A
          5787F34755F3EABE691E97451457A47C88515C17C59F8DDE13F82FA42DEF88EF
          FCB9A507ECF616E03DCCFF00EEA6471FED1200F5AF8F3C6FFF000512F14EA371
          247E17D0AC347B4C90B2DEEEB8988EC782AA3E983F5AF3B139861F0AF96A4B5E
          CB73EB328E17CD73A8FB4C2D2F73F99E8BE5D5FC933F4028AFCBC97F6DBF8C12
          4BB97C4D146BFDC5D3ADB1FAC64D74BE18FF008280FC47D1E64FED5834AD760E
          37896DCC3211ECC84007EAA6B8239E615BB34D7CBFE09F5157C37CEA9C79A328
          49F65277FC6297E27E8F515E0BF05BF6C5F067C5CB9834B9CBF86FC41290A963
          7AE0C7337A472F018FB10A4F606BDEABDAA35A9D78F3D295D1F9E63B2EC5E595
          9D0C653709767FA3D9AF341451456C79C14554D5B56B2D0B4DB9D4351BA8ACAC
          6DA332CD713B0548D40C9249E95F17F8ABFE0A32D67E21BE8341F0AC37FA4452
          14B7BAB9B968DE651C6F2A17E5CF503AE319E6B8F118BA385B7B595AE7D06559
          0E639DB92C0D3E6E5DDDD25F7BB2BF91F6DD15F197C38FDBDF55F1CF8FBC3DE1
          E97C25676B1EA97D0DA34E976CC630EE17701B79C66BECDA787C552C5272A4EE
          919E6B92E3B24A91A58E872B92BAD53D3E4D8514515D67861451450014514500
          1451450014514500145145001451450014514500145145001451450014846696
          8A00FCE5FDBD7FE09E23C41FDA3F11FE16E9C1754F9AE356F0EDB27173DDA6B7
          51FF002D3BB463EF755F9B86FCBB962786468E45649149565618208EA08AFE97
          ABE24FDB5FFE09E1A67C6D179E32F00C56DA378EB064B9B4388EDB553DF77649
          8FF7FA31FBDD770868D232E8CFC7AA2B57C55E14D63C11E20BDD0F5FD36E749D
          5ECA4315C59DDC65248D87A83F983D08208E2B2AA4D028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A002BEC1FD877F6F0D4FF00
          679D4E0F0AF8AE59F54F8777327DDE5E5D2DD8F32443A9424E5A3FAB2F390DF1
          F51409AB9FD27F87BC43A678B343B2D6346BE8352D2EF6259EDAEED9C3C72A11
          90CA47515A35F891FB14FEDC3ACFECD3AE47A26B4D3EB1F0F6F25CDC5883BA4B
          162799A0CFE6C9D1BD8F35FB3FE10F1868DE3EF0D69FE20F0F6A306ADA35FC42
          6B6BBB66DC9229FE441C820F208208045689DCC9AB1B1581E39F02E8BF11FC33
          79A0EBF6497DA75CAE191B8646ECEA7AAB0EA08ADFA294A2A49C64AE9954EA4E
          8CD54A6DA92D535BA67E51FED0DFB3B6B5F023C45B250F7FE1DBA73F61D4C2F0
          DDFCB931F75C0EDD0F51DC0F23AFD9FF0017F83F48F1E7876F343D76CA3D434D
          BB4D924320FC883D4303C823906BF31FF68FFD9B357F813AEF9A9E66A3E17BB7
          22CF51DBCA9EBE54B8E0381DFA30191DC0F84CCB2C7866EAD2D61F97FC03FA6F
          8438C619C4560B1AD2AEB67D27E9FDEEEBAEEBB2F18A28A2BE7CFD5028A28A00
          28A28A0028A28A0028E9451401F68FEC97FB609B0365E0AF1DDEE6D78874ED66
          76FF0055D962998FF0F60E7A743C723EE60430041C83D08AFC48AFB0BF64BFDA
          FDBC366CFC17E38BB2FA41C4561AB4CD936BD84729FF009E7D837F0F43F2FDDF
          ACCB335B5A8621E9D1FE8CFC2F8CB827DA7366595C75DE505D7BB8F9F75D775A
          E8FEF6A29B1C8B2A2BA30746190CA7208F5A757D89F80051451401E21FB487EC
          83F0FF00F699D2F1E21B0363AFC51ECB4D7AC004BA87D158F491327EEB67A9C1
          52735F949FB40FEC01F14FE03C9757DFD96DE2BF0C444B2EB3A32190227ACD17
          DF8F8EA70547F78D7EE552119EBCD26AE529347F34041070783457EF8FC5BFD8
          BFE0FF00C68F3A6D7BC1D676FA9CB92754D287D92E777F7999301CFF00BE1ABE
          52F1E7FC11D345B86925F067C40BDB11D56DB5BB34B807DBCC8CA63FEF835166
          5F323F2EE8AFB73C45FF000491F8C3A5B3369BAB7863598B3F288EF258A4FC43
          C400FF00BE8D72775FF04C0F8FB6E711F8774EB9F78B56807FE84C295995747C
          9F457D6F67FF0004B7F8F3724799A3E936B9FF009EBAA4471FF7CE6BBDF0D7FC
          11FF00E24DF146D73C5DE1BD2636EA2D4CF75228F7051067FE054ECC2E8F82EA
          EE8BA1EA3E24D4EDF4DD26C2E753D42E1B64369670B4B2C8DE8AAA0927E95FAC
          5F0FFF00E0911F0DF417866F15F8975AF14CC982D0C1B2C6DDFD4151B9F1F471
          5F5CFC35F821E02F83D622D7C1BE14D33405DBB5A5B58079D20FF6E53977FF00
          8131A7CA4B923F337F66DFF825678AFC67736BACFC5299BC27A17127F64DBBAB
          6A1703D18F2B083EF96EDB475AFD41F86DF0C3C2FF0008BC2B6DE1CF08E8D6DA
          26916FCAC16EBCBB7777639676381966249C75AEA68AA4AC66DB614514531051
          45140057CE5FF050FF00F9339F88BFF5C6D7FF004B20AFA36B94F8A5F0CF43F8
          C3E04D57C21E248659F45D4D516E2386531B90B22BAE18723E641401FCE5515F
          B53FF0EB8F80BFF406D5BFF0692FF8D1FF000EB8F80BFF00406D5BFF000692FF
          008D67666BCC8FC56A2BF6A7FE1D71F017FE80DAB7FE0D25FF001A3FE1D71F01
          7FE80DAB7FE0D25FF1A2CC3991F8AD5E97FB327FC9C87C2AFF00B1AB4BFF00D2
          B8ABF57BFE1D71F017FE80DAB7FE0D25FF001AD7F087FC1387E0A781FC59A2F8
          8F4AD27538F53D22F61BFB57935291D56589C3A12A4F23728E29D987323EA0AF
          C7AFF82B6F88FF00B57F692D2B4D46CC7A5E81046CBE923CB2C84FFDF2C9F957
          EC2D7CF5F177F612F851F1BFC777DE2FF1569FA8DD6B378B1A4AF0DFC9126110
          2280A381C28FC7354F5222ECCFC24A2BF6A7FE1D71F017FE80DAB7FE0D25FF00
          1A3FE1D71F017FE80DAB7FE0D25FF1A8B32F991F8AD457ED4FFC3AE3E02FFD01
          B56FFC1A4BFE347FC3AE3E02FF00D01B56FF00C1A4BFE345987323F15ABF757F
          E09E9A47F62FEC7BF0EE12B86960B8B927D7CCBA99C7E8C2B93FF875C7C05FFA
          036ADFF83497FC6BE97F00F81F49F869E0CD1FC2FA142F0691A55BADADB47239
          7608BD32C7927DEA92B132773A0A28A2A880A28A2800EB5F921FF051DFD8B6FF
          00E1F78B351F89DE0ED35A7F07EA721B8D52DED973FD9B72C7E77DA3A44E4E73
          D15891C02B5FADF515CDB437B6F2DBDC4493C12A9492291432BA9182083C1047
          6A4D5C69D8FE6928AFDA0F8B9FF04BDF841F122F2E750D1E2BEF03EA3312E468
          EEA6D4B1EFE4382147B21415E327FE08D165F6BDC3E2ACE2DBFE799D0977FF00
          DF5F68C7E951666BCC8FCC5AFB4FFE09E3FB195F7C63F1A5978EBC57A6BC5E02
          D265F3A15B84C0D52E14FCA8A0FDE895865CF438D9CE5B6FD8BF0A3FE0965F08
          7C01776F7FAE9D47C717D130711EA7208ED323A7EE500DC3D9D981F4AFB02C2C
          2DB4AB282CECADE2B4B481047141020448D40C05551C0007614D225CBB138181
          814B45156661451450015E49FB5BE91FDB9FB31FC50B5DBB88F0F5ECE07A98E2
          6907EAB5EB759DE23D02CFC55E1FD4F45D46332E9FA8DACB67708A705A3914AB
          0CF6E09A00FE6C28AFDA9FF875C7C05FFA036ADFF83497FC68FF00875C7C05FF
          00A036ADFF0083497FC6B3B335E647E2B515FB53FF000EB8F80BFF00406D5BFF
          000692FF008D1FF0EB8F80BFF406D5BFF0692FF8D1661CC8FC56AFB03FE0959E
          23FEC4FDABAD2CB76DFED7D22F2CB1FDEDA167C7FE40FD2BEE9FF875C7C05FFA
          036ADFF83497FC6BAAF85DFB027C22F83DE3BD2BC5FE1AD3752B6D6F4C676B79
          65D4249146F468DB2A78395761F8D349839268EDBF6B1FF9364F8A7FF62D5FFF
          00E887AFE7DABFA46F1AF8434EF1FF0084359F0D6B11BCBA56AD692D95D246E5
          19A2914AB00C390704F35F317FC3AE3E02FF00D01B56FF00C1A4BFE34DAB9317
          63F15A8AFDA9FF00875C7C05FF00A036ADFF0083497FC68FF875C7C05FFA036A
          DFF83497FC6A6CCAE647E2B515FB53FF000EB8F80BFF00406D5BFF000692FF00
          8D1FF0EB8F80BFF406D5BFF0692FF8D1661CC8FC77F875FF002503C33FF613B6
          FF00D1AB5FD1EA7DC5FA57CA9A57FC132BE0668DA9DA5FDB68FAA2DC5ACC93C4
          5B539480CA411C67D457D580600154958893B8B451455121451450015F9A1FF0
          59BFB9F08FEBAAFF00ED9D7E97D7927C7BFD977C07FB498D0C78DECEEEEFFB1B
          CEFB27D96E9A0DBE6ECDF9DBD7FD527D293D50D3B33F9FAA2BF6A7FE1D71F017
          FE80DAB7FE0D25FF001A3FE1D71F017FE80DAB7FE0D25FF1A8B334E647E2B515
          FB53FF000EB8F80BFF00406D5BFF000692FF008D1FF0EB8F80BFF406D5BFF069
          2FF8D1661CC8FC56AFBDBFE08F7FF25BFC65FF0062F9FF00D2886BEB3FF875C7
          C05FFA036ADFF83497FC6BD2BE057EC7BF0DFF00674F10DFEB5E0BB0BDB4BFBD
          B5FB1CCD7378F3298F7ABE006E872A39A693139268F6DA28A2ACCC28A28A002B
          F163FE0A95FF002769AAFF00D832CFFF0045D7ED3D7807C63FD873E157C76F1B
          4DE2BF1669D7F73AC4D0C703C96F7CF12ED4185F9471D293D4A8BB33F07A8AFD
          A9FF00875C7C05FF00A036ADFF0083497FC68FF875C7C05FFA036ADFF83497FC
          6A2CCBE647E2B515FB53FF000EB8F80BFF00406D5BFF000692FF008D1FF0EB8F
          80BFF406D5BFF0692FF8D1661CC8FC56AFD64FF823CFFC91AF1B7FD8747FE93C
          75E8BFF0EB8F80BFF406D5BFF0692FF8D7B5FC0AFD9E3C1BFB39E83A868FE0BB
          5B9B4B2BEB9FB5CEB7372D31326D0B905BA0C28E29A56139268F4CA28A2ACCC2
          8A28A0028A28A0028A28A0028A28A0028A28A00F38F8ADFB3A7C37F8DD06CF19
          F8474ED6660BB16F190C57483D166421C0F6DD8AF8D7E287FC11FBC39A9CB2DD
          780BC6779A231CB0B0D621175167D1645DACA3EA1CD7E88D14AC34DA3F137C7F
          FF0004C8F8E9E09691ECF44B1F15DAA7FCB6D12F558E3FEB9CBB1C9F60A6BC17
          C5DF053E20780779F11F82B5FD1113ACB7DA6CD147F50C57047B835FD1652150
          7A807EB4B94AE767F342548EA08A4AFE8DB5EF851E09F14EEFEDAF07E83ABEEF
          BDF6ED3619B3F5DCA6BCFB55FD8B3E06EB2ECD71F0C7C3F196EBF65B6FB38FC0
          465714B947CE7E05515FB97A87FC1393F67AD44966F87EB039FE2B7D52F13F41
          363F4AC99BFE098DFB3FC9F77C2F7B17FB9AB5CFF5734B958F991F8991FF00AC
          5FA8AFE93F41FF00901E9DFF005EF1FF00E822BE593FF04BAF80BBB2345D557D
          86AB2FF8D7D616D6E9696D141182238D02283E806055256264EE4B4514551014
          514500145145001599E22F0CE91E2FD227D2F5CD2ECF58D3671B65B3BE816689
          C7BAB020D69D1401F1CFC57FF825AFC1FF001F79D73E1F8EFBC0DA8BE486D365
          F36D8B7AB4326703D919057C9BF107FE091DF143C3DE6CBE16D7744F165BAE76
          C4EED6572DFF00017CA0FF00BF95FAF1452B22949A3F9FDF187EC87F19FC0864
          FED7F86DE2058E3FBF35A5A35DC4BEE5E1DCB8F7CD794DEE9D77A6DCBDBDDDAC
          D6B70870D14D194653EE0F22BFA57EB59BAC786747F10C5E56A9A5596A51E31B
          2EEDD251F930353CA5739FCD9515FD05EBBFB2A7C1CF1192D7FF000CBC2CF21E
          B245A543139FAB22827F3AE3B51FF827EFECFF00AA67CEF8716499FF009F7BBB
          987FF409451CA3E747E12D15FB753FFC1333F67C949DBE0FBA873D9357BB38FC
          E4354A5FF825EFC0390FCBA0EA71FF00BBAACDFD49A5CAC3991E77FF00047BFF
          009221E31FFB184FFE93C35F7BD79AFC0BFD9EFC1DFB3A787AFF0044F05DADCD
          A585EDD7DB265B9B86998C9B15320B741851C57A555A336EEC28A28A620A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800AF98BFE0A13FF00243AC3FEC3507FE8A9ABE9
          DAF98BFE0A13FF00243AC3FEC3507FE8A9ABCECC7FDD2A7A1F57C29FF23CC27F
          8D1F9C9451457E667F6405145140051451400A9F7D7EB5FB5BA57FC832D3FEB8
          A7F215F8A49F7D7EB5FB5BA57FC832D3FEB8A7F215F5BC3FBD5F97EA7E11E297
          C383FF00B7FF00F6C2D514515F607E06145159DE22FF00917F53FF00AF597FF4
          0349BB2B9518F34947B977ED117FCF44FF00BE851F688BFE7A27FDF42BF1359D
          B71F98F5F5A4DEDFDE3F9D7C8FFAC1FF004EBF1FF807EF1FF10B57FD06FF00E5
          3FFEDCFDB3FB445FF3D13FEFA147DA22FF009E89FF007D0AFC4CDEDFDE3F9D1B
          DBFBC7F3A3FD60FF00A75F8FFC00FF00885ABFE837FF0029FF00F6E7ED9FDA22
          FF009E89FF007D0A3ED117FCF44FFBE857E266F6FEF1FCE8DEDFDE3F9D1FEB07
          FD3AFC7FE007FC42D5FF0041BFF94FFF00B73F647C79F0F3C39F147C3F2E8FE2
          2D3A1D4EC9F952DF7E26FEF238E5587A8FE55F9E5FB44FEC85AEFC1E79F58D18
          CDAEF84F258DCAAE66B41E9328EDFED8E3D42F19FAABF60D24FECFF69939FF00
          8985CFFE842BE8696249E368E445923705595864107A822BD5AB85A599D08D59
          2B49ABDFB7F99F1183CEF1DC1D98D5C1D29FB4A70934E2F44ECF75BF2BF4F9DC
          FC4AA2BEAEFDB5FF0066DD37E1B4B6FE32F0CC1F65D1EFEE0C1776083F776D31
          0595A31D91B0DF2F4520638200F946BE1713879E16A3A53DD1FD3194E6B87CE7
          070C6619FBB2E8F74D6E9FA7FC10A28A2B98F6028A28A002BF48FF00600D6DB5
          4F814F68CD9FECED527B751E8ACA92FF00391ABF372BEF5FF82705E17F0778C2
          D33C457D0CB8FF007A323FF64AF7326972E2D2EE9FF99F9AF8854954C8A727F6
          6517F8DBF53EC3A28A2BF413F9582B88F8E433F05BC7C07FD002FF00FF0049DE
          BB7AE37E332799F083C70BFDED0EF47FE407ACAB7F0E5E8CEEC03B62E8BFEF47
          F347E3CD14515F939FDCA14514500145145002AFDE1F5AFDA5F0D7FC8B9A57FD
          7AC5FF00A00AFC5A5FBC3EB5FB4BE1AFF91734AFFAF58BFF004015F59907C553
          E5FA9F8578A3FC3C27ACFF00F6D34ABF1FFE3A7FC96BF1F7FD87AFBFF4A1EBF6
          02BF1FFE3A7FC96BF1F7FD87AFBFF4A1EBA33FFE143D4F2FC30FF7CC4FF857E6
          70F451457C59FD1214514500145145007E9E7EC38BB7F674D08FADC5D1FF00C8
          CF5EF6481D4E2BC2FF0062584C7FB37F8618FF00CB492ED87FE04C83FA57CF9F
          F0509F16EB7A77C46D1B48B4D62FAD74A9B474964B286E1D2191CCD302CC80E0
          9C00327D2BF43589583C053AAD5F45F91FCA13C9E59F713E2B0509F25E751DED
          7D9BE9A1F4FF00C50FDA87E1F7C2A8664D435A8B51D4D01DBA669844F316F46C
          1DA9FF000222BE0BF8F7FB54F89FE37CAD627FE24BE1A57CC7A5DBB93E660F0D
          33F1BCFB6001E99E6BC509CD15F298BCD2BE29727C31ECBF567EDF91705E5B92
          4957FE2555F6A5D3D16CBD757E615DAFC10FF92CFE03FF00B0F58FFE94257155
          DAFC10FF0092CFE03FFB0F58FF00E942579947F891F547D8E3FF00DCEB7F865F
          933F60E8A28AFD60FE1B3CC7F694F1F7FC2B8F82BE27D5A393CBBC7B63696A41
          C379D2FC8A47BAEE2DFF0001AFC952726BED9FF828CF8FB749E18F0641270A1B
          54BA407BF31C5FFB57F315F1357C06755FDAE27916D156F9F53FA8FC3CCBBEA7
          947D624BDEAADBF92D17EAFE61450CA558860411C107B515E09FA81F457EC17F
          F27016BFF60FB9FE42BF4BABF347F60BFF009380B5FF00B07DCFF215FA5D5F7B
          91FF00BABF57FA1FCBFE247FC8E97F823F9C8F15FDAC7E34CBF063E18CB71A73
          AAEBFAA39B3B1279F28904BCB8EFB474FF006997B57E5BDE5E4FA8DDCD757534
          971733399259A562CEEC4E4B1279249EF5F597FC146B5F7B9F887E18D1B7930D
          9E98D7417B06965653FA44B5F23D7CEE715E55712E17D23A7F99FABF016594B0
          593C31097BF56F26FCAED25E96D7D5B0AD697C21AEDBE869ACCBA2EA11E8EE40
          5D41ED5C40D93818931B4FE759D6B09B8BA8621D5DC2FE66BF5D7E28F86AC8FC
          0EF13E8A90A8B38B419E08A3006102404263E9818FA56381C0FD723525CD6E55
          FE7FE47A3C49C49FD81570B4D53E6F6B269EB6B256BFCF53F216B4FC35E25D4F
          C21AED96B1A3DE4961A959C82586788E0AB0FE60F420F04120D661EB457969B4
          EE8FB59C23522E13574F468FD7CF81FF00146DBE30FC35D23C4B0A88A7993CBB
          B817A453AF0EA3DB3C8F622B63E23F8E2CFE1B78175AF135F8DD6FA6DBB4DE5E
          70647E8880FAB3155FC6BE53FF00826F788659B48F1A686F2130DBCD6F791464
          F00BABA39FFC8695D97FC141F5F7D33E0B5969F1B953A96AB147228FE28D11DC
          FF00E3CA95FA243192780FACBDEDF8EDF99FC9F89C829C38A3FB223F039AFF00
          C05DA56F92763E07F881E3DD67E25F8AEFBC41AE5D35D5F5D396E49DB12E7E58
          D076551C015CED1457E77293937293BB67F5752A50A308D2A6AD14AC92D9235B
          49F086BBAFD9DCDDE99A2EA1A8DA5B733CF696AF2A45C67E665040E3D6B27A57
          EA7FEC77A3C1A4FECEDE13114615AE639AE656C72ECD339C9FC303E8057E6FFC
          62D322D17E2D78D2C20411C16DACDE451A0180104CE147E58AF531581FAB50A7
          579AFCDF86973E3324E24FED7CC71781F67CAA8BB277BDECDA77EDB1C8A3B46C
          19495607208EA0D7E95FEC57F1CEE3E2AF80E7D1F59B86B8F10E85B2392790E5
          AE206CF96E4F76182A4FB293CB57E69D7D0DFB08F8865D1BF680D3EC9642B16A
          B67716AEB9E1B6A1947EB15565788950C4C52DA5A3F999F1AE574B31C9EACE4B
          DFA49CE2FB5B57F26AFF0083E87E989214649C0AF22F8A3FB547C3DF85904C97
          9ACC7AAEA880EDD374B613CA5BD1883B53FE0441F635F2D7FC1413C5BADD97C5
          3B0D1ADF57BE834893478A57B18AE1D607732CC0B14070490A0648ED5F256735
          EE637389D1A92A34A3AAEAFF00C8FCD7873802866186A58FC6567CB357E58AB7
          DF277FC17CCF65F8F3FB50F8A3E38DC1B598FF0063F87237DD16956EE48623A3
          4ADC6F6FC001D8679AF1AA28AF91AB5675A6E751DD9FBC60B0386CBA8470F848
          2841745FD6AFCDEA7A07ECFBFF0025C7C07FF61AB5FF00D1AB5FAF15F90FFB3E
          FF00C971F01FFD86AD7FF46AD7EBC57D8643FC19FAFE87E05E27FF00BF61FF00
          C0FF0030A28A2BEA0FC5C28A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A00F0CFDA6BF641F037ED3
          DA204D6ED8E99E22B78CA596BF6683ED10F70AE3A491E7F81BD4ED2A4E6BF1DB
          F68CFD947C79FB346BE6D7C49A79B9D1E572B67AED9A96B4B91D86EFE07C7546
          C1E0E32393FBF959BE22F0DE95E2FD16EF48D6F4EB5D5B4BBB431CF677912CB1
          4AA7B32918349AB94A563F9B1A2BF4C7F69AFF0082511792F35FF83B74AA0E64
          7F0BEA13607D2DE763F92C87D7E7E82BF39BC5BE0ED73C05AF5D68BE23D26F34
          5D5AD9B6CB677D0B4522FBE0F63D8F43DAB36AC6A9A663D145140C28A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A002BE94FD8DFF6D1F107
          ECBDE2516973E76B1E04BE941BFD23765A22700CF06785900EA380E060E0E197
          E6BA280DCFE8FBC01F103C3FF147C25A7789BC31A9C3AB68D7F1F990DCC278F7
          561D5581C82A704104115D157E0F7EC91FB5FF00897F65BF16F996E64D57C237
          D20FED3D119F0AE3A79B16784940EFD180C1EC47EDAFC2DF8A5E1AF8CBE0AD3F
          C55E14D4A3D4F48BC5CABAF0F1B8FBD1C8BD55D7A153FC8835A277316AC75959
          7E27F0C697E32D0AF346D6ACA2D434DBB431CD6F30C861FD083C823904022B52
          8A1A52566384E54E4A70766B54D743F2E7F697FD98F54F81DACB5ED989751F08
          DD498B6BD232D013D22971D1BD1BA37B1C81E1B5FB51AF681A778A347BBD2B56
          B38AFF004EBB8CC535BCCBB95D4F63FE3DBAD7E6AFED3DFB2DEA3F053547D5B4
          A59750F075CC9FBAB82373DA313C472FF46EFD0F3D7E1B33CADE1DBAD457BBD5
          76FF00807F4A707F19C73451C0660ED596CFA4FF00FB6FCFA763C068A28AF9C3
          F5C0A28A2800A28A2800A28A2800A28A2803EB3FD93BF6BC93C10F69E0FF001A
          5D34BE1E244765A94A496B1F4473DE2F43FC3F4E9FA0304F1DD431CD0C8B2C52
          28647439560790411D457E25D7D4BFB287ED6F3FC379ADBC29E2EB892E3C2CEC
          12DAEDB2CFA793DBD4C5EDD57A8E38AFA9CB334F676A15DE9D1F6F5F2FC8FC4F
          8CB82962B9B31CB23EFEF282FB5E71F3EEBAF4D77FD13A2A1B4BB82FED61B9B6
          9A3B8B7990491CB130647523208238208EF5357DA1FCF2D34ECC28A28A041451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450015F317FC1427FE487587FD86A0FF00D15357D3B5F317
          FC1427FE487587FD86A0FF00D153579D98FF00BA54F43EAF853FE47984FF001A
          3F3928A28AFCCCFEC80A28A2800A28A280153EFAFD6BF6B74AFF009065A7FD71
          4FE42BF1493EFAFD6BF6B74AFF009065A7FD714FE42BEB787F7ABF2FD4FC23C5
          2F8707FF006FFF00ED85AA28A2BEC0FC0C2A8EBB199744D410756B7907FE3A6A
          F5477082582443D19483F9527AA2E0F96499F898FF0078FD6929D2A9495D4F50
          48A6D7E467F77A0A28A281851451401FA5DFB067FC9BFDA7FD842E7FF4215F45
          57CE3FB03BEEF80710FEEEA5703FF413FD6BE8EAFD3B01FEEB4FD11FC65C4EAD
          9D62FF00C72FCCF1BFDAFF00444D73F678F172326E7B7863BA43DD4A4A8C4FE4
          08FC6BF2AEBF5DFF006838BCEF81BE3C5C671A2DD37E5131FE95F9115F2F9F46
          D5E12F2FD4FDABC32A8E59757A6F653BFDF15FE41451457CC9FB185145140057
          DCFF00F04DACFF0064F8EFFBBE75A63EBB65FF00EB57C315F787FC137A2DBE17
          F1A4BFDEBCB75FC91BFC6BD9C9FF00DF21F3FC99F9F71EBB70FD7F58FF00E948
          FB228A28AFD10FE4D0AE67E27DB7DB3E1B78AEDC759749BA4FCE1615D3550D7E
          CCEA1A16A36A064CF6D24607AE548FEB513578B46F879FB3AD09F669FE27E2B1
          EA68A5718761EF495F929FDD6145145030A28A280157EF0FAD7ED2F86BFE45CD
          2BFEBD62FF00D0057E2D2FDE1F5AFDA3F0BB6FF0D692DEB6911FFC7057D6641F
          154F97EA7E15E28FF0F09EB3FF00DB4D4AFC7FF8E9FF0025AFC7DFF61EBEFF00
          D287AFD80AFC7EF8E673F1ABC7C47FD07AFBFF004A1EBA33FF00E143D4F2FC30
          FF007CC4FF00857E6711451457C59FD1214514500145145007EA9FEC7B6FF66F
          D9C7C1A98C6629DFFEFAB895BFAD57F8E3FB29F877E3B7896D35BD5B55D4EC2E
          ADAD16CD12CCC7B0A8777C90CA4E72E7BF615D27ECDB61FD9DF01FC0B1631BB4
          A866C7FBEBBFFF0066AF49AFD3A9D0855C3429D457565F91FC678CCCB1382CE7
          138BC24DC64E73D579C99F18788FFE09C3A73584CDA0F8BEE52F55498E3D42DD
          5A376EC0B210547BE0FD0D7C4FE24F0F5F784FC41A8E8DA945E45FD84EF6D3C7
          9CE1D490707B8E3AD7ED3D7E507ED5D6EB6DFB42F8D514601BC0FF008B468C7F
          9D7CD67181A387A71A94A36D6C7EC1C05C4798E6B8AAB85C754E74A3CC9B4935
          AA5D12EFD4F26AED7E087FC967F01FFD87AC7FF4A12B8AAED7E087FC967F01FF
          00D87AC7FF004A12BE6E8FF123EA8FD771FF00EE75BFC32FC99FB07484E06696
          BCD7F68DF1F7FC2B7F831E27D6524F2EEFECC6DAD483CF9D2FC8847D0B6EFA29
          AFD52A4D52839CB64AE7F12E130D3C66229E1A9FC53692F56EC7E6CFED15E3EF
          F8593F197C4FAD249E65A1BA36D6A41E3C98BE4423EA1777D58D50F81BE0FF00
          F84F7E2E78534329E643737D1B4EB8CE6143BE4FFC715AB862726BEAAFF827A7
          83BFB5FE26EB5E20923DD0E8FA798D1B1F76598E01FF00BE1641F8D7E6D878BC
          5E2E3CDF69DDFE6CFEBFCD6AC322C8EA3A5A2A70E58FADB963F8D8F98B5C18D6
          AFC7FD3C49FF00A11AA55775CFF90D6A1FF5F127FE846A95703DD9F4D4FE05E8
          7D15FB05FF00C9C05AFF00D83EE7F90AFD2EAFCD1FD82FFE4E02D7FEC1F73FC8
          57E9757DE647FEEAFD5FE87F31F891FF0023A5FE08FE723F35FF006FB9CCBF1E
          9949C88B4CB741EDCB9FEB5F37D7D13FB79FFC9C05DFFD83EDBFF4135F3B57C8
          E3FF00DEAA7AB3F79E1856C9709FE08FE45ED079D734EFFAF88FFF004215FB0B
          F11B9F873E26FF00B055CFFE8A6AFC7AD07FE439A77FD7C47FFA10AFD85F88DF
          F24E7C4DFF0060AB9FFD14D5EEE47FC3ADF2FD4FCCBC48FF007ACBFD65F9C0FC
          6C3D4D141EA68AF933F743EC1FF82704DB7C69E2F8BFBD61137E527FF5EBB1FF
          008290CE57C29E0C873F2BDECEE47B8451FF00B3570DFF0004E4FF009287E29F
          FB05AFFE8D5AECBFE0A49FF201F03FFD7CDD7FE831D7D6D37FF08F2FEBED1F84
          E2A2BFD7FA7E8BFF004DB3E14A28A2BE48FDD8FD63FD967FE4DF7C13FF005E23
          FF00426AFCDBFDA07FE4B8F8F3FEC3577FFA35ABF493F659FF00937DF04FFD78
          8FFD09ABF36FF681FF0092E3E3CFFB0D5DFF00E8D6AFACCD7FDCE87CBF23F0BE
          08FF00928331F597FE96CE02BD7FF6479BC8FDA2BC16DEB7122FE70C83FAD790
          57ABFECA9FF2709E09FF00AFD3FF00A0357CE6174AF4FD57E67EB79D2BE578A5
          FF004EE7FF00A4B3EF0F8DBFB267873E3978AA0D7F55D5B53B0BB86D12CD63B3
          31F965559D8121949CE5CF7EC2BC7BC4FF00F04E1B1FECE99FC3DE2EB817CAA4
          C716A36EAD1BB760593057EB83F4AFB4A8AFD0EAE5F85ACDCA70D5FA9FCA582E
          2BCE72FA70A587AED423B2B26ADDB547E2A6B9A2DE78735ABFD2B5084DBDF58C
          EF6D3C47AA488C5587E60D52AF4DFDA6ADD6DBE3E78E114601D4A47FC5B0C7F5
          35E655F9C5587B3A9282E8DA3FAE7055DE2B0B4ABBDE714FEF499E81FB3EFF00
          C971F01FFD86AD7FF46AD7EBC57E43FECFBFF25C7C07FF0061AB5FFD1AB5FAF1
          5F6190FF00067EBFA1F80F89FF00EFD87FF03FCC28A28AFA83F170A28A2800A2
          8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
          8A2800A28A2800A28A2800AE03E2E7C07F027C74D14E99E35F0E5A6B31AA910D
          C3AECB8B727BC72AE1D3E80E0F706BBFA2803F29FE3CFF00C1253C49A03DCEA7
          F0B7584F11D80CBAE8DAA3AC37883FBA92F11C9F8ECFC6BE15F19F80FC47F0EB
          5B9747F13E897FA0EA717DEB6BF81A27C7A8C8E41EC4707B57F4855CEF8DFE1D
          785FE2568EFA5F8AB40D3BC41A7B67F71A85BACA14FAAE47CA7DC60D4B896A5D
          CFE7068AFD70F8BBFF000493F87DE2A79EF3C0DADDFF00832EDF2CB6738FB6D9
          E7D0062245FAEF6C7A57C69F143FE09B1F1BFE1C3CD2DAF87E2F17E9E9922EB4
          0984CC476FDCB6D933F4523DEA6CCB524CF96A8AD2D7FC33ABF8575192C35AD2
          AF748BE8FEFDB5F5BBC322FD558022B369141451450014514500145145001451
          450014514004F419A0028AF46F873FB39FC4CF8B52C4BE13F04EB1ABC327DDBB
          4B631DB7E333E231F8B57D71F0AFFE090FE36D71A0B9F1E789F4EF0CDA9C33D9
          E9CA6F2EB1DD49F96353EE0BFD28B09B48F807AD7DBFFF0004EBF0C7ED03E18F
          1B5BEB3E0AF0F4EDE06BF741AA0D71DAD74FBA8BFBF1B10499179C3C6AD8E841
          048AFBE3E0F7EC0FF067E0DF917167E188FC41ABC582353F1011772EE1D0AA10
          2343EEA80FBD7D10AAA8A1540551C00074AA5121C8052D1455998553D5F48B2D
          7F4CB9D3B51B58AF6C6E63314D6F328649148C1041AB94526AFA32A32716A517
          668FCD2FDA97F653BDF83B7D2EBDA0472DF783A77EBCB4960C4F0921EEB9E15F
          F03CE0B7CE95FB5FA8E9D6BABD85C595EDBC577677086296099032488460A907
          8208AFCE8FDAABF64DBAF853753F897C310C977E1099F324432CFA7B13F75BB9
          8F3D1BB743D89F89CCF2BF637AD417BBD576FF0081F91FD1BC1DC68B1EA397E6
          52B55DA327F6BC9FF7BF3F5DFE67A28A2BE64FD9028A28A0028A28A0028A28A0
          028A28A00FA63F655FDACAEBE14DD41E1AF13CD25DF84267C4729CB49A7B13F7
          97B98F3D57B751CE41FD17D3B51B5D5EC2DEF6CAE22BBB3B8412C53C2E192442
          321811C10457E2857D17FB2D7ED597BF07AFE2D075F925BEF074EFD39692C189
          E5E31DD73CB27E239C86FA6CB334F636A35DFBBD1F6FF81F91F8DF18F05AC7A9
          66196C6D5779457DAF35FDEFCFD77FD2DA2A9E91ABD96BFA65B6A3A75D457B63
          7318961B88583248A46410455CAFB64EFAA3F9CA51716E32566828A28A648514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          514005145140057CAFFF000504FDA9AF3F66EF8596B0F86AF63B5F1BEBB3F93A
          7BB46929B7890832CE51C153805500208CBE79DA6BEA2BCBC834FB49EEAE6548
          2DA04692596460AA8A064B127A00075AFC21FDA8BE2F6B1FB5B7ED1D7977A25B
          DCEA36F35C2E91E1ED3E2525DA00C563C2FF007A4625C8EC5F1D0526CA8ABB3D
          33E127ED99FB567C6BF1F695E11F0C78D8DDEA97F26D04E8D60238507DF9646F
          B3FCA8A3927F0192403FAFBE0BD2755D0BC2BA6586BBADCBE24D6208156EF559
          A08E06B997F89BCB8D555467A0038006493927C1FF00626FD9134DFD983C0224
          BD486F3C73AB46AFAADFA8DC221D45BC47FB8A7A9FE26E4F0140FA4E840DAE81
          4514532428A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A002BE62FF8284FFC90
          EB0FFB0D41FF00A2A6AFA76BE62FF8284FFC90EB0FFB0D41FF00A2A6AF3B31FF
          0074A9E87D5F0A7FC8F309FE347E72514515F999FD9014514500145145002A7D
          F5FAD7ED6E95FF0020CB4FFAE29FC857E2927DF5FAD7ED6E95FF0020CB4FFAE2
          9FC857D6F0FEF57E5FA9F8478A5F0E0FFEDFFF00DB0B5451457D81F8185230CA
          91ED4B45007E3178E74DFEC6F1AEBF618DBF65D427831E9B6461FD2B12BD2FF6
          95D15B40F8F3E38B561B4BEA72DC81ED29F347E8E2BCD2BF27AD1E4A928F66CF
          EE5C056FAC6129565F6A317F7A4C28A28AC8EE0A28A2803F45BFE09E57AB71F0
          57548377CF06B530DBE80C3091FAE6BEA2AF877FE09C7E32822B9F16F85A6955
          679845A85BA13CB05CA49F9663FD6BEE2AFD232B9A9E120D74D3EE3F90B8CF0F
          2C3E7D89525F13525F3499E7BFB42DC2DB7C0CF1DBB1DA0E8D7499F768CA8FE7
          5F9135FA79FB6E78C60F0BFC03D5ED1A555BBD6248AC6042796CB877E3D36237
          E62BF30EBE6F3D9A75E315D11FAF78674250CB2AD592D253D3E497EA1451457C
          D9FAF85145140057E847FC13A74DF27E157886F88C1B8D61A21EE1218CFF0037
          35F9EF5FA6FF00B0C68CDA5FECF5A4CECBB4DFDD5CDC8F523CC3183FF90EBDEC
          923CD8BBF64FFC8FCBFC45ADECF24E4FE69C57E6FF0043E81A28A2BEFCFE5C0A
          4619523DA968A00FC62F1CE99FD8BE35D7F4FDBB7EC97F3C18F4DB232FF4AC4A
          F58FDAB3C3FF00F08DFED05E33B60BB566BCFB60F43E722CA4FE6E6BC9EBF28A
          D0F675650ECDA3FB8F2EAEB1583A35D7DA8C5FDE930A28A2B13D00A28A28005E
          A2BF66BC03722F3C0BE1DB81D25D3ADDFF0038D4D7E32D7EB7FECDFE208FC4DF
          02BC11791BEFDBA6456CE7FDB88794DFAA1AFA9C8256A9523E4BFAFC4FC4FC4F
          A4DE130D57A2935F7ABFE87A457E3BFC62B8177F16FC6D3AF2B26B77AE3E8677
          35FB03A8DEC3A6585CDDDCC822B7B78DA591CF45551927F215F8BBAEEA4DACEB
          7A86A0FF007EEAE249DBEACC5BFAD7467F25CB4E3EBFA1E5785D49BAD8AABD12
          8AFBDB7FA1468A28AF8E3FA0428A28A002851920515D47C2EF0C378D3E23F867
          420A596FF508207C7642E379FC1727F0AA8C5CE4A2BA98D6AB1A14E5567B4536
          FD16A7EB87C3DD20F87FC05E1BD2C8DA6CB4DB6B623D3644ABFD2BA0A403000F
          4A5AFD662B95248FE17AB51D5A92A92DDB6FEF0AFCA8FDAF063F68CF19FF00D7
          78BFF44475FAAF5F951FB5EFFC9C678CFF00EBBC5FFA223AF9DCFBFDDE3FE2FD
          19FAD7865FF235ADFF005EDFFE9513C7ABB5F821FF00259FC07FF61EB1FF00D2
          84AE2ABB5F821FF259FC07FF0061EB1FFD284AF8BA3FC48FAA3FA171FF00EE75
          BFC32FC99FB075F127FC1467C7D85F0C7832093AEED52E901FAC717FED5FD2BE
          DA2702BF253F691F1F7FC2C8F8D1E27D5D24F32CD6E4DADA90723C98BE4523D9
          B696FF00811AFB9CEABFB2C3722DE4EDF2EA7F367879977D7337FAC497BB4937
          F37A2FD5FC8F33AFD1CFD80FC1DFD83F05AE359923DB3EB77D24AAD8EB147FBB
          51FF007D2C87F1AFCE48D1A4754505998E0003249AFD8BF859E125F01FC34F0E
          680142BD869F1432E3BC9B46F3F8B163F8D78B9152E6AF2A8FECAFCFFA67E89E
          25637D8E5B4B089EB525F8475FCDA3F2035CFF0090D6A1FF005F127FE846A955
          DD73FE435A87FD7C49FF00A11AA55F38F767EB54FE05E87D15FB05FF00C9C05A
          FF00D83EE7F90AFD2EAFCD1FD82FFE4E02D7FEC1F73FC857E9757DE647FEEAFD
          5FE87F31F891FF0023A5FE08FE723F343F6F3FF9380BBFFB07DB7FE826BE76AF
          A27F6F3FF9380BBFFB07DB7FE826BE76AF90C7FF00BD54F567EF5C33FF00225C
          27F823F917B41FF90E69DFF5F11FFE842BF617E237FC939F137FD82AE7FF0045
          357E3D683FF21CD3BFEBE23FFD0857EC2FC46FF9273E26FF00B055CFFE8A6AF7
          B23FE1D6F97EA7E63E247FBD65FEB2FCE07E361EA68A0F53457C99FBA1F5CFFC
          1393FE4A278A7FEC16BFFA356BB2FF0082927FC807C0FF00F5F375FF00A0C75C
          6FFC1393FE4A278A7FEC16BFFA356BB2FF0082927FC807C0FF00F5F375FF00A0
          C75F594FFE44F2FEBED1F85E27FE4BFA5E8BFF004DB3E14A28A2BE4CFDD0FD63
          FD967FE4DF7C13FF005E23FF00426AFCDBFDA07FE4B8F8F3FEC3577FFA35ABF4
          93F659FF00937DF04FFD788FFD09ABF36FF681FF0092E3E3CFFB0D5DFF00E8D6
          AFACCD7FDCE87CBF23F0BE08FF00928331F597FE96CE02BD5FF654FF009384F0
          4FFD7E9FFD01ABCA2BD5FF00654FF9384F04FF00D7E9FF00D01ABE730DFC7A7E
          ABF33F5CCE7FE45989FF00AF73FF00D259FAC3451457EA87F121F93BFB540C7E
          D07E36FF00AFEFFD916BCA6BD5BF6A9FF9383F1B7FD7EFFEC8B5E535F95E27F8
          F53D5FE67F6DE4DFF22CC37F821FFA4A3D03F67DFF0092E3E03FFB0D5AFF00E8
          D5AFD78AFC87FD9F7FE4B8F80FFEC356BFFA356BF5E2BEB321FE0CFD7F43F0CF
          13FF00DFB0FF00E07F98514515F507E2E1451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          01457CE5FB487ED6DFF0A27C6BA36896BA3C3AD99AD8DD5F46D3989E352DB630
          AC0100FCAE4820FF000F4A7F81BF6EBF869E2BF2E2D4AE2EFC3376DC15D421DD
          113ED226E18F76DB5C0F1D86551D294D292EFF00E7B1F4D1E1ACDE78486369E1
          DCA9C95D35ABB7A2D7F0D8FA2A8ACCD03C4FA3F8AAC96F346D52CF55B46E9359
          4EB2A7E6A4D69D77269ABA3E7270953938CD59AEE145145320C6F12F833C3FE3
          3B2367E20D0F4ED72D0E7F71A95A47709EFF002B822BC0BC71FF0004E9F80FE3
          86795BC1ABA1DCB7FCB6D16E64B603E918263FFC76BE96A281DCFCF6F16FFC11
          D7C1B7A5DBC35E3ED6B48CF21753B58AF40F6F93CAAF28F107FC11DFC796DBBF
          B13C73E1ED471D3EDD14F6A4FF00DF2B257EB0514AC87CCCFC63D53FE094FF00
          1CAC377910F87F51C74FB36A58CFFDFC45AE7A7FF8267FED091676F832DE6FF7
          358B3FEB28AFDBDA2972A1F333F0EE2FF826BFED112310DE0348C7F79B59B1C7
          E931AD3B2FF8260FC7EBA70B2F8734FB307F8A6D5A0207FDF2CD5FB63451CA83
          999F8F9A47FC123BE31DF15377AC784F4E4EE24BD9DDC7D02C247EB5E91E1AFF
          008236DEC9B1F5FF00899041FDE874ED29A4CFD1DE45C7FDF35FA77451642E66
          7C51E0CFF824CFC1DD03649AD5EF883C4F28FBC97176B6F09FA2C4AAC3FEFB35
          EFFE01FD947E10FC327493C3BF0FB44B4B84FB9753DB8B99D7E92CBB9C7E75EB
          1453B0AEC4555400280A07602968A298828A28A0028A28A0028A28A002A1BBB4
          82FED66B6B9863B8B7990C72452A8647523041078208ED535140D369DD1F9D9F
          B57FEC913FC379AE7C57E11B792E3C2CEC5EE6CD72CFA793DFD4C5EFD57A1E39
          AF96ABF6D27823B98648668D658A452AE8E32AC0F0411DC57E7FFED65FB21C9E
          087BBF18782ED5A5F0F1264BDD362196B1F5741DE2F51FC3F4E9F1799E57ECEF
          5E82D3AAEDE9E47F43706F1AAC572E5D99CBDFDA337F6BCA5E7D9F5EBAEFF25D
          14515F2C7ED8145145001451450014514500145145007BF7ECC3FB526A3F0575
          44D275669750F075CC9996DC1DCF68C4F3245FD57BF51CF5FD2AD075ED3FC51A
          3DA6ABA4DE457FA75DC62582E216DCAEA7B8FF000EDD2BF15EBDCFF668FDA775
          4F81DAC0B1BD32EA3E11BA93373640E5A027ACB167A37AAF46C763823E8F2CCD
          1E1DAA359FBBD1F6FF00807E47C61C191CD14B1F97AB565BAE93FF00EDBF3EBD
          CFD45A2B2FC33E27D2FC65A159EB3A35EC5A869B7718921B884E430FE841E083
          C820835A95F729A92BA3F9AE709539384D59AD1A7D028A28A640514514005145
          1400514514005155F50D42DB49B0B9BDBDB88ED2CEDA369A69E670A91A28CB33
          13C000024935F949FB597FC14FBC45E2DD5AF7C39F096EE4F0FF0087222D0C9A
          E84C5EDE1E85A227FD4A7A11F39EB95FBB49BB0D2B9FAA1AD789F47F0E46B26A
          DAB596988D9DAD797091038EB82C4566E91F133C21E20B85834BF1568BA94ECD
          B44769A8452B13E802B1E6BF9D3D6BC41AA78935092FB56D4AEF54BD93EFDCDE
          4ED2C8DF566249AA2AEC84156208E841A9E62F90FE978107A734B5F855FB3EFE
          DDDF147E026A56D1C7ACCFE26F0D071E7689AC4CD2A14EE2290E5A238CE36FCB
          9E4AB57EC6FC03F8F7E16FDA2FE1FDAF8ABC2D70C6163E55D594F813D9CC002D
          1C8013CF20823820822A93B92D58F48A28AF00FDAEBF6BDF0EFECAFE128A6B98
          86AFE29D4558699A3A3ED2F8E0CB29EA9183DFAB1E0772193B9EFACEA8A4B305
          039249AE5AF3E2CF8234EB8105D78C741B69C9C08E6D4E15627D305ABF093E33
          7ED55F137E3C6A534FE29F145DBD93E4269366E60B2897D044A707EADB98F726
          BC9B713DCD4731A721FD29695ADE9FAE5B0B9D36FEDB50B727025B599644CFD5
          491576BF9BBF0978EBC47E02D563D4BC37AE6A1A15FC6415B8D3EE5E17E3D4A9
          191EC6BF45BF63EFF829FDDEA3AB58783FE30CD09170E21B5F15AAAC4118F0AB
          72A005009E3CC18C71B8632C1A6271B1FA5D45351D64457460CAC32181C8229D
          5440515CAFC4BF89FE19F841E10BDF13F8B7568747D1ED47CF34A725D8F44451
          CBB9ECA0126BF2CBF687FF0082A8F8E3C757775A5FC378BFE10BD032516FDD56
          4D4675F524E562CFA2E587F7E93761A4D9FAD7A96AF63A3DBB5C5FDEDBD940BD
          65B8956351F8938AC0B7F8B1E08BBB81041E30D0669C9C7971EA50B367E81ABF
          9E2F1378CB5FF1A6A2F7FE20D6F50D6EF9892D73A85D3CF21CF5F99893591B8F
          A9FCEA798BE43FA5C8A68E78D5E375911864329C8229F5FCEBFC3AF8E3E3FF00
          84B78971E10F176ADA1153BBC9B6B96F25FF00DF88E5187B3035FA19FB2F7FC1
          55ADF5DBDB4F0EFC5FB7B7D3279488E2F135921580B741F688F9D99FEFAFCBCF
          2AA0134D484E2D1FA394543697705FDAC3736D347716F3209239A260C8EA4643
          0238208E722A6AA2042C07520526F5FEF0FCEBF24FFE0AC3E2BD6F44FDA3F458
          34ED62FEC203E1AB67315B5CBC6A5BED3723385206781F957C5C3E2278A81C8F
          12EAF9FF00AFE97FF8AA96CB51B9FD1F6E07B8A5AFE736D7E3078EEC8836FE35
          F10C0474316A93AE3F26AF40F08FEDB1F1C7C177114B63F12B5CB9119E23D52E
          3EDC847A11307E28E60E43F7CA8AFCCBF80BFF00057299AEE0D33E2C6831081D
          827F6EE848418FDE5809391DC9439C74435FA37E10F18E89E3EF0ED96BBE1DD5
          2D759D22F13CC82F2D240E8E3EA3A107820F20820E0D34EE4B4D1B348481D4E2
          96BE26FF0082B46B5A8687FB3B78767D36FAE6C276F145BA3496B2B46C57ECB7
          4704A91C640E3DA86095CFB5F7AFF787E74A181E841AFE703FE16278ABFE865D
          5FFF0003A5FF00E2ABEE7FF8248F8A759D77E37F8B61D4B56BED4224F0F33AC7
          7570F2283F68846406279E6926538D8FD59A4240EBC52D7CC7FF000522D4AEF4
          8FD917C5D756375359DCA4F62166B790A38CDD440E08E7A5512B53E9ADEBFDE1
          F9D28607A106BF9C0FF8589E2AFF00A19757FF00C0E97FF8AAFAC7FE098BE2FD
          7759FDAAB4DB6BFD6B50BDB73A65E1315C5D3C88484E0E09C54A6538D8FD8E2C
          07520526F5FEF0FCEBF25FFE0ACBE2BD6B43FDA3740834ED5EFEC206F0BDBB98
          AD6E5E352DF6ABA19C29033C0E7DABE29FF8589E2AFF00A19757FF00C0E97FF8
          AA1B051B9FD1F6F5FEF0FCE8DEBFDE1F9D7F383FF0B13C55FF00432EAFFF0081
          D2FF00F1547FC2C4F157FD0CBABFFE074BFF00C552E61F21FD1F6F5FEF0FCE94
          303DC7E75FCE07FC2C4F157FD0CBABFF00E074BFFC557D09FB00F8D3C41AA7ED
          75F0F6D6F35CD4AEEDA49EE43C33DDC8E8DFE8B31E41383CD3E61729FB794515
          C6FC58F8BDE14F825E0EBAF13F8C3558B4AD2E0F954B7CD24F210711C6839773
          83803D09380091441D9552D535BD3B43B7371A8DFDB58403ACB7332C6A3F1620
          57E447ED07FF00054AF883F112EEE74EF0003E05F0F64AA4E9B64D4675F56939
          11E7AE10647F7CD7C6FE21F15EB5E2DD45EFF5CD5EFB59BE7E5AE6FEE5E791BE
          ACC49A9E62D44FE88AD7E2B782AFAE0416DE2FD0AE27270238B52859B3E980D5
          D447224A819195D48C82A7208AFE68B71F53F9D77DF0D7E3EFC44F841771CFE1
          0F186ABA28439FB343705ADDBFDE85B28DF8A9A5CC3E43FA21A2BF3D3F659FF8
          2A7E9DE30BDB3F0D7C59B7B5D07519488E1F115A829672374027439F289FEF82
          579E42019AFD088A64B8892589D648DC06575390C0F420D55EE43561F4515E37
          FB507ED3DE19FD97BC05FDBBAD837DA9DD3345A668F148165BC90633CE0ED45C
          82CF838C8E09201623D9293701DC57E197C56FF8284FC6CF89FA94D2C7E2DB9F
          0A69C589874FF0F31B411A9E80CABFBC638EE5BE80578E5EFC62F1EEA3233DDF
          8DBC4572EC72CD36AB3B93F525AA798BE43FA2FDEBFDE1F9D1BD7FBC3F3AFE70
          8FC44F151393E25D5C9FFAFE97FF008AA58FE21F8ABCC5FF008A9757EA3FE5FA
          5FFE2A9730F90FE8FA8AAFA792D616C49C931AF3F8558AB330A28A2800A28ACA
          F1478A349F05787EFB5CD7750B7D2B48B188CD737974E1238D07724FE58EE480
          280356A0BBBEB6D3E079EEAE22B685065A495C2AAFD49AFCB8FDA53FE0ABBAD6
          AF7977A27C22B65D234C52633E22BF843DCCDDB7431365635F42E198E47086BE
          12F1B7C4DF16FC48D41AF7C53E24D53C41725B707D42EDE6DBFEE863851EC302
          A798B5167F41FF00F0B6FC0FE7F93FF099681E77FCF3FED38777E5BABA5B4BEB
          7BF8126B59E2B985C656489C329FA115FCD3EE3EA6BA6F03FC50F177C35D416F
          BC2BE25D53C3F72ADBB7E9F74F106FF7803861EC4114B987C87F473457E5C7EC
          D3FF00055DD56C2F6D343F8C16C9A8E9EE4463C49610849E1EDBA6857E575F52
          801007DD635FA6DE1DF11699E2DD0ECB59D1AFEDF53D2AF62135B5DDAC81E395
          0F42A475AA4EE434D1A348580EA40A5AFCB1FF0082B9F89F58D0BE2C78262D37
          55BDD3E37D15D992D6E1E30C7CF7E4852286EC095CFD4CDEBFDE1F9D2820F439
          AFE703FE16278ABFE865D5FF00F03A5FFE2ABF573FE0925ADEA3AEFC0CF15CDA
          95FDCEA1327889D164BA99A460BF6680E016278E6927729C6C7DC948481D4E29
          6BF3BBFE0AFF00E20D5341D0FE193699A95DE9E65B8BF0E6D6768F7E160C6769
          19EA69BD094AE7E87EF5FEF0FCE94107A106BF9C0FF8589E2AFF00A19757FF00
          C0E97FF8AAFD25FF00823E788755D7AD7E2A1D4F52BBD44C4FA6797F6A9DA5D9
          91759C6E2719C0FCA927729C6C7DF1F117C0DA7FC4BF04EB1E16D567BA834CD5
          6036D72D6537952B447EF286EC18654FA82457917C12FD87BE13FC02F171F13F
          8674BB9935A10B430DCEA374673006FBC630461588E3775C123A139F33FF0082
          AD6B17FA27ECD7A6DC69D7B716139F115B2196DA568D8AF9371C641071C0AFC8
          BFF8589E2AFF00A19757FF00C0E97FF8AA1BB3049B47F47E181E841A5AFC96FF
          00824CF8AB5AD73F68CF1041A8EAF7F7F02F85EE1C457572F2286FB55A8CE189
          19E4F3EF5FAD34D3B92D582B2357F17E85E1F9A38B54D6B4FD36593944BBBA48
          99BE8188CD7CA5FF000517FDADEFFF0067AF04D87873C2B70B078CFC428E52E8
          005AC6D97869403FC6C4ED5CF4C31EAA2BF1C358D7351F10EA771A8EA97F73A8
          EA170E649AEAEE56965918F52CCC4927DCD26EC528DCFE93EDEE22BA85268644
          9A270195E360CAC0F4208EB5257E0EFECA3FB5F78B7F669F19D93C37F73A8F83
          A6982EA5A14921689E327E67881E1241D4118CE006C8AFDD3D035DB1F13E85A7
          6B1A65C25DE9BA85BC7756D709F76489D43230F620834D3B89AB17E992CA90C6
          CF23AA228CB331C003D49A8EFAFA0D32CAE2F2EA64B7B5B78DA596590E151146
          4B13D8002BF0EFF6C5FDB37C4FFB4778D350B3B1D46EB4DF005ACCD1E9FA4C4E
          6359D14E04D381F7DDB1900E420381DC91BB02573F6CB4AF19E81AEDD3DB69BA
          E69DA85CA72D0DADDC723AFD42926B66BF9A8D3F53BBD2AF61BCB2BA9ACEEE07
          12453C121478D8742AC3907DC57EBBFF00C1363F6BFD57E38687A8F81BC657A6
          FBC59A240B716DA84A7F797D6990A4BFAC88C5416EAC1D49C90C4A4EE371B1F7
          0521603A90296BF2CFFE0AE7E27D6342F8A9E088F4DD56F74F8DF467664B5B87
          8C31F39B92148CD36EC4A573F52B7AFF00787E74A083D0E6BF9C0FF8589E2AFF
          00A19757FF00C0E97FF8AAFD56FF0082486B7A8EBBF05BC5F2EA57F73A84A9AF
          9557BA99A4651F6788E016278A49DCA71B1F75514554D5756B2D0B4DB9D4352B
          B82C2C2DA332CF7573208E38900C9666380001DCD5105BA2BF3D7E3EFF00C15A
          742F0BDF5CE91F0BF444F13DC44C50EB5A9968ECF70FF9E71AE1E41EE4A7B647
          35F1B78E3FE0A15F1DFC737323BF8DE7D12DDBEEDAE890A5AAA0F6651BCFE2C6
          A6E8A5167EE912077A0107A1CD7F3B1A8FC74F88FAC4AF2DF78FFC4F79239CB3
          4FAC5C393F9BD7E827FC11FBC4BABF88AF3E2A9D5754BDD48C69A61437770F2E
          DC9BACE37138CE07E542771B8D91FA494515E6FF001D7F681F067ECEDE0F7F10
          78C35216D1B652D6CA101EE6F24033B224CF27A649C28C8C915441E9159DABF8
          8F49F0FC225D5353B3D3623D1EEE74897F3622BF1C3E3DFF00C14D3E297C54BB
          B9B3F0BDD1F00787492B1C3A63FF00A648BD8C9718DC0FFD73D9F8F5AF93357D
          7352D7EFA4BDD5350BAD46F24E5EE2EE669646FAB3124D4F316A07F459A7FC50
          F06EAD7020B1F1668979393811DBEA30BB13E980D5D32B06190411ED5FCD0866
          1D09FCEBD3FE167ED37F13FE0CDD4327853C65A9D85BC647FA049319AD180EC6
          17CA7B6719F4229730F90FE8428AF867F64FFF00829B681F16AF6CFC2FF10EDE
          DBC29E289C88ADF508988B0BC73C05F98930B9EC189527F881216BEE5073557B
          90D585A28AF9EFF6BDFDB0FC3DFB2B785E079A15D6BC59A8A9FECED1964D9951
          C19A5383B63078E9963C0E84AB16E7D0949B87A8AFC20F891FB797C6FF00897A
          84B3DC78E750D0AD989D965E1F90D8C51A9FE106321DBEACCC7DEBCAEE7E2EF8
          EAF58B5C78CFC413B31C9326A93B13F9B54F317C87F465BD7FBC3F3A37AFA8FC
          EBF9C1FF008589E2AFFA19757FFC0E97FF008AAEC7E0DF8FBC4D71F177C1114B
          E22D56489F5BB25647BD90860674C82377229730F90FE83E8A41D052D5998514
          5140051451400514514005145140051451400514514005145140051451400514
          514005145140051451400514514005145140057CC5FF000509FF00921D61FF00
          61A83FF454D5F4ED7CC5FF000509FF00921D61FF0061A83FF454D5E7663FEE95
          3D0FABE14FF91E613FC68FCE4A28A2BF333FB2028A28A0028A28A0054FBEBF5A
          FDADD2BFE41969FF005C53F90AFC524FBEBF5AFDADD2BFE41969FF005C53F90A
          FADE1FDEAFCBF53F08F14BE1C1FF00DBFF00FB616A8A28AFB03F030A28A2803F
          397FE0A09E116D17E31DA6B491E20D674F8DCBFF007A58898D87E0A22FCEBE61
          AFD29FDBAFE1A3F8DFE107F6CDA4265BFF000ECA6EFE51926DD86D980FA615CF
          B21AFCD6AFCEB36A2E8E2A4FA4B5FF003FC4FEB4E07CC238FC92946FEF53F71F
          CB6FFC96C14514578E7DF851451401AFE12F16EAFE06F1059EB7A1DF49A7EA76
          8FBE29E2EA3D41078208E083C10706BE8F83FE0A21F1062D3D617D1F409AE82E
          DFB4B4130CFB9512633F4C0F6AF9668AEAA38AAF874D5293499E2E3F25CBB349
          4678CA319B5B36B5F4BF6F23B1F89DF173C53F17F5A5D4FC4FA935EC9182B042
          8A121814F5088381DB27A9C0C935C7514573CE72A92729BBB67A742852C3538D
          1A11518AD92564BE414514549B85145140001B8803A9AFD86F839E153E08F857
          E14D0DD3CB9ACF4E852653DA52A0C9FF008F16AFCCBFD997E1C3FC4EF8CDE1ED
          31A23258DBCC2FAF4E32043110C41F663B53FE062BF5940C0AFB0C868B4A759F
          A2FD7F43F01F13B1EA53C3E022F5579BF9E91FD45A28A2BEB4FC2828A28A00F8
          03FE0A2BE0D3A778F3C3BE258A3C45A95935ACAC0706489B393EE56451FF0001
          AF91ABF52BF6C3F86CFF0011FE096ACB6B0F9DA969246A76CAA3E63B01F3147D
          632FC772057E5AD7E7B9C5074B14E5D25AFF0099FD59C0398AC764D0A4DFBD49
          B8BF4DE3F83B7C828A28AF10FD1C28A28A002BDFFF00671FDAD753F8176171A2
          DE69DFDB9E1E9A53324025F2E5B7723E628D8208381953DF90464E7C028ADA8D
          7A9879AA949D99E6E619761734C3BC2E321CD07D3F54D6A99F567C72FDBA6F7E
          23F84AF3C39E1CD164D0AD2F90C577773CE1E6788FDE8D40002823827272091C
          75AF94E8A2AF1189AB89973D57766395E5182C9A8FB0C143962DDDEEDB7E6DEA
          145145731EC05145140057D3BFB017C3F3E25F8B773E219A3DD69A05A991588E
          3CF941441FF7CF9A7EAA2BE6200B1000C93DABF547F64DF84A7E137C21D3ADEE
          E0F275AD4FFD3EFC30C32B301B233E9B576823D777AD7B59461DD7C4A93DA3AF
          F91F9D71D66AB2DCA274A2FDFABEEAF47F13FBB4F568F67A28A2BF433F9442BF
          2A3F6BDFF938CF19FF00D778BFF44475FAAF5F951FB5EFFC9C678CFF00EBBC5F
          FA223AF9BCFBFDDE3FE2FD19FAFF00865FF235ADFF005EDFFE9513C7ABB5F821
          FF00259FC07FF61EB1FF00D284AE2ABB5F821FF259FC07FF0061EB1FFD284AF8
          BA3FC48FAA3FA171FF00EE75BFC32FC99FAADF17356B9D07E1578C752B390C57
          767A3DDCF0C83F85D6172A7F02057E3A13939AFD7FF8E9FF002453C7DFF601BE
          FF00D10F5F9015F499FBFDE535E4CFC8BC2F8AFAA62656D7997E468787757FF8
          47F5FD3754FB3C7766CAE63B9FB3CD9D926C60DB5B1CE0E30715F519FF00828C
          78CC8C7FC235A1E3FEDB7FF175F26515E051C556C3A6A94AD73F51CC325CBF35
          94658DA4A6E3B5EFA5FD192DE5CB5E5DCD3B00AD2BB3903A024E6A2A28AE53DA
          4ACAC8EE3E0DFC58D43E0BF8D23F12699676D7D749049008AEB76CC38193F290
          73C57E86FECABF1F357F8F5A16B97DABE9F67A7C9617290A2D9EFC30652493B8
          9AFCBAAFBD7FE09C1FF22778C3FEBFA1FF00D166BE8726AF516223453F75DF4F
          91F94F88196E1279654C7CA9AF6AB95296B7B736DDBAB3C53F6F4047ED0175EF
          A7DB7FE826BE75AFA5FF00E0A076A6DFE3A5BC854813E910480FAFCF2AFF00EC
          B5F34579B982B62AA7AB3EBF85E4A592611AFE48FE45ED07FE439A77FD7C47FF
          00A10AFD85F88DFF0024E7C4DFF60AB9FF00D14D5F8F1A34822D5EC5CF459D09
          FF00BE857EC2FC4B9043F0D3C53237DD5D26E98FFDF96AF7724FE1D6F97EA7E6
          9E23AFF6ACBFD65F9C0FC6E3D4D141EA68AF933F733EBAFF008271A93F107C54
          DD8698A3FF0022AFF85765FF00052307FB03C0E7B7DA6EBFF418EB9AFF00826F
          5A33F89FC697217291DA5BC65BD0B3B91FFA09FCABB2FF00828F5A97F03784AE
          769DB1EA32464FA6E8F3FF00B2FE95F5D4D7FC23CBFAFB47E0F8A9A5C7F4FCAC
          BEFA6FFCCF81A8A28AF913F783F58FF659FF00937DF04FFD788FFD09ABF36FF6
          81FF0092E3E3CFFB0D5DFF00E8D6AFD22FD9564127ECF9E0923B5963F2761FD2
          BF36FE3E4825F8DFE3D61D06B978BF94CC3FA57D666BFEE743E5F91F86704AFF
          008C8332F597FE96CE0ABD63F65352DFB4278280FF009FC27FF21B5793D7B37E
          C7768D79FB47783955776C96790FB05B790E7F4AF9DC2ABE229AF35F99FAC677
          2E5CAF1527D29CFF00F4967EA9514515FA99FC4E7E4EFED53FF2707E36FF00AF
          DFFD916BCA6BD5BF6A9FF9383F1B7FD7EFFEC8B5E535F95E27F8F53D5FE67F6D
          E4DFF22CC37FD7B87FE928F40FD9F7FE4B8F80FF00EC356BFF00A356BF5E2BF2
          1FF67DFF0092E3E03FFB0D5AFF00E8D5AFD78AFACC87F833F5FD0FC33C4FFF00
          7EC3FF0081FE61451457D41F8B85145140051451400514514005145140051451
          4005145140051451400514514005145140051451400514514005325952089E49
          1824680B3331C0007524D3EBC6FF006B8F1EFF00C201F02BC433C527977BA8A0
          D32DB0704B4B90D8F711890FE15956A8A8D395496C95CEEC0E1278FC552C2D3D
          E724BEF7FA1F9C9F1BFE203FC4FF008A9E23F11962D05D5D32DB03DA04F9221E
          DF2AAE7DC9AE1A8A2BF2A9CDD4939CB77A9FDBB87A10C2D1850A4AD18A497A25
          6468689E21D53C357AB79A46A577A5DDAFDD9ECE7689C7FC094835EE7E06FDB9
          3E26F847CB8AFAF6DBC4B68BC797A9C3FBCC7B489B589F76DD5F3E515A52C455
          A0EF4E4D1C58DCAB03994797174633F54AFF0027BAF91FA15E06FF0082867837
          59F2E1F136917FE1D9CE034D0FFA5403DC90038FA0535F41F833E2B783FE21C4
          1FC3BE23D3F556232618671E6A8FF6A33865FC457E3953E09E4B6952586468A4
          43B95D0E083EA0D7B9473CAF0D2A252FC1FF005F23F38CC3C36CB3117960E72A
          4FB7C51FB9EBFF00931FB6B457E52F81BF6B1F89FE02F2E3B5F12CFA95A27FCB
          AEAC3ED4847A6E6F9C0FF75857D19F0F3FE0A230EA5736D63E28F09CC9712BAC
          62E34593CC0CC4E0011390473FED9AF768E7386ABA4AF17E7FF00FCD331F0FB3
          8C1273A29558AFE5767F73B7E173ECEA2914EE50718C8CE0D2D7BA7E66145145
          0014514500145145001451450014514500145145001451450014514500145145
          0014D74595191D43230C156190453A8A00F827F6B4FD901BC366F3C69E07B32F
          A4F32EA1A4C2B936BDCC910FF9E7DCAFF0F51F2FDDF8F6BF6DC80C082320F506
          BE1AFDAD3F63DFB07DB3C6BE04B2CDB7336A3A340BFEAFBB4B0A8FE1EE5074EA
          38E07C7667955AF5F0EB4EABF547EFDC1BC6DED3972DCD25AED19BEBE527DFB3
          EBB3D77F8B68A3A515F267EEA145145001451450014514500145145007B3FECE
          1FB49EAFF02B5D10C9E66A3E16BB901BCD3B772A7A79B16780E076E8C060F623
          F4E3C21E2FD23C79E1DB3D7343BD8F50D36ED37C53467F304750C0F041E41AFC
          60AF5DFD9E7F68AD6BE0478877C45EFF00C3B74E3EDDA616E1BB7991E7EEB81F
          81E87B11F4196E66F0CD52ABAC3F2FF807E57C5FC1D0CE22F1B8256AEB75D27E
          BFDEECFAECFBAFD5BA2B03C0DE39D17E237866CF5ED02F52FB4EBA5CABAF0C87
          BA30EAAC3A106B7EBEEE32524A51774CFE64A94E7466E9D45692D1A7BA614514
          551985145140051451401F007FC159FE3BDD7843C07A27C37D26E1EDEEBC445A
          EF5178DB07EC919C2C67D9DFAFB4447435F93D5F5F7FC153F5B9355FDAC2FED5
          E4674D374AB3B5452784054CB81F8CA4FE35F20D66F7368EC6E7837C0DE22F88
          7ADC7A3F86344BFD7F5490165B4D3ADDA69368EAC4283803B93C0AE87E22FC05
          F889F096DA1B9F18783757D02D266DB1DD5DDB30859BFBBE60F9777B6735FAA3
          FF0004A8F86BA5F867F6714F15C76D19D63C477D3BCF7457E7F2A190C491E7FB
          A0A3B63D5CD7D59F133C15A27C44F00EBDE1CF114115C68DA85A490DC0980211
          4AFDF04F42A70C0F6201ED4EDA12E5667F38B5F4C7FC13EFE3DDE7C12FDA0F44
          B792E187877C4B347A46A5033E10798C1629BD014720E7FBACE3BD7CD1200B23
          0072012335259CF25ADDC3344E63963757475382A41C822A4D1EA7F4A77F7D06
          996371797322C36D6F1B4B248C785551924FD00AFE7BFF00689F8CDA8FC7CF8C
          1E22F196A0F204BDB82B676EED9FB35AAF11443B0C2819C7562C7BD7EDB7ED3D
          AFCDA77ECA9F1135201ADEE24F0CDD0C0386469202BF982D5F80355233820AF7
          FF00047EC1BF1C7E21784A0F1268FE079DB4CB88C4D6C6EEEE0B692742321923
          91D5B0472090011D335C77ECC5E0FB4F1F7ED0BF0F741D4215B9D3EF35AB65B9
          81C656588386743EC5548FC6BFA104558D42A80AA06001D0524AE393B1FCD978
          8BC39AA78475CBDD1B5AD3EE34BD56CA430DC59DDC66396271D4329E456774AF
          B33FE0ABD75A15CFED3F10D21A17BF8B44B68F5530E38B8DF2950F8FE2F28C3D
          7B6DAF8CE914B547ED37FC1327E345F7C57FD9E23D3757B87BAD57C2D75FD966
          690E5A4B7D81A024F7C2929F48C7AD7D4FE26F1269BE0FF0F6A5AE6B1771D8E9
          5A75BBDD5D5CCA70B1C68A5998FD00AF83BFE08F3E19BDB0F85BE39D766464B2
          D47558ADEDF77018C3112EC3DBF7A067D41F4A97FE0ADFF1A66F0C7C3AD03E1D
          E9D7062B8F114AD77A804383F65848D887D9E420FF00DB23EB577D0CAD7763E1
          5FDAEFF6A9D73F69FF0088B3EA13492D9F85AC5DA2D1F492D85862CFFAC70383
          2BE0163DB851C015E11457AD7ECC7FB3BEB7FB4C7C51B2F0AE94FF0064B355FB
          4EA5A8B2EE5B4B604067C776248555EE48E832446E6BB1E5FA5E937DADDF4567
          A759DC5FDE4A76C76F6D1349239F40A0126BB0BFF80DF12F4AB037D7BF0F7C53
          696414B1B99F46B948C01D4EE298C57EEEFC12FD9E7C0BFB3F786A2D23C1FA24
          166DB156E3509143DDDDB0FE2965C65B9E71C28CF000AF4820118C7155CA4739
          FCD0B2942430208EA0D257EDF7ED71FB0AF83FF689D02FB53D2ECAD7C3FE3F8D
          1A4B6D56DE311ADD381C477200F9C1E06FFBCBC11900A9FC52F12787751F08F8
          8352D1357B492C755D3AE24B5BAB6947CD14A8C5594FD08349AB169DCFBCBFE0
          9A7FB665DF84BC4761F09BC617ED3787B5193CAD12EE76C9B2B863F2C193FF00
          2CDCF007F0B11D98E3F576BF9A282792DA78E689DA396360C8E870548E4107B1
          AFDFDFD923E3037C73FD9F7C23E2BB99049A9CB6DF66D431C1FB4C44C72363B6
          E2BBC0F4715517D0CE4BA9F9B9FF000575FF009397D13FEC58B6FF00D29BAAF8
          8ABEDDFF0082BAFF00C9CBE89FF62C5B7FE94DD57C4552F7345B1ADA6F8475DD
          62C1EFAC346D42F6C918A35C5BDABC91AB01920B018CF238ACB923789D91D591
          D4E0AB0C106BF61BFE0926A0FECC5A96403FF151DD7FE89B7AF7FF008D9FB2DF
          C37F8FDA44F6BE2AF0E5AC97CEA445ABDA2086F606C70CB281938EBB5B2A71C8
          34EC4F3599FCFC57D09FB1F7ED7BE20FD97FC6B11F367D47C157D281AAE8DBB2
          08E9E7440F0B2A8FA060369EC473FF00B53FECCFAEFECBFF001265F0EEA727DB
          F4BB95371A5EAAA9B56EE0CE32464ED753C32E78383C8209F1BA9D8ADCFE92FC
          2DE27D33C69E1CD375ED16F23BFD2751B74BAB5B988E5648D802A7F23D3A8AF8
          BFFE0AF9FF0026DFE1BFFB1AADFF00F492EEB8DFF82467C729F59F0FF88BE176
          A53991B4A1FDABA56F6C9103B059A31E8AB23230F795ABB2FF0082BE7FC9B7F8
          6FFEC6AB7FFD24BBABDD19A5691F9095F79FFC11F3FE4BAF8C3FEC5D6FFD2982
          BE0CAFBCFF00E08F9FF25D7C61FF0062EB7FE94C152B72E5B1FADB5F2D7FC14C
          BFE4CEBC61FF005DEC7FF4AE2AFA96BE5AFF0082997FC99D78C3FEBBD8FF00E9
          5C556F6325B9F8895F5D7FC12CFF00E4ECF4CFFB05DE7FE802BE45AFAEBFE096
          7FF2767A67FD82EF3FF40150B7367B1E95FF000558F871E2CF17FED0FA0DE685
          E18D6359B44F0CDBC4D71A7D84B3C6AE2E6E8952C8A467041C7B8AF8C7FE147F
          C46FFA10BC4DFF00828B8FFE22BFA29C03DA908183C0AAB19A958FE696E6DA6B
          2B996DEE22782789CC7245229564607041079041ED51D763F19FFE4B078E3FEC
          397DFF00A3DEB8F5FBC3EB506A76307C16F88375047343E05F124B0C8A1D244D
          2672ACA4641042720D7D07FB05FC28F1B787BF6B3F006A1AA783F5ED36C219EE
          4CB7577A6CD1451836B301B999401C9039F5AFD83F85C07FC2B4F09F1FF309B4
          FF00D12B5D3E07A55F299B918BE36F19693F0F3C25AB78975DBB5B2D234BB67B
          AB99DBF851464E07727A003924803AD7E107ED4FFB4D7883F69CF88F73AE6A52
          496BA25BB345A4E93BBF77690678C8E8646C02CDDCF1D0281F70FF00C15E3E34
          CDA5787FC31F0C74F9CC6753CEADA9AA9C168518AC087D54C82463EF12D7E5C5
          2931C5750ABBA4689A8F882FE2B1D2EC2E752BD94E23B7B485A591CFB2A824D7
          AE7EC9FF00B336B1FB507C4E87C3D672B5868D6AA2E756D4C2E7ECD06718507A
          BB1F9547D49E14D7EDC7C1EF813E08F813E1A8B45F06E856DA6421544D721035
          C5D301F7E590FCCE7EBC0EC00E292571B958FC16D57E057C49D0F4F6BFD4BE1F
          F8A34FB155DE6E6EB46B88E30BEBB9900C570E41070460D7F4BE403D457C97FB
          627EC11E15F8F9E1FBFD6FC35A7DAF87FE20C48D343776C8228B507033E5DC01
          C12DD049D41C6491C53712548FC54AFD1DFF008265FED997765ABD8FC1FF0019
          DFB4F6173FBBF0F5F5C365A093FE7D198FF037F07A1F94643285FCEDD5F49BCD
          0755BCD3750B792D2FECE67B7B8B79570F1488C559587620823F0A669DA85CE9
          37F6D7B6733DB5DDB48B343344DB5A375395607B10403529D8B6AE7F4B15F87B
          FF00051AF8AB79F12BF6A2F12DA3CEEDA5F871868F67013C47E58FDF1C7A994B
          F3D70147615FAEFF00B367C575F8DDF037C1FE33CAFDA752B25FB5AA0C05B942
          639801D87988F8F6C57E277ED91E1DBCF0BFED49F13ED2F91926975DB9BD4DC3
          AC73B99A33F4D922D5CB6338EE78DD759E15F847E39F1D5A7DABC37E0CD7FC41
          6A0EDF3B4BD327B94CFA6E452335C9D7EB77FC13AFF6CAF04EB5F0D3C3BF0C35
          EBBB6F0DF8A7488FEC7682E088A0D463DC4A1473C0979C143CB1E46724095A9A
          3763F373FE198FE30FFD12AF1AFF00E13F77FF00C6E9D1FECC7F18048BFF0016
          ABC6BD47FCCBF77FFC6EBFA12EB4B55CA47395EC14A58DBAB02AC235041EDC55
          8A28AA330A28A2801934D1DBC2F2CAEB1C48A599DCE0281D493D857E29FEDE9F
          B645FF00ED11E389FC3FA0DE490FC3DD1E729691464A8D4255E0DCC83B8EBB01
          E8BCF058D7DF5FF0531F8D137C29FD9CAEF4BD3A7306AFE2B9BFB263643864B7
          2A5AE187D506CFFB6B5F8A95127D0D22BA85496D6B35EDC4705BC4F3CD230548
          E352CCC4F4000EA6BB0F837F0975EF8E3F11B46F06F8721126A5A8CBB7CC7E23
          823032F2B9ECAAA093DCE30324815FB85FB397EC97E02FD9B3C3D05B683A6C57
          BAF18F6DE7882EE256BBB86FE2C37FCB34F445E300672724A4AE53763F11BFE1
          9FFE27FD8BED9FF0AE7C59F64EBF68FEC4B9F2FF00EFAD98AE1AE6DA6B39DE19
          E278668C9578E452ACA475041E86BFA5BC0C631C5789FED23FB23F80FF00694F
          0F5C41ADE9D1587884478B3F10DA44A2EA061F7431E3CC4F546E304E369E43E5
          279CFC0CAFAFFF00E09FFF00B65DE7C03F1A5B784FC497CF27C3DD5E7092095B
          234C998E04E9E884E378F4F9BA8C1F9BFE2E7C2CD77E0B7C43D6BC1DE238043A
          A6993796C50E525420324887BAB290C3D8F383915C874A9D8BDCFE9791D64457
          52195864107208AFCA0FF82C47FC95DF037FD811FF00F47BD7D71FF04DDF8D53
          7C5EFD9BF4DB5D46733EB5E1894E8F70CE72CF12283039FF00B6642E7B98D8D7
          C8FF00F0588FF92BBE06FF00B023FF00E8F7AB7B19C7467C015FADFF00F047EF
          F920DE2EFF00B18DFF00F49A0AFC90AFD6FF00F823F7FC906F177FD8C6FF00FA
          4D054C772E5B1F78D7E6F7FC1657FE403F0B7FEBE750FF00D060AFD21AFCDEFF
          0082CAFF00C807E16FFD7CEA1FFA0C156F6338EE7E6057E9AFFC119BFE3D3E2C
          FF00BFA5FF002BAAFCCAAFD35FF82337FC7A7C59FF007F4BFE57550B73496C7A
          9FFC15BBFE4D8F4CFF00B192D7FF00445C57E3BD7EC47FC15BBFE4D8F4CFFB19
          2D7FF445C57E3BD12DC23B1F717FC1217FE4E4FC45FF0062ADCFFE95DA57EBF5
          7E40FF00C1217FE4E4FC45FF0062ADCFFE95DA57EBE9E055476225B9F895FF00
          0536F1749E27FDAE3C496A643241A2DADA69D0F3900792B2B01E9F3CCF5F3168
          DA3DCEBDA8C763669E6DCC8AC510756DAA5B03DF8AF46FDA9FC45FF095FED21F
          12F520FBE3935FBC8E36F58D25644FFC75456F7EC47E1E8BC53FB53FC3ED3678
          84D04B7AEF2467A32A432391F929A834D91E1DD2BF6C3FE098FF0010DBC75FB2
          AE8F673CBE6DD7876F27D25C93F36D044B1FE0125551FEED7E3678F3C3137827
          C71E21F0F5C67CFD2750B8B19370E77452321FD56BEFFF00F823A78F7ECFE24F
          881E0B964C8BAB58356B78C9E8636314A47D7CD8BFEF9A6B714B63EB3FF8286F
          C437F877FB2878CA5825F2AF75748F4780E719F3D82CA3FEFD096BF0C2BF4F3F
          E0B19E3EF2B48F87DE0B8A4CF9D3CFABDCC79E9B144511FC77CDF957E67691A6
          5C6B5AAD969F691996EAEE6482241FC4ECC140FCC8A1EE28EC3F59D16EB41BC8
          EDAF23F2E57B782E947FD3396259633F8A3A9FC6BDF7FE09EFE2E93C1FFB5BF8
          0E5121482FE7974E997380E2689D141FF81943F50293F6FCF0443F0FBF695D5B
          46B618B4B7D2F4B861C0C0D91D8C108FFD166BCA3E0AF88BFE110F8C5E07D737
          6C1A76B765764FB24E8C7F414B62B747F45B5F941FF0588FF92B3E05FF00B02B
          FF00E8F6AFD5E539507D6BF287FE0B11FF002567C0BFF6057FFD1ED572D8CA3B
          9F9FD5FAD3FF00047BFF009221E32FFB180FFE93C35F92D5FAD3FF00047BFF00
          9221E32FFB180FFE93C3531DCD25B1F795CDCC3656D2DC5C4A90411217925918
          2AA28192493C00077AFC5DFDBB7F6DAD4FF684F14DD7863C37792D9FC39D3E6D
          B14684A1D4E453FEBE4EE573F710F41862371E3EDAFF0082A4FC6E9FE19FC078
          7C2FA6CE60D57C613B59B3236196CD0069F1FEF6E8E33ED2357E365393E84C57
          50A00CD77BF03BE0B788BE3F7C47D33C1DE1A855AFAEC9796E25C88ADA15E5E5
          90F6551F8924019240AFD97F807FB077C2AF815A6DABA6876FE28F11200D2EB7
          AD42B349BFD6243958875C6D1BB1D58F5A495CA6EC7E2468DE02F13788E112E9
          3E1ED5753889C07B3B292504FD554D7E947FC122BC0FE22F06DDFC52FEDFD075
          3D13ED09A6F93FDA367241E660DD676EF0338C8CE3D457E8C470C7122A222A22
          8C055180053B005525621CAE71BF18BE2BE87F04BE1C6B5E32F10CC63D3B4C87
          7F9698DF3C84E122407AB3310A3EB93C035F82FF001EBE3B789BF686F8877FE2
          BF135C96965252D6C918F9365003F2C518EC0773D49249E4D7D93FF0575F8D33
          6ABE35F0EFC32B29C8B0D2A01AA6A08A787B9901112B7FB91E48FF00AED5F9E3
          49B2A2BA8569681E18D63C577EB65A26957BAC5E30C8B7B0B779A423FDD504D7
          BEFEC51FB22DF7ED4BE3C992F259B4EF06E91B24D56FE2C6F72D9D90459E37B6
          0F38214024F3B41FDA6F86FF000ABC25F08BC390E85E10D06CF42D36203F776B
          180D21FEF48E7E676FF69893EF492B8DCAC7F3FBE20F82BF10BC2762D7BADF81
          7C49A3D9A8DCD717FA4CF04607A96640315C6118AFE979915C10C0107B115F0E
          FEDBDFF04F7D03E26F87352F18FC3BD260D1BC6F688D712E9F63188E0D540E59
          760E166EA430C6E3C3672195B8894BB9F9060E0D7EAB7FC133BF6CCBBF1D431F
          C28F1ADFB5CEB769016D0F50B86CBDD42832D6EE4F25D14654F75041FBBCFE55
          3A346EC8E0AB29C104720D6CF827C5FA9F803C5FA37893469CDB6A9A55DC7796
          F28ECE8C1867D41C608EE091529D8A6AE7F48A4E0135F80DFB617C54BCF8C1FB
          45F8D75BB89DE5B586FE4D3EC118F11DB42C638C01DB201623D5D8F7AFDD4F86
          FE37B3F899F0F3C3BE2AD3F8B4D674F86F635CE4A798818A9F704907DC57F3E3
          F16FC3B79E12F8A5E2ED1750565BDB0D5AEADE5DFD4B2CAC33F8F5CF7CD5C888
          EE7275D9F86FE0AFC42F1958477DA07817C49ADD949F72E74ED26E2E236FA322
          106B8C1C1AFDA7FD867F6CAF04FC5CF87BE1CF06DD5DDB787FC6BA5594360DA5
          4E446B7623408B25B9E8D90B9283E65E782002652B96DD8FCA3FF8663F8C3FF4
          4ABC6BFF0084FDDFFF001BAEB7E117ECE1F1674DF8ADE0CBBBBF863E31B5B583
          59B39669E6D06E9123459D0B33318F00000924F4AFDE8A2AB948E7107414B451
          5466145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450015F317FC1427FE487587
          FD86A0FF00D15357D3B5F317FC1427FE487587FD86A0FF00D153579D98FF00BA
          54F43EAF853FE47984FF001A3F3928A28AFCCCFEC80A28A2800A28A280153EFA
          FD6BF6B74AFF009065A7FD714FE42BF1493EFAFD6BF6B74AFF009065A7FD714F
          E42BEB787F7ABF2FD4FC23C52F8707FF006FFF00ED85AA28A2BEC0FC0C28A28A
          008AEED61BEB59ADAE2249ADE6431C91C832AEA460823B822BF2AFF69AF81377
          F047C7D3DBC513BF876FD9A7D32E48246CCF3131FEF2640F7183DEBF566B95F8
          99F0D342F8B1E13BAF0FEBF6DE7DA4DF3248BC490483EEC88DD9867F1E41C824
          5795986096369597C4B6FF0023EDB85388E7C3D8CE796B4A7A497E4D79AFC55D
          1F8E3457AB7C75FD9CFC4DF0375865BE85AFF4295C8B5D5E043E5483B2BFF71F
          1FC27DF048E6BCA6BF3BA94A7464E15159A3FAC7098CC3E3E8C711869A9425B3
          5FD7E1BA0A28A2B33B028A28A0028A28A0028A28A0028032703AD0AA58800124
          F000AFB5BF649FD8FEE3ED765E36F1D59186388ACDA768F3AFCCCDD565994F40
          38210F24F278E0F5E170B53175153A6BD5F63C1CE73AC2E4785789C54BD17593
          ECBFCFA1EA9FB15FC0B93E177811F5DD5EDFC9F116BAAB2346E30D6F6E398E33
          E8C73B987BA83CAD7D1D474A2BF4AA146387A6A943647F1F66798D6CD7195319
          887EF4DDFD1744BC92D028A28AE83CB0A28A28011943A956190460835F95DFB5
          57C1497E0D7C4CBA8EDE123C3FAA335DE9B201F2AA93F345F54271FEE953DEBF
          54AB82F8D3F07F47F8D5E09BAD0754511CBFEB2CEF5572F6B301C38F51D88EE0
          9F623CACC707F5CA365F12DBFCBE67DBF097103C831FCF53F853D24BF27EABF2
          B9F90945757F12FE18F883E1378A2E342F10D935ADCC7F34728E629D33C491B7
          F129FCC742010457295F9CCA32849C64ACD1FD6D46B53C4538D5A32528CB54D6
          CD051451526C14514500145145001451450014515ECFFB397ECD5ACFC74D7565
          9165D3BC2D6CE3ED7A915C6FFF00A651678673EBD17A9EC0EB4A94EBCD53A6AE
          D9C18DC761F2EC3CB138A9F2C23BBFF2EEDF44769FB14FECFF002FC43F1845E2
          ED62D7FE29AD1A50F18907CB7772395503BAAF0CDEFB473938FD1DAC9F0A7857
          4BF04F876C343D1AD12CB4CB288450C29D80EE4F724E4927924926B5ABF48C0E
          12383A4A0B7EAFCCFE45E24CFAAF10639E225A416915D97F9BDDFDDB20A28A2B
          D03E542BF2A3F6BDFF00938CF19FFD778BFF0044475FAAF5F953FB5E8FF8C8CF
          19FF00D778BFF44475F379F7FBBC7FC5FA33F5FF000CBFE46B5BFEBDBFFD2A27
          8ED76BF043FE4B3F80FF00EC3D63FF00A5095C562BB5F8223FE2F3F80FFEC3D6
          3FFA5095F1747F891F547F42E3FF00DCEB7F865F933F5DB5AD1ECFC45A3DF695
          A8C02E6C2F607B6B884920491BA9565C8C119048E2BCA7FE1903E10FFD0996FF
          00F8153FFF001CAF63A2BF529D1A555DEA453F5573F8AB0D98633069C70D5A50
          4F7E59357FB99E39FF000C81F087FE84CB7FFC0A9FFF008E5237EC83F08429FF
          008A32DFA7FCFD4FFF00C72BD929AFF71BE959FD530FFF003EE3F723B3FB7335
          FF00A0AA9FF81CBFCCFC53D5A14B7D56F228D76C6933AAAFA00C71556AF6B83F
          E275A87FD7C49FFA11AA38AFCB5EE7F6A435823DAFF642F01E85F11FE31DBE8D
          E23D3D353D35ACA794C0EEC80B281839520FEB5FA43F0FFE15F85BE165A5DDAF
          85B498F4982E9C49324723BEF60300FCCC7B7A57E7EFEC17FF0027016BFF0060
          FB9FE42BF4BABEE324A70787E7E557BBD7AF43F9BBC47C5E21668B0CAA4BD9B8
          45F2DDF2DEEF5B6C7C5BFF000515F87935D587877C696D1978ED7769B7640CED
          5625E26FA6778FAB2FAD7C335FB43E2DF0AE9BE37F0DEA3A16AF6E2EB4EBF85A
          19A33E87B83D883820F6201AFCBAF8EDFB36F89FE096B339B8B69751F0EB39FB
          2EAF0A131B293C2C98FB8FEC783D89AF3739C14A353EB10574F7F267D7F87DC4
          342AE116555E495485F96FF69377B2F34FA76B5BA9E48AC51830E083915F6E7C
          40FDBB7C3BE28F835A968D65A66A71789B52D3DAC6512A20823674D923870C49
          182D8F941E99C57C45457874317570CA51A6FE2DCFD1F33C8F059BD4A3531716
          DD2778EB6EDBF75A20A28AF76FD9DBF656F107C65D5AD6FF0050B79F48F08A30
          79AFE55DAD70A0FDC841FBC4F4DDD073D4F072A346A579A853576CEEC7E6186C
          B284B138B9A8C577FC9777D91F4AFF00C13D3C1171A17C34D67C4373198BFB6E
          F144191F7E284150DF4DED20FF0080D77BFB647C3C9BE217C0DD592D10CB7DA4
          BAEA90C6064B79618381EFE5B391EA40AF62D1345B2F0E68F65A5E9B6E969616
          70AC104118C2A228C003F015759430208C83C106BF47A7848C70BF567B5ADFD7
          CCFE46C567D56B676F3982B3E7524BC96893F92B33F1228AFA9FF6A8FD91B56F
          066B97DE28F07E9F26A1E19B9769E6B3B542D25831E586C1C98FA9047DD1C1C0
          009F960820E08C1AFCEF1187A9869BA7517FC13FACF2BCD70B9C61A38AC2CAE9
          EEBAA7D9AE8FFA5A1F65FECF7FB697863E197C22B1F0CEBDA76A93EA5A609560
          7B48D1A39D59D9D412581523763A1E003CF4AF91BC4FAECDE28F126ABACDC0DB
          71A85DCB7720CE70D23963FA9ACDA2AAB62EAD7A70A737A47639F0191E0B2DC4
          D7C5E1E2D4EB3BCB5BF56F4EDABB857D55FF0004F6F045C6AFF14752F12B4645
          8E9164D10948E0CD2FCAAA3FE002427F0F5AF11F84DF04FC55F1975C8EC340D3
          DDADC30171A8CAA56DED87ABBFAE3A28C93D857EA37C1EF851A47C1AF03D9F87
          34906458FF00797374E30F733103748DE99C00076000ED5EAE51829D5ACAB495
          A31FC59F13C77C4387C1602797D292756A2B34BECC5EEDFAAD12F3B9DB514515
          F7A7F309F93BFB54FF00C9C1F8DBFEBF7FF645AF29AF56FDAA47FC641F8DBFEB
          F7FF00645AF29C57E5789FE3D4F57F99FDB7937FC8B30DFF005EE1FF00A4A3D0
          3F67DFF92E3E03FF00B0D5AFFE8D5AFD78AFC87FD9F47FC5F1F01FFD86AD7FF4
          6AD7EBC57D6643FC19FAFE87E19E27FF00BF61FF00C0FF0030A28A2BEA0FC5C2
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A002BE0CFF00828AF8F7EDBE27F0E78420933158C0D7
          F72A0F06490ED407DC2A93FF006D2BEF2270335F915FB40F8D7FE160FC65F15E
          B4B27996F2DEBC36ED9E0C31FEEE323EAA80FE35F3D9DD6F678754D6F27F82D7
          FC8FD57C39C07D6B3678992D2945BF9BD17E17FB8F3DA28A2BE0CFE9E0A28A28
          00A28A2800AF6EFD8E3E1FFF00C27BF1D744F363F32C748CEA93E471FBB23CBF
          FC8863E3D335E235F7D7FC13AFC0DFD9DE0CF10F8AA68F12EA574B670311CF95
          10CB11EC59F1FF0000AF4F2DA3EDF1508BD96AFE47C6F17E63FD9B92D7AB1769
          4972AF5969F82BBF91F5F514515FA51FC7C14514500145145001451450014514
          500145145001451450014514500145145001451450014514500149D6968A00F8
          A3F6B4FD8F7ED1F6CF1AF812CB12F336A3A340BF7FBB4B0A8EFDCA0EBD473C1F
          878820904608ED5FB715F1C7ED69FB1FAEBC2F3C69E06B30BA9F32EA1A440B81
          73DCCB101FC7DCA8FBDD47CDC37C9667955EF5F0EBD57EABFC8FDDB8378DB939
          72DCD25A6D19BFCA4FF27F27DCF83A8A57468DCAB02AC0E0823041A4AF8F3F7D
          0A28A2800A28A2800A28A2800A28A2803D4FE017ED01AE7C09F130BAB366BCD1
          6E580BFD2DDB0932FF00797FBAE3B37E0722BF503E1EFC43D0FE28785AD35FF0
          FDE2DDD8CE30474789FBC6EBFC2C3B8FC464106BF1B2BD27E067C75D7BE0678A
          5751D31CDCE9D390B7DA648D88EE507FE82E39C376F70483EEE5B994B0AFD9D4
          D61F91F99717707D3CEE0F15854A3885F74FC9F9F67F27A6DFADF45727F0CBE2
          7683F16BC296DAFF0087EEC5C5ACBF2C913604B0498E63917B30FC8F0464106B
          ACAFBE8CA338A945DD33F97EB51A987A92A35A2E328BB34F74C28A28AA310A28
          A2803F11BFE0A6BFF2787E2EFF00AF6B1FFD258ABE58AFA9FF00E0A6BFF2787E
          2EFF00AF6B1FFD258ABE58AC9EE6EB63F56BF679FDA634CFD967FE09F7F0DFC4
          FAAE8F77ADC17BAB5E69CB059C8A8CACD717726E25B8C62223F1AF13FDA33FE0
          A9FAFF00C55F06EA3E15F06F873FE111B1D4626B7BBD467BAF3EE9E2618648C0
          5558F23209F98E09C60F358FF14BFE515FF083FEC6DB9FFD0B50AF8A69B64A4B
          70AEF7E02FC37B8F8BBF193C21E11B68DE4FED4D4628A628325200DBA67FA2C6
          1DBF0AE4741D0352F14EB169A4E8F6173AA6A777208ADED2D22692595CF45550
          0926BF60BFE09F9FB113FECFBA5BF8CBC630A378F75280C496A0875D32024128
          08C8323606E61C01F28FE2244AE36EC7B27EDA036FECA7F1347A68930FD057E0
          557EFB7EDA5FF26ABF13BFEC0B37F215F8134E4286C7B8FEC41FF2761F0CBFEC
          2C9FFA0B57A27ED2FF00B637C67D2BE367C45F0DE9FF0010756D3B46D3F5FBFB
          2B5B7B26484C50A4EEA8A1D14370A00CE73C579DFEC41FF2761F0CBFEC2C9FFA
          0B5607ED4C8DFF000D2DF154ED38FF0084A352EDFF004F3252E85753CD2FEFEE
          754BD9EF2F2E25BBBB9DCC92CF3B9779189C96663C924F735EEDFB34FEC5FE3F
          FDA4F55B5974EB07D1FC2864C5CF886F90AC0AA0FCC22070657EA30BC67EF15E
          B5E055BDE0DF1F7893E1E6AF16A9E19D7750D07508C82B71A7DC342DC763B48C
          8F63C1A41E87F42BF0A3E18687F06BE1F68BE0EF0E5B9834AD2E11147BB05E46
          CE5E4723AB3312C4FA93D2BF237FE0AA7E219759FDAB2EEC9D898F4AD26D2D23
          5CF0032B4C7F594D7DEDFF0004FCFDAB2FBF696F8697F0788CC4DE30F0F491C1
          7D344A116EA2707CA9F68E158EC70C07195C8C06C0F817FE0A9DA14BA4FED63A
          8DDC8A55353D2ACEEA338EAA10C3FCE2356F6338EE7C855FAE9FF048CF015A68
          BF02F5FF0014F94A751D6F57684CBB79F2204508B9FF007DE53F8D7E45D7EBD7
          FC123FC716BAD7C02D6FC36241FDA1A26B0F23C59E443322B2363DD9651FF01A
          95B972D8FB9A8A28AD0C42BF1BBFE0AB9E03B4F0A7ED2D06AF6712C4BE21D221
          BD9C2AE019D19E163F8AC7193EE4D7EC8D7E39FF00C158FC6F6BE25FDA4ACF47
          B49049FD81A3436B7186CED99DDE623FEF8923A996C5C773E2BAFD67FF00823E
          F8825BCF831E32D19D8B4763AE09E3C9FBA25850103DB3113F89AFC98AFD62FF
          00823CE872DB7C20F1B6AECA44577ADADBA123AF950293FF00A3454ADCB96C7C
          F5FF000575FF009397D13FEC58B6FF00D29BAAF88ABEDDFF0082BAFF00C9CBE8
          9FF62C5B7FE94DD57C4543DC6B63F627FE0925FF0026C5A97FD8C775FF00A26D
          EBED7AF8A3FE0925FF0026C5A97FD8C775FF00A26DEBED7AB5B18BDCF8CBFE0A
          B1E01B4F137ECCADE207897EDDE1CD4ADEE229B6FCC2395840E99EC0978C9F74
          5AFC6CAFD9AFF82A9F8E2D3C35FB2E5CE892483ED9E21D4ADAD218837CC56371
          3BB63D0794A0FBB2FAD7E32D44B7348EC7D3BFF04DAF11CBE1FF00DAFF00C191
          A36D87514BBB29867EF2B5BC8CA3FEFB443F857DBDFF00057CFF00936FF0DFFD
          8D56FF00FA49775F0DFF00C138B41975DFDB03C0E635DD1597DAAEE63FDD55B6
          9403FF007D151F8D7DCBFF00057B42DFB36F8708190BE2AB727DBFD12EE9AD81
          FC47E41D7DE7FF00047CFF0092EBE30FFB175BFF004A60AF832BEF3FF823E9FF
          008BEDE2FF00FB171BFF004A60A4B71CB63F5B6BE5AFF82997FC99D78C3FEBBD
          8FFE95C55F52D7CB3FF053338FD8EFC61FF5F163FF00A57155BD8C96E7E22D7D
          75FF0004B3FF0093B3D33FEC1779FF00A00AF916BEBBFF008259296FDACB4D20
          12174BBC27DBE4150B7367B1FB4B487A1A5A43D0D68607F3A3F19FFE4B078E7F
          EC397DFF00A3DEB8F5FBC3EB5D87C67FF92C1E39FF00B0E5F7FE8F7AE3D7EF0F
          AD64741FD1C7C2EFF9269E13FF00B04DA7FE895AE9EB98F85DFF0024D3C27FF6
          09B4FF00D12B5D3D6A739F88FF00F0534F10CBADFED7FE2AB6762D16976D6567
          0E4F45FB324A40FF00814AD5F2BD7D47FF00052ED0A5D1BF6C1F184CEA562D42
          1B2BB8B23AAFD9638C9FFBEA36AF972B27B9BAD8FD8EFF008250F80AD3C37FB3
          5CBE215897EDFE22D5279A59B6E18C509F25133DC02B211EEE6BED2AF8CFFE09
          4DE38B5F11FECC63434947DB7C3FAA5C5BCB093F30495BCE47C7A132381EE8D5
          F66568B6317B8514514C47E2A7FC1507C0769E0AFDAAF52BAB389618F5FD3ADF
          5678D170A246DF139FF81342589F5635F2557D77FF000548F1BDAF8BFF006AAB
          DB4B4904ABA0E976DA5C8EAD91E60DF3301F433E0FB835F22564F7375B1FB03F
          F048EF104BAA7ECE3ACE9D2B161A6F88278E204FDD8DE185F1FF007D173F8D65
          FF00C14B3F639BFF008B3A6C1F127C1762D79E27D2EDFC8D4B4E817325F5B2E4
          ABA01F7A44C9E3AB2F039500DFFF0082456872E9FF00B3B6BFA84AA545FF0088
          6631647DE448215CFF00DF5B87E15F7255EE8C9BB33F9A074689D91D4AB29C15
          23041A4048390706BF6E3F69EFF827BFC3FF00DA0CDDEB36118F0878CE4CB9D5
          6C62062B97FF00A788B80E4FF7C61BD49C62BF287E3E7ECB7F10BF671D64DA78
          B74765D3E47296DAC5A665B2B9FF00764C707FD9601BDB152D58D134CF63FD99
          7FE0A45E3EF823F64D1BC4AD278E3C231E105BDE4BFE996A9D3F7531C9200FE0
          7C8E00056BF567E077ED0FE06FDA1FC33FDB3E0CD612F04600BAB0987977568C
          7A2CB1E723A1C119538382715FCF4D765F08FE2E789BE08F8E74FF0015F85350
          7B0D4AD1BE65C9315C479F9A29573F3236391F423040204C4E373FA2EA2BCF7E
          01FC65D2BE3E7C29D07C6BA40F2A2D421FDFDA96DCD6D3A9DB2C44FF00B2C0E0
          F19183DEBD0AB4320A28A2803F2B3FE0B19E2196E3E21FC3ED0CB1F22D34B9EF
          02E78DD2CA109FCA115F9E55FA11FF00058BD16483E26780356319115D69335A
          AC9D898A6DC47E1E70FCEBF3DEB37B9B4763F4AFFE08E7E04B4967F885E319A2
          57BD845BE976D215E511B7492807DCAC5FF7CD7E9AD7E647FC11CFC776B15DFC
          42F074D26DBC996DF55B6427EFA2EE8E53F8178BF3AFD28D675FD33C3B6AB73A
          AEA369A65BB388D66BC996242C4121416206700F1EC6AD6C672DCBF4572FFF00
          0B4BC19FF436E87FF83187FF008AADAD235CD3BC4169F6AD2EFED752B6DC53CE
          B499654DC3A8CA9233CD324FCCBFF82C5F80ED2D35EF87DE3082354BBBD82E74
          DBA70B82C2228F164F73FBC907E55F9C35FA5BFF00058FF185ABC9F0E3C2D1C8
          1AF63177A94F1E79446D91C47F12B2FF00DF35F9A559BDCDA3B1FA27FF000471
          F124D078DFE22681BC982EB4FB6BDDB9E034523267F29BF41597FF000588FF00
          92BBE06FFB023FFE8F7AB5FF000474D21E6F897F10354084A5B6930DB17C700C
          936E03F1F28FE555FF00E0B10847C5BF02B63E53A23807DFCF6FF1A7D05F68FC
          FEAFD6FF00F823F7FC906F177FD8C6FF00FA4D057E4857EB77FC11F4FF00C586
          F170FF00A98DFF00F49A0A51DC72D8FBCABF37BFE0B2BFF201F85BFF005F3A87
          FE83057E90D7E6F7FC1654FF00C48BE168EFF69D43FF0041B7AB7B19C773F302
          BF4D7FE08CDFF1E9F167FDFD2FF95D57E6557E9BFF00C119948B2F8B0D8F94C9
          A5807F0BAA85B9A4B63D47FE0ADDFF0026C7A67FD8C96BFF00A22E2BF1DEBF62
          3FE0ADDFF26C7A67FD8C96BFFA22E2BF1DE896E11D8FB8BFE090BFF2727E22FF
          00B156E7FF004AED2BF5CF57D462D234ABDBE9CED82DA179A43E8AAA49FD057E
          467FC1217FE4E4FC45FF0062ADCFFE95DA57E977ED45E22FF8453F672F895A98
          6D9245A05EAC4DE923C2C89FF8F30AA5B112DCFE7EF5AD4A5D6758BED427399E
          EA779E43EACCC58FEA6BEA0FF8262E91FDA5FB5F7862E319161697D73F4CDBBC
          7FFB52BE533C9AFB8BFE0913A47DB7F68DD7AF5972967E1C9C83E8ED71028FD3
          754ADCD1EC798FFC1453C0FF00F083FED6BE3358E3D96BAAB43AAC2718DDE6C6
          A643FF007F449517FC13D3C74DE04FDACFC112349B2DB54964D2665CE370990A
          A0FF00BF9E59FC2BE88FF82C5F81FECBE2FF0087FE2F8E3E2F2CA7D2E6703A18
          9C4880FD7CE93FEF935F04FC39F10B784BE20F8675C47313E99A9DB5E2B8FE13
          1CAAF9FD287A312D51F46FFC14E3C74DE32FDAC35DB3593CCB6D02CEDB4B8883
          C709E6BFE4F338FC2B85FD87BC0FFF000B03F6AAF875A7347E6436FA92EA3282
          38DB6CA67E7D898C0FC6B8AFDA0BC42FE2BF8EBF10757790C82F35EBD95189FE
          033BED1F40B81F857D6FFF000482F03FF6BFC66F1678A248F7C3A36902D9188F
          BB2DC48369FAEC8641F8D1BB0D91CFFF00C15AB48FECEFDA734FBA0B817DE1EB
          6989F52259E3FE482BE2B8D8A48AC0E0820822BF42BFE0B1BA4793F117E1EEA9
          B7FE3E74BB8B6DDEBE5CA1BFF6AD7E79D0F708EC7F47FF000EFC423C5BF0FF00
          C33AE06DC353D32DAF370EFE644AF9FD6BF307FE0B11FF002567C0BFF6057FFD
          1ED5F777EC43E23FF84A7F64FF008677BBB7F95A4A5967FEB833418FC3CBC57C
          23FF000588FF0092B3E05FFB02BFFE8F6AA7B111DCFCFEAFD69FF823DFFC910F
          197FD8C07FF49E1AFC96AFD69FF823DFFC910F197FD8C07FF49E1A98EE5CB63C
          0FFE0AF9E2196F7E3D785F47DD9B6B0F0FA4CAB9E924B3CBBBF48D2BE12AFBA7
          FE0AF5A0CB65FB41786F55DB8B6BEF0F451AB7AC91CF36E1F93A7E75F0B50F70
          8EC7EA57FC11DBC09690F837C79E336883DF5CDFC5A4C7215E638E38C4AE01FF
          0068CA99FF00716BF45ABF3CBFE08EDE32B5B9F877E3CF0A7998BCB3D523D4C4
          64FDE49A258F23D7060E7EA3D6BF436AD6C672DC28A28A649F81DFB6DF8865F1
          37ED5DF132EE662ED16AF259824E70B0010A8FCA315E215ED5FB69E852F877F6
          ABF89D6B32957935A9AEC0231F2CD8994FE520AF15AC8DD6C7EE3FFC139BC056
          9E07FD93FC2324312ADDEB425D56EE40B8323C8E4213F48D635FC2BE99AF9AFF
          00E09DBE38B5F1B7EC99E0C10481AE7494974BBA8C1C98DE290ED07EB1B46DF4
          615F4A5688C5EE1475A28A623F06FF006EFF00025A7C3BFDABBC7FA65846B0D9
          4D769A84488BB557ED1124CC00EC03C8C07D2BC0EBE82FDBE3C6F6BE3DFDACBC
          7F7F632096D2DAEA3D39194E4136F1242F83E9BD1EBE7DAC99BAD8FDBAFF0082
          6778825D77F643F0AC533177D3AE2F2CC31393B44EEEA3F00E07D00AF9EFFE0A
          6FFB1B6A3ACEA53FC5EF05D83DEB1880F1069F6C9990045C2DD2A8EA36801F1D
          3686E9B88F7FFF0082646872E8FF00B21F8666954A1D42EEF2ED41183B7CF740
          7F1F2F3F422BEAA23230791576BA32BD99FCD0118A7C33496F2A4B13B452A10C
          AE870548E841AFD93FDA7BFE09A7E07F8CC6F35DF0798BC11E2E933231823FF4
          0BB73CFEF221F7093FC69EA495635F95BF1A3F67FF001D7C01F109D23C69A14F
          A6B313F67BC51BED6E80FE28A51F2B76E3A8CF201A96AC689A67D37FB327FC14
          FF00C63F0BFEC9A1FC4249FC6DE1A4C22DEB38FED2B65F67638980F4721BFDBC
          0C57EA67C26F8C9E0FF8E1E1487C43E0DD6A0D634F7C2C810ED9607C64A4A87E
          6461E847B8C820D7F3A95E9DFB3CFED03E27FD9CBE21D9789FC3B72E620CA97F
          A733910DF419F9A371F9E1BAA9E47B8989C6FB1FD09515CD7C36F1FE93F153C0
          7A1F8B7439BCED2B57B54BA849C6E504728DE8CA72A476208AE96B4320A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800AF98BFE0A1233F03EC3FEC3507FE8A
          9ABE9DAAD7DA6DA6A90886F2D61BB881DC1278C3AE7D706B9B1347DBD1952BDA
          E8F5F28C72CB31F4718E3CDC8EF6DAFF0033F14769F4346D3E86BF67FF00E10D
          D03FE809A77FE02C7FE147FC21BA07FD0134EFFC058FFC2BE5FF00B025FF003F
          3F0FF827ED3FF114697FD023FF00C0D7FF00227E306D3E868DA7D0D7ECFF00FC
          21BA07FD0134EFFC058FFC28FF00843740FF00A0269DFF0080B1FF00851FD812
          FF009F9F87FC10FF0088A34BFE811FFE06BFF913F18369F4346D3E86BF67FF00
          E10DD03FE809A77FE02C7FE147FC21BA07FD0134EFFC058FFC28FEC097FCFCFC
          3FE087FC451A5FF408FF00F035FF00C89F8C28A77AF07AD7ED6695FF0020CB4F
          FAE29FC8551FF843740FFA0269DFF80B1FF856B8014000600E8057B19765EF03
          CD795EF6E9DAE7C0715F14C78915151A3C9ECF9BADEF7B792EC2D14515EC9F9F
          051451400514514015356D22C75ED3AE34FD4AD21BFB1B85292DBDC461E3917D
          0A9E0D7C91F17FFE09F9A56B524FA8F80B501A35CB65BFB2EF8B3DB13E88FCB2
          7D0861F415F61515C988C2D1C52B558DFF0033DCCAB3BC7E4D53DA60AAB8DF75
          BA7EA9E9F3DFCCFC85F881F01FC79F0C6593FB7FC377B6F6C9FF002FB0A79D6E
          47AF989951F4241F6AE0718AFDB7650E0860083D8D703E29F805F0EFC66EF26A
          DE0FD2AE267FBD3C76E2195BEAE9863F9D7CDD6C875BD19FDFFE6BFC8FD7B01E
          27E8A38FC3EBDE0FFF006D7FFC91F90D457E976AFF00B067C2AD4989B7B4D4F4
          B07B5A5F3301FF007F03D7393FFC13A7C04CC4C3AFF88631D83CB037FED215E7
          CB25C5ADACFE67D553F117239ABC9CE3EB1FF26CFCF4A2BF43EDBFE09D7F0F93
          1E7EB9E2394FFB13C0A3FF00451AE8746FD83FE14E96EAD7165A96AB839C5E5F
          3007FEFDECA239262DEF65F3154F1172482BC5CE5E91FF00368FCCF0A58E0024
          FA0AF5BF869FB2C7C45F89F244F65A1CBA669AE46751D541B78B1EAA08DCE3FD
          D06BF4A3C23F05BC0BE04647D0BC2BA5D84E9F76E16DD5A61FF6D1B2DFAD7698
          C57A7472149DEB4EFE4BFCFF00E01F2198F89D3945C32FA16FEF4DDFFF00255F
          E6FD0F00F81BFB1C784BE124B6FAA6A047897C49190CB79731810C0DEB147C80
          47F79B278C8C57D014515F4B46853C3C792946C8FC771F98E2F34ACF118CA8E7
          2F3E9E496C97920A28A2B73CD0A28A2800A28A2800A28A28038FF89BF09FC33F
          177403A4F8974E5BC8972D0CEA76CD6EC47DE8DFA83EDD0E3906BE0DF8BDFB0B
          F8CFC0F35C5EF8654F8B346525956018BC8D7D1A2FE3F4CA649F415FA454579B
          8BCBE862F59AB3EEB73EBF23E29CC7217CB8797353EB196ABE5D53F4F9DCFC4D
          BCB1B8D3AE64B7BA825B6B88CED78A6428CA7D083C8A86BF653C5FF0DBC2DE3F
          B6F23C45A069FABAE301AE605674FF0075FEF2FE04578AF89BF60AF85FAE176B
          08753D01CF20595D974CFD250FFA115F335722AD1FE1C935F71FB160BC4BCBAA
          A4B174A54DF95A4BF47F81F9AB457DD1AAFF00C13734F93274DF1C5CC1E8B75A
          7ACBFAAC8BFCAB9F9BFE09BBACAE7CAF1AD8BFFBF64EBFFB31AE1794E317D8FC
          57F99F4D4F8E787EA2BFD62DEB197FF227C6F457D8F6DFF04DED698FFA478D2C
          231FF4CEC9DFF9B0AE9345FF00826EE970B03AB78D6EEE8775B3B1587F5677FE
          544729C64BEC7E2BFCC2A71CF0FD357FAC5FD232FF002B1F0A56BF867C21AE78
          CF515B0D0B49BCD5EF1BFE5959C2D2103D4E0703DCF15FA49E13FD87FE15F860
          A3CFA55D6BD32F224D52E99867FDC4D8A7F106BDABC3FE19D23C29A7A58E8BA6
          5A695669D20B381624FAE140E7DEBD1A3915593BD5924BCB53E4B1FE26E0E9A7
          1C0D194DF797BABF0BB7F81F18FC12FD806632DAEADF116E55230438D0ECDF25
          BDA59474F7099FF7857DABA468F63A069B6FA7E9B690D8D8DBA08E1B7B740891
          A8EC00E055CA2BEA70D84A3848F2D25F3EA7E2D9C67D8FCF2AFB4C64EE96D15A
          457A2FD5DDF98514515D87CF051451400573BA97C3AF0A6B37D2DEEA1E19D1EF
          AF2520C9717363149239C60658A9278005745454B8A96925735A756A5277A726
          9F93B1CA7FC2A6F047FD09DA0FFE0B21FF00E26A5B4F863E0EB0BA86E6DBC29A
          25BDCC2E248A68B4F855D181C8652172083C822BA6A2A7D943F957DC6CF19896
          ACEA4BEF61451456872051451401CABFC29F0548ECCDE10D09998E493A6C3927
          FEF9A4FF00854DE08FFA13B41FFC1643FF00C4D7574565ECA9FF002AFB8ECFAE
          627FE7ECBEF660E8FE02F0CF87AF45E697E1ED2B4DBB0A544F69651C4E01EA37
          2A838ADEA28AB51515648E7A952755F354936FCF50A8E7823B985E29A3596270
          5591C65581EA08EF52515467B6A8F29F127ECB3F0ABC553B4D7DE0CB08E56392
          D625ED727D711328AE61BF61BF846D3071A25DAA8FF9663509B69FFC7B3FAD7B
          ED15C92C261E6EF2A6BEE47BB4B3ECDA8C7929E2AA25DB9E5FE6797F853F663F
          85FE0C9566D37C1DA7B4CA7225BD0D74CA7D4194B60FD315E9C88B1A85501540
          C000600A7515BC294292B42297A1E6E271989C64B9F1352537DE4DBFCC28A28A
          D0E40AF3FF0018FC01F879E3D9E49F5BF0969B757321CBDCC71793339F532465
          58FE26BD028A89C21515A6935E674D0C4D7C2CFDA61E6E12EE9B4FF03C0EEBF6
          1DF84570D98F41B9B619E916A1391FF8F31AD9F0FF00EC85F097C3B70B3C1E10
          B7BA957BDFCD2DCA9FF803B15FD2BD8E8AE6583C345DD535F723D69E7F9BD48F
          24F1751AFF001CBFCCABA669765A2D94567A7DA41636910C4705B4623441E814
          00055AA28AEB4ADA23C16DC9DDBBB0A28A2988E7351F86FE13D5EF65BCBEF0C6
          8F797729DD24F716113C8E7D4B15C9AAFF00F0A9BC11FF00427683FF0082C87F
          F89AEAE8ACDD383D5C51D6B17888AB2A92B7AB39AB2F867E10D36EE1BAB4F0AE
          8B6B750B89229A1D3E247461C82A42E411EA2BA5A28AA8C631F8558C6A55A955
          DEA49BF5770A28A2A8C828A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A00E1BE3978BCF80FE1178B
          35C47F2E7B5B09040F9C62671B23FF00C7D96BF2009C926BF44FFE0A13E2DFEC
          7F847A6E891BED9B58D4177AE7EF45102EDFF8F98ABF3B2BE173CABCF8854FF9
          57E7FD23FA63C36C17B0CAE7896B5A92FC23A2FC79828A28AF9C3F5B0A28A280
          0A28A2800032715FAF1F00BC1DFF000817C1BF0968A53CB9A1B049275C74964F
          DE483FEFA76AFCB8F839E15FF84DFE2A78574364F321BCD461499719FDD06064
          FF00C74357EC3018007A57D76434B59D57E9FABFD0FC1FC4FC6DA386C0A7DE6F
          F25FFB70B451457D79F820514514005145140051451400514514005145140051
          451400514514005145140051451400514514005145140051451401F23FED65FB
          21278C96EFC63E0AB558F5E00CB7DA64430B7BDCBA0ED2FA8FE2FF007BEF7C03
          34325BCAF14A8D1C884AB238C1523A822BF6DABE55FDAC3F64687E21C573E2DF
          07DBA5BF89D14BDD58A00A9A801DC7612FBF46EFCF35F2B99E57CF7AF416BD57
          7F35E67EDBC1BC6AF0DCB976672F7368CDFD9F2979767D3AE9B7E78D1525D5AC
          D63732DBDC44F04F1314922914AB230382083C820F6A8EBE30FE854D3D505145
          140C28A28A0028A28A0028A28A00F40F82DF1AF5FF00823E2B8F56D1E5F36DA4
          C25EE9F231F2AEA3CF43E8C39C37507D4120FEA2FC28F8B1A07C62F0A41AEE83
          73BE36C2CF6CE4096DA4C728E3B1F7E84722BF1EABB8F843F1835FF831E2C875
          BD0E7E0E12EACE427C9BA8F3CA38FE47A83D2BDBCBB3296125C93D60FF000F43
          F38E2CE11A59F53788A168E222B47D25E4FF0047D3D0FD80A2B84F83DF18F40F
          8D5E138B5AD126C48B84BBB1908F36D64C7DD61E9E8DD08FC40EEEBEFE138D48
          A9C1DD33F96F1187AB84AB2A15E2E338BB34F7414514559CE7E237FC14D7FE4F
          0FC5DFF5ED63FF00A4B157CB15F53FFC14D7FE4F0FC5DFF5ED63FF00A4B157CB
          1593DCDD6C7EA9FC04FD992D7F6A9FF827C7C35F0BDE6BD3787E2B2D62F35217
          10DB89CB95B8BB8F660B2E3FD6E73EDD2B63C33FF0480F871A7DDA4BADF8B7C4
          3AC44BCF9107936CAC7DCED638FA107DEBD53FE09A5FF266FE08FF00AEB7FF00
          FA5B357D435A58C9B699E63F07FF0066AF86DF022D7CBF067856CB4CB92BB5F5
          075335DC83B8699F2F8FF64103DABD3A8A299278AFEDA5FF0026ABF13BFEC0B3
          7F215F8135FBEDFB697FC9AAFC4EFF00B02CDFC857E04D448D61B1EE3FB107FC
          9D87C32FFB0B27FE82D5FBC7A868DA7EAF03437D636D790B0C3477112BA9FA82
          2BF073F620FF0093B0F865FF006164FF00D05ABF7BE9C499EE7E557FC154BF66
          AF0A7C368FC33E3DF096916BA026A774FA7EA36763188A07976178E454180AC4
          2C81B03070A7AE49FCF4AFD75FF82BFF00FC9BD785BFEC6787FF00496E6BF22A
          A5EE5C763EFEFF00823C5F4B1FC60F1BD9862219743595973C1649D003FF008F
          B7E75EA9FF000577F8373EB7E0DF0C7C48B080C8DA2C8DA6EA25464882560627
          3E8164CAFD6615E47FF047CFF92E1E31FF00B178FF00E94C35FAA1E34F07E95F
          107C27AB786F5CB55BDD2354B67B5B981BF891860E0F623A823904023A552D51
          0DDA47F3735EC9FB29FED23AB7ECC5F14ED7C4D651B5EE953AFD9755D38363ED
          36E482719E8EA40653EA3078272DFDA93F66BD7FF665F89575E1FD4E392E7489
          D9A6D2755DB84BCB7CF073D03AE4065EC7D8A93E3B51B1A6E7F44FF08BE35F83
          BE39F8560D7FC1DAD5BEA968EAA65855809ED9C8FF0057347D5187A1EBD46460
          D7735FCDAF867C5DAE782F534D47C3FAC5FE87A827DDBAD3AE5E0947D190835E
          83A87ED63F19754D3CD95CFC4FF14BDBB295651AA4AA581EA0B0604FE26AB988
          E43F5FBF6B3FDB43C21FB347866EE01776FAC78E26888B1D0A190332391F2C93
          E0E638C7079C16E8BDC8FC40F16F8AB54F1C789F55F106B574F7DAB6A77325DD
          D5C3F5791D8B31C740327A0E074159D757535F5C4971713493CF2316796562CC
          C4F5249EA6A2A4DDCA4AC2AA9760A0649380057EF87EC5FF000825F825FB38F8
          47C3B7B09835792037FA8230F996E263E63237BA02A9FF0000AFCEFF00F826F7
          EC7977F157C6767F11FC5162D1F833449C4B651CE9C6A57687E5001EB1A11963
          D0B00BCFCD8FD7FE955144C9F43F1F3FE0AEBFF272FA27FD8B16DFFA53755F11
          57DBBFF0575FF9397D13FEC58B6FFD29BAAF88AA5EE5AD8FD88FF82499C7ECC5
          A97FD8C775FF00A26DEBE96F8BFF001FBC07F02B419754F19788AD34B5085A2B
          4DE1EEAE0F658E21F3313D338C0EE40E6BF2B7C2DE26D63C29FF0004CBBEBBD1
          355BDD22E9FC7DE534F6170F0BB21B54CA96520E0E071EC2BE3BBFD46EB55BB9
          2EAF6E66BBB990EE79A790BBB1F524F269DEC472DD9ED7FB5DFED49AB7ED4BF1
          23FB66785F4EF0FE9EAD6FA4696CC09822241677238323900B11D30A390B93E1
          9457AF7ECC7FB367893F699F8896DE1FD1A17834B85964D575664CC565067927
          D5CE0854EA4FA00489DCBD8FB5BFE0909F05A7813C53F142FE02914C9FD8BA63
          3AFDF019649DC7B6562504770E3B1AF73FF82A4785E7F10FEC9DA9DDC09BC68F
          A9DA5FC800E76EE30923E9E703F4CD7D2FF0F3C05A37C2EF04E8DE14F0FDB0B4
          D1F49B65B6B78FA9C0EACC7BB312589EE493DEA0F8A5E00B1F8A7F0E7C47E11D
          44EDB3D66C65B37900C98CBA90AE07AA9C30F702B4B69632BEB73F9C8AFA9FFE
          09B5F17B4CF847FB4BD8B6B5751D8E97AFD94BA3497533058E27764788B13D01
          789573D06FC9E335F3CFC42F026AFF000C7C6DAD78575EB66B4D5B4AB97B69E3
          3D320F0CA7BAB0C303DC107BD73C0E2B335DCFE97C1C8C8AF83BFE0AD1F17F4B
          D0BE0EE9BF0FE2BA8E4D775DBD8AEA5B55605A2B48896DEC3B6E902019EBB5F1
          F74D7E78F867F6C0F8CFE10D0A3D1F4AF88DAE5BE9D1208E285EE3CDF2D40C05
          46704A81D80231DABCC7C47E26D5FC61ACDCEADAEEA777AC6A972DBA6BCBE9DA
          69643EACCC49354D92A36666D7DCDFF048AF0BCFA9FED03E20D6827FA2697A14
          88CF8E924B2C6107E2AB27E55F0CF5AFD98FF8260FC05B9F84DF0366F126AF6C
          D6DADF8C248EF7CA71868ECD148B7047A9DEF27D245EE292DC727A1F64521E86
          9690F435A189FCE8FC67FF0092C1E39FFB0E5F7FE8F7AE3D7EF0FAD761F19FFE
          4B078E7FEC397DFF00A3DEB8F5FBC3EB591D07F471F0BBFE49A784FF00EC1369
          FF00A256BA7AE63E177FC934F09FFD826D3FF44AD74F5A9CE7E6BFFC15F7E0DC
          D756DE13F89D630174B653A2EA4EA3EE296325BB1F6DC65527D59077AFCC7AFE
          8F3E23FC3ED1BE2AF81B5AF097882DBED5A46AD6CD6D3A0FBC01E8EA7B329018
          1EC541AFC15FDA3BF67BF11FECDDF126F7C2FAF42D25BE4CBA76A4A988AFADF3
          F2C8BE87B32FF09C8F4261A358BE8747FB1FFED43A97ECB9F13D35A48A4BFF00
          0EEA0AB6DAC69D191BA6841C874CF1E62124AE7AE597203647EDDFC2EF8B9E12
          F8CDE16B7F10783F5BB5D674E9541630B8F3216233B254FBC8E3FBAC01AFE73E
          B67C2BE35F107817525D43C39AE6A3A0DF8E973A6DD3DBC9FF007D210692761B
          8DCFE91EBE62FDB07F6DEF0AFECE1E1ABDD3B4EBCB6D6BE204F194B3D26170E2
          D588E25B9C1F9146410A7E66E00C0CB0FC91D57F6ADF8C7AD69ED6379F137C51
          2DAB2EC641AA4ABBC7A310C09FC6BCB679E4B999E59A46965762CCEE72CC4F52
          49EA69F312A3DCB7AF6B97DE27D6F50D5F54B97BDD4AFEE24BAB9B994E5A595D
          8B331F72493556DEDE4BB9E38218DA59A460888832CCC4E0003B9A8EBEFAFF00
          8267FEC7975E37F15597C57F15D8B45E19D265F3347B79D71F6EBA53C4B83D63
          8C8C83DDC0C7DD6153B96DD8FD0EFD95BE1337C11F801E0DF08CE812FED2C84B
          7C073FE932932CC33DF0EECA0FA28AF58A43D2BF07BE377ED13F1574BF8CDE3C
          B2B2F897E2FB4B3B7D7AFA186DE0D76E9238916E1C2AAA87C00000001C002B46
          EC6495CFDE2ACCF12786B49F1868979A3EB9A75B6ADA55E4662B8B3BC8849148
          A7B153C1AFE7EFFE1A5FE2F7FD153F1A7FE14177FF00C7291BF695F8BAEA55BE
          2978CD948C1075FBBC1FFC894B98AE43B3FDB7FE0AE81F017F684D6BC33E18B8
          3268CD1457B0DB33EF7B3F3464C2CDD4E3A8CF3B597393C9F04AB3A96A779ACD
          FCF7DA85D4D7D7B3B1796E2E643249231EA598F24FB9AAD50687EA8FFC11CBC4
          77777E00F887A148CCD6563A8DB5DC20F40F346EAF8FFBF095FA1F5F157FC129
          BE155E781BF67FBDF11EA113C171E29BF375046EBB4FD9A35D91B63AFCCDE630
          F50548EB5F6AD68B6307B8514514C47C5FFF000553F847378FBF67D83C4D6511
          96FBC25782EDD54649B59311CD8FA1F2DCFB2357E37D7F4ADAAE9769ADE9977A
          75FDBC77763770BC13DBCABB9258D8156561DC104823DEBF0B7F6CDFD94B56FD
          98BE244D04714B75E0ED4E479B46D448246CCE4C0E7FE7A26403FDE186EE4089
          2EA6917D0F31F831F16F5CF81DF12745F19F87A40BA869B2EE31484F973C6461
          E2703AAB2920FA6723902BF457FE0A2BF13ECFE32FEC37F0EFC6BA7DB4D636BA
          CEBF6B70B6D3905E23F65BB0CA48E0E18119EE39E2BF2D2BF40BF689FF009459
          FC14FF00B0D41FFA2AFA9229EE8FCFEDC7D4D7E967EC4DFB59FC3FFD9B7F642B
          A97C4BAAA5C6B8DAC5DC969A0DA307BCB8CA47B4EDFE04241F9DB03838C9E2BF
          34A8A49D86D5CEFF00E3AFC68D77E3F7C4DD5FC69AFB2ADD5EB858ADA3398ED6
          15E23893D9477EE724F24D701457BDFEC79FB2CEB1FB4E7C4CB5B1104D6FE11D
          3E449B5AD4D461638BAF948DFF003D1F18039C72C46051B86C7E88FF00C12A3E
          125C780FE005DF89AFE1F26F3C597BF6A881186FB2C40C7167EADE6B0F6607BD
          78FF00FC1647C2F3FDA3E1AF8891336DB6F2C257FEEB663741F88F33FEF9AFD2
          6D0F45B1F0DE8D61A4E996D1D969D63025B5B5B443091448A15540F40001F857
          847EDD9F0267F8FBFB3CEB5A469B01B8F10698EBAB6991A8CB49344183463DDE
          369140FEF15F4ABB68649EB73F092BF48BFE0907F17F4BD2EF7C5FF0EB50BA8E
          DAFB50923D534D49180F3D954A4C8B9EAC1446C00E480C7F84D7E6FC91B43232
          3A94752559586083E95369FA8DD6937D05ED8DCCD6779038922B8B7729246C0E
          432B0E4107B8A85A1AB5747F4B15F925FF00056CF8BFA5F8CFE297867C19A55D
          47787C2F6F3B5F3C2C1952E67299889FEF2AC484FA17C750457CE973FB67FC70
          BBD14E952FC4DF101B529B0B2DD6D988F7940DFF008EEAF1A9E792E6679A691A
          596462CEEE72CC4F524F7354DDC951B0CAFD62FF00823DF85E7B0F847E35D7A4
          4DB0EA3AC25B444F5610C4093F4CCD8FA835F94FA4E9579AEEA967A6E9F6D25E
          5FDDCC96F6F6F0A96796462155540EA4920015FBFF00FB2D7C1A5F809F02BC2D
          E0E7D8D7F6B6FE75FC88721EEA425E5C1EE0331507D14528EE12D8F9FBFE0ADD
          FF0026C7A67FD8C96BFF00A22E2BF1DEBF623FE0ADDFF26C7A67FD8C96BFFA22
          E2BF1DE896E38EC7DC5FF0485FF9393F117FD8AB73FF00A57695F6EFFC14ABC4
          7FD81FB20F8BE356D92EA32DA5921FADC46CC3F1446AF88BFE090BFF002727E2
          2FFB156E7FF4AED2BE8BFF0082BFF88FEC3F037C27A2AB6D7D435E1391FDE48A
          09011F9C887F0A6B625FC47E4957E8C7FC11B748F3BC5BF12F54DBFF001ED656
          56D9F4F31E56FF00DA55F9CF5FA9FF00F0470D23C9F01FC46D536FFC7CEA56B6
          DBBD7CB89DB1FF00917F5A4B72A5B1E97FF0554F03FF00C251FB2E4DAB247BA6
          F0F6A96D7C580E446E4C0C3E999949FF0076BF196BFA1DFDA1BC0FFF000B27E0
          678EFC34B1F9B3EA3A3DCC502819FDF7964C47F070A6BF9E361B5883D4714E42
          8EC2CD33DC4AF2C8E6491D8B3331C924F526BF5DBFE091BE07FEC3F809AF788E
          58F6CFAEEB0EA8D8FBD0C08A8BFF008FB4D5F90FD6BF7EFF00638F039F877FB3
          0FC39D19A2F266FEC98EF2642305649F33B83EE1A523F0A23B84B63E46FF0082
          C9E91E7786FE18EA9B7FE3DEEEFAD89FFAE890B7FED235F97B5FAF3FF0579D23
          ED7FB3C7872FD572F67E238549F447B79C1FD42D7E43527B8E3B1FB3BFF04AAF
          11FF006DFECA76D65BB77F646B179658FEEEE2B3FF00ED6AF98FFE0B11FF0025
          67C0BFF6057FFD1ED5E95FF0470F11FDA3C15F11F412FF00F1E77F6B7A173FF3
          D637427FF200FD2BCD7FE0B11FF2567C0BFF006057FF00D1ED4FA12BE23F3FAB
          F5A7FE08F7FF002443C65FF6301FFD2786BF25ABF5A7FE08F7FF002443C65FF6
          301FFD278694772A5B1B3FF055AF82F3F8FBE0969FE31D3A0F3AFF00C2370D2C
          E14658D9CDB5653EFB59626F650E6BF1F6BFA57D4F4DB5D674DBAD3EFADE3BBB
          2BA89A09EDE650C9246C0865607A82090457E217EDB5FB1CEAFF00B33F8DA6BE
          D3ADE7BDF87FA94C5B4DD4305BECEC727ECD29ECEBCE09FBEA32390C0392EA4C
          5F43CD3F672F8FBAEFECDDF1434FF18686AB7223536F7B6123158EF2DD88DF1B
          11D0F0181E70CAA707183FB5FF00023F6B1F86FF00B42E936F3F8675FB78F557
          5CCDA1DF3AC37D0B6391E593F381FDE4DCBEF5F8034F86692DE55922768E4421
          95D0E0823A106927629C6E7F4B80E696BF9E7D0BF693F8B1E19B74B7D2FE24F8
          AACAD93EEC11EB13F96BF45DD8FD2BF453FE0951F193C71F162EBE258F18F8A7
          53F120B14D38DA8D46E1A5F2779B9DFB73D33B573F41549DC871B1E45FF0571F
          8353E83F12F42F88F69013A76BB6CB6179228E16EE11F2163FED45B40FFAE4D5
          F0057F441F1DFE0CE8BF1F7E17EB5E0BD71765BDF47986E55417B59D798E55F7
          56EDDC647426BF053E317C20F127C0DF1FEA5E11F14D91B4D46CDFE59064C571
          11FB92C6DFC48C3907EA0E08204B4545F43DA3F618FDB027FD97BC71716FAB24
          D7BE07D6991751B7846E92DDC7097118EE464865FE25F755AFDA4F0478F7C3BF
          127C3B6BAEF85F59B3D7349B9198EEACE50EB9EEA71CAB0EEA7047702BF9BEAE
          8BC1BF11BC55F0EEF1AEFC2DE24D57C3B72DF7A5D2EF24B7661E8761191F5A13
          B0DC6E7F47A4E2BE36FDB7FF006F4D07E09F86F51F0A7837538356F885751B41
          BAD5D648F49CF064948E3CD1CED8FA8382C00C06FCB8F10FED43F177C57A7BD8
          EABF123C4D7766EBB5E03A9CAA8E3D180601BF1AF31662EC4B1249EA4D372254
          7B8B34CF712BCB2BB4923B16676392C4F524D68786BC3B7FE2EF11699A1E956E
          D77A96A5731DA5B409D6491D82AA8FA922B36BF4CFFE0985FB1E5D58DD5BFC62
          F1858B41FBB23C3B6570B8621810D76C0F41B49099EB92DFDD2652B96DD8FD00
          F849E00B6F857F0C7C2FE11B421E1D1B4E86CFCC031E632200CFF566CB7E35D6
          D3643846FA1AFE7BAE7F696F8BAB71281F14BC66006200FF008482EFD7FEBA56
          8DD8C92B9FD09D73FE3BF007877E26F862F3C3DE29D22D75AD1EED76CB6B749B
          97D981EAAC3A860410790457E047FC34BFC5EFFA2A7E34FF00C282EFFF008E53
          25FDA4BE2DCF1B4727C50F19491B0C32B6BF74411EE3CCA5CC57216BF69CF85F
          A67C18F8F1E31F0668D7C751D2F4BBB096F33306608E8B208D88EAC9BF613C72
          A781D2BCBEA4B8B896EE79279E479A6918BBC923166662724927A9351F5A8343
          F62BFE092DE23BBD67F665BFB0B96678B49D7EE6D6DB3D16368A198A8FF81CAE
          7F1AFB5ABE62FF008272FC2BBBF857FB2E6831EA313DBEA3AECD2EB734122ED6
          8C4A1562047BC51C679F5C57D3B5A2D8C1EE1451453105145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451401F9F
          5FF0515F127DBFE24F8774457DC9A7E9A6761FDD7964391FF7CC687F1AF932BD
          7FF6B7F109F127ED09E2F9B7663B6B85B241D97CA45423FEFA563F8D79057E61
          8FA9ED715525E7F9687F66F0CE17EA7936168FF7137EB2F79FE2C28A28AE13E9
          828A28A0028A28A00FA43F607F0D0D6FE3B25FBA6E4D274F9EE831E819B6C43F
          1C48DF957E9457C4BFF04DDD05445E36D65D7E62D6D691B7A0F9D9C7EA9F957D
          B55FA164F4F930917DDB7FA7E87F29F88189FAC67B521D20A31FC39BF3905145
          15ED9F9C05145140051451400514514005145140051451400514514005145140
          0514514005145140051451400514514005145140051451401F31FED57FB25DB7
          C52B6B8F13F85A18ED3C5D126E9601854D4140E87B0931D1BBF43D88FCEABFB0
          B9D2EF67B3BC824B5BB81CC72C1329578D81C1520F2083DABF6C6BE70FDA9BF6
          51B3F8BF652F883C3D1C565E318139E8B1DFA81C239ECF8E15FF0003C60AFCC6
          6795FB6BD6A0BDEEABBFFC1FCCFD9783B8D1E05C72ECCA57A5B464FECF93FEEF
          E5E9B7E6B5156B55D2AF343D4AE74FD42DA5B3BEB690C535BCCA55E370704107
          A1AAB5F12D5B467F4626A494A2EE985145141414514500145145001451450076
          1F0AFE2AEBFF0007FC576FAF68173E54C9F2CD6EF9315CC79E6375EE0FE60F23
          06BF513E09FC6ED03E387855355D224F26F22012F74E918196D643D8FAA9E70D
          D0FB1040FC8BAEA7E1B7C4AD7BE1478AAD75FF000FDD9B6BB84E1E36E639E3EF
          1C8BFC4A71FC88C100D7B197E633C1CB965AC1F4FD51F9FF001570A50CFE97B5
          A768D78AD1F7F2979767D3D343F63E8AF33F813F1E741F8E9E175BFD39C5AEA9
          000B7DA648D992DDCF71FDE43D9BBF7C10457A657E834EA46AC54E0EE99FCAF8
          AC2D7C0D6961F111719C5D9A7FD7FC39F88FFF000534463FB61F8B7009FF0046
          B1EDFF004EB157CB1B1BFBA7F2AFE94EE347B0BB94CB3D95BCD21EAF244AC4FE
          24547FF08F697FF40DB4FF00BF0BFE155CA73A958F9BFF00E09A608FD8DFC119
          18FDEDFF00FE96CD5F505476F6D15A442282248635E891A8503F01525512C28A
          28A0478AFEDA233FB2AFC4EC73FF001259BF90AFC0BF2DFF00BADF957F4B8E8B
          2295750CA7A82320D41FD9967FF3EB0FFDFB152D5CA52B1F835FB10A30FDAC3E
          19E548FF0089B276FF0065ABF7BAA08EC2DA270C96F1230E8550022A7A69581B
          B9F0A7FC15F949FD9EBC2D804FFC54F0F4FF00AF5B9AFC8BD8DFDD3F957F4B37
          5676F7D184B8823B8407216540C01F5E6AAFFC23DA5FFD036D3FEFC2FF008526
          AE352B1F94DFF047D523E3878C7208FF008A78F5FF00AF986BF5A6AADAE99676
          2E5EDAD20B772305A28C2923F0156A9A5625BBB386F8C7F05BC25F1E3C1773E1
          8F18698BA869F2FCF1C8A76CD6D26389627EAAC3D7A1190410483F931FB44FFC
          134BE24FC23BCBAD43C296B2F8F7C2E09649B4F8F37B0AFA4900CB311FDE8F70
          E3242F4AFDA0A286AE34DA3F9A5BDB1B9D3AEA5B6BBB796D6E22629245321474
          61D4107906A1AFE8E3C5BF0BBC1BE3E00789BC29A2F88303683AA69F15C103D8
          BA9C571D6FFB25FC17B6B8F393E16F84F7839F9F498597FEF92A454F295CE7E0
          97853C15E20F1DEAD1E97E1CD1350D775193EEDAE9D6CF3C87DF6A8271EF5F7E
          7ECBBFF04ABD5B54BDB4F10FC6161A669A84489E1AB59835C4FDC09E55388D7D
          554963CF286BF4DBC3FE16D1BC27642CF44D26C747B407220B0B648231FF0001
          50056A535113932968BA2D8787349B4D2F4BB3834FD3ACE2586DED6DA3091C48
          A30AAAA38000ED5768A2A883F1F7FE0AE8A4FED2FA26013FF14C5B76FF00A79B
          AAF88B637F74FE55FD2ADD695657B2092E2D209DC0C069635638F4C9150FFC23
          DA5FFD036D3FEFC2FF00854B45A958FC6BB48D8FFC1302EC05249F88438C7FD3
          AAD7CEDE11F82DE3EF1F4EB17873C19AEEB4C7F8ACB4F96441EE582E00F726BF
          A25874FB5B78C4715B431461B78548C001BD71EB538503A003E94728731F91BF
          027FE0945E3CF185E5B5F7C46BC8BC19A270CF656F22DC6A128F401731C791DC
          9623FBB5FA7FF097E0F784FE08783EDBC35E0FD262D2B4D87E672A332CF26306
          495CF2EE71D4FB0180001DA514D2B12DB6145145311F26FEDBBFB0C69BFB4CE9
          CBE20D0258347F1FD943E5C77128C437F18E914C47208FE17C1C74208C6DFC82
          F89BF077C67F0735D9348F18F876FB42BC56214DCC47CB940FE28E419575F752
          457F45F54758D0F4DF10D8C965AAD85AEA56727DFB7BB85658DBEAAC08352D5C
          B52B1FCD6D5BD2F48BED72FE1B1D3ACEE2FEF676D915BDAC4D249237A2AA8249
          FA57F40377FB2AFC1BBEB959E5F85BE1132039CAE8D6EA0FD40400FE35D87853
          E1A7847C0618786BC2DA3787838C30D2F4F8ADB23DF628A5CA3E73F367F631FF
          0082686ADA86B361E33F8BBA7FF676976CCB3DA78627199AE5872A6E47F020E3
          F767E66E8C1470DFA9088B1A2A228555180A060014EA2A92B10DDC290F434B45
          311FCE97C6746FF85C1E38F94FFC872FBB7FD377AE3951B70F94F5F4AFE93DF4
          1D32472CDA7DAB331C92615249FCA93FE11FD2FF00E81B69FF007E17FC2A394D
          39CC8F85DC7C34F09FFD826D3FF44AD74F48AA1142A80AA06001D052D5998579
          DFC71F80BE0FFDA17C172F86FC61A70BAB7C97B6BB8884B8B493181244F8F94F
          B720F4208E2BD128A00FC51FDA17FE09BDF13FE0DDDDCDEE81632F8EFC30A4B2
          5EE93116B98D7D25B7196047729B971C923A57CA5736B3594F243710BC1346C5
          5E3914AB291D4107A1AFE96EB94F177C26F04F8F9B7789BC21A1F881F18DFA9E
          9D0DC301EC5D49153CA68A7DCFE72AB7FC1BE00F12FC43D5D34BF0C683A8EBFA
          83E316FA7DB3CCC07A90A0E07B9E2BF7A6D3F64DF8316570268BE16F84FCC072
          37E910B807E8548AF47D0BC37A4F862C56CB47D32CF49B35FBB6F65024318FA2
          A8029728739F9ADFB2C7FC12B2F1AFACFC47F18D921B68C8923F0B5A4A1DA43D
          47DA2553803FD84249EEC3907F4C74ED3AD347D3EDAC6C6DA2B3B2B68D6186DE
          04091C48A30AAAA3800000002ACD15495886EE21E95FCEEFC7C46FF85E7F113E
          53FF002316A1DBFE9E64AFE88EA8BE85A6CAECEFA7DABBB1C966854927F2A1AB
          8D3B1FCD76C6FEE9FCA97CB6FEE9FCABFA4EFF00847B4BFF00A06DA7FDF85FF0
          A921D1B4FB76DD158DB46DEA9128FE953CA5739FCE4F86FC03E26F18CE90683E
          1ED575A99DB6AC7A7D9C93B13E98506BED8FD95FFE097DE2AF17EB565AF7C56B
          57F0DF86616121D14C98BEBDC7456DBFEA50F7C9DFD80190C3F5A022AF4503E8
          29D4F944E4CADA6E9B6BA3E9D6B61636F1DA595AC4B0C1042A152345002AA81C
          0000000AB34515440514514005731F11FE1AF86FE2DF846FBC33E2BD2A0D5F47
          BC5C4904C3953D9D1872AE3A8604115D3D1401F907FB46FF00C12D3C6FF0FAEE
          E354F86ED278DFC3BCB8B2255351B71E8578137D53E63FDC1D6BA9FDA7F48BED
          07FE098BF0734ED4ECEE34FBFB6D7618E6B5BA89A39626115F655958020FB1AF
          D53AF873FE0AF5FF0026D7E1EFFB1AADBFF496EEA5AB169DD9F9055A7E1FF0C6
          B1E2DD452C343D2AF758BE7FB96D616EF3C8DF455049ACCAFD8FFF00824E5B42
          9FB304F32C48257D76E8348146E6C2458C9EF8A94AE68DD8F93BF677FF00825B
          78FBE21DDD96A9F1049F03F87090EF6AE436A532FA2C7C88B3D332723FB86BF5
          57E16FC29F0BFC19F0759F85FC23A545A4E916D92234C9791CFDE92463CBB9C0
          C93E807400575B455A56316DB0A28A2988FCEEFDB93FE09C571E3BD6350F881F
          0B2DE15D66E499F53F0F6E11ADD487969A0270039EAC87018E4839E1BF317C4D
          E14D6BC19AC4FA56BDA4DEE8DA9C076CB697F03432A1F75600D7F497587E27F0
          37873C6D6AB6DE22D034CD7ADD7A45A9D9C77083F070454B45A958FE6EEB7FC1
          5F0FFC4BF11F5B8747F0BE877FAF6A529C2DB5840D2B01EA703E51EA4E00EF5F
          BD89FB29FC198EECDC8F859E10F30F63A2DB95FF00BE7663F4AF40F0EF84F44F
          08588B2D0B47B0D16CC1C8B7D3ED9208FF00EF940052E51F39F17FEC2FFF0004
          F74F823776FE3AF880B6F7DE350B9B2D3A361243A5E460B16E8F360E323E55E7
          049391F72D14555AC43773E28FF82B6827F663D33009FF008A92D7A7FD70B8AF
          C77D8DFDD3F957F4B3736705EC623B88639D01CED95430CFAE0D55FF00847B4B
          FF00A06DA7FDF85FF0A4D5CA52B1F925FF000486523F693F116411FF0014ADCF
          5FFAFBB4AEEBFE0B21E21371E26F86BA0A13FE8D69797AEA3BF98F1A293FF7E9
          BF335FA736BA5D959485EDED2081C8C168A30A71E99028BAD2ECEF9C3DCDA417
          0E06034B186207A7228B6961736B73F9AAD8DFDD3F957EC2FF00C1247473A77E
          CD3AADDB2E1AFBC45732827BAAC3020FD55BF3AFB2BFE11ED2FF00E81B69FF00
          7E17FC2ADDB5AC36717970431C11E73B2350A3F2142561B95C908C8C57E127ED
          B9FB3BEAFF00017E386BD1B69F2A786357BB96FB47BC48CF92D148C5CC21BA6E
          8C92A475C007A30AFDDCAA3ACE85A6F88AC5ECB55D3ED753B37396B7BC85658D
          BEAAC08A6D5C49D8FC10FD953F67CD67F687F8BDA2E836763349A2C5711CFABD
          F043E5DB5AAB65F2DD03300554772476C91FBF50C296F0A451A2A468A1555460
          003A002A8E87E1CD27C31642CF47D32CF4AB4077082CA058533EBB54015A3425
          606EE7C9DFF053FD1CEA7FB227886E02EEFB05F595CFD333AC5FFB52BF147637
          F74FE55FD2DCF6F15D44D14D1A4D1B754914303F81AA7FF08F697FF40DB4FF00
          BF0BFE149AB8D4AC7E54FF00C11F7C426CBE3378CF4462556FF4317401E85A19
          D147E3899BF5AB1FF0587527E2CF817009FF00892BF4FF00AEED5FAA76DA5595
          949E65BD9C10498C6E8E25538FA814EBAD32CEF9835CDAC370C06019630C40FC
          68B6961736B73F9A9D8DFDD3F957EB4FFC11F148F823E32C823FE2A03D7FEBDE
          1AFB9BFE11ED2FFE81B69FF7E17FC2ACDAD95BD8A14B6822B7427256240A09FC
          284AC372BA27AC9F15785347F1C787EF743D7F4DB6D5F48BD8CC571677718923
          917DC1F7C107A82011C8AD6A2A883F327E3F7FC1242E5AFEE755F84DADC3F659
          18BFF606B521568BFD98A700EE1E81C0200E5CD7C6DE38FD903E337C3CB9922D
          63E1CEBC523FBD716168D79063D7CC877AFE66BF7FE9319A9E545A933F9ADD43
          43D474899A2BEB0BAB3954E0A5C42C8C0FB822BF47BFE08CEA56EFE2CE411F26
          97D7EB755FA64D123020A2907D45476F636D68CED05BC50B3FDE31A052DF5C75
          A12B0395D589EBC8BF68EFD983C17FB4D784C693E26B530DFDB863A7EB16A00B
          9B373FDD3FC4878CA1E0E3B1008F5DA2A883F0D7E3E7FC13F7E2BFC0EBCB9B88
          F4797C5FE1C424C7AC689134B84F59611978CE3A920AFA31AF9A9E368D8ABA95
          6070430C115FD2F119AE37C59F05BE1FF8F2669BC47E09F0FEBB3B759B50D321
          9A4FFBE9949FD6A394D14FB9FCE95757F0FBE1478C7E2AEACBA6F847C37A9788
          2EC90196C6DD9D63CF777C6D41EEC40AFDE0D3BF652F837A55C09EDBE17F84D6
          507219F4881F07DB729C57A4E97A3D8687651D9E9B656FA7DA4630905AC4B1A2
          8F655000A39439CFCF7FD937FE096F6FE16BFB2F157C5D6B6D52FE1225B7F0CC
          0C24B68D8720DC3F4908FEE2FCBC72581C57E89471A431AA2284451855518007
          A0A7515495886EE364FF0056DF435FCD3DD237DA65F94FDF3DBDEBFA5AACFF00
          F847F4B3FF0030DB4FFBF0BFE143571A763F9B0D8DFDD3F952F96FFDD3F957F4
          9DFF0008F697FF0040DB4FFBF0BFE15243A3D85B1CC5656F11F548947F4A9E52
          B9CFE74BC29F0BFC61E3AB98A0F0EF85B58D6E594ED4161632CD93F55535F7BF
          EC83FF0004C1D5DB5DB0F16FC60B68ACB4FB6613DBF86048249677072A6E0AE5
          553BEC0493D1B68C83FA821557A003E82969F289C9B1154228550028180076A5
          A28AA2028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A002918E149F414B589E36D47FB23C19AF5F676FD9AC
          279B3E9B6363FD2937CA9B34A707526A0B76EC7E3FF8F75AFF008493C71E21D5
          B76EFB76A17173BBD77C8CDFD6B0A958E58FD692BF2493726DB3FBAE9C152846
          9C764ADF705145148D028A28A0028A28A00FD1AFF827BE94B65F04EFAEF1F3DE
          6AF33EEFF65638D40FCC37E75F4F57847EC4566B6BFB38F87241D6E25BA94FD7
          ED122FFECA2BDDEBF4EC047970B4D7923F8CB89EAFB5CEB1727FCF25F73B7E81
          45145779F3214514500145145001451450014514500145145001451450014514
          500145145001451450014514500145145001451450014514500145145007CFBF
          B507ECB3A7FC68D364D634758AC3C636F1FEEE63F2A5E281C472FBF657EDD0F1
          D3F35F5CD0B50F0CEAF77A5EA9692D86A169218A6B79D76BA30EC457ED55784F
          ED31FB30E99F1C3486D42C045A778BED63C5BDE1185B851D22971D47A3755F71
          915F3799E56ABDEB515EF755DFFE09FAEF07719CB2C71C06612BD1E8FAC3FF00
          B5FCBA687E5ED15A5E25F0D6A7E0FD72F347D66CA5D3F52B490C735BCC30CA7F
          A83D411C1041159B5F0ED34ECCFE9384E3522A70774F66828A28A45851451400
          5145140051451401D17803E206B9F0CBC5169AFF0087EF1ACEFEDCFD5245EE8E
          BFC4A7B8FEA01AFD40FD9FFF00683D0FE3B786C5C5A95B2D76D940BFD2D9B2D1
          1FEFAFF7909E87B743CD7E4ED6E7827C6DACFC3CF1259EBBA0DEBD86A56ADB92
          44E8C3BAB0E8CA47041E0D7AD80CC2782959EB17BAFD51F0BC51C2D87E21A3CC
          BDDAD15EECBF49797E2B75D53FD9CA2BC7BF676FDA3746F8EFE1FF0097CBD3FC
          4B6A83EDDA616E9DBCC8F3CB213F8A9383D89F61AFD0A95585682A94DDD33F94
          F1B82C465F5E586C5439671DD3FEB55D9F50A28A2B538828A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028
          A28A0028A28A0028A28A002B07C63E03F0D7C43D323D37C53E1FD33C47A7C728
          9D2D355B48EE6259002A1C2B820300CC33D70C7D6B7A8A00F30FF865CF839FF4
          4A7C17FF00820B5FFE375DA7847C11E1EF0069474BF0CE85A7787B4D32197EC7
          A5DAA5B45BCE32DB10019381CFB0ADBA2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AE03E3FDEB58
          7C10F1DCCA70DFD8D7480FA6E8997FAD77F5E5DFB4FCDE47C00F1C37AE9CEBF9
          903FAD73E21DA8CDF93FC8F532A8F3E3F0F1EF38FF00E948FC98A28A2BF2A3FB
          7C28A28A0028A28A0028A28A00FD50FD8DD557F66EF0705E9B2E4FE3F699735E
          D15E19FB13DDADCFECDDE164072D0BDD46DF5FB4CA7F9115EE75FA960DDF0D4F
          FC2BF23F8AB3F4E39BE2D3FF009F93FF00D298514515D6782145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450078AFED23FB35693F1D74333
          C3E5E9DE2AB4422CF51DBC38EBE54B8E4A13D0F552723B83F991E2DF096ADE06
          F10DE689AE5949A7EA768FB258651F9107A1047208E083915FB435E41FB447EC
          E7A2FC77F0F61F669FE24B543F61D4C2F23BF9726396427F104E47707E7B32CB
          16253AB4B49FE7FF0004FD578438CA7944960B1AEF41ECFAC3FF00B5EEBA6EBB
          3FCA6A2B77C6FE08D67E1DF896F341D7AC9EC351B56DAF1BF461D994F4652390
          475AC2AF84945C5B8C9599FD354EA42B4154A6EF17AA6B66828A28A468145145
          0014514500145145006BF84FC5BAB781BC4167ADE877B269FA9DA3EF8A788F23
          D411D0823820F041C1AFD36FD9BBF696D27E3A6862DE6F2F4EF155A460DDE9FB
          B89074F362CF250F71D549C1EC4FE59569786FC49A9F8435CB3D6347BD974FD4
          AD241243710B6194FF00507A107820906BD4C0E3E7829E9AC5EEBFAEA7C5F12F
          0CE1B886859FBB563F0CBF47DD7E5BAF3FDA6A2BC23F666FDA7F4CF8DFA4AE9F
          7E62D3BC5F6B1E6E2CC1C2DC28EB2C59EA3D57AAFB8C1AF77AFD0E8D685782A9
          4DDD33F9431F97E272CC44B0B8A8F2CE3FD5D774FA30A28A2B63CF0A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A
          28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AF2DFDA86
          2F3BE0078DD7D34F66FC883FD2BD4AB83F8F561FDA7F04FC756E0658E8B76CA3
          D4AC4CC3F51586215E8CD793FC8F532B9AA78FC3CDF49C7FF4A47E41D14515F9
          49FDBE1451450014514500145145007E8E7FC13EB595D43E095DD967F7961AB4
          D1EDFF0065923707F366FCABE9CAF85FFE09C1E2911EADE30F0E3B733430DFC4
          BE9B18A39FFC7E3FCABEE8AFD232B9FB4C241F6D3EE3F9078CF0CF0B9F6263D2
          4D4BFF000249FE770A28A2BD53E2828A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0029B24A90C6D248CA88A0B3331C003D49AF25F8C7FB4F7827E0CC52C1A85
          F7F696B607C9A4D810F367B6F3D231FEF738E80D7C0FF1ABF6A9F1A7C66926B5
          B8B9FEC6F0FB1F9749B17211876F35BAC87EBF2FA28AF231799D0C27BB7E6976
          5FAF63EF322E0DCC73B6AA5BD9D2FE6975FF000ADDFE0BCCFD05D0FF00693F87
          DE24F885FF00086E99AF4377AA9525258F9B795C758D24E8CD8E78C83D8E78AF
          4FAFC4BB6BA9ACAE62B8B795E09E270F1CB1B156460720823A107BD7E8DFEC95
          FB5443F1574F8BC31E259D21F175B4788E66C2AEA0807DE1FF004D00FBCBDFEF
          0EE071E5F9B2C4CDD3ACACDEDFE5EA7D0714F034B28C3AC5E01B9C22BDFBEEBF
          BDA74EFDBCD6DF4CD14515F467E46794FC7FFD9F743F8EDE1A36D7616CB5CB65
          26C35455CBC47FB8DFDE427A8FC4735F981F103E1F6B9F0C7C5177A07882CDAC
          EFEDCFD5254ECE8DFC4A7B1FE44115FB2B5E69F1D7E04683F1D3C2EDA7EA482D
          7538016B1D4E35CC96EE7B7FB4878CAF7F62011E0E6596C714BDA53D27F99FA7
          708F1854C926B098B6E5877F7C3CD79775F35AEFF92545755F12FE19EBDF09FC
          5573A07882D0DBDDC477248BCC73C79E248DBBA9C7E1C838208AE56BE0A51942
          4E325668FE9FA35A9E229C6AD2929464AE9AD9A0A28A2A4D828A28A0028A28A0
          028A28A00BDA1EB97FE1AD5ED354D2EEE5B1D42D6412C371036D7461D0835FA4
          FF00B2FF00ED4FA7FC68D363D1B5878AC3C636F1FCF08F952F540E648FDFBB27
          6EA38E9F99556B4AD56F343D4ADB50D3EE65B3BDB6904B0DC42C55E370720823
          A1AF47058EA9829DE3AC5EEBFAEA7C8F11F0DE1B8870FC953DDA91F865D5793E
          E9F55F71FB5D457CE1FB2CFED5D67F17ACA1F0FF0088658ACBC6302601E163BF
          5039741D03E3964FC47190BF47D7E8942BD3C44154A6EE99FC9D9965B89CA713
          2C2E2E3CB25F735DD3EA9FF5A8514515D0796145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          1450014514500145145001451450014514500145145001451450014514500145
          14500145145001451450014514500159BE25D2975DF0EEA9A6B636DE5ACB6E73
          E8E857FAD6952119149ABAB32E127092947747E25CF13413491BA957462ACA7A
          822995DCFC73F0C9F07FC61F18693B764706A733443FE99B3174FF00C7596B86
          AFC9A71709B83E87F73E1AB47134615E3B4926BE6AE14514541D214514500145
          145007AD7ECABE3C1F0F7E39F86AFA597CAB2BB9BFB3EE49385D92FC809F60C5
          1BFE035FABDD6BF12158A306524107208AFD66FD9B3E29C7F173E1268DABB4BE
          66A7020B3D4013C8B8400313FEF0DAFF00F02AFAFC8B10AD2A0FD57EA7E09E26
          656EF473382D3E097E717F9AFB8F51A28A2BEB8FC1C28A28A0028A28A0028A28
          A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28
          A0028AE33E23FC60F08FC27D3BED7E26D6ADEC0B2EE8EDB3BE79BFDC8C658FD7
          181DC8AF8BFE2F7EDFDAFF0088BCFD3FC0D67FF08F583657FB42E42C976E3D54
          72B1FF00E3C7D08AF3F138FA185F8E5AF65B9F5793F0C6679DB4F0D4ED0FE696
          91FBFAFCAE7D93F13FE36F83BE10587DA3C49AC456D332EE8AC62FDE5CCDFEEC
          639C7B9C0F522BE1DF8D1FB74F8ABC7627D37C288FE14D19B2A668DF37932FBB
          8FF57F44E7FDA35F36EABAB5EEB97F35F6A3793DFDECEDBE5B8B990C9239F52C
          793556BE3F179BD7C45E30F763E5BFDE7EF991F01E5D95DAAE27F7D51756BDD5
          E91FD5DFE43E69A4B895E595DA491C96677392C4F524D328AE87C0DF0F7C45F1
          275A8F4AF0DE9571AADEB725615F9631FDE763C20F7240AF123194DDA2AED9FA
          3D4A94E841D4A92518ADDBD1239EAF71FD9F7F666F1D7C50D56C75AD35A5F0CE
          936F2ACA9AECC190865390605182EC08EA30323EF035F4D7C0AFD85343F077D9
          F57F1C343E22D6170EBA7A8CD9C07DC1E653F5C2FB1EB5F55430C76F1245122C
          71A00AA8830140E800AFA9C164B276A988D3CBAFCCFC4F88BC43A54D4B0D94AE
          67B39B5A7C93DFD5E9E4D10E9B6D359E9D6B05C5CBDECF144A925CBA8569580C
          1721400093CE00C735668A2BECB63F9F9BBBBB0A28A2811E7BF1AFE09681F1BF
          C2AFA4EB11F9377102F65A8C6A0CB6B211D47AA9E32BD08F42011F975F157E14
          EBFF0007BC5771A16BF6DE5CABF3417299315CC79E2443DC1FCC1E0E0D7EC3D7
          0BF183E0EE81F1A7C272E8BAE4187197B5BD8C0F36D64C7DE43FCD7A11F811E2
          66396C716B9E1A4D7E3EA7E8FC27C5D5722A8B0F88BCB0EDEABAC7CD7EABAFAE
          FF0090345773F17FE0F6BFF05FC572E8BAE41F29CBDADEC60F93751E78643FCC
          7507F0CF0D5F01384A9C9C26ACD1FD4987C452C5528D7A12528495D35B30A28A
          2A0E80A28A2800A28A2800A28A28027B0BFB9D2EF60BCB39E4B5BA81C4914D0B
          1578D81C860472083DEBF457F654FDAD2DBE295B5BF863C533476BE2D8976C33
          9C2A6A0A0751D8498EABDFA8EE07E71D496B753595CC5716F2BC13C4C1E39636
          2AC8C0E410472083DEBBF078DA9839F3476EABB9F2DC41C3D85E20C37B1ADA4D
          7C32EA9FEA9F55FAEA7EDA515F2AFEC9FF00B5CC3F10E2B5F0978C2E120F13A0
          096B7CE42A6A007407B097DBA376E78AFAAABF45C3E229E269AA94DE87F2666B
          9562B26C54B0B8B8DA4B67D1AEE9F55FF0CF50A28A2BA4F2028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0
          028A28A0028A28A0028A28A0028A28A0028A28A00FCE6FF8281F82CE85F182D3
          5D8D08835CB14766F59A2FDDB0FF00BE3CAFCEBE60AFD28FDBBBE1DFFC261F06
          DB59B78F7DF787A717630324C2D84947EAAC7D92BF35EBF3ACDA8FB1C549F496
          BFE7F89FD69C0D982C7E494937EF53F71FCB6FFC95A0A28A2BC73EFC28A28A00
          28A28A002BDFBF63AF8E83E11FC421A7EA77022F0D6B6560BA67385B7973FBB9
          BD802486F66CFF0008AF01A2B6A15A587A8AAC37479B98E028E6984A983C42BC
          66ADE9D9AF34F547EDBAB0750CA410790477A5AF8E3F62FF00DA8E2D62CACFE1
          FF008B2EC47A8C2A22D26FA66E2E107020627F8C7453FC438EA06EFB1EBF4DC3
          62618AA6AA43FE18FE3ACE728C4E498B961312B55B3E925D1AFEB47A0514515D
          4786145145001451450014514500145145001451450014514500145145001451
          515D5DC1636F24F733476F046A59E49582AA81D4927A0A06936EC8968AF9F7E2
          6FEDB9F0EFC03E6DB69D74FE2BD4D32043A5906107FDA98FCB8F75DDF4AF923E
          28FEDAFF0010BE21896D6C2E97C2BA5BE4791A5B11330FF6A63F37FDF3B47B57
          9188CD70D87D39B99F65FE7B1F7994F04E719A5A7ECFD9C1F59E9F72DDFDD6F3
          3EF4F89BFB407817E1242E35FD7214BE5195D3AD8F9D72DE9F20FBB9F56C0F7A
          F8DFE2CFEDF9E28F1479D63E0DB45F0C69ED95FB5C9896F1C7A83F753F0048EC
          D5F2BCD349712BCB2BB4B2392CCEE72589EA49A657CB62738C457F761EEAF2DF
          EFFF0023F6AC9F8072BCB6D5310BDB4FBCBE1F9476FBEE5BD5B58BFD7F509AFB
          53BDB8D42F663BA4B8BA95A491CFA9624935528A00CD784DB7AB3F4A8C54528C
          55920A96CECEE350BA8ADAD6092E6E256091C312167763D0003926BDD7E0B7EC
          73E34F8AFE45FDE447C33E1F7C37DB6FA33E64ABEB145C16FA9C2FA135F78FC2
          1FD9DBC17F062D54E89A689F542BB65D56F3125CBFAE1B1841ECA00F5CD7B584
          CAABE26D297BB1EEFF00447E7B9EF1BE5D93DE9537ED6AAFB317A2FF0014B65E
          8AEFC8F927E087EC17AD789FECFAAF8F259340D30E1D74C8B1F6B947FB679110
          FCDBB617AD7DC7E08F00787BE1CE8B1E93E1CD2ADF4AB24EA90AFCCE7FBCEC79
          66F7624D741457DA617034708BF76B5EFD4FE78CEB89331CF677C54ED0E915A4
          57CBABF3776145145779F2E14514500145145001451450071BF157E14681F187
          C293E85AFDB799137CD05CA604B6D2638743D8FB742383C57C653FFC1393C5A2
          79043E29D19E10C7634892AB15CF0480A707DB26BEFF00A2BCFC4E030F8A9295
          58EA7D5653C4F9A64B4E5470752D17AD9A4D5FCAFB799F9F9FF0EE5F18FF00D0
          CFA27E537FF1147FC3B97C63FF00433E89F94DFF00C457E81D15C9FD8D83FE57
          F7B3DDFF0088839F7FCFC8FF00E028FCFCFF008772F8C7FE867D13F29BFF0088
          A3FE1DCBE31FFA19F44FCA6FFE22BF40E8A3FB1B07FCAFEF61FF0011073EFF00
          9F91FF00C051F9F9FF000EE5F18FFD0CFA27E537FF001147FC3B97C63FF433E8
          9F94DFFC457E81D147F6360FF95FDEC3FE220E7DFF003F23FF0080A3F3F3FE1D
          CBE31FFA19F44FCA6FFE228FF8772F8C7FE867D13F29BFF88AFD03A28FEC6C1F
          F2BFBD87FC441CFBFE7E47FF000147E7E7FC3B97C63FF433E89F94DFFC451FF0
          EE5F18FF00D0CFA27E537FF115FA07451FD8D83FE57F7B0FF88839F7FCFC8FFE
          028FCFF87FE09D7E35B795258BC55A3472210CAEBE702A47420EDAFB2BE1268F
          E33F0FF84E1D37C6DA958EB5A8DB6123D46CCBEE9A3C71E60651F30FEF0EBDF9
          C93DB515D787C051C2C9CA95D5FCCF0F36E26CC33BA4A9635C6496A9F2A4D7A3
          5DFAA0A28A2BD03E5028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A
          0028A28A00A7AC6936BAF6937BA6DF42B7165790BDBCF137474652AC0FD4135F
          901F163E1FDD7C2EF887AE7866EF713637056291863CD88FCD1BFE2A54FE35FB
          175F267EDE9F04DBC55E1583C73A55B6FD4F464F2EF9631F349699CEEF7F2C92
          7FDD663DABC0CE30AEBD1F691DE3F9753F51E00CED65B98BC2D676A75ACBD25F
          65FCF6F9AEC7E7D514515F027F510514514005145140051451400E8E47864592
          3628EA432B29C107D457DB7FB35FEDC11AC369E19F88D72559711DB7881F9047
          40B71FFC73FEFAEED5F11515D985C5D5C24F9E9BF97467819CE4983CF70FEC31
          71DB66B78BEE9FE9B33F6CAD2F20D42D62B9B59A3B8B79543C72C4C191D4F208
          23820FAD4D5F937F07BF694F1B7C179922D2350FB668FBB2FA4DF664B739EA54
          67287DD48F7CD7DA3F0C7F6EDF0178CD21B6D7CCBE12D49B008BBFDE5B13ED2A
          8E3FE04147BD7DB61736C3E215A4F965E7FE67F38E73C0B9A657273A31F6D4FB
          C56BF38EFF0075D799F49D154748D734EF1058C779A5DFDB6A56727DCB8B4996
          58DBE8CA48357ABDA4D35747E7728B837192B3414514532428A28A0028A28A00
          28A42715CF789BE23785BC1885B5DF11699A49033B6EEED2363F452727F0A994
          9455E4EC6B4E954AD2E4A71727D92BB3A2A2BE78F17FEDD7F0BFC34AE9637B7B
          E22B85E3669D6C42E7DDE4DA31EE335E17E33FF828B788F501245E18F0DD8E90
          87859EFA46B993EA00DAA0FD77579B5733C251DE777E5A9F6181E0DCF31D671C
          3B8AEF2F77F07AFDC8FBE8900649C5797FC40FDA63E1C7C36F323D57C4B6B3DE
          A706CB4F3F699B3E8426429FF788AFCD5F1C7C77F1FF00C45322EBDE29D42EED
          DFADAC7279301FFB669853F957059CD7875B3E7B5187CDFF0092FF0033F47CBB
          C318AB4B31AF7F282FFDB9FF00F227D9FF00113FE0A2B7B7225B6F0578752CD4
          E42DF6AEDBDF1EA2243807EACC3DABE61F1EFC61F197C4EB8327897C437BA926
          EDC2DD9F64087FD9897083F015C7515F3F5F1B88C4FF00127A76E87EA79670EE
          579459E128252FE67ACBEF777F70514515C47D20515EB9F093F65BF1E7C5E686
          E2C34C3A668CF82754D4418A123D506373FF00C0411EA457DB3F08BF62AF02FC
          36F26F35487FE12BD6930DF68D4107908DFEC43C8FC5B71F422BD5C2E5988C56
          A95A3DD9F0F9CF18657935E139F3D45F663ABF9BD97CF5F23E28F83FFB2E78E7
          E313C5716361FD97A231E755D4018E223FD818DD27FC04633D48AFB97E0E7EC7
          DE06F851E45ECD6DFF000926BC986FED0D410158DBD638B955F6272C3D6BDCD1
          16340A8A1540C00060014EAFAFC2657430DEF35CD2EEFF00447E099DF1AE679C
          5E9C65ECA93FB31EBEB2DDFE0BC840314B4515EC9F9F85145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400514514005145140051451400514514005145140051451400514
          5140051451400547716F15DC1241346B2C3229478DC655948C1041EA2A4A281A
          76D51F973FB567ECF971F053C66D7361133F8535491A4B19464881BAB40C7D57
          B67AAFB838F0DAFD96F1FF0080746F899E15BEF0FEBD6A2EAC2E9707B3C6DFC2
          E87B303C83FD322BF2D3E3AFC08D7BE0678A5F4FD4636B9D2E7666B0D4D1711D
          C20EC7FBAE38CAF6F70413F039A65CF0D27569AF71FE1FF03B1FD41C17C570CD
          E8AC162E56AF15D7EDA5D7D5755F3EF6F34A28A2BC03F520A28A2800A28A2800
          A28A2800A28A280357C3FE2BD6BC27762EB45D5EFB49B8FF009EB6570F0B7E6A
          457AFF0086BF6D5F8B1E1C5547D7E3D5A15E91EA36A921FC5C00C7F135E17456
          F4EBD5A3FC3935E8CF3317966071FF00EF54633F58A6FEFDCFAE749FF828DF8B
          20551A9F85B47BC23A9B6925833F997AE8ADFF00E0A507813FC3F07DE3D5FF00
          A186BE24A2BBA39AE323B54FC17F91F355382787EABBBC32F94A4BF2923EE73F
          F0525B1DBC7812E0B7A1D4D71F9F95546EFF00E0A4EE548B6F002AB7669756C8
          FC8423F9D7C4D4553CDF1AFEDFE0BFC8C63C09C3D1D7EAFF00F934FF00F923EB
          6D4BFE0A35E31995858786745B527A1B832CB8FC996B88D67F6E7F8B3AAEE106
          AF65A529ED676319C7E320635E0145612CC3173DEA3FCBF23D3A3C2B91E1F586
          121F35CDFF00A55CEDFC45F1C3E2078AF70D53C63ACDCC6DD61FB63A467FE00A
          42FE95C54923CAE59D99D89C92C7249A6D15C529CA6EF2773E8E8E1E8E1E3CB4
          60A2BC925F90514515074051456D7857C15AF78E3515B1D0347BCD5EECF58ED2
          169368F5623851EE78A69393B25766752A42945CEA3492EAF4462D2C71B4AEA8
          8A5DD8E02A8C926BEB6F863FF04F7F11EB662BAF1A6A71787ED0E09B2B4227B9
          23D0B7DC4FAE5BE95F5C7C33FD9E3C05F099237D0B4287EDEA39D4AEFF007D72
          4FA876FBBF45007B57B987C9F115B59FBABCF7FBBFCEC7E6F9B71FE5597DE187
          7EDA7FDDF87E72DBEEB9F04FC29FD8CBE20FC4A30DD5DD9FFC22FA43E0FDAF54
          52B232FAA43F78FE3B41F5AFB2BE147EC73F0FBE1979375358FF00C249AC260F
          DB75450EAADEA917DD5F627247AD7BAD15F5386CAF0F86D6DCCFBB3F14CE38D3
          36CDEF0E7F674DFD98E9F7BDDFE5E422A8450140007000A5A28AF5CF830A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2
          800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AE7FC75E02D0F
          E24F86EE742F10D847A869F38E51F8646ECE8DD5587622BA0A2A651524E32574
          CD29559D19AA94E4D496A9AD1A67E617ED09FB24F88FE0DDC5C6A7A724BAE784
          B76E5BE8D7325B0EC2651D31D378F94FB138AF04AFDB596249A368E445923705
          595864107A822BE60F8D7FB0A786BC72F36A9E10963F0B6B0D966B6099B299BF
          DD1CC7F55C8FF67BD7C86372569B9E1BEEFF0023F7BE1EF112128C70D9C68FF9
          D2D1FF00892DBD569E48FCE9A2BBCF895F037C6BF09AEDE3F11687716F6C1B6A
          5FC43CCB693D3120E39F4383ED5C1D7CB4E12A72E59AB33F6BC3E268E2E9AAB8
          79A945F54EEBF00A28A2A0E90A28A2800A28A2800A28A2800A28A2800A28A280
          0A28AD8F0DF8335EF185D7D9B42D16FF00579F3829656CF291F5DA0E3F1A6939
          3B24673A90A71739B492EAF431E8AFA27C19FB09FC4DF13F9726A16D65E1BB66
          E4B6A1701A4C7B247B8E7D9B6D7D09E04FF827B782F43F2E6F12EA97DE24B818
          2D0C7FE8B6E7DB0A4B9FAEF1F4AF528E578AADB42CBCF4FF00827C5E3F8D324C
          BEEA55D4E5DA1EF7E2BDDFBD9F9F1676571A8DCC76F6B049737121DA914285D9
          8FA003935EE5F0F7F62CF899E3BF2A6B8D2D3C3560FCF9FAC318DF1ED1005F3F
          5007BD7E8D783BE197853E1FDBF93E1DF0FE9FA40C60BDB40A2471FED3FDE6FC
          49AE9ABDEA191423AD695FC97F5FE47E6399789988A97865D45417796AFEE5A2
          FBD9F2EFC39FD807C11E1868AE7C4B7975E2ABB5C13137FA3DB03FEE29DC7F16
          C1F4AFA3F40F0D693E14D3A3B0D1B4CB4D2AC93EEC1670AC483DF0A073EF5A74
          57D051C351C3AB528A5FD773F2BCC339CC335973636B39F95F45E8968BEE0A28
          A2BA8F1828A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00
          28A28A0028A28A0028A28A0028A28A008AE6DA1BC82482E2249E1914ABC72286
          5607A820F515E19F107F62DF867E3B32CD0696FE1CBE7C9F3F477112E7DE220A
          63E801F7AF78A2B0AB4295756A914CF470598E332E9FB4C255941F93B5FD56CF
          E67C03E33FF8275789F4F6793C33E22D3F58847221BD46B697E831B94FD4915E
          35E25FD96BE2A7855985DF83351B945FE3D3D45D823D7F7458FE75FAC74578D5
          724C34F585E3FD799FA1E0FC46CE30E946BA8D45E6ACFF00F25B2FC0FC56D57C
          3DAA687318B52D36EEC251C14BA81A33F93015430476AFDB49608E6464923591
          1B82AC0106B9FBEF86BE11D4D8B5E785B46BB27A99F4F89F3F9AD79F2C81FD9A
          9F87FC13EA28F8A31B7EFB09F74FFCE3FA9F8D7457EBE4DF017E1B4E496F0178
          7327FBBA5C2BFC96A38FF67EF86911CAF80FC3C7FDED3A26FE6B597F60D5FE75
          F89DDFF113F056FF00779FDE8FC87A5DA4F63F957EC2DBFC18F87F6A4187C0FE
          1C888E8534A801FF00D02B7F4FF0C68FA4E3EC5A55959E3A7916E898FC855AC8
          27D6A2FBBFE09854F14282FE1E15BF5925FA33F1DB47F02F893C4240D2BC3FAA
          6A45BA0B4B3925CFFDF20D777A27ECA9F15F5F2BF67F056A1086EF7BB2DB1F5F
          3196BF580281D0014B5D30C8692F8E6DFA69FE678D5FC4FC64BF81868C7D5B97
          E5CA7E74F873FE09EDF10753DAFAAEA3A3E8D19FBCA6679A51F82AEDFF00C7AB
          D57C2FFF0004E4F0EDA323F883C57A86A78E4C763025B2FD32C5C91F957D8345
          7A14F28C253FB37F567CB62B8EF3EC4DD2ACA0BFBB14BF1777F89E45E14FD93B
          E15F843635B784AD2FA65EB2EA65AE893EBB642547E0057AA69FA6DA6936A96D
          656B0D9DBA70B0C118445FA01C0AB3457A94E8D3A4AD4E297A23E33158FC5E36
          5CD89AB29BFEF36FF30A28A2B538428A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A
          290903A9C5002D15CFEB5F10FC2DE1B94C5AB789748D2E51D52F2FA28987E0CC
          2B26DBE37FC3ABD7296FE3DF0CCEE38DB1EAF6EC7F47A00EDA8AAD63A95A6A96
          E97167750DDC0FF7658240EA7E8471566800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A2BE61F8C7E0AFDA9AF3C57ABEA1F0EFE207852CF4077DD65A45FD8812C6
          8140DA6430BEE62413C9039EC2BE0BF88DFB7A7ED41F0A3C67A9F857C51ACDB6
          97ADE9D27973DBBE936A7A8055958261948208238208A57B1495CFD92A2BF127
          FE1E71FB407FD0D565FF00829B6FFE22AD695FF0523FDA375DD4ED74ED3B5F82
          FAFEEE55860B6B7D16DDE4964638555511E49248000A5CC87CACFDACA2BE28F8
          79E10FDB57C55A5C17DE20F1FF00863C25E6A8616571A643717299FEF848B60F
          A0727D715F646836B7B65A1E9F6FA95E0D47518ADE38EE6F0462313CA1407936
          8E1771C9C0E0669925FA2B1BC636BAD5F785357B6F0E5EDBE9BAF4D6B247637B
          75179B1C1315212464FE20A7071DF15F15FC60B1FDB47E17F84AFF00C4561E3A
          F0E78B2CEC2269EE2DB4ED2A24BA11A8CB32C6D0E1B0012406CFA03402573EED
          A2BF127FE1E71FB40E7FE469B2FF00C14DB7FF00115F50FC09F12FEDB1F1CFC3
          F6BE2083C45A2786341BA5125BDDEB9A6C11BDC21FE38E34859883D4160A08E4
          134AE3E568FD15A2B03C07A76BDA4F83F49B4F146AB16B9E218A055BED420804
          31CF2FF115400051D80F6ADFAA2428A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028AF37F8E3FB41F823F679F0BFF6DF8CF565B24932B6B6508F32EAEDC0FB
          B147D4F6C938519192335F1D69DF12BF68AFDBB2E641E0943F083E14C8E633AE
          367ED97518383B1C619CF0788B628E54B9EEAE3B1FA1B45627827C3D3F84BC21
          A368B73AADD6B971A7DA456AFA95EE3CEB928A177BE001B8E327F5C9E6AA7C45
          F893E1AF84DE13BDF12F8B356B7D1B46B41992E273D4F64551CBB1ECAA093D85
          311D3515F9D3ACFED8BF1A3F6B8F13DD785BF67AF0EC9E1EF0F44DE55D78AB52
          4512203FC4CE7290E4670AA1E438C8C741F647ECE9F0BBC43F07FE18DA787BC5
          1E31BCF1C6B02692E66D4EF725834877346ACC4B32862C416249DC7A0C00AF71
          B563D3A8A28A620AE4BE267C57F097C1DF0D4DAFF8C75DB4D0B4C8F8125CBFCD
          2B633B23419676FF00654135E37FB607EDA7E1BFD977C3FF00658C45ADF8E2F6
          2DD61A307E114E409A723958C10703AB11818E597F19FE2EFC68F17FC73F16CF
          E22F18EB136AB7F264468C76C36E99E23890708A3D075EA7249352DD8B51B9F7
          67C71FF82BB5F4F3CFA7FC2BF0E476D6E32A359D7977C8DEF1C0AD85F62ECD9C
          F2A2BE2CF887FB507C56F8A924A7C4BE3CD6AFE09492D671DC982DBFEFCC7B53
          FF001DAF2FA2A2E689242B48CC492C493DC9A4C9F5345140CD6F0F78BB5CF08D
          F2DE687ACEA1A35E29CADC69F74F0483E8CA41AFA5BE137FC14B3E347C349628
          751D621F1AE98A46EB6D7A3F325C77DB3AE24CFBB161ED5F29D140AD73F6DFF6
          75FF00828AFC33F8EF3DAE917B33782FC53361574ED5645F2667FEEC33F0AC7B
          00C1589E80D7D500E6BF9A0070722BEE4FD8CFFE0A3BADFC28BAD3FC23F11EEA
          7D77C1448861D4A4CC977A60E839EB2443FBA72CA3EEE400A694BB90E3D8FD7C
          A2A8E87AE69FE26D1ECF55D26F60D474DBC8967B7BBB670F1CB1B0CAB2B0E082
          2AF55998514521381400B48083D0E6BF20BF6DFF00DBF3C61E37F881AC7843C0
          7AE5D7873C21A55C3D9B5D69B2986E351910957769170C23C82155480472D9C8
          0BF3DFC2CFDACBE2AFC22F11C1AB68BE32D5275470D369FA8DD4973697033CAC
          91B920E791918619E083CD4F317CACFE80A8AF32FD9CBE38E99FB447C24D17C6
          BA6C5F656BA5315DD996DC6DAE50E248F3DC67907BAB29C0CE2BE3FF00F828BF
          EDD1E20F85BE233F0CFE1F5E7F65EB09024DABEB11806683CC5DC90C59E158A1
          0C5FA80CBB483934EE4A57763F43334B5FCF4E8FFB4BFC58D0B5B4D5ECFE23F8
          9D6FD5F79925D5669439FF006D5D8AB8F660457EBA7EC15FB5ACDFB4F7C3CBD8
          B5D4861F19682D1C3A8790BB12E63707CB9D57F84B6D60CA38057230180093B8
          DC6C7D45451455121451450014514500145155B51B896CF4FB99E0B76BB9A289
          9D2DD080D2B0048504F0093C73EB401668AFCD9FDA33F6F5FDA33E0EBDAC7ABF
          C2AD2BC096F7FB85B5CDF3B6A3B88EA1658E411EE039C119F6AF92BC61FB7F7C
          79F1A6F5B9F8837DA742DD22D2228ACF68F668D43FE6C4D4DCB5167EED6E19C6
          46696BF237FE0992DE30F8B7FB49CDAEEBFE25D6B58B1F0FE9F2DE4C6FEFE599
          649A4FDD46ADB98E4E1DD867BC75FAE54D3B92D5828A28A620A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28AF8D7F6ACFDA83E3E7C
          19BDD76EFC31F08AD6E3C1DA791B3C477929BC0F1ED05A56861915A2507772DD
          802719C52D8695CFB2A90903A9C57E20F8B7FE0A53F1EFC55BD23F1641A140DD
          62D2AC218F1F4765671FF7D579B693F14BE2BFC69F1DE85A0DCF8F7C4BA9EA3A
          B5FC3656EB3EA93B2ABCAE106177600CB76C52E62B959FD045154340D221F0FE
          85A76976ECED0595B476D1B48DB98AA285193DCE075ACDF885E35B0F86FE05D7
          FC55AA6EFECFD1AC66BE9827DE658D0B155F738C0F722A883A0240EB4B5F819F
          1AFF006C4F8A1F1B7C5577AA6A1E28D474AD39A426D746D32EDE0B5B64CFCAA1
          548DEC07576C93F4E07B6FEC29FB72F8D7C17F14741F06F8BF5DBCF11F8475BB
          A8EC14EA7334D2D84B23058E48E4625826E2A1949C00490011CCF317CACFD86A
          28A2A880A28A2800A2B33C4FA8DF691E1BD56FB4CD35F59D4ADAD659AD74E8E4
          58DAEA55525220EDC296202E4F033935F9B9FB44FF00C140BF68BF843A941A6E
          B3F0D748F009BD567B596F035F3480633B25593CA6232323048C8CE32293761A
          573F4DA93233D6BF077C61FB797C78F1AF982EFE226A563137023D2563B1DA3D
          0342AADF99CD7D29FF0004A7B7F157C48F8C7E28F16EBFE20D5F57B2D134F110
          FB75ECB32B5CDC36158EE639212397FEFA14AE538D91FA9F4514551014514500
          14514500145145001451450014515C47C62F1578BBC1FE09B8D43C11E103E37F
          1179891C3A51BC8ED14827E67691F801476EA4E050076F457E4B7C6BFF008293
          FED09E0DF13DF786B51F0D68FF000FF54B6C6FB76B169A75046436E91D91811C
          860B83EF5F3878C3F6CDF8DDE39DE354F895AEAA3FDE8F4FB8FB1211E8560083
          1ED53CC5F2B3F7DC107A1CD2D7C39FF04A1F0FEB737C20F11F8CB5ED4AFF0051
          9B5BD4BECF6A6FAE1E5C4102E372EE2719924901C75D82BEE3A6897A0514514C
          4145145001451450014514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          01451450014514500145145001451450014514500145145001451450015F889F
          F052EF13DB7893F6B9F1425AED64D36DED6C1DD47DE758559BF105CAFF00C06B
          F6B35FD6ED3C35A16A3ABDFCA21B1B0B692EA790FF000468A598FE001AFE73BE
          21F8C6EFE2178F3C43E27BE27ED7AC6A13DF4A09CED69242F81EC3381F4A9917
          039FAFD14FF8247FC09B6D77C41E20F8A3AADAACC9A437F66692645C85B865DD
          3483FDA58D9147FD756F415F9D7D6BF79BF618F869FF000AB3F65DF03699245E
          55F5EDA7F6ADDE4618C9707CD01BDD51913FE0352B72E4F43DEA8A28AD0C42A2
          B99238ADE579595625525998E0018E49A96BC3FF006D6F895FF0AABF662F1DEB
          31CBE55ECD6274EB420E1BCDB8221057DD4397FF0080D007E5D7EC45F00F4AFD
          A23F69FBA17566B2F82F45966D5AE6DD97F772C624C4101F66665C8EEA8E2BF6
          CE38D618D51142228C2AA8C003D2BE17FF0082487C34FF00846FE076B9E309E2
          D975E25D48A44E47DEB7B70514FF00DFC69C7E15F7554A2A4F50A28A2A890A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800AF1FF00DA8FF68FD13F664F86175E27D510
          5E6A12B7D9B4CD315F6B5DDC104819EC831966EC0772403EC15F8C1FF0546F8A
          D73E3BFDA52EFC3AB316D2BC2B6D1D941183F2F9D222CB33FD72CA87FEB98A4D
          D8A4AEC97F658F0F6A5FB787ED632EA9F13F529359B3B0B49356BAB2662B1BC4
          9222C76B1A83F245BA55240EA0364E5B35FB2763636DA6594167676F15ADA408
          B1450428112340301554700003000AFE783E0A7C64F117C06F88BA5F8C7C3370
          22BFB36C490C9CC57309FBF0C83BAB0FC41C118201AFDD8FD9DFE3FF00873F69
          0F86D65E2CF0F398B71F22F6C256065B2B8001689BD7A821BB820F1D0288E48E
          AFE22F8FF45F859E09D63C57E22BB165A3E956ED713CA79240E8AA3BB312140E
          E481DEBF183C79F17FC51FB7C7ED2DE19D1753BD9347F0FEA3A9C763A769A8FB
          A3B0B766C33E3A3CA541258F5200180001F4D7FC160BE2CDCDADAF833E1C5A4E
          6382E83EB3A820383205263801F6C89891EA14F6AFCD6D035ED43C2DAE69FAC6
          9577258EA7613A5D5ADCC270F14A8C19581F5040349B2A2B4B9FD167C3AF873E
          1EF851E0FD3FC31E17D321D2B47B18C2450443927BBB1EACC4F258F24F5AE96B
          E66FD88FF6C3D3BF6A1F05BDADF88EC3C73A4448353B25E1275E82E221FDC27A
          8FE1271D0A93F4CD599B0AF11FDADFF698D2BF661F85973AF5C79777AFDE6EB6
          D1B4D73FF1F13E3EF301CF96990CC7E8320B0AF6B965482379246091A02CCCC7
          0001D49AFC20FDB67F688B8FDA2FE386ABAA41705FC35A5B369FA3440FCBE42B
          1CCB8F591B2F9EB82A3F84526EC38ABB3C7BC73E38D6FE2478B353F12F88F509
          754D675198CD717331E589E800E8140C00A38000030056151475ACCD82BD0FE1
          37ECF7F113E38DE9B7F057856FF5A4560925DA208EDA23E8F33908A7D89CD7D9
          5FB10FFC13757C75A7E9FE3DF8A96F341A1CE167D37C3B931C97887959672305
          633C108305872481C37EA1E83A0699E16D22D74AD1F4FB6D2F4DB5411C169671
          2C5144A3A05550001F4AA48872B6C7E50F843FE0907F12755B749BC41E2AF0FE
          825867C883CDBB913D9B0AAB9FA31AE92FFF00E08DDE218EDC9B2F895A6DC4F8
          E127D3248973F51237F2AFD4AA29D911CCCFC48F8A1FF04D4F8DDF0DADE5BBB7
          D16D7C5F631E4B4BE1E9CCD201FF005C5956427D955ABE5DBEB1B9D32EE6B4BC
          B796D6EA162924332147461C1041E411E95FD2CD7847ED2DFB1C7807F697D1E6
          3ABD8A695E2658F6DAF886CA302E63207CA24E9E6A7FB2DDB3B4A9E693894A5D
          CFC16A2BD1BE3D7C05F157ECEDE3EBAF0B78AAD424CA3CCB5BC87260BC849C2C
          B1B1EA0E391D41041E6BCE6A4D0FB83FE09CFF00B684FF0008BC516BF0F3C5F7
          E4F81F559B659DC5C371A5DCB1E0E4F489C9C30E8A486E3E7CFEBF8391915FCD
          003835FB59FF0004DFFDA365F8E1F04D747D62EBCFF14F854A585CBBB65E7B72
          BFB898FA9215909EA4C649FBD5517D0CE4BA9F5A5230DCA47A8A5A2ACCCFE75B
          E367C34D5FE10FC54F12F84F5B8648AF74FBC9103B8C79D19398E55F55752AC0
          FBD7115FB83FB757EC9BA1FED0DF0DAFB578A38AC3C69A15A497161A90503CE4
          405CDBCA7BA37383FC0C72382C1BF12749D26F35DD56D34CD3EDA5BCBFBB992D
          EDEDE152CF2C8CC155540EA49200159B56364EE8FD6AFF00824141749FB3EF8A
          2590B0B593C4928854F4C8B6B7DC47E83F0AF8E3FE0A61F0DB59F057ED47AFEB
          37D04874AF11AC57DA7DD91F2C816248E44CFF00791948C75C153DC57EAB7ECA
          5F0587C01F811E17F084BB4EA50406E351752086BA94EF94023A8527603DC20A
          D2F8FF00F013C33FB457C3BBDF0AF896DC6D7064B3BE45066B29C0F9658CFA8E
          E3A30C83D6AADA117D6E7F3D35FA03FF00047782E5BE2DF8EA642DF644D11124
          1DB799D4A7E8AFFAD7C41F11BC117BF0D7C7DE21F09EA124735F68B7F3584B24
          2728ED1B952CBEC7191F5AFD73FF00825F7C03BBF84DF04AE7C4DAC5B35AEB5E
          2F923BC10C830D1D9A2916E08EC5B7C8FF00475EE2A56E5C9E87D97451456862
          1451450014514500145145007C07FF000585F145B59FC1CF05F8798AFDB2FF00
          5C37B182327CB820747C7E37095F9375F677FC155FE267FC265FB47A78760977
          D9F85F4F8AD0A8391F689479D21FFBE5A253EE95F1ADB5BC977711410A3492CA
          C1111464B127000159BDCDA3B1FAEDFF000493F867FF0008C7C09D63C5D3C5B2
          EBC4DA91113E3EF5B5B831A7FE4469EBEE6AE17E05FC3C8FE13FC1EF07F84635
          556D274C86DE62BD1A6DA0CADFF0272C7F1AEEAAD19377614514531051451400
          5145140051451400514514005145140051451400514514005145140051451400
          51451400514514005145140051451400514514005145140057957ED53E32B6F0
          0FECE5F1135ABADA522D16E218D5F1B5A5950C51A9CF62EEA3F1AF55AF827FE0
          AEDF133FB03E0FF86BC176F2EDB8F106A26E67507ADBDB804823DE492223FDC3
          49EC35AB3F254F26BEBAFF00825EFC33FF0084F3F69EB1D5A78BCCB1F0C59CDA
          9B961F29948F2A21F5DD26F1FF005CEBE45AFD6DFF008245FC33FF00847BE0D7
          88FC677116DB9F116A22081C8EB6F6E0A820FBC8F283FEE8A85B9AC9D91F79D7
          0BF1CFE1F49F15BE0EF8C7C2304AB05CEB1A5CF6904AFF007565643E596F6DDB
          73ED9AEEA8AD0C4FE6DBC5DE11D63C09E24D4340D7F4F9F4BD5EC26682E6D2E1
          36BC6C3F98EE08E08208C835EBDFB187C11D73E367C7BF0BDAE9B692B695A5DF
          41A8EA97C14F976F04720720B740CFB76A8EE4FA038FDB1F883F033E1F7C569E
          19FC5DE0ED1BC417308DB1DCDED9A3CCABFDD0F8DD8F6CE2B6FC19E01F0D7C3A
          D20697E16D074EF0FE9C0EEFB369B6C90216FEF10A064FB9E6A394D398DE0303
          14B45156661451450015F9B7FF000590F145B2E8DF0DFC3AA55AF1E7BBBF718F
          991155117F062CDFF7C57E9257E237FC14ABE26FFC2C5FDAA35EB6865F36C7C3
          90C5A34383C6E405E6FC44B248BFF01152F62A3B9F2C57ED0FFC12E3E19FFC20
          DFB315A6B33C5E5DF789EF66D458B0F9844A7CA887D311971FF5D2BF1BBC3BA1
          5DF8A3C41A668D611F9D7DA85CC7696F18FE291D82A8FC4915FD18F803C2169F
          0FFC0DE1FF000CD8002CF47B082C22E31958E30809F738CD2897337E8A28AB32
          0A28A2800A28A2800A28A2800A28A2800A28A86F2EE1B0B49EE6E245860851A4
          9247380AA064927D00A00FC6AFF82ABF8A2DBC41FB54CB656E54C9A2E8D69613
          951FC64C93F3EBF2CEB5F1DA2191D55412CC7000EF5DA7C6BF8852FC56F8B7E2
          EF174A5BFE26FA94F751AB75488B9F2D3FE029B47E15DAFEC67F0D3FE16C7ED3
          1E03D0A48BCDB24BF5BEBB5232A6180199C37B36CDBFF021596E6FB23F6B7F66
          FF0086C3E117C0AF047848C622B8D3B4C885D2818FF4871E64C7F191DCD7A4D2
          01814B5A98051451400514514005145140051451400514514005145140051451
          4005145140051451400514514005145140051451400514514005145140051451
          4005145140051451400514514005145140051451400514514005145140051451
          4005145140051451400514514005145140051451400514514005145140051451
          4005145140051451400514514005145140051451400514514005145140051451
          40051451401F307FC147FE25FF00C2B8FD957C4B1C52F957DE2078F448307A89
          49328FC614947E35F87D5FA23FF0583F897FDA1E36F057812DE5CC7A6D9C9AA5
          D229E0C9336C8C1F7558D8FD24AFCEEACDEE6D15A1DDFC09F87727C59F8C7E0E
          F08A2B326ADA9C304C57AAC3B8195BF040C7F0AFE886DEDE3B4B78A0891638A3
          50888A3014018000AFC8BFF82497C33FF849BE3A6B5E2F9E2DF6BE1AD34AC4F8
          FBB73704A2FF00E4359FF3AFD78AA89127A851451544057E71FF00C1603E22BF
          F63F80BE1E59BB3CF7D7326AD730A7DE21079500C77DC5E5E3D5057E8E57E53F
          8B7FE327BFE0A9767A70FF0049D13C357F1C0C0FCCAB1582992553ECD3875FF8
          18A9654773F46BE027C3A4F84BF063C1BE115454934AD321867DBD1A7DBBA56F
          C642E7F1AEDAFEFADF4BB1B8BCBB9560B5B78DA5965738544519663EC0026AC7
          4A8AEAD61BEB696DAE2249EDE6431C914AA195D48C1520F0411C62A893E57F17
          7FC14E7E03785F7ADB7882FF00C4532758F4AD3653CFA069446A7F038AF15F16
          FF00C163BC3F6E1D7C31F0EB52BFCF0B2EAB7F1DB63DCAA2C99FA6EFC6AAFF00
          C157FE13FC3FF06FC2CF0B6B5A278634AD0FC4971AD0B6F3F4DB54B6335BF912
          B481C2001F0C22C13C8CF07939FCC0A86DA34514D1FA8DFB36FF00C1463E287E
          D0DF1F3C39E0BB7F0BF86B4ED1AFA5792EE458AE249E1B78D19DC87F3428242E
          D04AE32C3835FA23A8EA569A3D85CDF5FDCC365656D1B4B35C5C3848E2451966
          663C000024935F989FF047BF8662E35EF1CFC40BA8C08ECE08F47B491871B9C8
          966C7A10122FC1CD4FFB547C69F881FB6C78FB51F843F056C66D4BC21A53FF00
          C4D751B7944705F3A9FBD24A48510AB03B573F395DC3385C34F4135A9D97C72F
          F82B7685E19D5EE749F86DE1D1E27303946D675291A1B5723FE79C606F75FF00
          6894FA11CD73FF00017FE0ACFA9F89BC7FA6687F11BC37A4E9BA4EA370B6C355
          D25A48C5A331C2BC8923BEE4C91B882303270718AFCD7D7346BBF0E6B5A86937
          F188AFAC6E24B5B88C3060B223156191907041E4715169B653EA5A85ADA5B46D
          35CCF2AC5146BD59988000FA9353765F2A3FA57072335E57FB417ED2BE09FD9B
          3C2A358F16DF91713E56CB4BB501EEAF187508991C0E32C48519193920183E3C
          FC76D13F662F838FE24F104A6FAEA0852D6CACC3ED9750BADBF2A03DB382CCD8
          E141383C03F8FBFB4C785BE35F8DACADFE34FC4ED22E2CB49F105C2DAE9EF3C8
          882142AEF1451C058BC71ED572A48E7058925B26DBB19A573E84F11FFC1623C6
          B3EB2CFA0F81742B3D243FCB0EA32CD3CE57DDD19141FF00809C7BD7DC7FB23F
          ED63A1FED57E08BAD4ECECDB47D7B4C758753D29E4F33C92C094746C0DC8DB5B
          04804156047009FC16AFD17FF823769B71278BFE255FA9716B0D8D9C0E3F84BB
          C9215FC708DF99A94DDCB6958FD49A28A2ACC82BE55FDA47FE0A27F0E3E00DED
          CE8967BFC67E2B80ED934DD3655586DDBFBB34F8214FAAA86607A815E07FF050
          8FDBF6E745BDD43E17FC34D47C9BA8C341ADEBD6AFF3C4DD1ADA061D1874771C
          83F28C104D7C4BFB2B7C01D43F695F8CDA5785627921D3B26F355BD5E4C16A84
          6F607FBCC4845FF69C678CD4B7D8B51EACFB3BC2BFF0520F8FDF1012EF5BF0B7
          C18B6D6BC2F64C4DCBD9595E4E500E4AF9CADB7701C9F90FAE315F4F786FF6E9
          F066BFFB31EA7F188D9DCC30692EB6BA86882456B886E8BA208958E0303E6290
          D819539201040F7AF07783746F00785F4DF0EF87F4F874CD1B4F8560B6B58170
          A8A3F524F524F24924E49AFC4BFDB0F5DBEF879F18BE30FC38D2CA5AF86F55F1
          241ACCB6D1F0164113B8550380A4DC9247FB09E946C0ACCFAE350FF82C8F87A3
          CFD8BE1AEA571E9E7EA71C5FCA36AFA2BF638FDAD2F7F6B2D2FC4BAB37834785
          74CD2678AD6194EA3F6B3732B2B338FF00549B768D87BE77FB57E15D7EE77FC1
          3CFE19FF00C2B3FD957C231CB17957DAD23EB773C63719C8319FFBF2221F8524
          DB1C9248FA4A8A28AB330A28A2800A28AF9EFF006B6FDB23C2DFB2DF8702DC6C
          D67C6179196D3F428E4C311C8F3663FC11820F3D58820742540DCF6CF15F8BF4
          4F02E8773ACF88756B3D174AB75DD2DE5F4CB146BFF0262393D8753DABE43F19
          7FC1507C1CFAF0D03E17F8435FF8A5AD392234D3E07822931FDCCA34ADFF007E
          F1EF5F9A9E3DF8ADF13FF6C3F8A1A6DAEA97B3EB7ABEA574B6DA6E916C4C76B6
          E5CE02C71E70A07773CE06598E335FB1BFB277ECAFE1DFD98BE1F5B69B690417
          9E27BA8D5F57D6767EF2E25EA5149E444A7855E3A64F24D4DEE5B496E7C3FE3D
          FF0082AD7C60F086BF71A55EFC34D1BC317F0905EC35BB7BBFB446A791B8178C
          F23BE057A5FECE1FF0559B2F881E30D3FC33F113C3F6BE1C97509560B7D674E9
          98DB2CAC70AB2A3E4A293C6FDC40C8C8032C3C3BFE0AF3AAD8DDFED03E1CB2B7
          588DDDA787E3FB4C89F7B2D3CC551BE839FA3D7C35023C93C691A96919805551
          924E7B54DDA65249A3FA5C0722BE74F895FF000502F825F0BB5AD4746D4FC532
          DE6B3A74EF6D7361A758CD33472A315642FB42641047DEED5EEFE1382F2DBC2D
          A3C3A8317BF8ECE14B866392640803127EB9AF983F6FDF83BF0E23FD9A7C77E2
          4BAF0968D6DAD5A42B716DAA5B59C70DCADC3CC8AA7CC5018EE67C104907356C
          CD1E5FE2DFF82C3F81EC0BAF86BC0BAE6B0C380DA8CF1592B7FDF3E69C7E15E6
          36DFF0565F8A1E36F17695A2F853C0DE1AB59F53BB8ACEDE0BE37174ED248E11
          06E478FB91DABF3C6BEABFF82687C32FF8587FB52E897B345E658786E097589B
          238DEA0243CFA8924461FEE1A8BB669648FDB183CC1047E732B4BB46F651B413
          8E7032703F1AF8CBF697FF00829B782FE0C6B179E1BF0A587FC26FE23B6263B8
          9229C47636D20E0AB48013230EEAA303A16041030FF6E4FDA97C4FA9789D3E04
          7C1B82E355F1B6A69E56A977A71CC9688C326146E88E57979090114F50492BF9
          75F15FE16788FE0BF8E6FF00C25E2BB58ECF5CB258DE7862992650244575F994
          907E56154D92A3DCFB6FC2BFF0586F1947E2381BC49E09D0EE3416900963D31E
          68AE513B9567765623AE0A8CF4C8EB5FA7FE10F15E99E3AF0B693E22D1AE56EF
          4AD52D63BBB6997F8A3750CBF4383C8EC78AFE6DEBF73FF654F10587C1EFD87F
          C13AF78B2F869FA669FA21D427B89FF8617769230077255D0281C92401C9A498
          E492D8F67F899F13FC33F083C217BE27F16EAB0E91A3DA0F9A694F2EC7A2228E
          5DCE38500935F9CFF127FE0B0DAC36B1345E02F04D845A646C563B9F1048F24B
          30CFDE31C4CA138EDB9BEB5E41FB4AF887E337ED91A3EB3F1557C397761F09BC
          3DBFEC114B32471451060AD2856606690FF13202063683C57C8143635147ED37
          EC59FB7D587ED3BA8DD78635CD262F0EF8C6DE03731C76F217B6BD881018C7BB
          9565C8CA1278E4138207D755F889FF0004CCD36E2FBF6C3F084D09611DA5BDF4
          F36DFEE1B49539F6DCEB5FB77549DC892B33CCBE367ED23F0F7F679B4D3A6F1D
          6BDFD90DA8F99F63852DA59E49F66DDF811AB631BD796C0E7AD7CCBE2CFF0082
          BAFC2AD277C7A1E81E23D7A51D1DA18ADA16FF00813396FF00C72BECBF12F817
          C37E3358D7C41E1FD2F5C58C108351B38EE3683D40DE0E335F821FB5568FA178
          7FF68DF887A6786ACE1D3F45B3D667B782D6DC62388AB6D7551D02870C001C01
          C76A4DB438A4CFAF7C57FF00058DF135C971E1AF879A569C3F85F54BE92EFF00
          121045F967F1AFB53F66AF8FDAAF8F3F670B1F89FF001364D13C2F15D19E7324
          1BADADA1B6490C68CC65918E58AB1EBC865C0F5FC191D6BF49BE1DFECBBF147F
          6C9F00F84C78B7557F86BF09F45B082DF40D0A088CB3DDA246145CBA92A3738E
          7CC7FEF1DAA036E293636923ABF8CBFF000577D0342D46E34EF871E177F11889
          CA7F6BEAB21B7B77C774880DEC0FAB143ED5E77E0BFF0082C3F8B61D6E2FF84B
          3C0FA35E690CF89068F24B04E8B9EA3CC67562076F973EA2BC97F6D1FD832FFF
          0065BD3B4EF11E95ACBF88FC277930B479A784473DACE4165570090CAC14E186
          391820704FC994AEC69267F467F0ABE297877E3378174BF16F85AF45F6917F1E
          E42461E261C34722FF000BA9C823F2C8C1AE9352D4AD746D3AEAFEFAE23B4B2B
          589A79EE2660A9146A0B33313C0000249F6AFCC1FF00823D7C4CBC87C57E35F0
          04D333D85C59AEB56F1313B63923748A52BEEC248F3FF5CC57EA0DDDA417F6B3
          5B5CC31DC5B4C863921954323A9182AC0F0411C60D5AD4CDAB33E61F1CFF00C1
          4A7E04782BCC8E2F135C788EE53AC1A2D9492E7E923848CFE0D5F3D78E7FE0B1
          B6C9E645E0EF8772CBFDCBAD6EF8263EB146A73FF7F2A2FF0082B3FC28F02784
          3C15E0DD7B44D034ED0FC4573A93DABBE9D6C900B8B7F28B317080062AC23C13
          C8DC6BF336A5B6689267EDA7EC13FB4FF8F3F6A4D07C59AE78B34AD134CD334D
          B986CEC4E9304C86490AB3CA1CC92BE76A98B1803EF1ADBFDAE7F6DBF0BFECB1
          616F6325B1F10F8C2F62F36D74686511848F2409667C1D8B90400012C41C6002
          4701FB32EB7A47EC85FF0004FF00D33C63AF20492E2DA4D6DADF3B5AEE7B86FF
          00468D7DD93C919EC013D057E4AFC49F889AE7C58F1C6B1E2CF11DE35EEAFA9C
          E679A43D17B2A28ECAA00503B00053BD9092BB3F43BE067FC159B57F14FC4AD2
          F43F1DF85F4AB0D1353B94B44BED25A557B46760AAF207660EA09E71B481C8CE
          307F4AC1C8AFE6FBC03A25D7897C73E1ED22C559AF6FF51B7B5802752EF22AAE
          3F122BFA40418451ED426292B0EA64D3C76D0BCB348B1448A599DCE1540EA49E
          C2B8AF8C7F19BC2BF027C1179E29F176A2B61A741F2C718F9A6B99482562893F
          89CE0F1D00049200247E357ED4BFB7478EBF694BF9F4F13C9E1CF05AB9F2342B
          2948F3573C35C38C195BDB851D86792DBB092B9FA3FF00187FE0A4FF0008FE18
          DECBA56937773E3BD751FCA169A0209210F9C00673843E9F26F39ED5F3F7C54F
          F829F7C5EF043DACF3FC161E0DB1BD52D66DE268AE899C0EEADB620DD4703D45
          77FF00F04E6FD8A6CFE1CF866C7E25F8D34D8E7F17EA7189F4CB5B94DDFD996E
          C32AF83D2670739EAAA40E096157FF00E0AE5AAD8DA7ECE5A2594CB13DEDDF88
          60FB3AB7DF50B0CC5DD7E990A7FDF14B5B5C7A5EC78BFC3BFF0082C378863D66
          DE3F1CF8274CB8D29DC2CB3E82F243344BDD824ACE1C8FEEEE5CFA8AFD2EF057
          8CB47F887E13D2BC49A05E26A1A3EA76EB736D709C07461DC1E411D083C82083
          C8AFE6EABF6E3FE09976B7D6DFB20F854DE17F2E5B9BD92D55FB45F6971C7B16
          0E7F1A498E4923EA1BEBEB6D2ECAE2F2F2E22B5B4B78DA59A799C22468A32CCC
          C7800004927A57C1BF1B7FE0AD3E10F06EAB73A4F803C3F2F8CE6818C6DAA5CC
          FF0066B32C3BC636B3C833DF080F5048E6B2BFE0ADDF1D351F0CF86BC39F0D74
          8B97B55D711EFF005568D8AB3DBA36D8A2CF75670E48FF00A66BD89AFCB0B728
          278CCA0B46186E0A7048CF3436118F567EA97C37FDB07F6B1F8BBA426BDE14F8
          2FA15FE80F931DC4DE65B0980EF1BCB7281C76CA82339F4A9AFBFE0A8BE22F85
          DADFF617C57F833A9F8735451B98DB5DE3CC5E9B91244019783F30720FAD7DD3
          E07B9D1AF3C19A14FE1CF23FB024B185F4F16C00885B941E5ED038036E315C57
          ED13FB3DF867F68FF8777BE19F10DB20B8D8CFA7EA4A80CD633E3E5910F5C671
          B973861C1EC43B326EBB1F2DF863FE0A75FF000B8BE35F807C13F0F7C26F6B63
          ABEA31C1A9DE7885419961EAE2148A4C060A18EE62474F96BEF5AFC66FF827CF
          C2DD4740FDBA2DB44D62DFCBD43C263513771F5559238DE0C83DC6E90107E86B
          F6668412B2D82B3F5FF10699E15D1EEF56D62FEDB4BD32D2332DC5E5DCA238A2
          41D5998F00556F1878BF47F00F86352F10EBF7F1699A3E9D0B5C5CDD4E70A883
          F993C000724900649AFC4AFDB17F6D0F11FED3DE2792CE0926D27C0965313A7E
          90AD832E3204F3E0E1A423A0E880E0739666DD812B9F637C69FF0082B8F86FC3
          BA84FA67C37F0DC9E2978CEDFED6D49DADAD98E7AA4606F71EE4A7D0D54F0C7F
          C1467E2DF83A6D2759F8BBF07E6D13C0BA94A912EB36363756C620DC87FDE961
          27192172A5802466BCEBFE0973FB275A78DF549BE2BF8AAC56E749D2E7F2344B
          59D72935D2E0B4E41E088F80BDB7E4F54AFD01FDABBC2F69E2FF00D9AFE25E9B
          770A4E9FD8179711AB8E1658A269626FC1D14FE14B57A8DD96879DFED35FB78F
          83FF0066D97C3114DA65DF8A24D7EC8EA36E74E991516DF2046E59BA87CB6303
          F84D7CF17FFF000595D363CFD8BE16DD5C7A79FAD2C5FCA06AFCE8F1DFC45D63
          E21B6827579FCEFEC4D26DF46B4E7EE5BC20EC5FFC78FE757BE09FC3E97E2B7C
          5CF08F84620C7FB5F5382D6465EA91171E63FF00C050337E15376572A3F7FF00
          E13F8C6FBE21FC34F0CF8A352D2868777AC58457EDA709BCEF2048A1D54B955C
          9DA46781CE4575950DA5AC563690DB411AC50428238E34180AA060003D315356
          86414514500145150DEDEDBE9D673DDDD4F1DB5AC08D2CB34AC152345192CC4F
          00000924D004D5F397C79FDBDFE13FC04B8B8D36FB577F10F88A1C86D1F44027
          9236F495F212339EA0B6E1FDD35F11FEDABFF051FD5BC7F7DA87833E175FCBA4
          F84D3305D6B70E63B9D47B308CF58E23ED8661D700953CC7FC13E3F62A5FDA03
          5E7F1A78C6093FE104D2E7DA96ED95FED4B81C98F3D7CB5E3791D72147F11137
          EC5F2DB567D33E0FFDB7BE3FFC7ADF79F0A7E075A9D1412ABA8EB778C61623AE
          24261527D554B11599E3CFDBE7E397ECE5AEE9B6FF00187E12E91058DFE7C8B8
          D1AF191650B8DFB1F7CCA58641DA70791D339AFBDA46D2BC15E1B91D63B7D2B4
          5D2ED4B6C86311C56F0C6B9E140C05551D00E82BF0EBF6CAFDAEB58FDA9FC6F1
          49E47F66784B48791349D3BF8F0C4069A53DE460ABC7451C0CF2CC3D016BD0FD
          8EF805FB427843F68EF04A7893C2578D2468C22BBB1B8012E6CE5C67648A09FC
          08241EC7838F4BAFC80FF8247F88352B1FDA2759D26DDDCE9B7FA14D25DC20FC
          BBA396331B91EA0BB283FF004D0FAD7EBFD34EE26ACC2B1FC5BE31D0FC07A0DC
          EB5E22D5ACF45D26D9774B797D32C51AFB649EA7B0EA7B579C7ED33FB4D785BF
          662F023EBBAF49F6AD46E3747A668F0B8135ECA0741FDD419059C8C004752403
          F8A5F1FF00F695F1C7ED21E297D5BC57A9BB5AA3B1B2D26DC95B4B353DA34CF5
          C7563963DCF4C0DD8146E7E93F8E7FE0A9DE199BC491F86FE15F83358F88FACC
          F27936ED1AB5BC533FFD334D8D2BFD0A2FD6B90F89DFB6A7ED51F0B7401E25D7
          FE0C68BA27873780D3DC4735C18B2703CC31CFF264E065940C903BD775FF0004
          CDFD966D7E16FC33B7F885AED92378BBC4B0896D9A55F9ACEC5B06355CF46906
          1C9F4283B1CFD63F14F43B1F137C34F15695A94293D85E697730CC922E415313
          03C52D47A2763E1DF831FF000574F0EF88752B7D37E2378664F0C89582FF006B
          E992B5CDBA93DE4888DE8A3D54B9F6AFBF744D6F4FF1269169AA6957B06A3A6D
          DC4B35BDDDB48248E5423219587041AFE6B9C6188F7AFD1FFF0082497C7EBF4D
          7F58F84FAADD3CFA74B6EFA9E90256CF9122B0F3A25F40C1B7E3A028E7AB1A49
          8E51EA8FD40AF04F8B1FB72FC1BF833AFDF683E21F14B7F6F593059F4DB2B29A
          79118A86C1655D80E08E0B77AF7BAF9FBF6B9F83BF0E359F819F11B5DD77C25A
          34BA85B68D797C9A98B38D2ED6E121668DD660376EDE17BF3D0E41C553211E0B
          E2DFF82C17C3ED3B7AF873C1BE20D6A45E8D7AF0D9C6DF421A438FAAFE15E3DA
          EFFC1607E206A77B1C7E1CF01F87EC56470AB15FC93DE39CF00028D173F857E7
          DD7BCFEC33F0CBFE16AFED43E07D3258BCDB1B2BBFED5BBC8CAF976E3CDC37B3
          32A27FC0EA2ECD79523F753C312EA93786B49935C4B78F5A7B489AF92D54AC2B
          3941E6040492177671924E31C9AF97BF6A1FF828B781BF67CD52E7C39A65B378
          CBC5D06567B2B498476F68DFDD9A5C1C37FB0A0918E76F1593FB74FED6BAC7C3
          E9ECFE147C308A6D53E276BE82326C54C92E9F138F976A8FF96CE3257FBABF31
          EAA6BF29FE357C1BF197C10F182689E3AB3165AE5D5AA6A0505D25C16490B0CB
          32311BB72B03CF6F4209A6C84AFB9F61E99FF0587F1EC7AEC526A1E07F0F4FA3
          EE1E65B5B3CF1DC15EF894BB2E7FE015FA67F0ABE25E8DF187E1E685E32D0256
          934AD5EDC4F107C6F8CF21E36C6406560CA71DD4D7F3975FB57FF04E9962F037
          EC51A16B3AF5DAD8698AD7FA8BCF74DB520B759E4CB13D97E466FC692639248F
          A6BC67E34D0FE1E7866FFC43E23D4EDF47D1AC6332DC5E5D3ED441FCC9270001
          924900024D7E747C5AFF0082C0CF6FAC4F69F0E3C1D6D71A7C4C55752F103BE6
          7FF68431952A3EAE4907903A579A7ED2DE3CF8B9FB76AF8875FF0006F87AF53E
          0F78404D3C46495208E6F2D4B3CEFBD879B2EC04845DDB1481D5896F87286C14
          5753F61FF635FF00828CDBFED0BE2E4F0578BB46B6F0F78A2E11A4B0B8B1918D
          ADE1552CD1ED62591C282C32CC0807904007ED9AFC12FD8774DB8D53F6B1F867
          0DB16122EAAB39D9D76468CEFF0086D539F6AFDEDA69DC992B30A28A2A890A28
          A2800AFC1DFDBCF40BEF0F7ED69F1122BE4656B9BF1791330E1E296357420F71
          838FA823B57EF157CD3FB617EC49E1EFDAA74FB4BF5BDFF847BC63A7C662B5D5
          562F31258B24F9332E4165C9241072A49EB920A6AE545D99F86B5FA43FF046D8
          754FEDCF8972AF98345FB3D92C99FB867DD2ECC7B85DF9FA8F6AE5B42FF823E7
          C479F5B48F59F18F866CB49DFF003DCD91B8B89F6FA88DA3419C762E2BF487E0
          1FC06F0C7ECE9F0F6D7C27E1781C408C66BABC9F066BB9C801A5908EE7000038
          00003A54A454A4AC7E6CFF00C1603C397F6BF1CFC27AE488E74DBDD016D21948
          F97CC8AE2569147D04D19FF8157C195FD06FED1BFB3B7863F696F87B37863C46
          AF0488DE7D8EA5001E759CF8203AE7A820E194F047A1008FCD9D5BFE0911F15E
          DF5E6B6D3FC43E18BDD2CBE12FA69E685B667AB47E5360FB02C3DE8687192B1C
          2FFC13106ADFF0D7BE1AFECE320B4FB1DEFF0068ECFBBF67FB3BE377B79BE4FE
          38AFDB3AF9D3F63FFD8CFC3FFB2A68177225DFF6EF8B752455BFD5DA3D802039
          10C4B925501E4E4E58804E3002FD1754958893BB3E6CFF0082857C5A7F84BFB2
          FF0089A6B594C5A9EB9B743B460704198379847B88965208EF8AFC32EB5FA5BF
          F0590F17C9E6FC37F0BC72E22C5DEA53C59EA7F771C47F0FDEFE75F9A550F72E
          3B057D85FF0004DDFD9720F8EBF13E6F12F886D05C7843C30C92C904AB94BCBB
          3CC5111DD460BB0F650461ABE3DAFDDCFD827E17C3F0B3F65CF065A884477DAB
          5B0D6AF1B182F25C00EB9F711F96BFF01A12B8E4EC8FA0D5428000C01D00A5A2
          8AD0C428A28A0028A28A00F0BFDB0FF66AD3BF697F8477DA318A28FC4B62AF75
          A2DEB7062B803FD596FEE4980ADDBA375515F837A869F73A4DFDCD95E42F6D77
          6D234334320C346EA70CA47620822BFA58AFC4DFF8299FC2F87E1CFED45AB5E5
          A4221B1F12DB47ACA2A8F9448E5926FC4C91B39FF7EA248D22FA1F28D7D3DFF0
          4E5F8B4FF0B7F6A0F0EC12CA534CF126744BA5CF05A523C938F5F356319F466F
          5AF986AF683ABDCF87F5CD3F54B290C37965711DCC320FE17460CA7F0205496F
          53FA52A42428C938159FE1DD621F10E81A66A96E7305F5B477319CE7E5750C3F
          435E07FB57FECFFF00123F680BCD1344F0EFC45FF8437C0D245226B96B0444DC
          5C1C8DBB4AE0BA952C0A33AA8C0386CE06A6278D7EDC5FB71E990E8BA87C27F8
          5B3378A7C69ADA9D36E6E74A1E7A5A2BFCAF146573E64CC095C2E76E4E4EE18A
          B1FB04FEC05FF0A69E0F1F7C42B6867F1A3A66C34DC89134B5239663D1A620E3
          8C8519C124F1EF9FB3CFEC7DF0E3F66DB40FE1CD2CDEEBAE9B66D7B52DB2DDBE
          7A856C011A9FEEA019E339EB5EDD4ADDC77E882BE6FF00DAD3F6D5F097ECD7A0
          5CD945710EB9E3B9E222C74381F718D88F964B8C7DC419CE0FCCDD07723BCFDA
          3FC1FF0011FC75F0F3FB23E18F8AADBC21ADCF751ADCEA37084B0B5391208D80
          251F9041033C100AE723CDBF67BFD813C03F04B534F126AB24FE3BF1C33F9CFA
          E6B43788E52725E288921589E773167CF4619A1895BA9F2DFEC71FB04EBDF13B
          C61FF0B6FE33DB38B6BCBA7D4E0D12F63C4DA8CEEC5FCEB84FE18CB12DB08CB7
          701786FD3F4458D155542AA8C00060014EA284AC0DDC28A28A620A28A2800AF2
          0FDA07F6ABF87BFB3669493F8B75527529D0BDAE8D6204B79703A64264055EBF
          33955E08CE78AE1FF6D5FDB234AFD973C2296D64B0EA7E39D52263A6E9CE7290
          AF4FB44C072101E00EAE410300311F8B7E20F11789BE2FF8EA5D4755BBBBF10F
          89B5ABA552EE77CB3CAEC1551476E4850A3000C0000A96EC5A8DCFD098FF00E0
          A95F13FE2978B9744F853F0A2D6FEE24C98ADAE8CD7D3B20EAEC2231841EB924
          0F5AF61F85FF00F0505BCD2BC62FE0AF8F3E0F7F85FE22684CF6D7AFB8595C0C
          138F9B2573821583329208C83807D63F63CFD9834AFD997E16D9E9A20866F155
          FA24FAD6A2A32D2CD8CF96ADFF003CE3C9551DF96C658D7CF1FF000586D12C66
          F845E09D5DE34FED2B7D6DAD62931F3F952412338CFA6628FF004A35DC346EC7
          E62FC4FF001BDD7C4AF88DE26F15DE67ED1ACEA33DF32939D9E63960A3D80200
          F615EABFB0B7C34FF85A7FB51F81F4D922F36C6C6EFF00B56EB232A23B71E680
          DECCEA8BFF0002AF04AFD2CFF823BFC33DD3F8EFE205C45C2AC5A259C98EE713
          4E3F4B7FCEA56ACD1E88FD34E9451515CDCC5676F2CF3CA90C11297792460AA8
          A064924F40077AD0C096BC7FE36FED65F0BFF67E431F8BBC4B0C5AA15DC9A459
          037178FDC7EED7EE03D8B9507D6BE20FDB2BFE0A6D79757B7FE0DF83D7A2DAC9
          330DDF8AA3FF005929E8CB6BFDD5EDE6F53D57180C7C5FF60FFD932EFF006A3F
          88775E27F171B8B9F05E9371BF509A6918C9A8DC9F9841BF393D433B67382070
          581137EC5A8F567D41E29FF829CF8CF58F0EDF7883E1EFC10D6EFF00C316858C
          9E21D51256B6451D4B8850A2E3BFEF4E2BC72CBFE0B07F12E3BF57BBF07785A6
          B2CF30C2B731C847FBE6561FF8ED7EA2F881745F037C3CD50FD8AD2CBC3FA569
          B2B35A246B1C11C11C6495DA380A14118E98AFE7164397623A12693BA1C5267E
          F67ECA7FB5A7867F6AAF09DD5FE936F2691ADE9CCA9A8E8D71207780B676BAB8
          037A361806C03952081C67DCEBF23BFE08FF006B7CFF001EFC57711171A747E1
          C9127C7DD3235CC06307DF0B263E86BF5C6A96A8992B30A28A29921451484E28
          002715F207ED25FF00052AF87FF04351B9D07C3F01F1D789E0631CF0D94E23B4
          B671D5649F0D9607AAA038C104A9AF00FF008282FEDFF73797DA97C31F867A93
          5BD9C25ADB5AD7AD5F0D33746B78187441C8671CB1C81C025BE5DFD8A7F66997
          F699F8C76DA4DE0923F0BE98A2FB59B84241308385895BB348DF28EE06E61F76
          A5BEC5A8F567D57E12FF008292FC7EF185B5C788348F8336FAE784ED096B99F4
          DB0BD708ABCB0F3C33202075F94E3A915F58783BF6D9F0478C3F66ED67E2F451
          5C4165A2465752D21994DC41723685841E01DE5D36B700861D08207BAF87FC3D
          A6785344B2D1F47B1834DD2ECA2582DED2D90247120180A00E82BF1A3F6EFBC9
          FE0FFC6EF8ADE01F0EAA69FE18F15DC69BAC5D59C5C20758CC84051C006591DB
          F0146C0ACCFAABFE1F0FF0FF00FE847F127FDF707FF175F40FECADFB5E68FF00
          B56C5E219F43F0E6A9A35AE8C614927D45A32B2BC9BC855DA4F20264FF00BC3D
          6BF072BF6CFF00E099DF0CFF00E15F7ECB3A2DECD17977DE24B897589B239D8C
          447173E8638D187FBE684DB1C9248FA57C5FE2FD1FC05E1AD43C41AFDFC7A668
          DA7C466B9BB9B3B634E9938049E48181EB5F2DF8B7FE0A97F02BC37BC586A3AC
          7895D7B697A6BA827EB398C57D61ABE8F61AFE9D3586A7656FA8D8CC0096D6EE
          25962900391B958107900F3E95F93FFF000562F86FE06F87FE33F0237853C3FA
          7F87F53D42D2EA5D463D36058239515E310B18D005DD93282D8C9E339C537A13
          1499E8FE2DFF0082C858C7BE3F0CFC37B89F3F767D575258F1F58D11B3FF007D
          8AEDFF00628FDB9BE257ED49F186F740D4F40F0EE99E1AB1D3E4BEB99ACA09FC
          F5F9952340ED295C967CFDDE8ADD2BF236BF59BFE090DF0D7FB0FE12F8A7C693
          C5B6E35ED456D20661D60B753C83E86492407FDC1529B6CB69247DF55E47FB46
          7ED39E0FFD983C39A66B1E2D4D42E22D46E8DADBDB6991249333052CCD86751B
          4600273D596BD72BF21BFE0AD9F137FE127F8E9A378420977DAF8674E0D2A67E
          EDCDC6246FFC86B07E754DD884AECFA42EBFE0AFBF0923CF91E18F18CC7FDBB5
          B541FF00A506BE86FD98FF00696D2BF6A2F08EA7E24D0F43D4F47D36CAF4D886
          D4BCB0D348115DB68463C00EBF9D7E0175AFDEAFD883E1A7FC2ABFD983C0BA54
          917957D7564353BB0461BCDB83E6E1BDD55953FE014936CA92491EED4515C97C
          55F8A5E1EF833E04D53C5BE28BD5B1D274F8F7B1EAF2B7F0C71AFF0013B1C003
          DFB0C9AA33343C6BE38D03E1CF86EF35FF00136AD6BA2E8F68BBE6BBBB90222F
          A01DC93D028C9278009AF80BE2BFFC15DACEDF576D2FE18F831F5C1E608E3D4B
          58768D666CE06CB74F9883D89653FECD7C4DFB527ED5DE2CFDA83C62D7FABCAD
          61E1FB5761A66870B930DB27F79BFBF211D5CFD0606057DA9FF04B6FD93AD2D7
          454F8C3E28B159EFAE59A3F0F413AE44118255EE707F89882AA7B0048FBC088B
          DF634B24AECE8FC01FF050CF88DE14F15E8363F1D7E174BE09D075D98416DAE4
          56771691C2C4800BA4C5B701905B0C0A8E707A57A87ED3FF00F0506F0AFECCFE
          3C87C2577E1FD43C43A93D9477B2359CD1C71C41D982A316E77617774E8C2B73
          FE0A1FE18B4F137EC8FE39FB442924DA7C705FDB3B0E629239932CBE84A175FA
          31AFC56F88FF0011358F8A7E2A97C43AECDF68D4A5B7B7B77933D4430A42A7F1
          11827DC9A1B68124CFD15BCFF82CA596F0961F0AAE2E198E17CED6C467F21035
          7E8A787AF6F352D034DBBD46CC69FA84F6D1CB7168AFBC4123282C81B0376D24
          8CE0671D057E0CFEC65F0D3FE16C7ED31E04D0E48BCDB24BF5BFBB5232A61801
          99D5BD9B66DFF810AFDF503029AD452490B5F8AFFF00053FF899FF0009E7ED41
          A869704BE658F866CE1D2D029F94CB8F3653F50D26C3FF005CEBF653C55E22B3
          F08786357D77507F2AC34CB496F6E1FF00BB1C685D8FE4A6BF9CDF1BF8AAF3C7
          5E32D77C47A836EBED5AFA6BE9CE73F3C8E5DBF56A241031E289E795238D4BBB
          90AAAA32493D857F437FB3DFC384F847F04BC17E1108239B4CD3218EE02F4339
          1BE63F8C8CE7F1AFC55FD893E19FFC2D6FDA7BC0BA44B179B636D7A352BB0465
          7CAB706521BD98A2A7FC0EBF7B0702944737D0F1FF008DFF00B59FC31FD9E6FE
          D74EF1AEBEF63AA5D5BFDAA0B0B7B49679648B7150DF2295504AB0F988CE0D7C
          E1E2AFF82BE7C32D377A685E16F11EB522F479D61B589BE877B37E6B5F6678B7
          E1BF84FC7504F1F88FC37A56B692C5E4B9BFB38E62539F972C09C727E99AFE7A
          7E2869DA5E91F12BC5963A182345B5D5AEA1B105F79F2166611F3DFE5039A6DB
          428A4CFB9FC53FF058CF165D161E1CF87BA3E983F84EA7792DDFE610455F7E7E
          CB7F11FC53F177E06F86BC65E2FB3D3F4FD63598DEE45B69B1491C490976111C
          3BB9CB2056CE7F8ABF03BC1BE18BCF1B78BB44F0F69EBBEFB55BD86C605C6732
          48E117F5615FD19784BC3767E0EF0AE8FA0E9E9E5D8E97670D95BA7A471A0451
          F928A16A12491AD4515F25FEDD3FB6DD9FECD7A08F0F7878C37FF1075284B411
          B61A3D3A23C09E51DC9E762772093C0C351295CF44FDA2BF6C4F873FB355A88F
          C49A8BDEEBD226F8342D34096E9C1E8CC0902353FDE6233CE01C62BE3ED27FE0
          A75F183E2FF8ADB49F857F096C7507037FD9A7F3EF6558F38DEED1B44A83DCF0
          090326BF3DAD61F12FC63F8856F0196EB5FF0014F882F962124EE5E5B89E4600
          1663EE7AF403D857EEEFECC1FB3AE85FB357C2FB0F0D69714536A7222CDAAEA6
          ABF3DE5CE3E66C9E760E42AF61EE4933AB2DA513C27E1E7FC14512C2EF5EF0CF
          C66F09CDF0DBC6BA5D84B7D1413965B7BE09197D89BF947600ED1960DD036485
          3F907E25D7AEFC55E22D535AD424F3AFB51BA96EEE243FC5248E598FE249AFD2
          8FF82C96896234DF867AB88D1352F36F6D4C807CCF16226009EE14E71E9BCFAD
          7E6354B2A3DCFA8BFE09B7F0D3FE162FED53E1D9E68BCDB1F0F4726B53E4700C
          602C5F8895E33F81AFDBEAFCF2FF00823F7C33FECCF0178CFC75711625D52F63
          D32D59872228577B91ECCD281F58EBF436A96C672DC2B1FC5DE30D13C05E1EBD
          D77C45AA5AE8FA459A7993DE5DC812341F53D49E800E49200E6A8FC49F88FA07
          C26F056ABE2BF135F269FA3E9D1196695BAB1E8A8A3F8998E0051D4915F87BFB
          57FED73E29FDA8BC5CD717D23E9BE16B391BFB33438DFF00770AF41249FDF948
          EADDB240C0EADBB02573ED3F8BBFF0576D2F4FD524D33E19F845FC4003EC4D53
          577686394E71F240A37907B16653FECD68F82BFE0A25F133C1BAFE863E38FC29
          9BC21E16D6A65820D720B2B9B55809E8CC9316DE00E4805582E4807183C9FF00
          C12CFF0064EB4BAB3FF85C5E29B15B87F31A1F0EDBCEB9542A4AC97583D4EE05
          13D0AB1EBB48FAC7F6F2F0C5A78A7F64DF8870DD42929B4B017F0B30E6392175
          90329EC70A47D091DE96BB8DDAF6398FDA87F6FEF0A7ECC9E2FD3FC3777A1DF7
          88F50BBB05D40B58CD1A471C6CCCA8093DCEC2781D31EB5E037DFF000595B053
          8B1F85773393C033EB6B1FF281ABF3ABE227C44D63E27EBF0EB1ADCDE7DE4561
          69A7AB64FF00ABB7812153F521371FF6989EF5D8FECA3F0D3FE16E7ED11E04F0
          CBC5E75A5C6A51CD7684641B78B32CA0FD51187E22A6ECAE55D4FDF0F06EAF7B
          E20F08E8BAA6A56034AD46F6CA1B9B8B012799F6691D03347BB0376D248CE067
          1D056C52018007A52D686415F2AFED1DFF000514F86DF00EFEE744B532F8CFC5
          501292E9DA648AB15BB8FE19A7390A7B1550CC0F502BC37FE0A13FB7DCBE1B9F
          53F85DF0DEF8C7A9AE6DF5AD76DDF9B73D1ADE061D1FB3B8FBBCA8F9B257E0DF
          D9B3E06EA9FB46FC61D1BC1F62EF14370E67D42F40DDF66B54C1964FAF21467A
          B328EF52DF62D47AB3EE5F03FF00C1437F687F8C5757979E00F839A76B1A35A3
          62631C373314E33B3CEF3114BE3B05CFB5741F147FE0A21A1F8F7F658F88D633
          58DC7837E26476E747B8F0EDEB1128699BC991E2621490A85C90406520023904
          FDD1F0FF00C03A17C2FF0007E99E18F0D69F1699A369D10860B788741DD98F56
          62724B1E49249EB5F903FF000552D12C748FDAAEE27B38D239750D22D2EAEB60
          C665F9E3C9F7DB1A50EE8159B3E3EAFD1AFF00823D7C34FB5F89BC71E3DB88BE
          4B2B68F48B4761905E46F325C7A1023887D1EBF396BF72FF00E09DDF0D3FE15A
          FECA9E135962F2AFB5C0FADDC718DDE710623FF7E561A95B9727A1F4AD14572D
          F12FE26786FE10F83AFF00C51E2BD4E2D2B47B25DD24D21E59BF8511472CE4F0
          14726B4313A86608A5988503924D7CC3F1A7FE0A29F083E0F5CDC69B16AD2F8B
          F5E84943A7E80A26557F47989118E78201661E95F9D7FB587FC1407C67FB42DD
          DDE8BA2CB3F857C09B8A269D6F26D9EF13B35CB83CE7AF963E51DF7101ABE9AF
          F826BFEC5369A768D63F16BC75A6A5D6A378166F0FE9F749B96DE2EAB74CA7AB
          B754CFDD186EAC36CDEFB176B6ACA5F143FE0A77F163C256569AA47F04A6F0A6
          8B7BC5A5E78963BA64B838C8DAC1225391CE013C77AE47C15FF0587F1741ABC3
          FF00096F81F46BDD3198090E8D24B6F322F723CC690311E8719F51D6BE9DFF00
          82A36AB63A77EC93ACDBDD2C467BED46CADED37E32241289095F7D91C83E84D7
          E2B526DA2924D1FD1B7C2FF897A07C60F02691E2EF0CDDFDB346D4E2F3627236
          BA10486471D99581523D41EB5D557C5BFF000498B5BEB7FD97AEE4BB2E6DE7F1
          0DD4969BBA795E540A71EDE62C9F8E6BED2AA466F46145145310514514005145
          1400514514005145140051451400514514005145140051451400514514005145
          1400514514005145140051451400514514005145140051451400514514005145
          1400514514005145140051451400514514005145140051451400514514005145
          1400514514005145140051451400514514005145140051451400514514005145
          1400514514005213819A5AF35FDA53E209F859F017C77E28497C9B9B0D2A736C
          F9C62E197643FF0091192803F12BF6BDF897FF000B6BF690F1E788925F3ACDF5
          17B5B460720C10E218C8FAAA06FAB1AF1EA5662CC49EA79A9F4EB09F54D42DAC
          ADA3335CDC4AB0C51AF566620003EA4D64741FB23FF04AFF00867FF0857ECD31
          EBD3C5B2F7C517F2DF6E6186F210F9318FA651D87FBF5F63D733F0CFC196FF00
          0EBE1DF86BC2F6A1441A3E9D6F62A547DEF2E30A5BEA48CFE35D35688C1EAC28
          A28A62397F8A3E37B6F86BF0E3C4FE2BBBDA60D1B4E9EF8AB1C6F31A160BF524
          003DCD7E7BFF00C1237C0F73E20F13FC47F89FA9EE9EEA565D322B97192F248D
          E7DC1FAF10FF00DF46BD87FE0AADF13C7833F6728FC3504BB2FBC557F1DAEC07
          0DF6788896561EDB96253ECF5E8FFB027C2E6F855FB2DF83ECEE21F2751D5623
          ACDD823077CE77A6476222F294FBAD4F52B647D114514D7608A589C003249AA2
          4FC9BFF82BD7C491AE7C5AF0AF8320977C3A0E9CD773A83D27B861F291EA1228
          CFFC0EBE05AF4CFDA5BE251F8BDF1E7C6FE2C12F9D6D7FA94BF656CE7FD1D0F9
          70FF00E4344AF358595254665DEA1812B9C647A66B266E9591FA27E15BFF0010
          F847F66BF871FB3E7C38047C48F88F0B6B3ADDD4448FECEB0B8E43C847285A01
          183DC22371964AFB67C1DF0EFC25FB15FECE5AC0D22146B7D0F4D9F52BEBD940
          12EA17091962EE7D5880AABD8600AF3FFD81FE04DF784FC2779F143C631799E3
          EF1AA25C3EF4C7D86C703C8B7407EE0DA1095EC046B8F92B1BFE0AA9F12FFE10
          CFD9AFFE11F825D979E28D422B32A0E1BC88CF9D211ED948D4FF00BF57B2B99E
          EEC7E38EA17D36A77F737970E65B8B891A591DBAB331C927F135ED3FB15F83AD
          7C61FB49783CEA72476FA2E8D3B6BBA8DCCE408A182D14CE59C9E8B94553FEF5
          787D7BD7EC73F0BBC47F1B3E245CF81B42924B0D3758B754D7F54887CF6FA624
          A924A80F6323AC4A3D4E01F94B541A3D8FBF7E11F846E3F6E3F8DD37C62F16DA
          C87E16F86AE1ECFC1DA25D2623BD746F9EEA443C11B94123BB0552488C83E6DF
          F058AF88ABBBC03E03824195136B375167A7FCB180FF00E8FAFD1DF0AF85F4BF
          04F86F4DD0745B38F4FD274EB74B6B6B68861638D4600FFEB9E4F535F86DFB7A
          7C4BFF0085A1FB5378DAF6297CDB1D36E46916B839012DC796D83E8641237FC0
          AADE88CE3AB3E7DAFD8CFF008250FC396F097ECE573E22B88B65CF89B5396E63
          62304DBC5FB941FF007DACC7E8D5F8F9A5E9B71AC6A5696169134F77752A410C
          49D5DD880A07B92457F455F097C076FF000BFE18F85BC256BB4C5A369B059975
          1C3B2200CFF566CB1FAD289527A1D6D7CB9FF0504FDA724FD9DFE0F35BE8B702
          2F18F888BD969ACADF3DB201FBDB803D503285FF0069D4F201AFA889C0AFC25F
          DBC3E36BFC70FDA37C477D6F399743D21CE91A60072BE54448671FEFC9BDF3E8
          CA3B55376222AECF9F2491E691A4762EEC4B3331C927D4D7EC6FFC12DBE05AFC
          38F816DE31BFB709ADF8BE4172ACCBF34764995857FE0477C9C750E9E95F933F
          0ABC0B73F13BE257863C27685966D675182C83A8CF961DC2B3FD14124FD2BFA2
          8D0343B3F0CE85A7691A742B6DA7E9F6F1DADBC2BD238D142AA8FA00054C4B93
          E85E3C0AFE7EFF006B7F1645E36FDA5FE246AD6EDBEDE4D6AE2189C1C87489BC
          A561EC4203F8D7ED9FED3BF1760F81DF033C5BE2E92658AEED2CDE2B053D5EEE
          4F9210077F9D949F604F6AFE7D2699EE26796466791D8B3331C924F524D12140
          E9FE15781AE3E267C4BF0BF852D7779DACEA30590651F703B8566FA28249FA57
          F459A569B6DA369969A7D9C4B05A5AC2904312F444500281F40057E3D7FC1297
          E19FFC263FB46CDE239E2DF67E17D3A4B9562323ED12FEE631FF007CB4AC3DD2
          BF63E9C4527A851451544051451401E51FB4E7C7FD27F66EF84BAAF8B751D93D
          EA8FB3E9960CD837774C0EC4FA0C1663D955BBE057E0CFC45F887AF7C55F19EA
          9E29F135FBEA3ACEA52996799FA0EC154745550000A3800015F507FC14EBE3BC
          DF147E3DDC785ACE7DDA0783F758C68ADF2C976706E1CFB86023FF00B667D4D7
          C83696B2DEDD436F0234B34CE23445192CC4E001F8D66D9B45591FA4BFF0491F
          D9FE2B9975AF8B5AB5AEE681DB4BD17CC1F75B6FFA44C3F0658C1F79057E8FF8
          BBC59A57817C31AA78835BBC8EC349D36DDEE6E6E25385445193F53D80EA4900
          5780F827E2D7C20FD913E07F85BC27AEF8E344B4B8D1B4F8E2B8B4B3B85B8B89
          6E08DD330862DCFF00348CE738C73D6BF3DBF6C3FDB7BC45FB586A70F837C1BA
          65FD8F8304E1A2D3E38CBDE6A7283F2B4AA99E07558C679E49240DB57B222DCC
          CF9F7E3F7C5ABCF8E7F183C4FE36BC4684EA9745E1818E4C302809147F554550
          4F7209EF5F407FC1393F658BCF8D5F152D3C61ABDA32F82FC337297324922FC9
          7976B868E05F500ED77EBC000FDF15D3FECD1FF04B9F197C42B9B2D6FE24997C
          1BE1B244874E38FED2B95F4DA722107D5FE61FDCEF5FAB7E05F02E83F0D7C2BA
          7786FC35A641A468B61188A0B58170147724F5662724B1C9249249269245395B
          446F74AF82FF00E0AEDF124681F06BC37E0E865DB73E20D48DC4A80F5B7B75C9
          047BC92447FE026BEF4AFC5BFF0082A27C4CFF0084EBF69EBDD22097CCB1F0C5
          943A6A053F29948F3653F5CC810FFD73A6F6222B53E43AFB97F649F1E3FECD5F
          B33F89FC65A5DA9BEF88BE3ED517C3FE15D3D23F32490C4306655EEAB24C463F
          899117BD7C355FA7FF00F04CBF8177BE364D2FE2BF8B20CE99E1FB66D23C25A7
          BAFEEA32198DC5D007B991E5C1FEF349D36AE251A4B63E95FD8DFF0065983F67
          FF00084FAC6BEC355F893E20CDD6BBAB4CDE6C8AEC779811CFF08272C7F8DB24
          F0140FC7DFDA93E21A7C55FDA13C7BE278A4F36D6F354952DA4CE77411FEEA23
          F8A22D7EDA7ED61F127FE152FECEBE3BF12A4BE4DD5BE9B24168E0E08B89B114
          447D1E453F857F3F24E493EB4DF6263AEA6D7827C2D77E38F19685E1DB05DD7B
          AB5F416308C67E791C22FEAD5FA9DE2BD0CFED8BF17F4EF83DE1EB89AD7E08FC
          365822D76F2D9B0BA95D44BB12D518750A14AE474C48DFF3CEBF34BE06DA789F
          51F8ABE1FB2F05C067F155E4CD6BA730E0C32C88C9E767F84C618BEEFE129BBB
          57EEEFECF7F04747FD9F7E16691E0FD20095ADD3CDBDBD2B87BCBA603CD99BEA
          7800F450A3B50872763E7AFF008297F8AF4EF851FB240F0968D041A6C5ACDD5B
          6916B676CA1162B78FF7AC154701408953FE062BF1B2BEF3FF0082BAFC4CFF00
          8483E327873C1904BBADFC3DA71B89D01E97170431047B471C47FE046BE0CA4F
          71C763F46BFE08F1F0E5AE7C51E3AF1D4D1622B4B58B48B6908E19E4612CB8F7
          0238BFEFBAFD46AF9ABFE09DDF0CBFE159FECADE145962F2AFF5D0FADDCF18DD
          E760C47FEFCAC55F4AD5AD8CDBBB303C7FE2FB4F00781BC41E26BF2059E8F613
          DF4BCE32B1C65C81EE718AFE7335FD66EBC47AEEA3AB5EC9E6DE5F5C49753C9F
          DE7762CC7F326BF64FFE0A8FF133FE106FD98AEF46825F2EFBC4F7B0E9CA14FC
          C2253E6CA7E988C21FFAE95F8BD5322E07D1FF00F04FDF83B65F19FF00697D07
          4FD5EC63D4742D2E29755BFB69977248918023561D0A995E2C83C1191DEBF73D
          1163454450AAA30140C002BF3A3FE08F3F0D7EC7E15F1C78F2E22F9EFAEA3D22
          D5D8721225F325C7B132463EA95FA334D6C449EA7CA5FF00053B8E093F640F13
          34C3F7897962D0FF00BFF6841FFA096AFC4CAFD82FF82B6F8B1746FD9CF49D19
          5879FAC6B90A153DE28E392463FF007D08FF003AFC7DA996E5C763EDFF00F824
          5D8C971FB49EB970A0F976FE1AB82CDDB26E2DC01FCFF2AFD81AFCD9FF00823A
          7C3E961D37E2078DA78888A7960D22D64C704A032CC3FF001F86BF49BA552D88
          96E7E517FC160FC7ABAAFC4FF057842270C9A3E9B25F4A14F492E240B83EE160
          53F47F7AF86FE1FF00846EBC7DE3AF0F786AC81FB5EB1A84161160670D248A80
          FE19CD7A77EDABF103FE165FED43F10757497CDB68B516D3EDD81F94C76E040A
          57D8F97BBFE05517ECA7AF5A7C3EF1FEA3F10EFA349A2F0769571A95B412FDD9
          EF5C0B7B58FF00EFECC8E71CED8D8F6352F7345A23ED6FDA4F47BAFDAC3F68CF
          09FECEFE0E9DECBC0FE088125D6EF201B9206445523D0B46856251FDF91C1E01
          C7B67ED05FF04F6F02F8F7E075BF853C0BA2697E18F10E8E04BA5EA3E56D7998
          0C3C7712805DC38EAC7243053D060DCFF82787C15B9F875F071FC61AFEF9FC65
          E3A97FB6B50B99C7EF7CB7CB428C7D487690FF00B5291DABEAAAAB19B7D8FCEA
          FD88BFE09C7E21F857F12E0F1D7C4A6B013E924B695A5DA4DE7E67230279180D
          A02824A8193B88271B467F413C45E21D3BC25A0EA1AD6AF771D8697A7C0F7375
          7331C2451A296663F400D68D7E7C7FC15AFE3BCDE19F05687F0C74C9FCBB9D7F
          FD3F532AD861691BE2343ECF2027FED8E3BD3D906B267C35FB5DFED43ACFED3B
          F132E7549E496DBC3362EF068BA61385861CFDF61D3CC7C02C7E8070A2BA0FD8
          03E0045F1EFE3FE9B06A76DF68F0D684BFDABA92B0CA4A11808A13EBBDCAE477
          557AF9AEBF583FE09C573E05FD9F7F671B9F16F8C7C4FA2F87B51F145DBDE117
          F791C531B58B31C2A109DCDC895C000E4482A16ACD1E8B43EFF0022803802BF1
          83FE0A63FB42DB7C65F8D91F87F46B94B9F0EF84564B28A689B724F74C41B875
          2382015541FF005CC91C1AF68FDB0FFE0A7369AFE897DE0CF83D2DC14BB5305E
          789DE3688F9646192D9180604E71E6300473B4670C3E6CFD9EFF00603F8A5F1F
          2E61BC3A63F84FC34C417D675A89A30EBEB0C470D29F4230BEAC29B77D113156
          D59E63FB3F7C0CD7FF00686F89BA5F8474189819DC49797A5098ECEDC11E64CF
          EC01E0772540E4D7EFDF80FC17A67C39F06689E17D1A1F234BD26D23B3B743C9
          D88A0024F7271927B924D709FB39FECD1E0EFD99FC1DFD89E18B6696EE7DAF7F
          AB5C806E6F6403AB11D1464ED41C0C9EA4927D66A92B132773F29BFE0B11E14B
          CB7F89FE05F1298D8D85E690FA7AC9FC2248666723D8E275FAE0FA57E7C57F40
          DFB507ECFBA4FED27F09753F09EA1B20BFC7DA34BBF65C9B4BA50763FAED392A
          C3BAB1EF823F067C7FE02D73E1878C754F0BF892C24D3759D36630DC5BC83A1E
          CC0F465230430E08208EB50D1717A1F6EFFC139BF6E21F0EAF6CFE17F8EEFF00
          6F85EEA4D9A46A770FC69D2B1FF54E4F48989E0FF031E7E524AFEB1020804720
          D7F3400E2BF543FE09A3FB68CDE2F82DBE12F8DAF8CBAC5B458D07519DB2D731
          20C9B6727ABA28CA9EEA08EAA3734FA0A51EA7D17F0FFF00664BBF067ED7DF10
          7E2E9B9B03A5788B4C8ACED6CE12DE7C52620F399C150A033419C8627E63D2BE
          85A2BCE3F689F8B56FF03BE0B78AFC693ED32E9B66C6D637E925CB9090A1F632
          32E7DB27B556C46E7E71FF00C1537F6A19BC61E331F09F41BBC685A1C8B2EACF
          1371737B8C88CE3AAC40F4FEF939E5057C3BE08F086A3E3FF18E8BE1AD222F3F
          53D5AF22B2B74EC5E460A33E806724F619ACED5754BBD7354BBD46FE792EAF6E
          E679E79E53979246259989EE4924D7DA5FF049EF8529E33F8F7A878B2EE1F32C
          FC2962658891902EA7CC71E7FE00263F500D46ECD7E147EACFC2AF877A67C25F
          873E1EF07E8E812C347B34B543B7064603E790FF00B4CC598FBB1AE0FF006CBF
          1643E0BFD96BE26EA3336D1268B3D8A1CE3E7B81E427FE3D28AF67AFCEEFF82B
          CFC628F4BF06F863E1AD9DC7FA66A93FF6ADFC6A795B78F2B12B7B34858FD61A
          B7A2325AB3F2C2BEE1FF00824B7C33FF0084A7E3DEA9E2C9E2DF6BE18D358C6F
          8FBB737198D3FF002189EBE1EAFD93FF008254FC33FF008437F66E6F10CF16CB
          CF146A12DD86230DE4447C98C1F6DC9230F67A85B9AC9E87D9B4514568621451
          450015F9A7FF00054EFDABE7B393FE14EF85EF9A22D1ACDE22B881B04AB00D1D
          AE7D0821DFD4141FDE15FA07F147C7965F0BBE1CF893C5BA811F64D1AC26BD64
          271BCA212A83DD8E147B915FCF0F8CFC5BA978F7C59AC788F58B8375AA6AB752
          5E5CCA7F8A4762C71E839E07618153265C55CB1F0F3C11A8FC4AF1D683E15D25
          3CCD4758BD8ACA1CF456760371F619C93D8035FD0BFC30F877A47C26F87FA178
          47428441A5E936AB6D10C72E472CEDEACCC5989EE58D7E4DFF00C1283E1DC7E2
          CFDA36EBC417310920F0D6972DCC4C4640B8948893FF001C694FD40AFD8CA221
          27D0CDF126836BE29F0EEA9A2DE86367A8DACB6938538252442AD8FC09AFC60F
          88DFF04D1F8D9E13F18DCE9BA1F8757C55A434C56CF55B2BA85124427E52EAEE
          AD1B6319C8C673824735FB634536AE24EC7C99FB057EC5EFFB30F87B50D67C47
          3C179E38D6A358EE3ECC774565003B842ADFC44B60B374CAA81C2E5BE93F1FF8
          E748F867E0BD67C53AF5C8B4D234AB67BAB894F5DAA3EEA8EEC4E001DC903BD7
          415F9BFF00F0578F8D92E9FA57867E1769F7053EDE3FB63545538DD12B15B743
          EA0BAC8C47AC6868D907C4CF833F68AF8F5AF7ED19F14353F16EB723471C8C62
          B0B00E5A3B2B604EC897F993DD8B1EF5A9FB247C176F8F5F1F7C2DE159626934
          B6B8FB5EA64670B6917CF2027B6EC0407D5C578F57EA47FC1203E130B0F0BF8C
          3E22DDC389B509D748B1761C88A3C49311ECCED18FAC46A16ACD1E88FD14B7B7
          8ED208E186358A18D422220C2AA8180001D0579F7ED17E254F07FC04F885ACBB
          EC369A0DEBC67D64F25820FC58A8FC6BD16BE3CFF82A67C474F067ECC773A1C7
          36CBDF135FC16288A7E6F291BCE91BE9FBB553FEF8AB664B73F1889C926BEA1F
          F8268C733FED91E09688908915FB4A0775FB14C3F995AF97ABEF5FF82437C3B9
          75AF8C9E27F184B0EEB2D134AFB2A48474B89DC6DC7FDB38E5CFFBC3D6A16E6C
          F63F5AEBE3EFF82A57C481E0AFD98AEB458A5D97BE26BF874F555386F294F9D2
          37D3F76AA7FEBA57D835F91DFF000572F899FF00091FC6AF0FF83A0977DB7873
          4EF3A6407EEDC5C10C41FF00B66909FF00811AB7B19455D9F0857DA1FB0DF8D3
          4FFD9CFE15FC49F8C77D6EB79ACCDE57863C3764412D7776E04B226073B57103
          363B023A919F8BEBF433FE09A1F02EF7E2E6A7A4F8CBC4D067C19E069644D16C
          587EEEEB5291BCC92E18742631E5F3EAB10E761CC2357B1F55FEC57FB305EFC3
          AB2BDF897F10F76A9F167C525AEEFAE6EF0CF611C877790BFDD63C6FC7030107
          0BCFE667EDF5F1113E24FED57E38BC824F32CF4EB95D260C1C8C5BA88DF07D0C
          8243F8D7ED6FC5DF1E41F0BFE1778ABC597057CBD1F4D9EF155BA3BA21289FF0
          26DABF8D7F3ABA85F4FAA5FDCDE5D4AD35CDC48D2CB239C97663924FB9269B22
          3ABB89656736A17905ADBC6D34F3C8B1C71A0C96627000F724D7EA8F8BBC3DA8
          FC68D57C19FB2AF82EFA4B4F07F83F4DB43E3BD6ECCFCACD1AAFFA32B742ECE0
          9239F9CF23F74C2BF333E1B4BABC1F103C3B2787ACBFB475F5BF84E9D6C137EF
          BADE3C9F97A37CFB4E0F07183C57EEC7ECADF002DFF67CF85D6DA54F28BFF146
          A2E750D7B546259EEEF1F97CB1E4AAE768CF5C13D58D0872763CEFF6D3D4F44F
          D9DBF629F10E83E1CB48747B29ECE3F0F69D6908DA3131DB20CF52C62F398939
          24E49E4935F88F5FA4DFF0588F897E6EA5E04F00412F10C72EB577183D4B1314
          07EA02CFFF007D0AFCD9A4F71C763EE7FF008248FC396F11FC77D6BC592C5BAD
          3C39A5B2A498FBB71707627FE4359EBF5E6BE37FF82587C31FF8427F66A4D7A7
          8B65F78A2FE5BE2CC30DE421F2625FA651D87FD74AFB22AD6C67277614514532
          428A28A0028A28A0028A28A0028A28A0028A28A00FC8AFF82BFDCBB7ED07E15B
          720EC4F0C44E0FBB5D5C83FF00A08AF852BF413FE0B13A1496FF00153C07AC91
          FBABBD1A5B4538EA6298B1FF00D1E2BF3EEB37B9B476153EFAFD6BFA46F05D8C
          5A6783F43B3800105BD8C11205E815635031F80AFE6E01C107D2BFA20FD9FF00
          C61178FBE07F813C4113893EDFA35ACB211DA4F29448BF50C187E14E24CCF40A
          28AE37E2B782353F1DF84E7B2D13C457FE18D613F796B7D6533200F8FBB201F7
          90F7EE3A8F424DB8C5B8ABBEC5D0842A558C2A4F9537ABDEDE7A6BF71D9515F9
          5BE3BF8A1F1A7E1B789EEF41D7FC5DAFD96A16CD82AD78E55D7B3A1FE253D88A
          E7BFE1A33E277FD0F5AE7FE063FF008D7CE4B3CA516E32A6D35E87EB74FC35C6
          5682A94F130717AA6AF66BEE3F5CE8AFC8CFF868CF89DFF43D6B9FF818FF00E3
          5EFBFB317EDA57FA46A89E1DF889A94B7FA6DD49FE8FAD5CB6E92D9CFF000CA7
          BC64F7EABF4FBBAD1CEA8559A84938DFAB38B30F0EF33C161E588A738D471D79
          637BDBCAEB5F4FB8FBDABF2EBFE0B27650C7E29F86578A17CF96CEFA273DF6AB
          C257F576AFD428668EE22496275923750CAE872181E841AFC9DFF82C26B93DDF
          C61F05E926DE54B6B3D15A749D90847796660CAA7A1C08D338FEF57BEF63F2D8
          AB33E04A075A29546580F53506A7F437FB395C3DDFECF9F0CA79010F2F8674D7
          607A826D6326BD12B94F84DA1CBE18F859E0ED1E74F2E6D3F47B3B474FEEB242
          8A47E62BABAD4E70A28A2800A28A2800A28A2800A28A2800AE43E2DFC4ED1FE0
          DFC39D7BC65AECBE5E9DA4DB34ECA0E1A57E891AFF00B4EC5547BB0AEBEBF30B
          FE0AEDF1C249F54F0E7C2BD3AE310408357D5550FDE91B2B0467E8BBDC8FF6D0
          F6A4F41A5767C1DF17FE2AEB9F1AFE22EB5E31F114FE76A3A94C64D809D90463
          848901E8AAA028FA73C926BEA9FF008256FC0C5F887F1AAEBC6BA95B09748F08
          C425877AE55EF64C88BEBB143BFB304F5AF892BF71BFE09D7F0A13E16FECB9E1
          97921F2F52F1083AE5D311827CE03CAFC042B17E24FAD42D59ACB447D355F987
          FF00058AF88514FAB7803C1104B996DE29F57BB8C1E9BC88A13FF8E4DF98AFD3
          8B8B88AD2DE49E6916286252EF239C2AA8192493D057F3FDFB56FC637F8EDF1E
          FC59E2D490BE9D3DD1B7D3C1FE1B58BE48B8EDB957711EAC6AA44456A79257EE
          E7EC13F0D3FE157FECB3E0AB2962F2AFB53B73AC5D646097B83E62E47A88CC6B
          FF0001AFC56F82FF000FE6F8A9F167C25E118436757D4E0B59197AA46CE3CC7F
          F80A6E6FC2BFA26B2B3874FB382D6DE3586082358E38D0602A818007B0029447
          327AFCCBFF00829FFED837097971F077C1F7FE542A83FE123BCB76F99C9E56D0
          30E83182F8EB90BD9C1FBABF68FF008BD07C09F829E2AF1ACA1249F4EB522D21
          90F12DCB9090A9F62ECB9C7604F6AFE7D75AD66F7C45AC5F6ABA8DC3DDEA17D3
          BDCDC5C4A72D2C8EC59989F524934E4C5157D47E81A15F78A35DD3B47D32DDEE
          F51D42E23B5B6813EF4923B05551EE4902BFA0CFD9F7E0DE99F017E11F87BC19
          A62A1FB0C00DD5C28E6E2E5BE69653F562719E8303B57E4D7FC1343C15A46AFF
          00B408F16788EF6CB4ED0FC2768F7C6E35099228BED2FF00BB8412C40C8CBB8F
          78EBEF0FDA07FE0A51F0BFE13E93776DE17D4A0F1E78A30C905AE98FBED237C7
          0D2CE3E52B9EC8589E9C6734969A8E5AE88C2FF82A27ED0D6DF0DFE0E3780B4E
          B943E23F162F952C68DF3C1620FEF5C8EDBC8F2C67A8327F76BF1EADADA6BCB8
          8ADEDE279E7958247146A599D89C0000EA49ED5ED36DE10F8C3FB6AFC51BFD72
          DB48BFF136B1A8CDFBFBE11F95676AA38543236123455C00B9CF1DC9E7F49BF6
          3DFF008274685F00EF6D7C59E30B8B7F1478DE2F9ADC4684D9E9CDEB18619790
          7FCF46031D9411926E3D228EABFE09F7FB30CDFB3A7C2169F5B8045E30F11B25
          E6A5191CDB2007C9B727D543316FF69D8720035F51D145599BD428A28A0415F1
          9FFC14A3F6A797E097C378BC1FE1DBBF23C5FE2789D3CE89B125959FDD92518E
          4339CA29FF007C839515F63DCDC45676F2CF348B143129777738555032493D85
          7F3F3FB517C66B8F8F5F1C7C51E2E92466B2B8B93069F1B7FCB3B48FE58463B1
          2A371FF6998F7A96EC5455D9E54492727926BF6D7FE09B9F0453E11FECE5A5EA
          5756E23D73C5646AF74E47CC2161FE8E99F411E1F1D8C8D5F90BF027E1CC9F17
          3E31F83FC1E818A6ADA9436F3B275487766561FEEA073F857F43D6365069D650
          5A5B44B05BC11AC51C4830A8AA30001E800A512A6FA13D7E0F7EDE9E3887C7FF
          00B587C40BFB67592D6D6F174D8CA9C8FF00478D616C1F77473F8D7ECB7ED1FF
          0017ADBE05FC15F1578CA764F3EC2D1859C4FD25B97F9214C7705D973EC09ED5
          FCF85EDE4DA8DE4F75732B4D713C8D2C9239CB3B139249F524D12082EA69F82B
          C2D79E38F18687E1DD3D77DF6AD7D0D8C0319F9E4708BFAB0AFE8CBC29E1CB3F
          07F85F48D074F4F2EC34BB386CADD3FBB1C681147E4A2BF1ABFE0985F0CFFE13
          DFDA8B4DD4E68BCCB1F0CDA4DAAC9B87CA64C08A21F50F2071FEE57ED55388A6
          15F889FF00052AF88E3E20FED57E2182197CDB3F0FC30E8D09078CC60BCA3F09
          64907E15FB45E34F145A7823C21ADF88AFDB6D8E936535F4E738F92342EDFA29
          AFE733C55E21BBF17789F57D77507F32FB53BB96F6E1FF00BD248E5D8FE64D12
          08233154BB051C92702BFA11FD99BE1B8F847F013C0DE1468BC9B9B0D3223749
          8C62E1C79937FE4477AFC4EFD907E1AFFC2D8FDA47C07E1E78BCEB46D452EEED
          48C8304199A407D8AC657EAC2BF7F80C0C5288E6FA10DFDF41A6595C5E5D4C96
          F6D6F1B4B2CD236D5445192C49E80019AFE777E37FC4397E2C7C5EF17F8BA566
          2357D4A6B988375488B11127FC0502AFE15FA73FF054AFDA693C03F0FE3F863A
          15DEDF10788E3DFA8B44DF35BD86482A7D0CA415FF00755F3D457E47D12638AE
          A77DF00BE1D3FC5AF8D1E0CF08AA178B55D4E1867DBD5600DBA66FC23573F857
          F43F0C296F0C71468B1C68A1555460003A002BF23BFE091DF0D3FE124F8DDAF7
          8C278B7DB786F4D31C2E47DDB9B825148FFB66B30FC457EBA538932DC3A57E31
          7FC1493F6A09BE347C579BC21A3DD6EF07785A7782311B7C977783E59663D885
          3945EBC0623EFD7E92FEDB7F1B1BE047ECEDE25D76D67306B57A834BD2D94E18
          5CCC080E0FAA207907FB95F830CC5D8B312589C927BD12638AEA775F02BE15DE
          FC6BF8B9E17F0558EE59356BC58A595464C308F9A593FE031ABB7E15FD0A7877
          C3F61E14D034DD174AB64B3D374EB78ED6DADE31858E3450AAA3E800AFCC6FF8
          23FF00C298F51F14F8C7E215DC3B869B0A69362CC323CC97E79987A15558C7D2
          435FA95444527A9F2FFF00C149FC591785FF00645F16C4ED89F5696D74E8067A
          B34C8EC3FEF88DEBF0FEBF45BFE0AF7F18A3D53C4FE15F86B6371BD34B43AAEA
          48A7204D20DB0A9F4654DEDF49457E74D4BDCB8AD0FD1BFF00823CFC33FB5F89
          3C71E3EB88BE4B3B78F47B472320BC87CC9B1E8404887D1CD7EA2D7CD9FF0004
          F1F867FF000AD3F655F0924B17957DADABEB773C63719F0623FF007E5611F857
          D2756B6336EECF94FF00E0A61F133FE15EFECB3ADD9432F957DE24B88B478707
          9D8C4BCBC7A18E3753FEF8AFC4BAFD02FF0082BEFC4CFED9F89DE12F03DBCBBA
          0D16C1AFAE554F1E7CED801BDC244A47B495F9FB50F7348AD0FD26FF00823C7C
          33F3752F1D7C40B88B88638F45B3908E0962259FF10160FF00BE8D7E9D57CEFF
          00B017C33FF855FF00B2C7832D658BCABED5603ACDD646096B83BD323D445E52
          FF00C06BE88AB5B19377679CFED15F11D7E11FC0DF1B78B7CC114FA6E992BDB3
          1E9F6861B211F8C8C83F1AFE799DCC8ECCC49663924F7AFD6AFF0082BB7C4BFF
          00847FE0EF86FC1904BB6E7C43A89B89D01EB6F6E01208F7924888FF0070D7E4
          A54C8D23B1F58FFC1323E1A7FC27FF00B52E93A84D179963E1AB59B569723E5D
          E008E21F50F22B0FF70D7ED7D7E7FF00FC120FE1A7F62FC2DF1678DAE22DB3EB
          9A82D95BB30E7C8B75C923D8BCAE0FFD73AFD00A6B6224F53CEBF681F8CFA57C
          01F84DAF78D3552B22D8C38B5B52D837370DC4510FAB63247450C7B57E027C41
          F1E6B5F13FC69AC78A7C4376D7DAC6A970D71713374C9E8AA3B2A8C281D8003B
          57DB9FF056AF8E127897E25691F0D6C2E33A6F87A25BDBF453C3DE4AB950DFEE
          44571FF5D5ABE030326A5B2E2AC8FD02FF00824A7C0C5F1378FB5BF899A95B09
          2CB404FB0E9A5D720DE48BF3B8F7488E3FEDB03DABF57ABC33F627F8531FC1FF
          00D9A7C17A3B45E56A17768BAA5F64618CF381210DEEA0AA7FC0057B36B7ACD9
          F87746BED5751B84B4D3EC607B9B89E43858E3452CCC7D8004D5AD110DDD9F95
          1FF057EF88516B5F163C21E10825F30687A6BDDCEAA7EE4B70E3E53EFB2143F4
          7AF80C0C902BBCF8F1F14AEBE357C5FF001578D2EF72B6AD7AF2C31BF58A01F2
          C31FFC063545FC2B67F657F86BFF000B73F684F02F85DE2F3AD6EB528E5BB4C6
          41B78BF7B30FC51187E359EECD5688FDAEFD92BE1A7FC2A4FD9CFC09E1B78BC9
          BB874D4B8BB523045C4D99A507D70F230FA015EBB4806001E95E33FB60FC681F
          01BF67EF14F89E197CBD59A0FB0E99EBF6A97E4461FEE64BFD10D6BB18EE7E6D
          FF00C14CFF006A09BE2C7C4F97C01A2DDE7C27E169DA397CA6F96EEF802B239F
          511E5A35F7DE7F8863E5AF83FF000DB50F8C1F13BC35E0DD301177AC5EC76DE6
          63222427324847A220663ECA6B919A67B895E591DA491D8B33B1C9627A926BF4
          0BFE090BF0A63D73E2378ABC7D770EE8F42B44B0B2661C79F3E77B03EAB1A15F
          A4B59EECD7E147EA2783FC29A6F81BC2BA4787B47B75B5D2F4BB58ECEDA15FE1
          8D142AFD4E0727B9AF08FF00828678B22F097EC8FE3A776C4D7F143A742B9C6E
          6966453F926F3F857D1F5F98DFF057EF8C51DCDDF847E19D8DC6E36F9D67528D
          4F018831DBA9F7C199883D994D5BD8CD6ACFCD8AFD09FF00823FFC33FED5F885
          E31F1D5C4598749B24D36D59871E6CEDB9C8F7548B1F492BF3DABF6EFF00E09B
          1F0CFF00E15D7ECADE1FB89A2F2AFBC452CBAD4F91C9590858B9F4314719FF00
          811A85B9A4B63EA5AF983F6FEFDA74FECE9F079E2D1EE447E32F10EFB3D2F07E
          6B75C7EF6E31FEC0200FF69D7A806BE9E270335F84BFB777C7093E397ED15E22
          BE82E3CED0B4790E91A585394F262621A41EBBDF7BE7D0A8ED56DD8CE2AECF9F
          669A4B899E595DA495D8B33B9C9627A926BF5DFF00E0949F0317C0FF0007AF7C
          7DA85B04D5FC552EDB6671F3259444AAE3D37BEF63EA0466BF28BC07E12BBF1F
          78DB40F0D580CDEEAF7F05843C670D238404FB0CE6BFA2BF07785AC3C0FE13D1
          BC3BA5C5E4E9DA559C5656F1FA471A055FC702A628B93E86C57E127EDF7F10A3
          F88FFB56F8E6F2DA5F3ACB4FB85D2A020E40FB3A08DF07B8322C87F1AFD8DFDA
          57E2FDBFC0AF825E2AF18CAE82E6CAD192CA37FF0096B74FF242B8EE37B293EC
          09ED5FCF9DE5E4DA85E4F7571234D713BB49248E72CEC4E4927D493448505D4E
          87E187822E7E257C46F0CF856CF3F68D675182C5594676798E14B7D00249F615
          FD16E8FA55B685A4D969B651082CECE14B78625E8888A1540FA002BF1DFF00E0
          955F0D3FE133FDA48F88678B7D9F85F4F96F031195F3E41E4C63EB879187BA57
          ECA5388A4F520BFBEB7D2EC6E2F2EE78EDAD2DE369669A560A91A28CB3313C00
          00249AFC3AFDB83F6B3D47F697F8913436371243E05D1E678B49B31951363837
          320EEEFDB3F75481D7713F77FF00C154BE3BCDF0EBE0D59F8274B9FCAD57C5EE
          F15C3237CC9651ED328F6DECC89EEBBC57E3E5293E838AEA7B77EC6DF027FE1A
          17E3DE81E1AB989DF43818EA1AB32F18B58882CB9EDBD8A479EDBF35FBDB6B6B
          0D8DAC36F6F12416F0A08E38A350AA8A06000070001DABF38BFE097B07837E0E
          7C22F127C43F18F88B47F0F5C6BD77F66B57D4EF23858DAC1904A6E209DD2B38
          C0EBE58AB1FB5AFF00C151348B7D16F3C2FF00072E24BFD52E14C53789DA268E
          2B653C1FB3AB00CCFF00ED9014751BBA86B440EED9E47FF0554FDA1ADBE227C4
          BD3FE1EE8B72971A4F854BB5ECB136564BE70032FA1F2946DF666901E95F23FC
          21F84FE20F8D9F10749F08786AD1AEB52BF9429620F97047FC72C87B228E49FC
          064902BD4BE037EC47F157F68BD412F2CF499B46D0E67DF378835B578A160792
          63046E989E7EE8233D48AFD6EFD983F64BF077ECBBE197B3D0E36D475DBB5035
          0D76E9009EE08FE1503EE460F2101FA963CD2B5C7751563BCF83BF0BF4BF831F
          0CBC3DE0BD1B26C748B55804AC30D33F2D2484762EE598FBB576545156641451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          450014514500145145001451450015F1D7FC155F5E9348FD9526B54660BAA6B3
          6968E17A1037CD83ED9847E95F62D7CEDFB7EFC2BB9F8B5FB2F78AEC2C216B8D
          534C54D5ED624192CD01DCE00EE4C465007724527B0D6E7E1457B2FEC6DE1A8B
          C5BFB51FC34D3E64124435986E591BA308499B07DBF775E35D2BD2BF66DF8996
          FF0007BE3B782BC6178ACD63A66A28F75B065840D949481DC8466207722B3366
          7F42D4554D2756B2D7B4BB4D4B4EBA8AF6C2EE259EDEE6070F1CB1B0055948E0
          820839AB75A98051457CBDFB72FED7FA5FECE3F0FEEB4CD2AF229FE20EAD0345
          A759A3066B456041BA90760BCED07EF30030406201A573E4AFDA66EE6FDB37F6
          F6F0F7C36D2646B9F0DF872516175246728AA8DE65F499EC7E5F287AB46BEB5F
          AA56F6F1DA5BC70428B1451A84444180A00C0007615F11FF00C131FF00669BDF
          86FE09BEF895E298245F14F8AE306DD2E726582C890E1989E774AD8739ECA9DC
          915F7052437D82BC5FF6C7F897FF000A9BF66AF1E6BD1CBE4DE9D3DACAD181C3
          09E722142BEEA5F77FC04D7B457E737FC1617E267D8FC2DE08F015BCBF3DF5CC
          9ABDDA29C1091AF97167D8B4921FAC743D8495D9F9704E4E6BE92FD81BF67A1F
          B407C7AD3A1D46D7CFF0BE8406A7AAEF1949154FEEE13EBE63E011DD43FA57CD
          B5FB05FF000499F86DFF0008AFECFBA8F8A678B65D789F53778DC8C6EB783312
          7FE44F3FF3A84AECD64EC8FB75542A8503007000AFC86FF82B6FC4BFF849BE3B
          68DE11825DF6BE1AD3419533F76E6E0891BFF21AC15FAED3CE96D04934AEB1C7
          1A97676380A00C924D7F3BFF001E3E2249F163E32F8CBC5CEECF1EABA9CD3C1B
          BAAC3B88897F04083F0AA9111DCE0EBF68FF00E099BF01E1F853F006D3C4B796
          DB3C43E2F0BA84CEE3E64B5E7ECC83D8A9327D65F615F915F087C0371F14FE28
          F857C256DB849AC6A30599751931A3380EFF00455DCDF857F451A56996DA2E99
          69A7D9C4B05A5A4290431274445015547B0000A512A4FA1CA7C6AF8830FC2AF8
          4BE2EF174C547F646993DD46ADD1E5087CB4FF00813ED5FC6BF9D9BCBB9AFEEE
          7B9B891A69E67692491CE4B3139249F526BF607FE0AC9F111BC2FF00B3BD8786
          E09765C7897548E29101C6EB78479AFF00F91043F9D7E3CD1208AD0FA4BFE09E
          5F0C7FE166FED53E124962F36C34466D6EE78C851060C47FEFF1887E35FB9D5F
          995FF049CD1F45F02F807E277C54F10DE5BE9BA6DBBC7A71BEB96DA90471A79D
          364FBF990F1D49503A9AFA4FF64AF8D9E3AFDA3FC77E38F1CC99D2FE12A32E9B
          E1DD367B7512DC488DF3DC97C67A70464AE5828E6324B44CB567ACFED25E3E93
          E17FC05F1DF89E097C9BBD3F489DAD64FEECECA5223FF7F196BF9E9662EC589C
          927249AFDC9FF828F79E3F634F883E4024E2C7763AEDFB7419FD3F4CD7E1AD29
          150D8FAD7FE0977E148FC49FB59E91772A875D174EBBD402B0C8CECF241FC0CC
          0FE15FB575F8A7FF0004C7F89DA0FC31FDA5849E21BF834CB3D67499F4A8AEEE
          9C24492B4914A8198F0BBBC92A09EEC077AFBDFF006B6FDB6B47F879A1FF00C2
          1FF0DF51B7F157C50D7196C74FB5D29D6E459BC876891F6E46FE7E543C924123
          6F56B6264AECF933FE0AADFB460F1C78E6D3E18E8B3F99A3786E5F3F53923395
          96FD94809E9FBB4247FBCEE0FDDAF81EBDEBF6B5F01AFC1DD77C39E00B9B91A8
          7892C6C3FB57C477C5FCC79753BB3E63AEE3CB2A44B0004F5259B8DC6BC1E28D
          A69523452CEE428503249350CD16C7EC0FFC126BE19FFC229FB3F6A3E2A9E2D9
          75E28D49DD1C8C16B7833120FF00BF9E7FE75F6ED7835E78C7C37FB16FECAFA1
          4BAF32A45A06936F651DA44C0497D79E58CC69FED3BEE627A01B98F00D75DFB3
          9F8DBC61F11FE0FE81E27F1BE9167A16B7AAC46E858D9EF0B1C0C731160E490C
          536B119E33D8E40D176317AEA7A5D14514C41591E30F1045E12F096B5AE4E374
          1A6D94D79201DD6342E7F415AF5C17C7DD3EE756F817F112C6C959AF2E7C3BA8
          430AA8C92ED6D205C7E245007F3D3ADEAF75AFEB57FAA5ECA67BCBDB892E6795
          BABBBB16627EA49AECFF0067FF0087B69F15FE357833C23A83CF1E9FABEA70DA
          DCBDB30595622DF39524100ED070483F4AF3F2304D7A77ECC5E3EB1F85FF00B4
          0780FC4FA9B08F4DB0D5616BA90F3E5C2C763BFF00C05589FC2B23A0FD62F0E7
          FC130FE02E852C725CE83A8EB8C9CFFC4C7539704FB88CA03F4E95EFBF0FBE0D
          7817E14DBB43E10F09E93E1E0E30F258DAA24920FF006DF1B9BF126BAEB5BA86
          FAD61B9B79527B7990491CB130657523208238208EF52D69630BB61457CCBFB5
          1FEDC3E18F8111B7877C3EB1F8CBE24DD38B7B3D02C4997C9958E14CFB395E48
          C463E76C80000770F53FD9F22F8889F0B34997E295DD9DD78C6E37DC5CA5940B
          12DBABB6E485B69DACC80E09500718F9B1B980B1DAF89B5FB4F0A787355D6F50
          93C9B0D36D65BCB893FBB1C685D8FE001AFE73BC79E2DBBF1EF8DB5FF12DF9CD
          EEAF7F3DF4DCE70F239723E9CD7ECE7FC14A7E267FC2BBFD95F5FB6865F2AFBC
          45345A34383CED725E5E3D0C51C8BFF0215F88D53234823B9F821F0A353F8DDF
          157C39E0AD281171AADD2C724C17220847CD2CA7D950337BE315FD06F82FC1FA
          5FC3FF0009691E1BD12D96CF49D2EDA3B4B6857F851140193DC9C649EE493DEB
          F327FE08F9F0DBFB43C6FE35F1D4F1663D36CE3D2ED598706499B7C847BAAC4A
          3E9257EA85389327AD8FCF7FF82C07C4AFECAF873E0EF03DBCB89B57BE7D46E5
          54F3E4C0BB5437B33CB91EF1D7E53D7D55FF00052FF895FF000B07F6A8D72D21
          97CCB1F0E5BC5A3C383C6E405E5E3D44923AFF00C0457CAC8864755504B13800
          54BDCB8E88FD30FF0082467C0785E1D7FE2BEA96DBA6576D27472E3EE8C03712
          8F73944047FD341DEBF4B6491628D9DC855504924E0015E65FB32FC305F839F0
          17C13E123108AE6C74E8DAED718FF4993F7937FE4477AC5FDB2FE21B7C2FFD99
          3E206B914BE4DD9D39ACAD9C1C30967221423DC19377FC06AD688CDEACFC4DFD
          A2BE2437C5CF8E3E35F16F98658352D4E57B6627916EA76423F08D507E1589F0
          A3C0B73F13BE26785FC276BB84DACEA30596E519D8AEE033FD14124FB0AE549C
          9AFB2FFE0953E0287C4FFB4A4BAFDD85FB378674A9EF559FA095F10AE7FE0324
          873FECD67B9ABD11FB15A56996DA2E9767A7D9C4B05A5A42904312F444501540
          FA002ADD7C95E0CFDA43C4FF00B41FED5DFD81F0DEF634F859E10864FF008483
          5710ACB1EA93B0DA9144E470030F95948C8591B246DCFD652CAB0C4F23B04440
          59998E0003BD6862CFC92FF82B9FC4BFF848BE34787BC1B04BBEDBC3BA779D32
          03F76E2E086208FF00AE6909FF00811AF83C0C9AF42FDA17E23B7C5CF8DBE34F
          17173243A9EA73496E5BA88036D847E11AA0FC297F679F872DF16BE37F82BC25
          E59921D4F53863B803A88036F98FE11AB9FC2B37AB365A23F6C7F630F86DFF00
          0AABF665F01E89245E55E4960B7F7608C309AE0999837BAEF0BFF01AF6CA6C71
          AC51AA2285550000060015C57C69F8B1A3FC10F865AF78CF5B900B4D32DCC890
          EE0AD7129E23897FDA762147A673D01AD7631DCFCC1FF82B67C548FC55F1AB43
          F06DA5C096DBC31605EE154F0B757043B29FA46B09FF00811AF87F48D26F35ED
          56CF4DD3EDE4BBBFBC992DEDEDE25DCF2C8EC155547724903F1AD3F1E78D353F
          88DE34D6FC51AC4BE76A9ABDE4B7970C3A6F762C428ECA33803B00057E89FF00
          C131BF6369EDE7B4F8C5E32B1318DA4F876C2E1393918378C0F418C88F3EA5FF
          00B84E7BB35F851F6D7ECBFF0005E1F805F03FC31E0E5086FAD6DFCED4254E44
          97727CF29CF70189507FBAAB5D37C5EF1C47F0D3E1678B7C552950347D2EE2F5
          43746748D8AAFE2C00FC6BAFAF8FBFE0A9BF107FE10FFD976EB488A4D973E24D
          46DF4F001F9BCB526773F4FDD2A9FF007EAF6464B567E325D5CC9797335C4CED
          24D2B97776392CC4E4935ED7FB20FC29BCF8EFF19740F026D63A0DC5E47A9EB3
          B73FF1ED6E189C9ED90EC80FF7A515E215FA8BFF00047BF85C2D3C37E35F8857
          317EF6F674D1ACDC8E44718124C47B333C43EB19A85AB366EC8FD178208EDA18
          E1891638A350AA8830140E0003B0A928A2B4300AFC2BFF008284F8DE5F1C7ED6
          9E39919D9ADF4C9A3D2A0463F71618D55C0F632798DFF02AFDD4AFE7EBF6B8D3
          EE74CFDA7BE294376ACB2B788EFA650C39D8F333A7FE3ACB5322E1B9E4806481
          5FAF9F07FF00E0989F06EFBC03E18D5F5EB5D6B56D46FB4DB6BABA8E7D44C718
          95E25670A230A42E49C0CE71DEBF20C1C106BFA12FD9A7E23E97F15BE05F833C
          43A55C47347369B0C53A2104C370881258DBD0AB823E983D08A48A96841F0EBF
          657F84BF0A2E22B9F0BF80F47D3EF62FF577B243F68B84FA4B29671F81AF5403
          1D38A5AF2EF8F1FB487817F675F0CC9AAF8BB578E1B8642D69A54043DE5E30ED
          1C79CE33C163851DC8AB33DCF51ACBF11F8A745F0769A751D7B56B1D16C04891
          7DAB50B84822DEC70ABB9C819248007735E05FB1FF00C4CF8AFF001BA1D7BC7F
          E33B2B4F0F782755283C37A0883FD212252733B4BC1657047DE1F311B9422E37
          795FFC15CFC50749FD9F740D2237DB2EA7AFC45867AC71432B1FFC78C74AFA5C
          2DAD8FB901C8AF94FF006EEFD8CECFF693F079D6B42862B6F883A4427EC731C2
          8BE88649B690FD72518FDD638E03123D2FF646F8BD17C6EFD9F3C21E25FB409F
          51FB22D9EA393965BB8804973E9B88DE3D9C57B151B86CCFE6A755D2EF343D4E
          EB4ED42DA5B2BEB495A09EDA7429245229C32B29E41041041AB3E18F11EA1E10
          F11E97AE69570D69A9E9B731DDDB4E8798E4460CA7F02057E817FC15B7E02E9D
          E1DD6740F8A3A4DBADAC9ACCC74DD591061649D537432E3FBC511D5BFDC5EE49
          AFCF0B2B39B50BC82D6DA279EE2791628E28C659D89C00077249ACDE86C9DD1F
          D1E7807C531F8E3C0BE1DF11C49E5C5ABE9D6F7E899CED12C6AE07FE3D5F09FF
          00C1613E204BA5FC3BF04783A09768D5AFE6BFB8453C948115541F62D367EA9E
          D5F707C29F0B49E06F85FE10F0E4C419B48D22D34F720E46E8A1443FFA0D7E68
          FF00C162FCFF00F8599E00DC0FD9FF00B266D87B6EF3BE6FD36D5BD8CA3B9F9E
          F5FAEFFF000489F0A47A57C01F10EB8547DA755D75D3701C98A28A30A3FEFA79
          3F3AFC88AFD66FF825B7C6EF06E99FB3E6A1E1BD5FC41A6E8BAA68FA94F712C5
          A85D241BA0902B2CA0B1195CEE527B6D19EA332B73496C7DCBE29F1369BE0BF0
          DEA7AF6B174965A569B6D25DDD5C48788E3452CC7F21D2BF9FFF00DA3FE336A3
          F1F7E317887C69A823C097D305B3B573FF001EF6AA36C29F5D801247562C7BD7
          E84FC6FF008C0DFB727C52B7F847E01D4A48BE16E8CC352F1878961CAC53C311
          DC511BBA0230A7A33FCD8DB1EE3F995F1035EB6F1478DB5BD52CAD96C6C2E6EE
          46B4B44185B783388A203D1102A8F614DB14558CBD1F4AB9D7756B2D36CA233D
          E5E4E96F0C4BD5DDD82A81F52457F45DF0BFC116DF0D7E1CF867C2B67B7ECFA3
          69D058AB28C6F31A052DF524127DCD7E2A7FC13DBE1F2FC43FDAC3C170CD1892
          D34A95F589B2338F214B467FEFEF95F9D7EA2FED19FB51DF7C3BF881E0EF869E
          00D36CFC4DF11FC437716EB2BA66F22C6D339796628720950C47A2AB31040018
          5A6A296AEC7D1B4522E768CF5C738A5AB330A28A2803E44FF82A578A65F0EFEC
          9FA959C4DB7FB6B54B4D3DC8383B4319CFFE88C57E2D57ECBFFC1573C3573AF7
          ECB1F6C823791347D72D2FA62BFC285648327DB74EA3F1AFC68ACE5B9AC763F4
          D7FE08D16310B5F8AB79853397D36207BAAE2E4FEA4FE95FA575F8DFFF0004B9
          F8F7A5FC26F8C9A9786F5EBB8EC349F16C115BC773336D8D2EE3663086278018
          4922E7FBCCB5FB1E0E6A96C44B7168A8E79E2B58649A691628A352CF239C2A81
          C9249E82BE50F19FEDBB278AFE2FE87F0D3E0869965E3ED69EE55F57D5A49186
          9B656AAC3CDC4A9F78E3F8C65412A00763B450AD73EB3AFC2FFF00828878AE5F
          167ED75E3A6676682C24834F854FF02C50A0603EAFBCFF00C0ABF73C74AFC17F
          DBA743B9D03F6B3F8936F748C8F2EA66E93777495164523DB0E2A6454373C207
          26BF7E3F635F00A7C36FD98BE1E68E1024CDA5C77D38C73E6DC667707DC1908F
          C2BF0434BB46D4352B4B55FBD34A918FA9207F5AFE9374BB0874BD32D2CEDD3C
          BB7B785228D3D1540007E42944732D57E3CFFC1573E2F45E39F8EF61E12B1B8F
          3AC3C2767E4CA14E545DCD87971F4410A9F42AC2BF51BE3CFC5FD2FE04FC28F1
          0F8D355653169D6E4C101383713B7CB1443DD9C81EC327A035FCF8F897C457FE
          2EF116A7AE6A93B5D6A5A95CC977733B75925762CCDF89269C822BA99F1C6D2C
          8A88A5DD8E15546493E95FBAFF00B097C016FD9FBE00691A75FDB983C49AB9FE
          D4D595C61A396451B623E9B102291FDE0C7BD7C4DFF04D8FD8BEE7C67E20B0F8
          AFE32B1787C3BA74A25D16CAE131F6FB853C4E41FF009648791FDE603B2907F5
          83A5115D424FA0C9A5482279646548D14B3331C0007524D7F3C5FB407C477F8B
          7F1ABC67E2E672F16A9A9CD2DBEEEA200DB615FC23541F857ED5FEDBDF133FE1
          557ECC1E3AD5A297CABEB9B23A65A1070DE6DC111657DD55D9FF00E015F829D6
          94820BA9BDE01F04EA9F123C6BA2785F4583ED1AAEAD771DA5BA76DCEC0649EC
          A3A93D8026BFA10F83BF0BB49F831F0D3C3FE0CD1630B63A4DAAC3E66DC34D27
          59256FF69DCB31F76AFCAFFF00824C7C36FF0084A7F681D4BC533C5BED7C31A6
          3BC6F8CEDB89F3120FFBF7E7FE55FB054E28527D0F8ABFE0ABDF12FF00E111FD
          9D6DBC3504BB2EFC51A94703203826DE1FDEC87FEFB5847FC0ABF1D2BEDCFF00
          82B2FC4AFF0084AFF682D3FC2D04BBED7C31A6A46E99C85B89F12B9FFBF7E40F
          C2BE23EB52F72E2B43EFFF00F824C7C0787C59E3DD6BE25EAB6DE6D9F8740B3D
          3778CAB5E48A77B8F78E33F9CAA7A8AFD61E95F3FF00EC21F0B87C28FD977C17
          61245E55FEA56DFDB1799186325C7EF1430F558CC69FF00AF46F8E7E3E1F0BBE
          0E78CFC57B824BA4E9571730EEE8D3043E5AFE2E547E356B4466DDD9F89FFB70
          FC4BFF0085A9FB5078EB558E5F36CAD6F4E996841CAF956E3CACAFB332B3FF00
          C0ABC63C3FA25DF89B5ED3748B088CD7D7F731DAC110EAF23B0551F8922A9CF3
          3DCCD24B23B3C9231666639249EA49AFA5FF00E09C9F0FE3F1F7ED61E1437081
          ED345597589548EF12FEE8FE12B447F0ACF735D91FB49F0EBC1B69F0EFC05E1D
          F0BD881F64D1F4F82C632063708D02EE3EE7193EE6BA2AF9275DFDA4FC49F173
          F6AAD03E19FC25BF88787FC3931BDF186BAB0ACF0BC6BC1B442411C93B770E77
          9E388DB3F5B56862C28A28A620A28A2800A28A2800A28A2800A28A2800A28A28
          03E16FF82B87C397F127C0BD0BC576F09927F0DEA8165603EE5BDC2EC63FF7F1
          601F8D7E4457F46BF15BE1ED87C58F86FE24F07EA5C59EB3632DA349B7263665
          F96403D55B6B0F7515FCF378E7C1BA9FC3CF18EB5E19D66036FAA69377259DC4
          7D83A310483DC1C641EE083512358BD2C61D7EAE7FC125FE3DC1E20F00EA7F0B
          752B90BAA68723DF69A8EDCCB6923664551FEC4AC49F6947A1AFCA3AEA7E17FC
          4BD77E1078F347F17786EECDA6AFA64C2589BAAB8E8D1B8EE8CA4A91DC13529D
          8A6AE8FE8DE8AF1CFD98FF0069EF0AFED39E048759D1274B5D5E0554D534691C
          19ACA523FF001E4383B5C0C11E84103D8EB5303CBFE3CFC02D0BE3AF864D95FA
          8B4D5EDD49B1D4D172F037A1FEF21EEBF88C1E6BF2F7E237C38D77E1678A6EB4
          0F1059B5ADEC072AC398E64FE1911BF894FAFD41C10457EC9579C7C70F81BA07
          C72F0B3699AAC62DEFE105AC7528D4196D9CFF00353C657A1F62011E166396C7
          16BDA53D27F99FA6708F17D4C926B0B8A6E5877F7C3CD79775F35AEFF91D4575
          BF143E176BFF0008FC5773A0F882D4C1711FCD14CB9315C479E248DBBA9FCC1C
          838208AE4ABE06519424E325668FEA0A35A9E229C6B51929464AE9AD9A3EA8FD
          943F6B89BE1DCD6DE12F17DC3DC785DD825ADEBE59F4F27B1EE62F6EABDB8E2B
          EBDF8F1F017C1BFB4EFC3A6D0F5F8A3B88644F3F4ED5AD4AB4B69211F2CB13F7
          046323A30EBD88FC9AAFA6FF00654FDAD2E7E165CC1E18F14CD25DF84657DB14
          E72CFA7B13D47731E7AAF6EA3B83F4D96669ECED42BBF77A3EDEBE5F91F8EF18
          F05AC5F36639647F79BCA2BED79AFEF775D7D77F83FF00689FD9CFC59FB35F8E
          E6F0EF896DB7C0FBA4B0D52153F67BE841FBE87B1191B94F2A7D8826BFECD5F0
          E24F8B5F1E7C0FE154432457DA9C5F68006716E87CC98FE11A39FC2BF73BE307
          C1DF05FED2BF0DE4D0BC41045A9E9579189ECF50B665325BB95F927864E70707
          DC10482082457CB7FB0EFEC1FABFECEDF19BC61E23F14496FA8476510B1F0FDE
          C2462E239399272B9CC6C142A60FF79F048C13F656EC7F3D36D5D3DCFBA94600
          1E94B45156641451450014514500145145001451450021E057F3F9FB5C78E65F
          88DFB4AFC45D6E493CD47D627B581B3D6184F9317FE391AD7F404FF71BE95FCD
          C78C5A57F176B6D38C4C6F662E3FDADE7353234810F86F4793C45E21D2F4A848
          59AFAEA2B6427B33B851FCEBFA42D134AB7D0B46B0D36CE3115A59C11DBC283A
          2A228551F9015FCE4F807C411784FC73E1DD6E68CCD0E9BA8DBDE3C6A3259639
          15C81F5C57EE1FC4AFDB97E10FC3AF872BE294F17E9BAFC9716E25B0D274BBA4
          96EEE988CAA940498F9E0B380179079E0A8848F3BFF8295FED04DF0C7E0ECDE0
          CD16567F14F8B20961DB09F9EDEC1466E2538E995CA0FF0079C8FBB5F8C75F67
          7ED113F89352F821A8FC61F1F81178CBE28DFC565A469C72174ED121FDF7EEC1
          E46F75807A953B89CC8D5F18D26545591F6F7FC1267E1A7FC255FB406A5E2A9E
          2DF6BE18D35DE37C642DCCF9893FF21F9FF957EC157C3DFF0004B2F0858FC3BF
          D98354F1AEAB3436316B77F3DE4B7B70E2348ED6DC7940B31E005649CE4FAD7B
          1FECC9FB476AFF00B47EBFE38D52C74186CBE1C69B78B63A1EAF2175B8D41D47
          EF58A1E36F420F046E00E486C523396ACF9CBFE0B11E37974EF877E03F0A4523
          2A6ABA8CF7F28538056DE35500FB66E338F55F6AFCAAAFD24FF82CA69F72357F
          85F7C558D9B417F0838E15C3404FE608FCABF36EA5EE691D8FBB7FE09EDFB167
          817F690F02F88BC49E326D558D8EA62C6DE1B1BA10C6C0448EDBBE5249F9C742
          2BEEDF05FEC03F01FC0F224D6BE01B3D46E1483E6EAF2C97A09F74918A7FE3B5
          F37FFC11EFE24696FE0AF19F80E4B88E2D622D446B30C2C4069A19228E272A3B
          EC31267D3CC5F5AFD16AA491126EE55D374CB3D1ECA1B3B0B586CAD215D91C16
          F188E345F40A3803E956AB33C47E25D27C1FA2DDEB1AE6A56BA4697688649EF2
          F6558A28D7D4B310057C87E1BFDADFC67FB4CFC7CD3FC35F05ADE2B5F87DA0DC
          ACFE20F14EA7685D2EE2191E4C6870543F3B7A392377CAAA72C9B5CFB3E8A28A
          620A28A2803C27F6E4F1D49F0F3F654F887AA41279773369FF00D9D110707370
          EB0123DC0909FC2BF056BF69BFE0A949337EC95AB18FEE2EA76464FF0077CCC7
          F32B5F8B3512DCD63B1F687FC127BC231F883F69D9B5495411A1E8B73771923A
          48EC908C7FC0657AFD90AFC66FF825D7C5DF0F7C2EF8F3A95AF89751B7D22CF5
          DD2DACE0BDBB916389275911D559D880A182B804F7DA3BD7DB1FB5AFEDE1A0FC
          3CD17FE112F867A85B78BFE246B0459D9C7A538B98EC99CED0EC5721A4C90163
          E4E705863866B62649B67CB5FF000558FDA3A3F1B78E2C7E17E8975E6695E1D9
          3ED1AA3C6D9596F8AE027BF94848FF007A460795AF816BDA3F6A0F01FF00C2A5
          F14691E0ABDB8FB778A6CAC5750F11DE349E633EA575FBD74DFF00C412330AE7
          3CB6F6FE2AF1844323AAA82598E001DEA19A2D8FD66FF8243FC33FEC1F847E27
          F1ADC45B6E35FD445AC0C475B7B752320FBC92480FFB82BEF9AF36FD9BFE1B0F
          845F02BC13E123188AE34ED3225BA503FE5E1C79931FC647735E935A2316EECF
          93BFE0A6FF00127FE101FD96757B0865F2EF7C49750E93160FCDB09324BC7A14
          8994FF00BE2BF142BF42BFE0B0BE3F6BFF00889E08F06C521F274DD3A4D4A551
          D0C93C9B173EE1603FF7DFBD7E7AD43DCD63B1FA1FFF00047CF86BFDA3E39F1A
          78EAE22CC5A659C7A5DAB30E0C9336F908F7558947D24AFD0DF8F9F1BB41FD9F
          7E196ABE30D7E4063B65D96B66AC0497970C0F970A7B92393D80663C035F1EFE
          C29F1B7E15FECE5FB1D5BEB1E22F16E976DA95F5FDDDF5DE9704EB2DFB4A1BCA
          48C400EFC948A32320001C124039AA1F07346F117FC1437E35C5F13BC6B62FA6
          FC23F0ADC14D0F409BE64BC9C107E7ECFC85323743858C6406C52D887ABBB3E2
          7FDA9B4DF124DAC68BE2FF001E4EE7C77E3589F5FB8B16C816362EDE5DA47B4F
          2A4AC6E769E4208C7077578657BC7EDCBF110FC4BFDA93C79A8249E65A595E9D
          2AD8039511DB8117CBEC5919BFE055E23A4E9971AD6AB67A7DA4666BABB99208
          A35EACECC1547E248A8345B1FB27FF0004B4F869FF000847ECCB6FADCF16CBDF
          13DF4DA812C30DE4A9F2621F4FDDB38FFAE95F61D7CBFF001EBE35D87EC6FF00
          023C2DE11F0DC516A9E3696CADF44F0EE908BBDE5915163F399072541C1FF698
          85EE48FA13C0F2EBD3F83B4597C5315A41E237B389B518AC73E425C1506454C9
          27686C81C9AD176317DCFCD8FF0082C57C40966F12780BC1114B886DED66D5EE
          2207EF348FE5444FD0472E3FDE35F9C55F677FC158CCFF00F0D47079A088FF00
          B02D3CACF75F326CFF00E3DBABE31A87B9AC763F6C7FE0987E148FC37FB23F87
          EF1542CBAD5EDE6A12E0739F38C233FF0001856BE82F8AFF0012F48F83DF0EF5
          EF18EBB2F97A6E936CD3BA838695BA246BFED3B1551EEC2BE63FF827E7ED01E0
          3B7FD937C3F65AAF8A349D12F3C382E2DB508750BB8E0310F39E447C31195647
          5E7D770EA2BC83E2B7C5A5FDB67E21EAAF65E7AFC00F8696F2EB7AC5CB868975
          99E246748F07070FB4AAAF0429763866502AFA19DAECFCF1F8A7F10B56F8ADF1
          13C41E2ED71B3AA6AF76F732AF388F27E58D73FC2AA1547B28A6FC2CF03DCFC4
          CF893E18F0A5A6E13EB3A8C1641946760770A5BE8A0927D85616AFA94DAD6AB7
          BA85C906E2EE679E42A300B3316381DB935F5EFF00C12AFE1F2F8BBF69B5D6A7
          883DBF86F4C9EF8330C8F39F10A0FAE25761FEED41ABD11FB1BA4E996DA26976
          7A759C4B05A5A42904312F444550AA07D001569982A927A0E6BE73F88FFB525F
          C1FB46F847E0FF00C3ED36CFC43AE4B30B9F12DC5C96F274CB20B96E54F12E08
          6E781945C12FF2F59FB5E7C473F0A7F66DF1F788A297C9BB8F4D7B5B57070567
          9C886323DC3480FE15A18D8FC50FDA7FE259F8BDF1FF00C73E2A597CEB5BDD4A
          45B47CE736D1FEEA1FFC8689583F06BC0137C54F8ADE13F09401B76B1A94168E
          CBD523671E63FF00C057737E15C693939AFB5FFE093BF0F17C53FB45DE788A78
          C341E1BD2E59E3623389E62215FF00C71A6FCAB3DD9B3D11FB0563650E9B656F
          696D12C36F046B1471A0C045518007B002A7AF98BE377ED17E26BAF8E7E12F83
          DF095ACAEBC5524EB7DE22BFBA87ED16FA5D8AF2CB22823E76041C641E500399
          011F45F88F5DB5F0BF87B53D62F9FCBB3D3ED65BB9DFFBA888598FE40D6A627E
          35FF00C150BE25FF00C277FB4FDF69304BE658F866CA1D31029F94CA479B29FA
          EE9361FF00AE75F22A82CC00EA78ADCF1DF8B2EFC79E35D7BC497E775EEAF7D3
          DF4DCE7E791CB91F4C9AEFBF64DF87C9F147F68FF87FE1C9A3F3AD6E3548E6B9
          8F190F0C399A507EA91B0FC6B2DCDB647EDAFECC1F0D87C23F801E06F0AB45E4
          DD596991BDDA6318B893F7B37FE4477AF5066DAA4FA0CD7CF3FB607ED1F75F06
          7C35A7F86BC1D1AEA7F147C532AD8E83A6C6A2478D98ED370C878DAA781BB82D
          D720363D6ED21D7ECBE17247AEDD5BEA1E268B4922F2E6D22F2E296E445F3B22
          F605B38FE9D2B431F33F007E3778E25F895F17FC65E28964F33FB5355B8B98CE
          72046643E5A8F60BB40F6155BE1078557C73F15FC19E1C7198F56D66CEC5C1E9
          B649910FE8D5C9C9F7DBEA6BB9F811E32B2F877F1ABC0BE26D481FECED275AB4
          BCB92ABB8889255672077214123DEB3363FA248E358A3545015540000180057C
          2DFF00054CFDA09BC1FF000D07C35D0E567D6F5F885CEA6D11E6D74E5703E63D
          BCD93083D4071FC433EC1F1BFF006ECF857F08BC06FAD59789B4CF166AD710EE
          D3B48D22F12796E1C8F94B9427CA4F566C743804F15F9CDFB5069BE22D07E0F6
          9FE32F1F49BFE247C57D48EA73C4C086B0D26DD54C36C14F2819A485F6F61146
          0F2AD56D99C56BA9F21D7E82FF00C1207E1A7F6BFC48F17F8E2E22DD0E8F629A
          7DB330E3CE9DB7315F7548883ED257E7D57ECEFF00C13BB41D23E0A7EC6D6BE2
          AD7AEE0D26D75396E75DBEBBB96DAB1440F96849F4D912903D5B8E4D4ADCB96C
          7D875F99BFF058CF881207F87DE08866C4444FAC5D459FBC788A13F87EFF00F3
          AFAF7F655F8FDAFF00ED1BA4F89FC5371E1D8B44F060D49AD7C3972CCC2E6F60
          4C8792453C0F987054E33B97F8371FCF4FF82BBF9E7F693D07CC07CAFF008462
          DC45E98FB4DCE7F5CFE954F6222B53E1FAFD9FFF00825778523F0FFECA765A8A
          A8126B9AADDDEB36393B584007FE40FD6BF182BF623FE09C3F1EBC0D67FB2969
          3A36ABE26D2B45BFF0D4B771DF45A85DC76E551E7926593E6232A4498DDEAAC2
          A56E54B63EB4F88FE3FD23E1678175CF166BB3FD9F4AD26D5EE676EEC00E1547
          76638503B92057F3EDF193E26EADF193E277887C67AD7CB7FABDC99CC5924431
          E008E35CFF000AA0551EC057E877C5BF8B49FB717C4CBBD0F469EE22F80BE008
          5F5BF12EA8BBA21AA18959C20CE0ED2118203838DEE7A281F99DE22D624F10EB
          FA96A9322472DEDCC972E912ED452EC58851D80CF029B611562EF80BC2377E3E
          F1C681E1AB019BDD5EFE0B0878CE1A470809F619CD7F463E1BD06D3C2DE1DD2F
          45B08FC9B1D3AD62B4B78C7F0C71A0551F8002BF19FF00E097FF000F57C6DFB5
          4699A84D1092D7C3B6371AAB061F2EFC0863FC434C187FBBED5FA39F17BF6A4B
          FD13E3D7833E117C3ED36CFC45E2BBFB959F5C6B92C60D32C71B98B1423126DF
          9C67A00BC12EB4214B5763D2BF688F1C49F0DBE05F8EFC4B049E55DE9DA3DCCB
          6CF9E93796445FF8F95AFE79198B3127924E6BF75BFE0A10D2AFEC79F118C232
          FF0066B607FDDFB543BBF4CD7E145121C0FA8FFE09A9E128FC55FB5C78564990
          490E950DD6A2CAC3392B0B2A1FC1DD0FE15FB7B5F881FF0004E1F8A7E1FF0085
          1FB4C69F7BE25BF834AD3352B09F4DFB75D30486091CAB21763C282630B93C0D
          C3381935FA03FB53FEDD9A1F83B4D8FC19F0AB50B5F1AFC4BD71D6C6C63D2645
          B98AC9E43B03B32E55A4C9F963CF5C16C0E19AD8524DB3E5BFF82ABFED06DE39
          F18D9FC39D12569742F0CCE24D5278CE639350743B63CF42634DC3FDE7707EED
          7C035F44FED8DE0C4F83FACF857E1BBDD8D475BD2F4F3AAF886FCB977B8D56F0
          8794963CB058D20504F5009EAC6BE778D0C922A2825988000EA6A196B63F5F3F
          E092BF0D3FE117F80BAB78B278B65D789B52631BE3EF5B5BE634FF00C8867AFB
          8EBC09FC5DE1AFD8ABF655D01B5F91234D074982D52D1182C97D7BE5E4C718EE
          CF26E24F61B98F00D76FFB3DF8D7C59F11BE11787BC4BE34D12D7C3DAE6A90FD
          A4E9F68CE55226398890DCAB14DA4A92719F5C81A2EC62F5D4FC9BFF0082A1F8
          DE4F15FED5DABE9C6466B7F0FD8DAE9D10CFCA098FCF6207FBD311FF0001AF92
          6BE84FF828069F73A6FED7BF1152E9583C9770CC8587547B789971F811F957CF
          759B365B1FABDFB377FC1363E1278C7E0DF82BC55E25875AD4753D674AB7D427
          84DF98A106540F8508AA40C11D49FAD7D45F0F7F643F839F0B6E21B9F0EFC3FD
          22DEF21E63BBBA8CDDCE87D56498BB03EE08AC8FD87FE24697F12BF661F015C6
          9D3C724DA5699068F790A91BA19EDE3588861D890AAE3D9C1EF5EEF5A248C9B6
          20000C01814B5C07C65F8EDE0AF809E17935CF196B50E9B06D6F22D810D7174E
          07DC8A3EAE7A7B0CE49039AF1CFD927E33FC52FDA2BC4BAF78F356D3ADBC33F0
          A668BECBA0E93343BAEEE5D5F9B8F37838C654FF0009380A3E56625C56EA7D42
          480324E0573F67F117C29A86AC74AB5F1369173A986DA6CA1BE89A6CFA6C0D9C
          FE15F9B7FF000549FDAABC436DE357F847E1BD426D2B4AB4B68E6D6A4B672925
          D492A87584B0E7CB11B2123F88BF3C015F9CF1CF24322C91C8C92290CACA7041
          1D08349B2946E7F4BB457C1BFF0004BDFDA9B5EF8B5A1EB3E01F16DF4BAAEAFA
          0C097561A85C3179A6B52DB192463CB14629863C90F83F779FBCA9AD496AC145
          1453105145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          451400514514005145140052328752A46411820D2D1401F949FB67FF00C1363C
          43A1F89B52F187C28D2CEB3E1EBC76B89FC3F683FD26C5CF2C214FF969193C85
          5F997380A40CD7C05A8E9B77A45ECD677D6B3595DC0C52582E2329246C3A8653
          C83EC6BFA58AE13E227C09F87BF1697FE2AFF07691AF4A06D171756AA6751E8B
          2801D7F0352E25A9773F1ABF66FF00DBCFE24FECE1629A3584D6FE22F0BAB165
          D1F55DCCB064E4F92E0868F279C72B924EDC926BEA5B5FF82CBC1F651F68F855
          27DA40E445AE8D84FE36F91FAD7D07A9FF00C132FF0067ED4263245E13BBB0CF
          54B6D5AE76FF00E3CED57B44FF00826F7ECFDA2CF1CDFF000839BE950E41BDD4
          AEA45FC53CCDA7F114ACC6DC59F1BF8ABFE0A87F187E2F5C0F0F7C33F05C1A26
          A177948FEC3149AA5FFF00C03E50BF898CFE15E95FB2BFFC13B75ED6FC5F1FC4
          DF8F77326ABABC928BB8B42BC9FED324B2F0564BC724838C0C44091D031C0287
          EF1F047C30F087C35B36B5F0A786749F0EC0F8DEBA659C707998E858A8058FB9
          CD74F4EDDC9BF6115428000C01D00A5A28AA242BF0DBFE0A25F128FC4BFDAABC
          566290CB63A194D12DFBEDF241F347FDFE696BF726B94B9F84FE08BCB896E2E3
          C1FA0CF3CAC5E4964D3616676272492572493DE9357293B1FCE7DB5A4D797314
          10C6D24B2B84445192CC4E0002BFA24F823F0FA3F855F08BC21E128D541D234C
          82DA52BD1E5083CC6FF813963F8D5B83E12F81EDA68E687C1DA0452C6C1D244D
          3210CA47208217835D6524AC0DDCF09FDB83E24FFC2ADFD97FC75AA452F957B7
          56474CB4C1C379B7044595F755667FF80D7E0B6D63D8D7F49FAE78774AF13598
          B4D634DB4D56D03890417B02CC81867076B0233C9E7DEB03FE14F780FF00E84A
          F0F7FE0AE0FF00E2686AE352B1F955FF00049CF8627C59FB415FF8AAE21DD69E
          17D39E44723205CCF98907FDF1E79FF80D7EC2564681E11D0BC28B32E89A369F
          A3ACE4194585AA43E66338DDB40CE327AFA9AD7A695896EECFCF6FF82BEFC37F
          10F893C15E07F1569B6B2DE68DA04D7716A3E4A963079E21D92B01D17311524F
          00B2FAD7E5460E71DEBFA5C9E08AEA09219A34961914ABC6EA0AB03C1041EA2B
          CEAD7F66BF84D63AC7F6ADBFC35F0A43A806DE2E1347B70CADFDE1F2707DC734
          9AB94A5647E507EC83FB1A7C48FDA0608A0D4AEF56F0BFC2696E52EEF5A495E3
          8F5065C63C8849DAEF8E3CD20AAF3C92369FD8FF0007784347F00785F4CF0EE8
          163169BA3E9B02DBDADAC23E5441FA927A92792492724D6BA22C6A15542A8180
          00C014EA695896EE717F1A3E1CC1F173E1478AFC1D70EB12EB3A7CD6A92B0C88
          A42BFBB7FF0080B856FC2BF9E9F16F85755F03F89B53D035BB3934FD5B4EB87B
          6B9B69461A3753823DFD88E08C115FD255792FC5FF00D94FE15FC76BD4BEF19F
          842D353D491420D422924B6B82A3A06922656603B06240A4D5C71763F9FEB3B4
          9EFEEE1B6B5864B8B999C471C312967762701401C924F615FAD9FF0004F8FD84
          64F8451C1F117E205928F194F1FF00C4B74C97E63A646C305DFF00E9B302463F
          80123A9217E8FF0084FF00B237C24F827A82EA1E12F05D9596A8BF7750B967BA
          B84CF5D8F2B314C8FEEE2BD828486E573F06FF006F1B5D52DBF6B4F88C7568A4
          8A7975012425C11BA031A792467A8D816BC16291E2951E36649148656538208E
          8457F419F187F662F865F1EE5B79FC71E14B6D62F2DD3CA86F564920B844C921
          7CC89958A82490A490093C726B9EF879FB117C12F85FA8C5A8687E01D3CEA113
          064B9D45E4BD746ECCBE733053EEA052E51A92B1F207ECAFFB3B7C4FFDAA7C4D
          A0FC48F8F5A9EA5A8F84F470B268FA46AAA13EDEC3055CC200022E012C4664C0
          EAB935FA620050001803A0140181814B5495886EE145145310535D1644646019
          5860823208A751401F865FB6F7ECA3ABFECE7F13F50B9B4B0964F02EAD70F3E9
          37F1A66388312C6D9CFF000B264819FBCA011DC0F9B2BFA53D6744D3BC47A65C
          69BAB585B6A7A7DC2EC9AD2F215962917D19581047B1AF01F11FFC13D7E00789
          EE9EE6E3E1F5B5A4EFDF4EBCB8B541F448E4083FEF9A8713452EE7E557C1CFDB
          B3E30FC10D061D0B42F1125EE8700DB069FAB40B731C03D118FCEABFEC86DA3D
          2BBFB1FDA97F6A6FDAB3521E17F0B6A5A8C9E710258FC396AB669129E332DC28
          0635F76703EB5FA27E1EFF008278FECFFE1CB859E1F87F05DCCBDEFEF6E6E54F
          D51E42BFA57BCF86FC29A278374B8F4DD0348B1D134F8FEE5A69F6C9044BF454
          0053B31732EC7CB1FB1B7EC0BA47ECFAF1F8B7C593C3E25F8893293F69E5EDF4
          FDDF7843B8659CE4E64201E48000CEEFAF28A2A896EE7E53FF00C15FFE251D5B
          E22783FC0D6F2EE8748B17D46E554F1E74EDB5437BAA4591ED257E7C6D3E86BF
          A3DD63E1CF853C437EF7DAA786747D4AF5C00F71776114B23003032CCA49C000
          552FF853DE03FF00A12BC3DFF82B83FF0089A96AE529591E15FF0004D8F86DFF
          000AF3F655F0ECF2C5E55F7886597599F23922421623F4314719FC6BE8BF19F8
          A2D3C13E10D6FC437EDB6C74AB29AFA739C612342EDFA29AD3B3B3834FB486D6
          D618EDADA0411C50C4A152340301540E000060014DBFB0B5D56CA6B3BDB78AEE
          D265292C13A074914F50CA7823D8D325EACFE6F3C57E21BDF1878A357D7B5063
          25FEA77935EDC3FF007A491CBB1FCD8D7AAFEC69F0C4FC59FDA5BC09A1490996
          C92FD6FEF011F2982006670DECDB36FF00C0857EE3FF00C29EF01FFD095E1EFF
          00C15C1FFC4D68689F0FBC2FE1ABDFB6691E1CD274BBBDA53CFB2B18A17DA7A8
          DCAA0E381C54F297CC6F01815F33FF00C144FE1CEBFF00133F65ED7EC3C396D2
          DF5FD9DC41A83D940A5A49E28DB2EAA075201DD81C9D98193815F4CD15642D0F
          E68194A31560430E0835EE9FB2EFECF7F153E386BF7361E067D4744D16EE3367
          ABEB6B2C9059ADB920BC723291E6E703F74339E3200C91FB4FAE7ECEBF0B7C4D
          ADBEB1AB7C3AF0BEA5AA48DBE4BBB9D26079246F57257E63EE735DD69BA5D9E8
          D630D969F69058D9C2BB22B7B68C471A0F4551C01F4A8E52DC8E0BE00FC08F0D
          FECEDF0E2C7C23E1B8898A2FDEDDDEC8079B7970400F2BFB9C0007400003A572
          BFB6C7C4BFF8553FB3178EF588E5F2AF67B13A75A1070DE6DC11082BEEA1CBFF
          00C06BDC6BF37BFE0B0FF133ECFA2F817C016F2FCD7334BACDDC60E085406287
          3EC4BCDFF7C0AA7A2256ACFCC02726BDB3F637F8D7A4FECFFF001F7C3FE2FD72
          C0DEE931092D6E24452D25B24AA50CC83B9504E47752C07245789D7EBD7FC13E
          FF00663F096BBFB245A378D7C31A7EBA3C4F7B3EA452FEDC3BC7183E4C7B1BAA
          7119605483FBCEB508D1BB23E92BCFDA9FE10D8F857FE12397E23F873FB28C7E
          68913518DE4618CED11025CB7FB21777B57E517ED95FB5A6B9FB6078F2C7C3BE
          14D3EFCF84AC672BA5E950C4CF717D3118F3DD1724B1190AA33B413DD8D7E8A8
          FF00826D7ECF42F3CFFF008415F6E73E49D5EF7667E9E767F0CE2BD8FE1C7C0E
          F007C2280C7E0EF08E93A0332ED79ED2D944D20F4694E5DBF126AACD99A691F0
          17EC6FFF0004C6BA5BEB1F197C62B458A18889AD3C28C43339EAAD74470077F2
          8673FC58E54FE99C5124112471A2C71A00AA8A30001D0014FA29A5613770AFCA
          7FF82C1F8FCEA7F123C15E0D8642D1695A749A84CABD3CC9DF6807DC2C39FA3F
          BD7EAC573DACFC3BF0AF88EF9AF755F0D691A9DE300A6E2F2C62964207405994
          9E287A827667F383B4FA1AFDECFD88FE1E7FC2B3FD973C01A53C5E55D4FA7AEA
          57208C3799704CC437BA870BFF0001AF44FF00853FE03FFA12BC3DFF0082B83F
          F89AEB22892089238D1638D005545180A07400524AC5395C7D1451544057E63F
          FC1527F64ED5AF35FF00F85BFE15D3E4BEB596048BC416F6C9B9E168C054B9C0
          E4A940AAC47DDD809E0923F4E29080C082320F6349AB8D3B1FCD0118AF50F827
          FB4BFC45FD9EEF679BC13E21974DB7B960D73612A2CD6D391DDA37046EC71B86
          1B1C66BF687C77FB13FC11F88F7D2DEEB7F0F34B3772B17927B0325933B1EACC
          6064DC7DCE735C969FFF0004DBFD9EF4FB9137FC20CD72CA72AB71AADE328FC3
          CDC1FC7353CACD3991F9ED73FF000516FDA37E25CF1E85A0EA091DFDE7EEA383
          40D211EE6427B2655DB3FEEF3E98AFA2BF661FF8277F887C5BE2687E23FED057
          B73ACEA4CCB3C1A0DFDC9B996561CA9BB724E40E3F7409F4620650FDD7E00F83
          FE08F8576A60F08F85749F0F230DAEF616891C920FF6DC0DCDF8935D853B7721
          CBB0C8A14B78922891638D005545180A0740057E61FF00C1643C4BE76BDF0D7C
          3C8DCC16D797D220EFE6344887F0F2DFF335FA7F5E7DE22F809E07F16FC53D2B
          E21EB5A247A9F8A34BB3165653DD3B3C502067604444ECDE0C8D86C6467AF029
          BD449D99F907FB107ED997BFB2D7896EB4FD5EDAE353F036AF22BDEDA427F796
          D28C0171103C13B4619723700BCE5457EB67833F6A1F84DE3FD15354D1BE20E8
          12DB326F64B9BE4B79A21FEDC521574FF81015D4F8C3E16F83BE20DB7D9FC4DE
          15D1F5F8B180BA8D8C53EDFA165383EE2BC4B59FF82737ECFDAD5D35C3F80D6D
          2566CB7D8F51BA850FB04597681F40296A86DA67C77FF053AFDAC7C2BF17ACB4
          2F873E08BF8BC416DA7DFF00F68DFEA76677C0D32A3C71C5138E24E247258657
          95C13CE363FE09E9FB056B5178A34CF8A1F11B4C934BB3B065B9D1745BB42B3C
          D30E52E2543CA2A9C32A9E4B0078006EFB9BE197EC9BF08FE0F5E4779E15F02E
          9963A844731DF4EAD757119F559652CCBF8115EB745BAB0BE96415F0FF00FC15
          63E07DF7C45F83BA578C748B57BABFF08CD24B731C4B9636528512BE075D8C91
          B1F45DE7B1AFB829B246B2C6C8EA1D18619586411E869BD449D8FE686BB8F83B
          F067C59F1D7C6D69E17F08E9AF7F7F39CC921CAC36D1E7E69657E8A83D7BF000
          24807F677C51FF0004F8F807E2DD6E4D56F3C0305BDCCAFBE44D3EF2E2D6173F
          F5CE391517FE02057AF7C38F84DE0FF843A29D27C1BE1DB0F0F58B10CE967105
          6948E8D23FDE73EEC49A9E52F9CF06D37F663B3FD9C3F636F1FF00857C1F0B6A
          5E27BCF0F5EBDE6A0919F3EFEE8DB38F940E401922341D3DC924FE22904139EB
          5FD2F919AF9EFC65FB017C07F1D6BD3EB1A9780E08AFAE2432CED6179716A923
          1E4931C722A8C9E78029B4252B6E7E30FC10F177C40F077C41B2B8F86571A843
          E2CBA46B38134C804D2CAAE3E64D855830E01E4718078C66BF5E3F62AFD92B51
          F83B16A1E3DF8857AFAF7C55F10AEEBDBBB89BCF6B28D88262121CEE7381BD81
          C701578196F6BF85DF00BE1E7C16B778BC15E12D3741675DB25C4116EB8917D1
          A6725D87B1635E814256072B851451544051451401CE7C46F01E97F13FC09AEF
          84F598CC9A66B16925A4FB7EF286180CBE8CA7041F502BF05FF687FD9C3C5FFB
          37F8DEE742F1258C86C9A46361AB4719FB35F440F0C8DD0363194272A7AF627F
          A0BAC9F14784B44F1BE8F3693E21D22C75BD326FF5967A85BACF137A6558119F
          7A4D5CA4EC7F36A0E0E475AFA23C01FB7FFC73F875A045A2E9BE3492EEC204F2
          E05D4EDA2BB7880E00592452D81D81240C702BF50758FF008271FECFBACDEB5D
          3F8105ABB1CB25A6A575121FF8009703F002BA9F03FEC51F043E1DDCC773A37C
          3AD27ED319DC936A01EF9D5BD419D9F07E95366573267E6E782BC33FB517EDE5
          3C316ABE21D5A2F06CAD8B8D4AF47D8B4C2A0F3B6289516761D8053CF52BD6BF
          4D3F66EFD98FC21FB327837FB1BC3701B8BFB8DAFA8EB170A3ED17B201D49FE1
          4193B5070327A9249F5A8A2486358E345445002AA8C003D00A7D525625BB857C
          0DFF000531FD8F354F8AB696BF12BC1760F7FE21D32DFECFAA69B6EB996EED97
          25644039674C905792CA463EE807EF9A287A893B1FCD4D95D4FA36A705CA0315
          CDACCB22871CAB29C8C8FA8AFDD7F85DFB70FC20F885F0FACBC4573E36D13C3B
          75E42B5EE95AB5F476F716D2E3E7408E41700E4065043718F4AE87E26FEC8FF0
          83E305FCB7FE2AF02E9B7DA8CA774B7D6FBED6E243EAF242C8CC7FDE26B86D2B
          FE09C5FB3E69372B3AF80C5D48ADB945D6A777228F6DA65DA47D41A493453699
          F067EDBBFB4D6A9FB637C41D2FC0DF0CF4ED4B5BF0BE97297B68ACEDA469752B
          93F299FCB03211412AB90080CC4E37607AD7EC9FFF0004B2960BBB4F13FC6411
          ED8CACB0785ADE50E18F51F699178C7FD334273DDBAA9FD0BF04FC35F09FC36D
          3DAC7C29E1BD2FC3B6AD82F1E9B68900723BB6D0371F73935D2D16EE2E6E8886
          CECE0D3ED21B5B5863B7B68504714312854450301540E00006302A6A28AA24FC
          DAFF0082C3FC4B3169BE05F005BCA7334926B579183D0283141F812D3FFDF22B
          F31769F435FD20EB9E01F0CF89EF16EF58F0EE95AB5D2A08C4F7B651CCE14124
          2EE652719278F7359DFF000A7BC07FF425787BFF0005707FF1352D5CB52B23E5
          7FF82507C35FF844BF676BBF12CF16CBBF13EA524EAE4609B787F7483FEFB131
          FF008157DA379771585A4D733C8B1410A349248E701540C927D80A8F4DD2ECF4
          6B186CB4FB482C6CE11B63B7B68C471A0F40A0003F0A9AE2DE2BB8248278D268
          64528F1C8A195948C1041EA08ED4D12DDD9FCEC7C69F1F4FF153E2CF8BBC5D2E
          F3FDAFA9CF751AB754899CF969FF00014DABF854FF00027E1CCBF167E31F83BC
          2288CC9AB6A70C1315EAB0EECCADFF00018C39FC2BF7D7FE14F780FF00E84AF0
          F7FE0AE0FF00E26AE693F0DBC25A06A115F699E17D1B4EBD8B3E5DCDAD845148
          99041C32A8232091F426A794BE637ADADE3B4B78A0851638A250888830140180
          00F4AF1AFDB37C01ADFC4FFD993C79E1CF0EC4D71ACDD59A496F6E9CB4DE54D1
          CAD1A8EECCB1B281DC915ED5455999FCD1DD5ACD65732DBDC44F04F131492291
          4AB230382083C820F6AF5AFD9BBE0DFC51F8B5E335B4F86B1EA56370CA6DEEF5
          9B69E4B582D61718712CCB8C291FC0325874535FB87E2AF801F0CFC73AB9D57C
          43E01F0DEB3A9B1CB5E5EE970CB2BFFBCC572DF8E6BB0D0F40D33C33A6C5A7E8
          FA75A6956108C476B6502C3120F655000A8E534E73CB3F65EFD9A3C3DFB30FC3
          B8FC3FA49FB76A972567D575674DB25E4D8EB8E76A2E4855CF033D4924FB1514
          5599851451400514514005145140051451400514514005145140057E717FC153
          7F6519B5BB61F187C2F65E65CDA44B0F886DE15F99E25E23BAC0EBB07CAFFEC8
          43D158D7E8ED43776905FDACD6D730C7716D3218E586550C8EA460A9078208E3
          0693571A763F9A5A2BEDAFDBC3F609BFF82DAA5F78E3C0D6525EF802E1CCB716
          B102F2690C4F208EA61CFDD6FE1FBADD8B7C4B599B2773A5F877F127C4DF09FC
          5569E23F096B173A26B16C7E4B8B76EA3BAB29E1D4F756041EE2BF497E04FF00
          C15C344D46D6DF4DF8ABA1CDA55F2808DAD68D1996DE4FF6A4849DE9FF0000DF
          93D00AFCB5A284EC0D267F411E11FDAC3E0E78E2DD25D23E24F87242E32B0DCD
          FA5B4DFF007EE52AE3F2AE8EFBE36FC3CD32033DE78EFC35690819324FABDBA2
          81F52F5FCEA74A3713DCD57311C87F437F15BE13F85BF681F0347677AF15C452
          C62E34DD5ED0ABB425865648D870CAC31919C30C7B11F983F16FE11EBFF06BC5
          93687AF5BED3CBDBDDC6098AE63CF0E87F98EA0F06B3FF00617FDBDAFF00E025
          F5B783BC673CFA8FC3D9E4DB14A72F2E92CC79741D5A224E59074E5979C86FD5
          0F883F0F7C21FB447C3D8A0B9920D4B4CBC885CE9DAAD9BAB98CB0CACB138C82
          08C7B11C1AF1B30CBA38C8F3C349AFC7C99FA1F0A71656C82AAA15EF2C3C9EAB
          AC7CE3FAAEBEA7E45515DEFC65F831AFFC13F15C9A3EB50EF81F2F677F1A9F2A
          EA3CFDE53D88E32BD41F6C13C157C0CE12A72709AB347F51E1F1147174A35E84
          94A12574D753E8EFD967F6ADBCF8417B1787FC4324B7BE0E9DF8EAD258313CBA
          0EE99E593F11CE437E8FE95AAD9EB9A6DB6A1A7DCC579637318961B88583248A
          4641047515F8A55F40FECBFF00B536A1F05B528F47D61A5BFF00075C49FBC847
          CCF66C4F3245EDDD93BF51CF5FA2CB334746D46BBF77A3EDFF0003F23F27E31E
          0B8E62A59865D1B55DE51FE7F35FDEFCFD77FD37A2A8685AEE9FE26D22D354D2
          AEE2BFD3EEE312C371036E4753DC1ABF5F6E9A6AE8FE6F94650938C959A0A28A
          299214514500145145001451450021E457E167EDE3F01354F821F1FF00C42EF6
          922F8775FBA9754D2AEC29F2DD246DEF103D3746CC571D71B4FF0010AFDD4AE6
          BE207C35F0BFC55F0F4BA1F8B743B3D7F4A90EE36F791860AC3A329EAAC39F99
          483CF5A4D5CA4EC7F3895F69FEC13FB0BEA3F1B3C4163E35F1A69F25A7C3DB29
          04B14170A55B57914F08A3FE7883F79BBFDD1FC457F417C2DFF04FBF807E10D6
          9354B3F005B5C5CC6DBE34D46EAE2EE143FF005CE59194FF00C081AFA120B78A
          D608E186348618D42A468A02A81C0000E82A544A72EC7E687FC163343D42287E
          16DE416A5740B55BEB50F126238656F248438E06563E07FB0DE95F9A55FD2178
          DFC07E1EF893E1BBAD03C51A45AEB9A3DC8025B4BC8C3A123A11DC30EA08C11D
          8D785693FF0004E8FD9F747D505FC5E018E7915B724575A85D4D12FB6C694861
          ECC0D36AE0A5647E75FECAFF000EFE357ED4DE19D3FE19DBF88353D2BE0DE9B7
          264BE98A04B7405FCC6891828333962584649552431038AFD86F87FE02D13E18
          783349F0B7876C92C346D2E0105BC0BE83AB31EECC49624F24924F5AD3D1342D
          37C35A55BE99A4585B697A75B2EC86D2CE158A2897D15140007D2AF534AC4377
          3E7FFDB6FF006716FDA53E09DEE8BA788D7C4BA6C9FDA1A43C84286995483116
          3D03A92BCF00ED27A57E18788FC37AA78435CBDD1B5AB0B8D2F54B294C371697
          519492271D4107A57F49F5C17C4BF80DF0F7E31220F1978434BD7E445D897173
          00F3D17D16518751EC0D26AE52958FE7D3C23E30D6FC05E22B3D77C3BAA5CE8D
          AC59BEF82F2D2429221E8791D88C820F04120F15F4F5BFFC1517E3D45A5A5A1D
          634A9A7518FB6BE97179CDEE40C27FE3B5FA152FFC1353F67A96E3CC1E089635
          EF126B17BB4FE72E7F5AF43F87FF00B23FC1DF85F731DCF877E1F68D6B77160C
          7757111BA990FAAC9317607DC1A5663724CFCE5F86DFB3F7ED09FB766B167AC7
          C4AF10EAFA6781C4A26FB56A6BE4C720FF00A74B40150920E3CCDA17DD88DA7F
          513E11FC21F0BFC10F0458F857C25A7269FA5DA8C93F7A59E43F7A595BAB3B63
          93EC00C0000EC80C0E296A92B10DDC28A28A620A28A2803CD7F690F84CBF1C7E
          07F8BFC141923B8D4ECC8B5793855B846124249F4F31133ED9AFE7EBC45E1DD4
          BC25AEDFE8DAC59CBA7EA96133DBDCDACEBB5E2914E1948FA8AFE93EBC87E2F7
          EC97F0A3E3A6A2BA8F8C7C216BA86AA1427F68412496D70C00C00CF132970070
          0367152D5CB8CAC7E0159DA4F7F750DB5AC325C5CCCE238E2894B3BB1380001C
          924F6AFD57FD80FF006193F082D87C54F89B6A96DE218E069F4DD32E7FE6191E
          D25A6987694AE70BFC0339F98E17EA9F851FB27FC26F827782F7C21E0BB0D3F5
          10302FE72F7372B9EBB649599973DF6915CA7EDF5F133FE157FECB1E34BB8A5F
          2AFB548068D6B83825AE0EC7C1F51179ADFF0001A56B6A372BE88FC58F8CFF00
          1026F8ABF163C5BE2E98B6758D4A7BA8D5BAA46CE7CB4FF80A6D5FC2BB8FD8C7
          E1A7FC2D8FDA63C09A1C9179B6497EB7F7608CA986006660DECDB36FFC08578A
          57E8E7FC11E7E1A7DABC47E38F1EDC45F259DBC7A3DA391905E43E64D8F42024
          5F839A95AB2DE88FD430302968A2B5303F20BFE0AD5E05D5F48F8FDA6789E682
          47D1758D2A28ADEE71F22CB11612459F500A37D1FEB5F0E57F477F10BE1B7863
          E2B786A7F0FF008B744B4D7B4898866B6BB4C80C3A3291CAB0C9C3290467AD78
          FF00847F601F80BE0AD563D46C7E1F5A5CDD46DBD3FB4EE67BC8D7D3F772BB21
          C7B8350D1A29591F99DFB19FEC2FE22FDA3F5DB5D6B5CB7B9D13E1E5BC9BA7D4
          1976497D83CC56F9EB9E85FEEAF3D4F15FB3BE14F08E8FE04F0C58787FC3FA7C
          3A5E8FA7C220B5B4B75C246A3F993D493C92493926B52DADA1B2B78ADEDE2482
          0894247146A155140C0000E800A96A92B12DDCFE727E2B689AA786FE2678AB4C
          D6E07B6D5ADB53B88EE63906087F31B27E87A83DC106B0348BABDB1D56CEE74D
          9268B51866492DA4B7CF98B206050AE39C820631DEBF7DFE2FFEC97F0A3E3AEA
          2BA978CBC216DA86AAAA13FB420964B6B8651D033C4CA5C01C00D9C76A8BE167
          EC81F083E0CEA29A8F857C116369AA467297F74D25DCF19F5479598A1FF77153
          CA57323E77FD8B7F659F19EB9E2F8BE37FC72BABBD53C67244A347D3B53E64B3
          4C10259130023E09DB18036E4B11B88DBF75D14552D086EE7E72FF00C15D3E07
          DF6B7A3F86BE27E996AF709A54674BD54C6B931C0CFBA090FA28769149F5916B
          F2E6BFA58D434FB5D5AC6E2CAF6DA2BCB3B88DA29ADE740F1C88460AB29E0823
          820D7CEDA9FF00C13AFF0067ED57596D4A5F0045148CFBDA0B6D42EA1809FF00
          AE6B28551ECA00F6A4D14A563F20BF67AFD9D3C5FF00B48F8DE1F0FF00862D08
          810AB5F6A932916D65113CBBB7AF5C28E58F4E848FD4EFDA0BE04587C09FF827
          FF008DBC19E02B291CDB58C735D4E1733DDFEFA23733C98EA4C6AE4F60AA00E0
          0AFA83C0FF000FFC37F0D3418B45F0AE8763A069711CADAD842B1A96EEC71F79
          8E3963927B9ADC9E08EE619219A35962914ABC6E32AC0F0411DC50909CAE7F34
          75EABFB39F897E2BE8FE36934BF84373AA43E21D6A1FB1C91697186678890496
          2C0840A79F30E36F2770E6BF5EF5AFF8276FECFF00AF6B126A33F802282591CB
          BC5677F756F0B1273C46928551ECA00AF5EF86FF00077C13F0834D6B1F06F863
          4EF0F40F8F30D9C0164971D37B9F99FF00E044D2E529C91E51FB1BFECA70FECE
          3E12BBBDD6AEC6B7F1075E227D6B5777321DD92DE4A3B7CC54124963CBB649FE
          10399FF829C785B59F147ECA5AC7F634125C8D3EFADEFEF62894B37D990B076C
          0ECA5958FA0527B57D5F4C96249E378E445923705595864107A822AADA588BEB
          73F9A2AF74FD933E22FC60F0A78C750F0F7C1C124BAE789615B69A34B549B6AA
          9244BB9C6D8F66E6F9DBE51939ED5FAC1E28FF00827AFC02F166B32EA777E028
          2DAE2572F2269F79716B0B1FFAE71C8AABFF000102BD5FE18FC17F03FC1AD2DF
          4FF05F8674FF000FDBC98F35AD62FDECD8E9E64872EF8EDB89A9E52DC91E79FB
          267ECBF67FB3A7846EA5D42F0EBDE3BD71FED7AF6BB292EF3CA727CB566F98A2
          92DC9E5892C71900773FB40786352F1AFC0CF1FE81A3A97D5353D0AF6D2DA307
          1E648F0BAAA7FC089C7E35DFD15645FA9FCD25D5ACD63732DBDC44F04F1398E4
          8A452AC8C0E0820F2083DABB2F82DE3DF17FC34F899A26BFE04F31BC530C8D15
          9C515BFDA1A56914C663F2F0776E0C46319E78E715FB73F14BF62AF835F18B5D
          975BF12F82EDA5D6263BA6BDB29E5B49263EB2794CA1CFFB4C09F7ADFF0084FF
          00B30FC2EF821299FC19E0DD3F49BD2A54DF3069EE707A8134A59C03E80E2A39
          4BE6478AFEC83FB2FF0089F4AF12DDFC65F8C976DACFC52D623C410CFB48D2A1
          65C6D007CAB215F970BC22E54756AFAE986E041E878A5A2AB621BB9F80BFB5AF
          C05D53F67CF8D5AF6837569245A3CF7125DE917454F973DA3B129B4F42541D8C
          3B153D88AF19AFE8C7E267C23F077C63D07FB1BC67E1EB2F1069E0EE48EE93E6
          89BA6E8DC6190E3BA906BCB3C11FB047C09F006B51EABA67806D27BD8DB7C4DA
          95C4D78919EC424AECB91D8919F7A9E52D48F863FE09EFFB08DEFC41D6F4EF89
          1F1034C6B7F08DA309F4CD32ED30DA9CA0E564653FF2C41E79FBE40EAB9CE8FF
          00C162349D523F897E03D49E07FEC57D264B7866C1DBE7ACCCD22E7D76B466BF
          559515142A80AA06001D05733F117E18F85BE2D786A5D03C5FA1DA6BDA4C8C1C
          DBDD2676B0E8C8C30C8C327E6520F279E69DB4279B5B9FCE3D7DA9FB2CFC24F8
          C7FB60681A078435EF106AB63F04BC3F28F31994451CA15B3E44242833383900
          B16118E7AED53F7EF87BFE09E1F003C37AA2DFC1E0086EA646DC91DFDEDCDCC4
          3D8C72485587FBC0D7D0DA6E9B69A3D8C165616B0D959C08238ADEDE311C71A8
          E8AAA3803D85248A72EC54F0BF8634BF05F8774ED0B45B28B4FD274E812DAD6D
          611858E3518007F8F535F05FFC15BBE07DF78A3C1BE1DF88FA4DABDC36805ECB
          5411AE596DA420C721FF00651F20FF00D7507A035FA1150DDDA41A85ACD6D750
          C7716D3218E586550C8EA460AB03C104718354D5C84ECEE7F34B5E95F013F67F
          F17FED13E3783C37E14B1694E43DDDFCA08B7B28B3CC92B761E8072C7800D7EC
          36B3FF0004EDFD9FF5BD65B529BC010C12BBEF786D2FAE60818FB46920551ECA
          00AF6CF017C37F0BFC2ED063D17C27A0D8F87F4C43BBECF63088C3374DCC472C
          DFED1249F5A9E52DCFB1F367C56FD9F2C3E007EC19E3CF067812D64B8BA5D25E
          5BDBA09FBFBE7257ED12BE3FE9987C0E81401D057E2B57F4BD246B2A323A8746
          1865619047A57CE9E21FF8279FC00F136B32EA775E008609E5732491D8DF5CDB
          42C4FA471C81547B2814DAB894ADB9F8F5FB3DF8A7E28F877C762D7E12DCEA70
          F89F5685AC4C5A644247963620904302140201DE71B719C8EB5FAFDFB18FEC9E
          7F67BF0F5F6B9E26BC3AEFC4AF10FEF758D52590CC6304EEF251DB9619E59BF8
          9B9E8AB5EBDF0D3E0AF817E0ED83DA7833C2DA6F87E3906247B4840965F4DF21
          CBBFFC089AEDA84AC272B9C77C62F87907C59F859E2AF07DC48214D674E9ACD6
          5233E53B29D8FF00F016DA7F0AFE7BBC77E06D6FE1AF8BB54F0CF88AC25D3758
          D367682E2DE518208E841EEA460861C10411C1AFE90ABCC7E2FF00ECD1F0D3E3
          C085BC6FE14B4D62EA15D915E86782E517AEDF3636572B9FE1271D78E686AE11
          763F9F1B6B69AF2E2282DE279E79582471C6A599D89C0000EA49ED5FACDFF04E
          DFD8667F853143F127C7F6023F16DC45FF0012BD2E6196D36261832483B4CC0E
          31FC0A483F3310BF49FC28FD907E117C14D45752F0A782ECAD3545FB9A85D3C9
          753C67D51E56629FF01C57B1D090DCAFB1F861FF000512D2754D33F6BDF1DC9A
          9C2F1FDAE4B7B8B676076CB07D9E354653DC0DA57EAA476AF9C2291E195248D9
          9244219594E0823A115FD0BFC60FD9DFE1DFC7AB4B783C73E18B5D6DAD81105C
          167867881EA1658D95C0CF3B7383E95C6FC3EFD863E07FC32D522D4B46F01594
          BA844C1A3B8D4A596F4A30E85566665523D40069728D4B43E4DFD95FF67BF89B
          FB54F8A340F89FF1F352BFD4FC33A3AABE89A46A51AC5F6D6182B2185555445C
          29248CCB819CAF5FD2A000181C0A00006070296A92B10DDCFCF1FF0082A37EC9
          DAAF8EA2B3F8A9E12D3E4D42FF004FB6FB2EB5656C9BA57B75CB25C2A8E5B664
          AB63276ED3D14D7E569041C11835FD2FF5AF1CF887FB1DFC1AF8A77D35F788FE
          1FE95737D336F96EED03D9CD2B7F79DE164663EE49A4D14A563F11BE0DFED01E
          3DF805AD4BA97823C413E8F24E00B8B7DAB2C1700741244E0AB6327071919382
          2BDE2EBFE0A55FB4378D0C5A4691A95A417D73FB98D748D2124B8918F1850C1C
          EEFF007467D2BF41ED3FE09AFF00B3D5ADCF9C7C0F24F83911CBAB5E151F879B
          CFE39AF65F879F03BE1FFC278CAF843C21A4681211B5A7B4B55599C7A3498DED
          F89A4931B923E05FD9D3FE09F9E37F8C3E28B6F887FB43EA5A95D4676C90E87A
          8DD3CB797201C859C927CA8C7FCF30437241D98E7F4AEC34FB6D2AC6DECACADE
          2B4B3B78D6286081022468A30AAAA3800000002AC515495886EE7E3D7FC1557E
          0CEB1E14F8F32F8F85B492F87FC4F04005DAAE522B98A2589A263D8948D1C67A
          E5B1F74E3E24AFE927C59E10D13C75A0DDE89E21D2AD35AD26E976CD677B0ACB
          1B8EA320F707907A820115E0BA77FC13B3F67FD335C5D523F00C52CAAFBD6DEE
          2FEE65801FFAE6D21523D8823DAA5A2D4AC8F987FE090FF05F58D3AEFC53F133
          50B592D34BBCB41A469AD2291F69FDE2BCCEB9EAAA6345CF424B0FE135FA5F55
          B4ED3AD347B0B7B1B0B686CACADE358A1B7B78C2471A0180AAA38000E001566A
          92B10DDD8514514C414514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          0145145001451450014514500145145001451450014514500145145001451450
          01451450014514500145145001451450014514D965486369247548D416666380
          07724D003ABF0ABFE0A05F1417E29FED4DE2FB9826F3B4FD2245D16D48390160
          CAC983E8653291F5AFD2EFDAF3F6E3F06FC0EF01EAB65A06BD63ADF8F2EA1682
          C2C6C2659FECB230C79D31524204FBC14F2C400063247E24CF3C9753C934CED2
          CB2317777392C49C924F7351266915D4B1A469971ADEAB65A75A4665BABB9920
          8A31D59D982A8FCC8AFE8D7E1F7846D7C01E04F0F786AC80169A469F058C7818
          CAC71AA03F8E335FCF3FC2CF12D9F833E26F84BC41A8C2F71A7E95ABDA5F5C43
          18CB3C71CCAECA3DC8522BF7EFE1BFC77F87BF16ECEDE7F08F8BF49D6DA64DEB
          6D6F74A2E1463A34270EA7D9941A22133BDA28A2ACCC28A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A008AE6DA2BCB79609E249A0954A491C8A195D48C1041EA08ED5F9E
          FF00B557FC12CB4EF15DC5EF89BE11C96FA26A6F9965F0D5C1D96933753E43FF
          00CB227FB87E4E7828057E86D149AB8D3B1FCE37C41F861E2BF853AEC9A378BB
          40BFD03514CE21BD84A6F1FDE46E8EBFED2923DEB98AFE90FC5FE05F0EFC40D2
          5F4BF13687A7EBDA73F5B6D46D9274CFA80C0E0FB8E6BE54F889FF0004ACF833
          E31925B8D15757F075CB92C174DBAF360C9F549839C7B2B2D4F29A29773F19E8
          AFD29D73FE08D772B33368FF0013E2788F48EF7472AC3FE04B31CFE42B26D3FE
          08DFE257722E7E246971267AC5A748E7F22E29598F991F9D95F5B7EC43FB746A
          FF00B396AF0F86FC44F71ABFC3CBB97F796E32F2E9CEC799611DD73CB47DFA8C
          1CEEFA83C21FF0476F07D8BC4FE26F1EEB1AC004178F4DB58ACC37B658CA71FE
          78AFA87E137EC6FF00083E0BCF0DDF86FC1965FDA9160AEA5A86EBBB90DFDE56
          909D87FDC0B4D26272475FE37F02F857E3EFC3D8ED35045BFD2750852EACEF22
          1B648B72E5258C9195383DC77208C6457E63FC70F81BAFFC0DF14B699AAC66E2
          C2625AC7528D488AE507F2619195EDEE0827F5C40C5733F11BE1C685F14FC2D7
          5A07882CC5D594E32AC389217FE1911BF85867AFD41C82457959865F0C647996
          935B3FD19F75C2DC575F87EAFB3A9795093D63DBCE3E7DD6CFF13F1BA8AF4FF8
          F3F00B5DF815E263657EA6F348B8626C35444C24EBE87FBAE3BAFE23239AF30A
          FCFAA539D29B84D59A3FAA7098BA18EA11C461A4A5096A9AFEBEF5D0F75FD99B
          F69ED4FE07EAEBA7DF99751F085D499B8B3072D6EC7ACB167A1F55E8DEC706BF
          4C3C37E25D33C5FA1D9EB1A35EC5A869B7718921B884E5587F423A1079041079
          AFC5AAF6AFD9BBF695D5BE056B9E44DE66A3E15BB901BCD3F77287A79B16780E
          0751D180C1EC47BD96E66F0ED52ACFDCFCBFE01F98F1870643358CB1D8056AEB
          75D27FFDB79F5D9F73F53A8AC7F0978B749F1CF87ACF5BD0EF63D434DBB4DF14
          D11FCC11D4107820F208C1AD8AFBA4D495D6C7F344E12A52709AB35A34F74C28
          A28A640514514005145140051451400514514005145140051451400514514005
          14514005145140051451400514514005145140057E62FF00C161FE26F9BA8781
          7E1FDBCDC42926B579183C65898A0FC4013FFDF42BEF0F8B5FB46FC3AF825A4D
          DDE78B3C55A7D84D6E85869C93AC97931C642A420EE24FD31CF240E6BF0C3F68
          7F8CD7FF001FBE30788BC6D7D19B71A84D8B6B52D9FB3DBA009147F50A0648EA
          C49EF52D9715ADCF38AFDC5FF82727C3B5F87DFB2878559D025E6B865D66723F
          8BCD6C467FEFD2455F8755FB85FB1AFED3FF000D3C6FF03FC13A25AF8974DD27
          5CD1F49B5D32EB47BFB9482749218963251588DE876E432E78201C1C8A512A5B
          1F4F5148082010720F7A5AB320A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800ACBF14F8674DF1A786F53D035880DD693A9DB496977009
          1A3F362752AEBB908619048E083CD6A51401F371FF0082747ECF27FE69E47FF8
          34BEFF00E3D49FF0EE8FD9E7FE89DC5FF834BDFF00E3D5F49514AC87767CDBFF
          000EE8FD9E7FE89DC5FF00834BDFFE3D5D37C39FD8BFE0D7C25F1858F8A7C29E
          0C8B4AD76C77FD9EEFEDD75298F7A3236164959795661C8EF5ED945160B85145
          14C4145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          45001451450073DE3CF01E89F127C3179A0EBF6497BA7DCAE0A9E191BB3A1FE1
          61D88AFCC1FDA0FF00678D6FE04F88FCA9C3DF787EE9CFD875455C2B8EBB1FFB
          AE076EFD477C7EAFD6278CBC1BA3F8FF00C3979A1EBB651DFE9B769B648A41D3
          D194F50C0F208E41AF271F97C31B0BED25B3FD19F73C31C5388E1EAFCAFDEA32
          F8A3FAC7B3FC1ECFA35F8C5457B27ED1BFB376B1F0275F2E3CCD43C3176E4596
          A5B7A77F2A5C701C0FC180C8EE078DD7E7B5694E8CDD3A8ACD1FD5982C6E1F31
          C3C71385973425B3FEB66BAA3D7FF677FDA3359F811E20CA6FD43C3774E3EDDA
          616E0F6F323CFDD703F02060F623F4EFC11E37D1BE22786ACF5DD06F52FF004E
          BA5CA489D54F7561D5587420F4AFC65AF55F801FB416B9F027C4A2E6D0B5EE87
          72C05FE96ED84947F797FBAE0743F81C8AF6B2DCCDE15FB2ABAC3F2FF807E77C
          5FC1D4F3983C660D28D75F74FC9F9F67F27DD7EB1D15CE7C3FF883A1FC4EF0BD
          A6BFE1FBC5BCB0B81F4789FBA3AFF0B0EE3F1E4106BA3AFBC8C94D2945DD33F9
          8EAD29D09CA9558B524ECD3DD30A28A2A8C828A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00F05F
          17FEC2BF03FC79E27D4FC43AF7821751D63529DEE6EEE9F53BC53248C724E166
          007D00007402B1FF00E1DD1FB3CFFD13B8BFF0697BFF00C7ABE92A29590EECF9
          B7FE1DD1FB3CFF00D13B8BFF000697BFFC7AA483FE09DDFB3DDBCC92A7C3C877
          A3061BB53BD6191EA0CD83F435F475145905D88AA14000600E00A5A28A620A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A28032BC53E16D2BC6BA0DE68BAD5945
          A869B768639A0946411EA3B820F208E41008AFCCBFDA57F665D57E066B46EED4
          4BA8F84EEE422D6FB196849E7CA971D1BD0F46038C1C81FA9359DE20F0F69DE2
          BD16F349D5ECE2BFD3AEE3314D6F32E55D4FF9C823907915E663B010C6C2CF49
          2D9FF5D0FB3E1AE26C4F0F622F1F7A94BE28FEABB3FCF67E5F8B1457BDFED3BF
          B2EEA3F04B557D534C59750F07DCC9886E48CBDAB1E914BFD1BA1F63C578257E
          775A8CF0F374EA2B347F57E5F9861B34C3C71585973425FD59F66BB1E97F02BE
          3C6BDF02FC50BA869AE6EB4C9C85BED3246C477083BFFB2E39C376F70483FA87
          F0D7E25E83F15FC2B6DAFF0087EEC5CDA4A30F1B7124126398E45FE1619FC782
          320835F8E35E85F053E36EBFF03FC549AAE91279D6929097BA748C44575183D0
          FA30E70DD41F50483EB65D994B08FD9D4D60FF0003E178B784296790789C3251
          C425F29793F3ECFE4F4DBF5DA8AE3BE15FC56D03E307852DF5DD02E7CD89BE59
          EDDF025B6931CA38EC47E4472322BB1AFBE84E338A945DD33F97ABD0AB86AB2A
          35A2E328BB34F74C28A28AB300A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A280296B3A358F8874A
          BAD3752B58AFAC2EA3314D6F3A864914F5041AFCE4FDA53F644D63E186B4752F
          0AD9DDEB5E17BC90F969046D2CD66C79F2DC0C92BE8FF81E704FE945275AF3F1
          982A78D872CF46B667D5F0FF0011E3387ABBA943DE83F8A2F67E7E4D773F1ABF
          E15C78B3FE858D63FF000025FF00E268FF008571E2CFFA16358FFC0097FF0089
          AFD95C0F414607A0AF13FB021FF3F1FDDFF04FD17FE22857FF00A055FF00813F
          F23F293E0FEB7F133E0B78AE2D6B43F0FEB251B097565258CDE4DD479FBAC36F
          5F46EA0FE20FE99FC37F1F5AFC49F0ADAEB36D6779A6BC836CD657F0B4534120
          EAA41033ECC3822BA8C0F4146315EB60B052C1A71552F1ED63E1788B88A97103
          8D5961942A2FB49EEBB356D7C9F4168A28AF54F890A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28
          00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFD9}
        mmHeight = 26988
        mmLeft = 0
        mmTop = 6350
        mmWidth = 94192
        BandType = 0
      end
      object ppLabel1: TppLabel
        UserName = 'Label1'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Dossie do Cliente'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 14
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 6085
        mmLeft = 265
        mmTop = 37306
        mmWidth = 195527
        BandType = 0
      end
      object ppLabel3: TppLabel
        UserName = 'Label3'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        Caption = 'Cidade: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 1588
        mmTop = 56886
        mmWidth = 14288
        BandType = 0
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        Caption = 'Contato: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 1588
        mmTop = 62706
        mmWidth = 16140
        BandType = 0
      end
      object ppLabel5: TppLabel
        UserName = 'Label5'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        Caption = 'Telefone: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3969
        mmLeft = 99748
        mmTop = 57150
        mmWidth = 17727
        BandType = 0
      end
      object ppDBText1: TppDBText
        UserName = 'DBText1'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'TELEFONE'
        DataPipeline = bdeRelDossie
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'bdeRelDossie'
        mmHeight = 3969
        mmLeft = 117740
        mmTop = 57150
        mmWidth = 29104
        BandType = 0
      end
      object ppDBText3: TppDBText
        UserName = 'DBText3'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'CIDADE'
        DataPipeline = bdeRelDossie
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'bdeRelDossie'
        mmHeight = 3969
        mmLeft = 17198
        mmTop = 56886
        mmWidth = 50800
        BandType = 0
      end
      object ppDBText4: TppDBText
        UserName = 'DBText4'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'CONTATO'
        DataPipeline = bdeRelDossie
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'bdeRelDossie'
        mmHeight = 3969
        mmLeft = 20373
        mmTop = 62706
        mmWidth = 53975
        BandType = 0
      end
      object ppDBText5: TppDBText
        UserName = 'DBText5'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'CLIENTE'
        DataPipeline = bdeRelDossie
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = [fsBold]
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'bdeRelDossie'
        mmHeight = 3969
        mmLeft = 1588
        mmTop = 46302
        mmWidth = 191559
        BandType = 0
      end
      object ppLabel7: TppLabel
        UserName = 'Label7'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        Caption = 'CNPJ: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 1588
        mmTop = 51594
        mmWidth = 11377
        BandType = 0
      end
      object ppDBText6: TppDBText
        UserName = 'DBText6'
        HyperlinkColor = clBlue
        AutoSize = True
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'CGCCFO'
        DataPipeline = bdeRelDossie
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'bdeRelDossie'
        mmHeight = 3852
        mmLeft = 14023
        mmTop = 51594
        mmWidth = 33613
        BandType = 0
      end
      object ppLabel8: TppLabel
        UserName = 'Label8'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        Caption = 'E-Mail'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3969
        mmLeft = 99484
        mmTop = 62177
        mmWidth = 11113
        BandType = 0
      end
      object ppDBText7: TppDBText
        UserName = 'DBText301'
        HyperlinkColor = clBlue
        AutoSize = True
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'EMAIL'
        DataPipeline = bdeRelDossie
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'bdeRelDossie'
        mmHeight = 3969
        mmLeft = 113506
        mmTop = 62177
        mmWidth = 9790
        BandType = 0
      end
      object ppLabel2: TppLabel
        UserName = 'Label2'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        Caption = 'Endere'#231'o: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3852
        mmLeft = 74348
        mmTop = 52123
        mmWidth = 18796
        BandType = 0
      end
      object ppDBText2: TppDBText
        UserName = 'DBText2'
        HyperlinkColor = clBlue
        AutoSize = True
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'RUA'
        DataPipeline = bdeRelDossie
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Verdana'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'bdeRelDossie'
        mmHeight = 3852
        mmLeft = 93927
        mmTop = 52123
        mmWidth = 4784
        BandType = 0
      end
    end
    object ppDetailBand1: TppDetailBand
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 7408
      mmPrintPosition = 0
      object ppDBRichText1: TppDBRichText
        UserName = 'DBRichText1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'MS Sans Serif'
        Font.Size = 8
        Font.Style = []
        KeepTogether = True
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'DOSSIE'
        DataPipeline = bdeRelDossie
        Stretch = True
        DataPipelineName = 'bdeRelDossie'
        mmHeight = 7408
        mmLeft = 0
        mmTop = 0
        mmWidth = 197380
        BandType = 4
        mmBottomOffset = 0
        mmOverFlowOffset = 0
        mmStopPosition = 0
        mmLeftMargin = 794
      end
    end
    object ppFooterBand1: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 24606
      mmPrintPosition = 0
      object ppLine1: TppLine
        UserName = 'Line1'
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Weight = 0.750000000000000000
        mmHeight = 3969
        mmLeft = 0
        mmTop = 0
        mmWidth = 196057
        BandType = 8
      end
      object ppLabel6: TppLabel
        UserName = 'Label6'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        Caption = 'QUIMATEC PRODUTOS QU'#205'MICOS LTDA.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4233
        mmLeft = 59002
        mmTop = 2381
        mmWidth = 79375
        BandType = 8
      end
      object ppLabel9: TppLabel
        UserName = 'Label9'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        Caption = 
          'F'#225'brica: Rodovia Washington Luiz, KM 278,5 - Est'#226'ncia Quer'#234'ncia ' +
          '- Cx. Postal 11 - CEP 14801.-970 - Araraquara - SP'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 14288
        mmTop = 7408
        mmWidth = 169334
        BandType = 8
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        Caption = 
          'CNPJ: 47.446.133/0001-50 - Insc. Est.: 181.044.547.117 / CNPJ Fi' +
          'lial: 47.446.133/0002-30'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 32279
        mmTop = 21166
        mmWidth = 133350
        BandType = 8
      end
      object ppLabel11: TppLabel
        UserName = 'Label11'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        Caption = 
          'Escrit'#243'rio: Rua It'#225'lia, 2293 - S'#227'o Geraldo - Araraquara - SP - P' +
          'abx: (16) 3311-1800 - Fax: (16) 3311-1808 '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 20902
        mmTop = 11906
        mmWidth = 155840
        BandType = 8
      end
      object ppLabel12: TppLabel
        UserName = 'Label12'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Border.Weight = 1.000000000000000000
        Caption = 
          'Filial: Loteamento Para'#237'so da Serraria, 25 Quadra QA, Bairro Ser' +
          'raria - CEP 57083-0000 - Macei'#243' - AL - (82) 3342-7175'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Verdana'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 12700
        mmTop = 16669
        mmWidth = 172773
        BandType = 8
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object dsRelDossie: TDataSource
    DataSet = qRelDossie
    Left = 704
    Top = 536
  end
  object qDadosCliente: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT DATACRIACAO, DATAULTMOVIMENTO, LIMITECREDITO'
      'FROM FCFO'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA AND'
      '               CODCFO =:P_CODCFO')
    Left = 888
    Top = 240
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    object qDadosClienteDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.FCFO.DATACRIACAO'
    end
    object qDadosClienteDATAULTMOVIMENTO: TDateTimeField
      FieldName = 'DATAULTMOVIMENTO'
      Origin = 'BD.FCFO.DATAULTMOVIMENTO'
    end
  end
  object qDataUltCompra: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT MAX( DATAEMISSAO ) DATAEMISSAO'
      ' FROM TMOV'
      ' WHERE CODCFO =:P_CODCFO AND'
      '       STATUS <> '#39'C'#39' AND'
      '      CODCOLIGADA =:P_CODCOLIGADA   AND'
      '      CODCOLCFO =:P_CODCOLCFO AND'
      '      CODTMV IN ( '#39'2.2.01'#39', '#39'2.2.95'#39' )')
    Left = 1088
    Top = 291
    ParamData = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end>
    object qDataUltCompraDATAEMISSAO: TDateTimeField
      FieldName = 'DATAEMISSAO'
    end
  end
  object qQtdeTotal: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT SUM( QTDE ) QTDETOTAL FROM ('
      'SELECT TT.QUANTIDADE QTDE'
      'FROM TPRD P, TITMMOV TT, TMOV T'
      'WHERE P.CODCOLIGADA = TT.CODCOLIGADA AND'
      
        '      P.IDPRD = TT.IDPRD AND T.CODCFO=:P_CODCFO AND T.CODCOLCFO ' +
        '=:P_CODCOLCFO AND'
      '      TT.CODCOLIGADA = T.CODCOLIGADA AND'
      '      TT.IDMOV = T.IDMOV AND'
      '      T.CODTMV IN ('#39'2.2.01'#39', '#39'2.2.95'#39') AND'
      '      T.STATUS<>'#39'C'#39' AND P.CODCOLIGADA=:P_CODCOLIGADA'
      ') QTDETOTAL')
    Left = 1049
    Top = 291
    ParamData = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
        Value = 0
      end>
    object qQtdeTotalQTDETOTAL: TFloatField
      FieldName = 'QTDETOTAL'
    end
  end
  object qMAcumulo: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT TOP 1 MES, ANO, VALORLIQUIDO'
      'FROM ('
      
        'SELECT MONTH(DATAEMISSAO)MES, YEAR(DATAEMISSAO)ANO, SUM(VALORLIQ' +
        'UIDO)VALORLIQUIDO'
      'FROM TMOV'
      'WHERE'
      
        '     CODCFO=:P_CODCFO AND  CODCOLIGADA =:P_CODCOLIGADA  AND CODC' +
        'OLCFO =:P_CODCOLCFO AND'
      '     STATUS <> '#39'C'#39' AND CODTMV IN ('#39'2.2.01'#39', '#39'2.2.95'#39')'
      'GROUP BY MONTH(DATAEMISSAO), YEAR(DATAEMISSAO)'
      ')MAIORACUMULO'
      'ORDER BY VALORLIQUIDO DESC')
    Left = 1016
    Top = 291
    ParamData = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end>
    object qMAcumuloMES: TIntegerField
      FieldName = 'MES'
    end
    object qMAcumuloANO: TIntegerField
      FieldName = 'ANO'
    end
    object qMAcumuloVALORLIQUIDO: TFloatField
      FieldName = 'VALORLIQUIDO'
    end
  end
  object qTotalEmAberto: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT SUM ( VALORLIQ ) TOTAL FROM ('
      ''
      'SELECT ( VALORORIGINAL+VALORJUROS-VALORDESCONTO ) AS VALORLIQ'
      'FROM FLAN WHERE'
      '    --CODCOLIGADA = 1'
      ' CODCFO = '#39'C07215'#39' AND'
      '    CODCOLCFO = 0 AND'
      '    STATUSLAN=0'
      ''
      'UNION ALL'
      ''
      
        'SELECT DISTINCT TITMMOV.QUANTIDADE * (TITMMOV.PRECOUNITARIO * (C' +
        'AST(CAMPOLIVRE AS NUMERIC) / 100)) VALORLIQ'
      'FROM TMOV, TITMMOV'
      'WHERE tmov.CODCOLIGADA = 1 AND'
      '      TMOV.CODCOLIGADA = TITMMOV.CODCOLIGADA AND'
      '      TMOV.IDMOV = TITMMOV.IDMOV AND'
      '      CODCFO = '#39'C94945'#39' AND'
      '      CODCOLCFO = 1 AND'
      '      CODTMV IN ('#39'2.1.10'#39', '#39'2.1.30'#39') AND'
      '      TMOV.CODTB5FLX IN ('#39'001'#39', '#39'009'#39', '#39'010'#39','#39'012'#39') AND'
      '      TMOV.STATUS = '#39'A'#39
      ') TOTAL')
    Left = 984
    Top = 289
  end
  object qMCompra: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT MAX(VALORLIQUIDO) VALORLIQUIDO'
      ' FROM TMOV'
      ' WHERE CODCFO=:P_CODCFO AND'
      '        CODCOLIGADA =:P_CODCOLIGADA AND'
      '       CODCOLCFO=:P_CODCOLCFO AND'
      '       STATUS <> '#39'C'#39' AND'
      '       CODTMV IN ('#39'2.2.01'#39', '#39'2.2.95'#39')'
      'GROUP BY TMOV.CODCOLIGADA'
      '')
    Left = 944
    Top = 290
    ParamData = <
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end>
    object qMCompraVALORLIQUIDO: TFloatField
      FieldName = 'VALORLIQUIDO'
    end
  end
  object qUltCompra: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT VALORLIQUIDO'
      'FROM TMOV'
      
        'WHERE CODCOLIGADA = :P_CODCOLIGADA AND CODCFO = :P_CODCFO AND CO' +
        'DCOLCFO =:P_CODCOLCFO AND'
      '      IDMOV IN ('
      '                SELECT MAX(IDMOV)'
      '                FROM TMOV'
      '                WHERE CODCOLIGADA = :P_CODCOLIGADA AND'
      
        '                      CODCFO = :P_CODCFO AND CODCOLCFO =:P_CODCO' +
        'LCFO AND'
      '                      CODTMV IN ( '#39'2.2.01'#39', '#39'2.2.95'#39' ) AND'
      
        '                      DATAEMISSAO IN ( SELECT MAX( DATAEMISSAO )' +
        ' DATAEMISSAO'
      '                                       FROM TMOV'
      
        '                                       WHERE CODCFO = :P_CODCFO ' +
        'AND CODCOLCFO =:P_CODCOLCFO AND'
      '                                             STATUS <> '#39'C'#39' AND'
      
        '                                             CODCOLIGADA = :P_CO' +
        'DCOLIGADA AND'
      
        '                                             CODTMV IN ( '#39'2.2.01' +
        #39', '#39'2.2.95'#39' )) )'
      '')
    Left = 904
    Top = 282
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qUltCompraVALORLIQUIDO: TFloatField
      FieldName = 'VALORLIQUIDO'
    end
  end
  object Query2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT DATACRIACAO, DATAULTMOVIMENTO, LIMITECREDITO'
      'FROM FCFO'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA AND'
      '               CODCFO =:P_CODCFO')
    Left = 880
    Top = 280
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    object DateTimeField1: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.FCFO.DATACRIACAO'
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DATAULTMOVIMENTO'
      Origin = 'BD.FCFO.DATAULTMOVIMENTO'
    end
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODFILIAL, NOME'
      'FROM GFILIAL'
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
      ''
      '')
    Left = 856
    Top = 296
    ParamData = <
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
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
      Size = 100
    end
  end
  object dsFilial: TDataSource
    DataSet = qFilial
    Left = 816
    Top = 296
  end
  object qCxa: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCOLIGADA, CODCXA, DESCRICAO'
      'FROM FCXA'
      'WHERE (CODCOLIGADA =0 OR CODCOLIGADA =:P_CODCOLIGADA)'
      ''
      ''
      ''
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
    Left = 776
    Top = 296
    ParamData = <
      item
        DataType = ftInteger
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
    Left = 736
    Top = 296
  end
  object dsExpedicao: TDataSource
    DataSet = qExpedicao
    Left = 464
    Top = 536
  end
  object qExpedicao: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT TMOV.CODFILIAL, TMOV.NUMEROMOV, TMOV.DATAEMISSAO, FCFO.CO' +
        'DCFO, FCFO.NOME, TPRD.CODIGOPRD, TPRD.NOMEFANTASIA, B.NUMLOTE, T' +
        'TRA.CODTRA, TTRA.NOME NOMETRANSP,'
      
        '       TMOV.NORDEM, A.QUANTIDADE2 QUANTIDADE, TITMMOV.PRECOUNITA' +
        'RIO, TITMMOV.VALORTOTALITEM, TITMMOV.CODTB3FAT,'
      
        '(SELECT DESCRICAO FROM TTB3 WHERE TITMMOV.CODCOLIGADA = TTB3.COD' +
        'COLIGADA AND TITMMOV.CODTB3FAT = TTB3.CODTB3FAT) DESC_EMBALAGEM'
      'FROM TMOV, TITMMOV, TPRD, TITMLOTEPRD A, TLOTEPRD B, FCFO, TTRA'
      'WHERE TMOV.CODCOLIGADA = TITMMOV.CODCOLIGADA AND'
      '      TMOV.IDMOV = TITMMOV.IDMOV AND'
      '      TITMMOV.CODCOLIGADA = TPRD.CODCOLIGADA AND'
      '      TITMMOV.IDPRD = TPRD.IDPRD AND'
      '      TITMMOV.CODCOLIGADA = A.CODCOLIGADA AND'
      '      TITMMOV.IDMOV = A.IDMOV AND'
      '      TITMMOV.NSEQITMMOV = A.NSEQITMMOV AND'
      '      A.CODCOLIGADA = B.CODCOLIGADA AND'
      '      A.IDLOTE = B.IDLOTE AND'
      '      FCFO.CODCOLIGADA = TMOV.CODCOLCFO AND'
      '      FCFO.CODCFO = TMOV.CODCFO AND'
      '      TMOV.CODCOLIGADA = TTRA.CODCOLIGADA AND'
      '      TMOV.CODTRA = TTRA.CODTRA AND'
      '      TMOV.CODCOLIGADA =:P_CODCOLIGADA AND'
      '      TMOV.STATUS = '#39'A'#39' AND '
      '      TMOV.CODTMV = '#39'2.1.20'#39
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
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
    Left = 504
    Top = 536
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qExpedicaoCODFILIAL: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
    end
    object qExpedicaoNUMEROMOV: TStringField
      Tag = 1
      DisplayLabel = 'N. Movimento'
      FieldName = 'NUMEROMOV'
      FixedChar = True
      Size = 35
    end
    object qExpedicaoDATAEMISSAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object qExpedicaoCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qExpedicaoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome Cliente'
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qExpedicaoCODIGOPRD: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qExpedicaoNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Desc. Produto'
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
    object qExpedicaoNUMLOTE: TStringField
      Tag = 1
      DisplayLabel = 'N. Lote'
      FieldName = 'NUMLOTE'
      FixedChar = True
      Size = 50
    end
    object qExpedicaoCODTRA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Transportadora'
      FieldName = 'CODTRA'
      FixedChar = True
      Size = 5
    end
    object qExpedicaoNOMETRANSP: TStringField
      Tag = 1
      DisplayLabel = 'Nome Transportadora'
      FieldName = 'NOMETRANSP'
      FixedChar = True
      Size = 40
    end
    object qExpedicaoNORDEM: TStringField
      Tag = 1
      DisplayLabel = 'Pedido Cliente'
      FieldName = 'NORDEM'
      FixedChar = True
    end
    object qExpedicaoQUANTIDADE: TBCDField
      Tag = 1
      DisplayLabel = 'Quantidade'
      FieldName = 'QUANTIDADE'
      DisplayFormat = '##,###,##0.0000'
      Precision = 15
    end
    object qExpedicaoPRECOUNITARIO: TBCDField
      Tag = 1
      DisplayLabel = 'Pre'#231'o Unit'#225'rio'
      FieldName = 'PRECOUNITARIO'
      DisplayFormat = '##,###,##0.0000'
      Precision = 15
    end
    object qExpedicaoVALORTOTALITEM: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Total do Item'
      FieldName = 'VALORTOTALITEM'
      DisplayFormat = '##,###,##0.0000'
      Precision = 15
    end
    object qExpedicaoCODTB3FAT: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Embalagem'
      FieldName = 'CODTB3FAT'
      FixedChar = True
      Size = 10
    end
    object qExpedicaoDESC_EMBALAGEM: TStringField
      Tag = 1
      DisplayLabel = 'Desc. Embalagem'
      FieldName = 'DESC_EMBALAGEM'
      FixedChar = True
      Size = 100
    end
  end
  object qCadContatoDados: TQuery
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM FCFOCONTATO'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA AND'
      '               CODCFO =:P_CODCFO'
      ''
      ''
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
    Left = 416
    Top = 528
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    object qCadContatoDadosCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCFOCONTATO.CODCOLIGADA'
    end
    object qCadContatoDadosCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.FCFOCONTATO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qCadContatoDadosIDCONTATO: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDCONTATO'
      Origin = 'BD.FCFOCONTATO.IDCONTATO'
    end
    object qCadContatoDadosNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.FCFOCONTATO.NOME'
      FixedChar = True
      Size = 50
    end
    object qCadContatoDadosEMAIL: TStringField
      Tag = 1
      DisplayLabel = 'E-Mail'
      FieldName = 'EMAIL'
      Origin = 'BD.FCFOCONTATO.EMAIL'
      FixedChar = True
      Size = 80
    end
    object qCadContatoDadosTELEFONE: TStringField
      Tag = 1
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Origin = 'BD.FCFOCONTATO.TELEFONE'
      FixedChar = True
      Size = 15
    end
    object qCadContatoDadosRAMAL: TStringField
      Tag = 1
      DisplayLabel = 'Ramal'
      FieldName = 'RAMAL'
      Origin = 'BD.FCFOCONTATO.RAMAL'
      FixedChar = True
      Size = 6
    end
    object qCadContatoDadosFAX: TStringField
      Tag = 1
      DisplayLabel = 'Fax'
      FieldName = 'FAX'
      Origin = 'BD.FCFOCONTATO.FAX'
      FixedChar = True
      Size = 15
    end
    object qCadContatoDadosFUNCAO: TStringField
      Tag = 1
      DisplayLabel = 'Fun'#231#227'o'
      FieldName = 'FUNCAO'
      Origin = 'BD.FCFOCONTATO.FUNCAO'
      FixedChar = True
      Size = 50
    end
    object qCadContatoDadosOBSERVACAO: TStringField
      Tag = 1
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBSERVACAO'
      Origin = 'BD.FCFOCONTATO.OBSERVACAO'
      FixedChar = True
      Size = 80
    end
    object qCadContatoDadosCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Origin = 'BD.FCFOCONTATO.CODUSUARIO'
      FixedChar = True
    end
    object qCadContatoDadosRUA: TStringField
      Tag = 1
      DisplayLabel = 'Rua'
      FieldName = 'RUA'
      Origin = 'BD.FCFOCONTATO.RUA'
      FixedChar = True
      Size = 100
    end
    object qCadContatoDadosNUMERO: TStringField
      Tag = 1
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NUMERO'
      Origin = 'BD.FCFOCONTATO.NUMERO'
      FixedChar = True
      Size = 8
    end
    object qCadContatoDadosCOMPLEMENTO: TStringField
      Tag = 1
      DisplayLabel = 'Complemento'
      FieldName = 'COMPLEMENTO'
      Origin = 'BD.FCFOCONTATO.COMPLEMENTO'
      FixedChar = True
      Size = 30
    end
    object qCadContatoDadosBAIRRO: TStringField
      Tag = 1
      DisplayLabel = 'Bairro'
      FieldName = 'BAIRRO'
      Origin = 'BD.FCFOCONTATO.BAIRRO'
      FixedChar = True
      Size = 30
    end
    object qCadContatoDadosCIDADE: TStringField
      Tag = 1
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      Origin = 'BD.FCFOCONTATO.CIDADE'
      FixedChar = True
      Size = 32
    end
    object qCadContatoDadosCODETD: TStringField
      Tag = 1
      DisplayLabel = 'U.F.'
      FieldName = 'CODETD'
      Origin = 'BD.FCFOCONTATO.CODETD'
      FixedChar = True
      Size = 2
    end
    object qCadContatoDadosCEP: TStringField
      Tag = 1
      FieldName = 'CEP'
      Origin = 'BD.FCFOCONTATO.CEP'
      EditMask = '99999-999;1;_'
      FixedChar = True
      Size = 9
    end
    object qCadContatoDadosPAIS: TStringField
      Tag = 1
      DisplayLabel = 'Pa'#237's'
      FieldName = 'PAIS'
      Origin = 'BD.FCFOCONTATO.PAIS'
      FixedChar = True
    end
    object qCadContatoDadosUSUARIOALTERACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.FCFOCONTATO.USUARIOALTERACAO'
      FixedChar = True
    end
    object qCadContatoDadosDATAALTERACAO: TDateTimeField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.FCFOCONTATO.DATAALTERACAO'
    end
    object qCadContatoDadosATIVO: TSmallintField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Origin = 'BD.FCFOCONTATO.ATIVO'
    end
    object qCadContatoDadosDATANASCIMENTO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Dt. Nascimento'
      FieldName = 'DATANASCIMENTO'
      Origin = 'BD.FCFOCONTATO.DATANASCIMENTO'
    end
    object qCadContatoDadosDEFAUTPARAEMAIL: TSmallintField
      FieldName = 'DEFAUTPARAEMAIL'
      Origin = 'BD.FCFOCONTATO.DEFAUTPARAEMAIL'
    end
    object qCadContatoDadosCODAPLIC: TStringField
      FieldName = 'CODAPLIC'
      Origin = 'BD.FCFOCONTATO.CODAPLIC'
      FixedChar = True
      Size = 2
    end
    object qCadContatoDadosCODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
      Origin = 'BD.FCFOCONTATO.CODMUNICIPIO'
      FixedChar = True
    end
    object qCadContatoDadosLOCALIDADE: TStringField
      FieldName = 'LOCALIDADE'
      Origin = 'BD.FCFOCONTATO.LOCALIDADE'
      FixedChar = True
      Size = 40
    end
  end
  object dsCadContatoDados: TDataSource
    DataSet = qCadContatoDados
    Left = 376
    Top = 528
  end
  object qMovtotal: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT SUM(VALORFRETE) VLFRETE'
      
        ' FROM (  SELECT TMOV.CODTMV, TMOV.IDMOV, TMOV.DATAEMISSAO, TMOV.' +
        'NUMEROMOV, TCPG.NOME, NORDEM,'
      
        'CASE WHEN TMOV.CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50' +
        #39', '#39'1.2.52'#39', '#39'1.2.51'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN TMOV.V' +
        'ALORLIQUIDO * -1 ELSE TMOV.VALORLIQUIDO END VALORLIQUIDO,'
      
        'CASE WHEN TMOV.FRETECIFOUFOB = 1 THEN '#39'CIF'#39' ELSE '#39'FOB'#39' END CIFOU' +
        'FOB,'
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN ISNULL(TMOV' +
        '.VALORFRETE,0) * -1 ELSE ISNULL(TMOV.VALORFRETE,0) END VALORFRET' +
        'E,'
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN ISNULL(TMOV' +
        '.VALORDESC,0) * -1 ELSE ISNULL(TMOV.VALORDESC,0) END VALORDESC,'
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN ISNULL(TMOV' +
        '.VALORDESP,0) * -1 ELSE ISNULL(TMOV.VALORDESP,0) END VALORDESP, ' +
        'TMOV.CODTRA,'
      
        '( SELECT NOME FROM TTRA X WHERE TMOV.CODCOLIGADA = X.CODCOLIGADA' +
        ' AND TMOV.CODTRA = X.CODTRA ) NOMETRA1,  TMOV.CODTRA2,'
      
        '( SELECT NOME FROM TTRA X WHERE TMOV.CODCOLIGADA = X.CODCOLIGADA' +
        ' AND TMOV.CODTRA2 = X.CODTRA ) NOMETRA2,'
      'TMOV.CAMPOLIVRE1, TITMMOV.CODTB3FAT,'
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.52'#39', '#39'1.2.51'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN TITMMOV.QUA' +
        'NTIDADE * -1 ELSE TITMMOV.QUANTIDADE END QUANTIDADE,'
      'TITMMOV.PRECOUNITARIO,'
      ''
      ''
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.52'#39', '#39'1.2.51'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN'
      
        '   (TITMMOV.QUANTIDADE * TITMMOV.PRECOUNITARIO) * -1 ELSE (TITMM' +
        'OV.QUANTIDADE * TITMMOV.PRECOUNITARIO) END TOTAL_ITEM,'
      'TPRD.CODIGOPRD, TPRD.DESCRICAO DESC_PRODUTO,'
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN ISNULL(TITM' +
        'MOV.VALORDESC,0) * -1 ELSE ISNULL(TITMMOV.VALORDESC,0) END DESC_' +
        'ITEM,'
      
        '(TITMMOV.PRECOUNITARIO-ISNULL(TITMMOV.VALORDESC,0)) UNITARIO_DES' +
        'C,'
      
        'CASE WHEN CODTMV IN ( '#39'1.2.20'#39', '#39'1.2.21'#39', '#39'1.2.49'#39', '#39'1.2.50'#39', '#39'1' +
        '.2.51'#39', '#39'1.2.52'#39', '#39'1.2.70'#39', '#39'1.2.71'#39', '#39'2.2.50'#39') THEN ((TITMMOV.P' +
        'RECOUNITARIO- ISNULL(TITMMOV.VALORDESC,0)) * TITMMOV.QUANTIDADE)' +
        ' * -1 ELSE'
      
        '   (TITMMOV.PRECOUNITARIO- ISNULL(TITMMOV.VALORDESC,0)) * TITMMO' +
        'V.QUANTIDADE END TOTCOMDESC,'
      'TMOV.CODCFO, FCFO.NOME NOMECLI,'
      ' TITMMOV.DATAENTREGA,'
      'TMOV.SERIE, TMOV.CODFILIAL, TMOV.DATAEXTRA1, TMOV.CAMPOLIVRE2,'
      
        '(SELECT NOME FROM GFILIAL WHERE TMOV.CODCOLIGADA = GFILIAL.CODCO' +
        'LIGADA AND TMOV.CODFILIAL = GFILIAL.CODFILIAL) NOMEFILIAL'
      'FROM TMOV'
      
        'LEFT OUTER JOIN TCPG ON (TMOV.CODCOLIGADA = TCPG.CODCOLIGADA AND' +
        ' TMOV.CODCPG = TCPG.CODCPG)'
      
        'LEFT OUTER JOIN FCFO ON (TMOV.CODCOLCFO = FCFO.CODCOLIGADA AND T' +
        'MOV.CODCFO = FCFO.CODCFO)'
      
        'LEFT OUTER JOIN TMOVHISTORICO TH ON (TMOV.CODCOLIGADA = TH.CODCO' +
        'LIGADA AND TMOV.IDMOV = TH.IDMOV)'
      
        'LEFT OUTER JOIN TITMMOV ON (TITMMOV.CODCOLIGADA = TMOV.CODCOLIGA' +
        'DA AND TITMMOV.IDMOV = TMOV.IDMOV)'
      
        'LEFT OUTER JOIN TPRD ON (TPRD.CODCOLIGADA = TITMMOV.CODCOLIGADA ' +
        'AND TPRD.IDPRD = TITMMOV.IDPRD)'
      
        'LEFT OUTER JOIN TTRA ON (TTRA.CODCOLIGADA = TMOV.CODCOLIGADA AND' +
        ' TTRA.CODTRA = TMOV.CODTRA)'
      'WHERE TMOV.CODCOLIGADA =:P_CODCOLIGADA AND'
      'TMOV.STATUS <> '#39'C'#39' AND'
      'TMOV.CODCFO =:P_CODCFO AND'
      'TMOV.CODCOLCFO =:P_CODCOLCFO'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ') X'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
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
    Left = 336
    Top = 528
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end>
    object qMovtotalVLFRETE: TFloatField
      FieldName = 'VLFRETE'
    end
  end
  object dsMovTotal: TDataSource
    DataSet = qMovtotal
    Left = 296
    Top = 528
  end
  object qCidade: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT *'
      'FROM DMUNICIPIO'
      'ORDER BY NOMEMUNICIPIO')
    Left = 248
    Top = 536
    object qCidadeCODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
      Origin = 'BD.DMUNICIPIO.CODMUNICIPIO'
      FixedChar = True
    end
    object qCidadeCODETDMUNICIPIO: TStringField
      FieldName = 'CODETDMUNICIPIO'
      Origin = 'BD.DMUNICIPIO.CODETDMUNICIPIO'
      FixedChar = True
      Size = 2
    end
    object qCidadeNOMEMUNICIPIO: TStringField
      FieldName = 'NOMEMUNICIPIO'
      Origin = 'BD.DMUNICIPIO.NOMEMUNICIPIO'
      FixedChar = True
      Size = 32
    end
  end
  object dsCidade: TDataSource
    DataSet = qCidade
    Left = 208
    Top = 536
  end
  object qPais: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT *'
      'FROM GPAIS'
      'ORDER BY DESCRICAO')
    Left = 176
    Top = 536
    object qPaisIDPAIS: TSmallintField
      FieldName = 'IDPAIS'
      Origin = 'BD.GPAIS.IDPAIS'
    end
    object qPaisCODPAIS: TStringField
      FieldName = 'CODPAIS'
      Origin = 'BD.GPAIS.CODPAIS'
      FixedChar = True
      Size = 5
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
    Left = 136
    Top = 536
  end
  object qTotalFin: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT SUM ( VALORLIQ ) TOTAL FROM ('
      
        'SELECT HISTORICO, NUMERODOCUMENTO, DATAEMISSAO, VALORORIGINAL, D' +
        'ATAVENCIMENTO, ( VALORORIGINAL+VALORJUROS-VALORDESCONTO ) AS VAL' +
        'ORLIQ, DATABAIXA,'
      
        '( CASE WHEN STATUSLAN = 0 THEN ( CASE WHEN GETDATE() > DATAVENCI' +
        'MENTO THEN DATEDIFF( D, GETDATE(), DATAVENCIMENTO ) ELSE 0 END )' +
        ' ELSE DATEDIFF( D, DATABAIXA, DATAVENCIMENTO ) END ) AS DIAS'
      'FROM FLAN WHERE'
      'CODCOLIGADA = :P_CODCOLIGADA'
      'AND CODCFO = :P_CODCFO AND CODCOLCFO = :P_CODCOLCFO'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ') TOTAL')
    Left = 976
    Top = 97
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end>
    object qTotalFinTotal: TFloatField
      DisplayLabel = 'Valor Original'
      FieldName = 'Total'
      DisplayFormat = '###,##0.00'
    end
  end
  object qCliente: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT CODCOLIGADA, CODCFO, NOME, NOMEFANTASIA, CIDADE, CGCCFO, ' +
        'TELEFONE, PESSOAFISOUJUR, CODETD'
      'FROM FCFO'
      'WHERE (CODCOLIGADA = 0 OR CODCOLIGADA =:P_CODCOLIGADA)'
      ''
      ''
      ''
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
    Left = 1016
    Top = 136
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qClienteCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCFO.CODCOLIGADA'
    end
    object qClienteCODCFO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCFO'
      Origin = 'BD.FCFO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qClienteNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.FCFO.NOME'
      FixedChar = True
      Size = 60
    end
    object qClienteNOMEFANTASIA: TStringField
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.FCFO.NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qClienteCIDADE: TStringField
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      Origin = 'BD.FCFO.CIDADE'
      FixedChar = True
      Size = 32
    end
    object qClienteCGCCFO: TStringField
      DisplayLabel = 'CNPJ/CPF'
      FieldName = 'CGCCFO'
      Origin = 'BD.FCFO.CGCCFO'
      FixedChar = True
    end
    object qClienteTELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Origin = 'BD.FCFO.TELEFONE'
      FixedChar = True
      Size = 15
    end
    object qClientePESSOAFISOUJUR: TStringField
      FieldName = 'PESSOAFISOUJUR'
      Origin = 'BD.FCFO.PESSOAFISOUJUR'
      FixedChar = True
      Size = 1
    end
    object qClienteCODETD: TStringField
      DisplayLabel = 'U.F.'
      FieldName = 'CODETD'
      Origin = 'BD.FCFO.CODETD'
      FixedChar = True
      Size = 2
    end
  end
  object dsCliente: TDataSource
    DataSet = qCliente
    Left = 976
    Top = 136
  end
  object qDossie: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT DOSSIE'
      'FROM CRMDOSSIE'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA AND'
      '               CODCOLCFO =:P_CODCOLCFO AND'
      '               CODCFO =:P_CODCFO')
    Left = 760
    Top = 3
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    object qDossieDOSSIE: TMemoField
      FieldName = 'DOSSIE'
      Origin = 'BD.RCDOSSIE.DOSSIE'
      BlobType = ftMemo
    end
  end
  object pmCadContatos: TPopupMenu
    Left = 896
    Top = 400
    object Novo1: TMenuItem
      Caption = 'Novo'
      OnClick = Novo1Click
    end
    object Editar1: TMenuItem
      Caption = 'Editar'
      OnClick = Editar1Click
    end
    object Excluir1: TMenuItem
      Caption = 'Excluir'
      OnClick = Excluir1Click
    end
    object AlterarColunas1: TMenuItem
      Caption = 'Alterar Colunas'
      OnClick = AlterarColunas1Click
    end
  end
  object qClienteCadContato: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCOLIGADA, CODCFO, NOME, NOMEFANTASIA, '
      
        '              CGCCFO, RUA + '#39', '#39' + NUMERO + '#39' - '#39' + BAIRRO RUA, ' +
        'CIDADE + '#39' / '#39' + CODETD CIDADE,'
      '              CONTATO, EMAIL, INSCRESTADUAL, TELEFONE'
      'FROM FCFO'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA AND'
      '               CODCFO =:P_CODCFO'
      ''
      ''
      ''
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
    Left = 592
    Top = 528
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'P_CODCFO'
        ParamType = ptInput
      end>
    object qClienteCadContatoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCFO.CODCOLIGADA'
    end
    object qClienteCadContatoCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.FCFO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qClienteCadContatoNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.FCFO.NOME'
      FixedChar = True
      Size = 60
    end
    object qClienteCadContatoNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.FCFO.NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qClienteCadContatoCGCCFO: TStringField
      FieldName = 'CGCCFO'
      Origin = 'BD.FCFO.CGCCFO'
      FixedChar = True
    end
    object qClienteCadContatoRUA: TStringField
      FieldName = 'RUA'
      Origin = 'BD.FCFO.RUA'
      FixedChar = True
      Size = 143
    end
    object qClienteCadContatoCIDADE: TStringField
      FieldName = 'CIDADE'
      Origin = 'BD.FCFO.CIDADE'
      FixedChar = True
      Size = 37
    end
    object qClienteCadContatoCONTATO: TStringField
      FieldName = 'CONTATO'
      Origin = 'BD.FCFO.CONTATO'
      FixedChar = True
      Size = 40
    end
    object qClienteCadContatoEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'BD.FCFO.EMAIL'
      FixedChar = True
      Size = 60
    end
    object qClienteCadContatoINSCRESTADUAL: TStringField
      FieldName = 'INSCRESTADUAL'
      Origin = 'BD.FCFO.INSCRESTADUAL'
      FixedChar = True
    end
    object qClienteCadContatoTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.FCFO.TELEFONE'
      FixedChar = True
      Size = 15
    end
  end
  object dsClienteCadContato: TDataSource
    DataSet = qClienteCadContato
    Left = 552
    Top = 528
  end
  object pmCadastro: TPopupMenu
    Left = 502
    Top = 274
    object Inserir1: TMenuItem
      Caption = 'Contatos'
      OnClick = Inserir1Click
    end
  end
  object pmImprimir: TPopupMenu
    Left = 856
    Top = 472
    object Imprimir1: TMenuItem
      Caption = 'Imprimir'
      object Horizontal1: TMenuItem
        Caption = 'Horizontal'
        OnClick = Horizontal1Click
      end
      object Vertical1: TMenuItem
        Caption = 'Vertical'
        OnClick = Vertical1Click
      end
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object SalvarComo1: TMenuItem
      Caption = 'Salvar Como ...'
      OnClick = SalvarComo1Click
    end
  end
  object Save: TSaveDialog
    FileName = 'Arquivo'
    Filter = 
      'Texto (*.txt)|*.txt|CSV|*.csv|Planilha Eletr'#244'nica|*.xls|Formato ' +
      'RichText|*.rtf|HTML|*.htm'
    InitialDir = 'C:\'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 88
    Top = 224
  end
  object pmFaturamento: TPopupMenu
    Left = 704
    Top = 312
    object Seleciona1: TMenuItem
      Caption = 'Marcar Todos'
      OnClick = Seleciona1Click
    end
    object DesmarcarTodos1: TMenuItem
      Caption = 'Desmarcar Todos'
      OnClick = DesmarcarTodos1Click
    end
  end
  object DataSource1: TDataSource
    DataSet = Query3
    Left = 192
    Top = 37
  end
  object Query3: TQuery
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
    object StringField1: TStringField
      DisplayWidth = 7
      FieldName = 'CODCFO'
      Origin = 'BD.FCFO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object StringField2: TStringField
      DisplayWidth = 20
      FieldName = 'NOME'
      Origin = 'BD.FCFO.NOME'
      FixedChar = True
      Size = 60
    end
    object StringField3: TStringField
      DisplayWidth = 20
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.FCFO.NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object StringField4: TStringField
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
    object SmallintField1: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCFO.CODCOLIGADA'
    end
    object StringField5: TStringField
      DisplayWidth = 12
      FieldName = 'CGCCFO'
      Origin = 'BD.FCFO.CGCCFO'
      FixedChar = True
    end
    object StringField6: TStringField
      FieldName = 'CIDADE'
      Origin = 'BD.FCFO.CIDADE'
      FixedChar = True
      Size = 37
    end
    object StringField7: TStringField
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
end
