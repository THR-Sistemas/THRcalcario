object fCadastroTabelaPreco: TfCadastroTabelaPreco
  Left = 326
  Top = 160
  Width = 700
  Height = 543
  BorderIcons = []
  Caption = '[00026] - Cadastro Tabela de Pre'#231'o'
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
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pCheque: TPanel
    Left = 0
    Top = 0
    Width = 692
    Height = 466
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    object PageControl1: TPageControl
      Left = 2
      Top = 2
      Width = 688
      Height = 462
      ActivePage = tsIndent
      Align = alClient
      TabOrder = 0
      object tsIndent: TTabSheet
        Caption = 'Identifica'#231#227'o'
        object Label1: TLabel
          Left = 8
          Top = 8
          Width = 44
          Height = 13
          Caption = '&1. Cliente'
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
          Left = 544
          Top = 8
          Width = 113
          Height = 13
          Caption = '&2. Percentual do Cliente'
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
        object Label9: TLabel
          Left = 8
          Top = 56
          Width = 123
          Height = 13
          Caption = '&3. Conta Caixa - Gerencial'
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
          Left = 340
          Top = 55
          Width = 182
          Height = 13
          Caption = '&4. Centro de Custo - Gerencial (Venda)'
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
        object Label11: TLabel
          Left = 8
          Top = 104
          Width = 129
          Height = 13
          Caption = '&5. Condi'#231#227'o de Pagamento'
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
        object Label19: TLabel
          Left = 340
          Top = 103
          Width = 187
          Height = 13
          Caption = '&6. Centro de Custo - Gerencial (Compra)'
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
        object Panel1: TPanel
          Left = 0
          Top = 382
          Width = 680
          Height = 52
          Align = alBottom
          BevelInner = bvRaised
          BevelOuter = bvLowered
          TabOrder = 0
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
            DataSource = dmTabelaPreco.dsCadastro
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
            DataSource = dmTabelaPreco.dsCadastro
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
            DataSource = dmTabelaPreco.dsCadastro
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
            DataSource = dmTabelaPreco.dsCadastro
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
        object pGrid: TPanel
          Left = 0
          Top = 158
          Width = 680
          Height = 224
          Align = alBottom
          BevelInner = bvRaised
          BevelOuter = bvLowered
          TabOrder = 1
          object dbgGrid: TDBGridEh
            Tag = 10
            Left = 2
            Top = 48
            Width = 676
            Height = 82
            Align = alClient
            DataSource = dmTabelaPreco.dsVisaoItem
            Flat = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -9
            Font.Name = 'RI'
            Font.Style = []
            FooterColor = clWindow
            FooterFont.Charset = DEFAULT_CHARSET
            FooterFont.Color = clWindowText
            FooterFont.Height = -9
            FooterFont.Name = 'MS Sans Serif'
            FooterFont.Style = []
            ParentFont = False
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clNavy
            TitleFont.Height = -9
            TitleFont.Name = 'Arial'
            TitleFont.Style = [fsBold]
            OnDblClick = dbgGridDblClick
            Columns = <
              item
                EditButtons = <>
                FieldName = 'CODCOLIGADA'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'IDINDEX'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'IDPRD'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'UNITARIO'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'DATACRIACAO'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'USUARIOCRIACAO'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'DATAALTERACAO'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'USUARIOALTERACAO'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'CODINDICE'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'CODIGOPRD'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'NOMEFANTASIA'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'SEQUENCIAL'
                Footers = <>
                Width = 52
              end
              item
                EditButtons = <>
                FieldName = 'DESCRICAO'
                Footers = <>
                Width = 52
              end>
          end
          object AdvDockPanel2: TAdvDockPanel
            Left = 2
            Top = 2
            Width = 676
            Height = 46
            MinimumSize = 3
            LockHeight = False
            Persistence.Location = plRegistry
            Persistence.Enabled = False
            ToolBarStyler = fMain.AdvToolBarOfficeStyler1
            UseRunTimeHeight = False
            Version = '3.1.9.0'
            object AdvToolBar4: TAdvToolBar
              Left = 3
              Top = 1
              Width = 154
              Height = 31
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
              object AdvGlowButton1: TAdvGlowButton
                Left = 2
                Top = 2
                Width = 27
                Height = 27
                Hint = 'Novo'
                FocusType = ftHot
                NotesFont.Charset = DEFAULT_CHARSET
                NotesFont.Color = clWindowText
                NotesFont.Height = -11
                NotesFont.Name = 'Tahoma'
                NotesFont.Style = []
                Picture.Data = {
                  89504E470D0A1A0A0000000D4948445200000018000000180806000000E0773D
                  F8000000017352474200AECE1CE90000000467414D410000B18F0BFC61050000
                  00097048597300000EC300000EC301C76FA8640000001974455874536F667477
                  6172650041646F626520496D616765526561647971C9653C0000018C49444154
                  484BB556314BC340147E2A0ECEFE05C551E8D441B1A908A515A9BB9352711097
                  828238543A5928220ECE0A15910E2A5A507077E820454AC5C159DAC94104E13E
                  5F724D4C634C723639F8488677EF7BDFF7EE7847D45D6296E242A35BC6BB1292
                  F4CAF15B661ED72F074C88243D2825761692A09298A251778204A53979C720A8
                  ED7E29616FEED32A2C4907AE24D0286B06E11F4BE4C73F2C1256F24B45BF047A
                  4D223FD643D2A3240C0283C46E9746394B495804528965D7C9DF04676BC0FC10
                  5059961DA96E30D6BD0161840623385D013283C0F1928D4027F1801281518AAC
                  482EFDDF0FDDC84016755E80FB32D06E4564D1D1225B3400EC67946F45B01EDC
                  1464932F372541718631ED0DE51ED86B6F5D037E30BB15A807CD0BA010071A55
                  B9CD487EE50D25023D798A80EDC9882C7A3C07766240BD6253E063939202E7D9
                  09DDA2BB12901D066AC5882C3A5C00D2DC83722A228BDA4D4057F1D688E81429
                  DFDF9F0DAE3799077E8C47DE535F43DFF108408256AD79C04F96114E9EE3C153
                  0F81E459D85E18DF537302861D43619A0000000049454E44AE426082}
                TabOrder = 0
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
              object AdvGlowButton2: TAdvGlowButton
                Left = 112
                Top = 2
                Width = 28
                Height = 27
                Hint = 'Alterar Colunas'
                FocusType = ftHot
                NotesFont.Charset = DEFAULT_CHARSET
                NotesFont.Color = clWindowText
                NotesFont.Height = -11
                NotesFont.Name = 'Tahoma'
                NotesFont.Style = []
                Picture.Data = {
                  89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
                  6100000006624B474400FF00FF00FFA0BDA793000001024944415478DAAD9331
                  AA84301086FF9587856D2ABD8827B012C45BE911F420B1B5B0103117C8050CD8
                  041B8B28CE36BB41DD65DFE3B98161F205E627F967025C5CB747A6FFD63BCF9D
                  D6DA46D33420221B67564A59859FBDDC388E0080755DB12C8B3D3FF3DB275455
                  05AD35002008828FF79EA609699AEEEB415A6B9252929492EABA26630C655946
                  0F7F0800E5794EC618524AD1D9B7B70200C818F3C27B01E76A1BAD40DBB61042
                  40080100705DD7E6BEEF0F5C14C5AB895A6BDB85611830CF33E23806E71C9EE7
                  592ECB124992C0F7FDDF4DE49C1F3C78F29F3D88A2E8237F650EEC2432C6C018
                  030028A51086A12DE8BAEEC05FF94C8EE360DBB6DBD531C01D4273ECB8273F29
                  760000000049454E44AE426082}
                TabOrder = 1
                OnClick = adAlterarClick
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
                Left = 85
                Top = 2
                Width = 27
                Height = 27
                Hint = 'Atualizar'
                FocusType = ftHot
                NotesFont.Charset = DEFAULT_CHARSET
                NotesFont.Color = clWindowText
                NotesFont.Height = -11
                NotesFont.Name = 'Tahoma'
                NotesFont.Style = []
                Picture.Data = {
                  89504E470D0A1A0A0000000D494844520000001000000010080600000168F4CF
                  F70000001974455874536F6674776172650041646F626520496D616765526561
                  647971C9653C000004094944415478DA62C8DB5CC6D7F056FB3FCBCBFFAB3EBD
                  3CCAC00810400CD947DD8C336F882F65FA2370C59F81F56B084000002200DDFF
                  016BBA5C201627E2DFEDD238031E3ECBFD02E3E0D2E0F3F1F3F7F818A8F60EFC
                  1F00028831F396F04916D6FF7ACC4CACFFFF5D8AE76612FCA76AF6F33DCF6D20
                  47EA9BDC9C1F2C5F6EDB7172303030FDD49CF4999591E50F0B0303C35F26E9DD
                  DF45FEEB33488848B101040084007BFF016CBD5A201726E5DF0307FF00260D38
                  00BEE59AFB2A0D410207160003CDD0D7590402F61CEADFE0C5FB020103FFDE01
                  ACFF0AEE6610C80EA0F805D80E9D0DF252BD02E3F1B2F60512FB7A0E0C110604
                  11F8B0000000F910FF3E482C2E23622543D5EA014E9A2E00000000002019480B
                  EAFDB0EF37253D05E5EEE3F8EBEDFD5BFE02ED5802000801F7FE016ADD0FE901
                  E63C49FF18C9A0130F132AFCFEFCFEEFF5E7FE06D66C16F82990F204FCFEFA14
                  2125F7CD07083300FEF600FAE0F6CD003D225907CA04A2E808D2700C02FCF506
                  00F6F5F900E3EADEFFE0D1212502D76208C6D3C0D82F1B40090000000F0404F4
                  19C5E7F4E73700000000020EBEBBF6FCF0270AE8343FC1EDD0670F001EF402F1
                  EEF83E05090C470616F0BBF1EDFA270F003B180324C2E30A1FE47CFD2A9AE102
                  FAF208001212FFB802FE07461701560A03F225F2FFFFFE0327163D06FCFFF817
                  02FDF60600E7E7F4A119FF3405FA19ACF2FC1CADF21A063403FCED0700FAED0D
                  FF02000000000CED5568D4D8E29A0CF724FB25074003D8D0EBF6E2D3261AFCEA
                  17EB02344D2DAD4D4451F8DCC7DC99E9CC2456629AA4CD14D4220D0A31E042A5
                  2B45B0828AF8282E04F70ABAF64F48C17F20082EC4AD1B41B0084541DA5089C6
                  A632253409A9691E3393B977EE78232A1EF838AF6F71CEE13BE8C1DB1597BBAF
                  1B69368B7AD12E60D082E2F4E254DA9A019B4E43161F870449E8C05708E23E34
                  5AD5F168347E4F6AF7AEAB3B0DA91A07CB888281F3688ECD01D5F0144B0CA836
                  D6441239CF49AFBB9A606EE043DF9FE452F98B0B6E45DF1FB42E78E2C53BE3CB
                  A3250C5C1FF3818E8EE967605E3B0D4552863C9420834A00115DA4FD935B3EFB
                  F881ECDCBCBABDDB5C8D7E383169E7A360C4150134A4848D54608EE886ABBCA5
                  8020C11890E09628D755EE2B10E96C67A4D12EC05F435CD0F6528336835749C1
                  BC11B0A3EB0F01C7F7496CD3980C05F4E797A109C33F7D4716DFD4CFCEDC35F7
                  C103423060854DEF19270B970B70E07F83C3E19D7591FAFC3887CBBAF099166A
                  DE4A6CD7CA66DA3CC2539BD76412557E862DAA1307814C402AEC753D444E5CC9
                  014804BD61DDCF88DB4F3BE1A7533AB6DC4AF6928924517B8A658B59E766ED12
                  531F83AAB5AD70AFD9DF6151DAEE767CF94FEFFF9BD23E532ED51EACDD8A93E8
                  378120B69175CEBF54E1C1E42F27079C947F011DFBB2581EA89F0D0000000049
                  454E44AE426082}
                TabOrder = 2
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
              object AdvGlowButton4: TAdvGlowButton
                Left = 57
                Top = 2
                Width = 28
                Height = 27
                Hint = 'Excluir'
                FocusType = ftHot
                NotesFont.Charset = DEFAULT_CHARSET
                NotesFont.Color = clWindowText
                NotesFont.Height = -11
                NotesFont.Name = 'Tahoma'
                NotesFont.Style = []
                Picture.Data = {
                  47494638396110001000B30E00FF3300CA2900930000FFCCFFFF8320FF2900FF
                  3A02FF4C0CFF6C14FF731EFF5A0BFF6015FF7E1C9B0000FFFFFF00000021F904
                  0100000E002C0000000010001000000454D0C9492B0DC1E21AC6C853F7850341
                  8C4E67A282C9305FF79AC224240982783A5E5382C5424154087F15C161C94472
                  0CD02888330058AF2852E17A2D643B852D4020E8B2C2D65FF98A6CA4816FA053
                  42B6D82D11003B}
                TabOrder = 3
                OnClick = AdvGlowButton4Click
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
              object AdvGlowButton5: TAdvGlowButton
                Left = 29
                Top = 2
                Width = 28
                Height = 27
                Hint = 'Editar'
                FocusType = ftHot
                NotesFont.Charset = DEFAULT_CHARSET
                NotesFont.Color = clWindowText
                NotesFont.Height = -11
                NotesFont.Name = 'Tahoma'
                NotesFont.Style = []
                Picture.Data = {
                  47494638396118001800E64D00BABABAFF8B2FFF852EFFB25BFFAB5AFFC25EFF
                  B95CFFCB5FFFD462FFB331FFBD33FFDE64E38E6DFCD5A1F1B78AE69773F7C796
                  FDDBA5FEDEA7EBA67EF1B78BE4926FE8986CBEBEBED3A287BCBCBCE1976DFFDF
                  67FFB632FFBB33FFDE9AF7F7F7FADBB6FFC234A980612A2219EEB186FFA22FDA
                  DADAE4E4E4C4C4C4FFC35EFFE29AFF7927D9AF84E0C290FFBC5DFF852AFFC962
                  DDDDDDE48E6CD0D0D0FFDF64FFD764F2B782B29672B28B696E5C40FFE567FFB5
                  5CFF8D2BFAF2E6CE926FFFC698FFD062F1B6837C5E41FFBE33ECECECFFFDFBFF
                  992EFBD293FFB432C9AC84FFAD327C644BC0AC9EFFFFFF000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000000000000000000000000000000000000000000
                  0000000000000000000000000021F9040100004D002C00000000180018000007
                  B9804D82838485822A1E868A8B211D484A8B9182431C3A1B2546928A0A093435
                  40303C2F9A849C0B0807292E3B2B3FA44DA6A8050603040124A4B107B3B50102
                  319ABABCB60200C109A7BBB4C4C692C2CBBECD91CFBDC5C7C9C3D19A1514D8D0
                  D692DC11B2DFD28B411411120DD9E0914536EA0D100ED5E68B20F2F4130FDAA4
                  47EBF63D60C0E0DEA21E2DE639E047D0E0A22437582C1C28C3E1A21C4B44F8B0
                  A001438657834608C1C10485092220075D9871E243CA97A40201003B}
                TabOrder = 4
                OnClick = AdvGlowButton5Click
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
          object Panel3: TPanel
            Left = 2
            Top = 130
            Width = 676
            Height = 92
            Align = alBottom
            TabOrder = 2
            Visible = False
            object Label4: TLabel
              Left = 13
              Top = 8
              Width = 49
              Height = 13
              Caption = '&1. Produto'
            end
            object Label18: TLabel
              Left = 13
              Top = 39
              Width = 41
              Height = 13
              Caption = '&3. Indice'
              Visible = False
            end
            object Label2: TLabel
              Left = 340
              Top = 8
              Width = 64
              Height = 13
              Caption = '&2. Vr. Unit'#225'rio'
            end
            object Label3: TLabel
              Left = 428
              Top = 40
              Width = 91
              Height = 13
              Caption = '&3. Vr. Unit'#225'rio Frete'
              Visible = False
            end
            object Label6: TLabel
              Left = 15
              Top = 78
              Width = 65
              Height = 13
              Caption = '&4. Coeficiente'
              Visible = False
            end
            object Label7: TLabel
              Left = 16
              Top = 40
              Width = 45
              Height = 13
              Caption = '&4. Pedido'
              Visible = False
            end
            object Label8: TLabel
              Left = 423
              Top = 8
              Width = 68
              Height = 13
              Caption = '&3. Vr. Cota'#231#227'o'
            end
            object Label12: TLabel
              Left = 510
              Top = 8
              Width = 63
              Height = 13
              Caption = '&4. Valor Frete'
            end
            object Label17: TLabel
              Left = 595
              Top = 8
              Width = 72
              Height = 13
              Caption = '&5. Valor Frete 2'
            end
            object lcbProduto: TJvDBLookupCombo
              Left = 13
              Top = 23
              Width = 95
              Height = 23
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'IDPRD2'
              DataSource = dmTabelaPreco.dsCadastroItem
              FieldsDelimiter = '|'
              LookupField = 'IDPRD2'
              LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
              LookupSource = dmTabelaPreco.dsProduto
              TabOrder = 0
              OnEnter = lcbProdutoEnter
              OnMouseMove = lcbCodBemMouseMove
            end
            object lcbNomeProduto: TJvDBLookupCombo
              Left = 109
              Top = 23
              Width = 224
              Height = 23
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'IDPRD2'
              DataSource = dmTabelaPreco.dsCadastroItem
              FieldsDelimiter = '|'
              LookupField = 'IDPRD2'
              LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
              LookupDisplayIndex = 1
              LookupSource = dmTabelaPreco.dsProduto
              TabOrder = 1
              OnEnter = lcbNomeProdutoEnter
              OnMouseMove = lcbCodBemMouseMove
            end
            object lcbNomeIndice: TJvDBLookupCombo
              Left = 117
              Top = 54
              Width = 306
              Height = 23
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'CODINDICE'
              DataSource = dmTabelaPreco.dsCadastroItem
              FieldsDelimiter = '|'
              LookupField = 'CODINDICE'
              LookupDisplay = 'CODINDICE;DESCRICAO'
              LookupDisplayIndex = 1
              LookupSource = dmTabelaPreco.dsIndice
              TabOrder = 7
              Visible = False
              OnMouseMove = lcbCodBemMouseMove
            end
            object lcbIndice: TJvDBLookupCombo
              Left = 13
              Top = 54
              Width = 98
              Height = 23
              Hint = 'Transportadora'
              DropDownWidth = 500
              Color = clWhite
              DataField = 'CODINDICE'
              DataSource = dmTabelaPreco.dsCadastroItem
              FieldsDelimiter = '|'
              LookupField = 'CODINDICE'
              LookupDisplay = 'CODINDICE;DESCRICAO'
              LookupSource = dmTabelaPreco.dsIndice
              TabOrder = 4
              Visible = False
              OnMouseMove = lcbCodBemMouseMove
            end
            object dbVrUnit: TDBEdit
              Left = 338
              Top = 24
              Width = 79
              Height = 21
              DataField = 'UNITARIO'
              DataSource = dmTabelaPreco.dsCadastroItem
              TabOrder = 2
            end
            object dbVrFrete: TDBEdit
              Left = 427
              Top = 56
              Width = 99
              Height = 21
              DataField = 'VRUNITFRETE'
              DataSource = dmTabelaPreco.dsCadastroItem
              TabOrder = 8
              Visible = False
            end
            object dbCoeficiente: TDBEdit
              Left = 13
              Top = 94
              Width = 99
              Height = 21
              DataField = 'COEFICIENTE'
              DataSource = dmTabelaPreco.dsCadastroItem
              TabOrder = 9
              Visible = False
            end
            object DBEdit1: TDBEdit
              Left = 13
              Top = 53
              Width = 121
              Height = 21
              DataField = 'VROP1'
              DataSource = dmTabelaPreco.dsCadastroItem
              TabOrder = 10
              Visible = False
            end
            object DBEdit2: TDBEdit
              Left = 423
              Top = 24
              Width = 79
              Height = 21
              DataField = 'VROP2'
              DataSource = dmTabelaPreco.dsCadastroItem
              TabOrder = 3
            end
            object DBEdit3: TDBEdit
              Left = 508
              Top = 24
              Width = 79
              Height = 21
              DataField = 'VRFRETE'
              DataSource = dmTabelaPreco.dsCadastroItem
              TabOrder = 11
            end
            object DBEdit4: TDBEdit
              Left = 593
              Top = 24
              Width = 77
              Height = 21
              DataField = 'VRFRETE2'
              DataSource = dmTabelaPreco.dsCadastroItem
              TabOrder = 12
            end
            object cxButton1: TcxButton
              Left = 18
              Top = 57
              Width = 60
              Height = 26
              Caption = 'OK'
              TabOrder = 5
              OnClick = cxButton1Click
              OptionsImage.Glyph.Data = {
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
              SpeedButtonOptions.Flat = True
            end
            object cxButton2: TcxButton
              Left = 82
              Top = 57
              Width = 60
              Height = 27
              Caption = 'Sair'
              TabOrder = 6
              OnClick = cxButton2Click
              OptionsImage.Glyph.Data = {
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
                000000000000000000000000000001010A1107075F9E202099E00B0B6EB00101
                121D000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000D1403036FA61A1AA4E10505
                75AD000015200000000000000000000000000000000000000000000000000000
                000000000000000000000000060B090966AD4747D2FF3C3CF9FF3B3BDDFF0C0C
                7CCA010114210000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000C12030379B74242DDFF6464F8FF5959
                E1FF080883C40000111A00000000000000000000000000000000000000000000
                0000000000000000050807075EA55050CEFF3333FDFF0000F1FF1C1CF7FF3A3A
                DBFF0A0A7CC80101121E00000000000000000000000000000000000000000000
                000000000000000000000000090E010173B13838D8FF5050F7FF3F3FEFFF6565
                FCFF6060DEFF04047CBD00000F17000000000000000000000000000000000000
                000001010D160C0C64AE5757CDFF3636FDFF0000F4FF0000EFFF0000EBFF1818
                F3FF3030DDFF0C0C81CE01011625000000000000000000000000000000000000
                00000000000000001019030377B93030D9FF4343F3FF3838EAFF4141EEFF4444
                F1FF6E6EFCFF6B6BDFFF0B0B83C5000017230000000000000000000000000000
                00000A0A57995A5ACEFF3D3DFFFF0000F7FF0000F2FF0000EFFF0000EBFF0000
                E6FF1313F0FF2A2AE0FF0B0B81CD0101121F0000000000000000000000000000
                000000000A10040474B62B2BDBFF3A3AF1FF3030E5FF3A3AEAFF4242EEFF4949
                F1FF4C4CF5FF7A7AFFFF7373E1FF080876B00000000000000000000000000000
                0000222285DC6565F4FF0000FFFF0000F6FF0000F2FF0000EFFF0000EBFF0000
                E8FF0000E3FF0E0EEDFF2121DCFF09097DC90101121E00000000000000000000
                0C13040470B42121D6FF2F2FEEFF2828E2FF3232E6FF3A3AEAFF4242EEFF4949
                F1FF5050F5FF5555FCFF9595FFFF2828A7E50000000000000000000000000000
                00000A0A51905757C6FF4444FFFF0000F9FF0000F2FF0000EFFF0000EBFF0000
                E8FF0000E4FF0000DEFF0C0CE9FF1919DAFF09097ECA0101111C0000080E0505
                6EB31818D4FF2424EBFF2121DDFF2A2AE3FF3232E7FF3A3AEAFF4242EEFF4949
                F1FF4D4DF6FF8080FFFF6D6DDCFF06066FA60000000000000000000000000000
                00000101070C0A0A569D5353C2FF3E3EFDFF0000F4FF0000EEFF0000EBFF0000
                E8FF0000E4FF0000E0FF0000DAFF0808E6FF1010DCFF080884D207077AC91010
                D6FF1919E9FF1A1ADAFF2323E0FF2A2AE3FF3232E7FF3A3AEAFF4141EEFF4545
                F1FF7272FDFF6161D8FF040477B6000010180000000000000000000000000000
                000000000000000004080808539A4D4DC5FF3838FDFF0000F1FF0000EBFF0000
                E8FF0000E4FF0000E0FF0000DCFF0000D6FF0404E2FF0808DAFF0909D6FF0E0E
                E5FF1111D6FF1A1ADCFF2323E0FF2A2AE3FF3232E7FF3A3AEAFF3E3EEEFF6868
                FBFF5A5AD9FF030374B400000C12000000000000000000000000000000000000
                00000000000000000000000002040A0A58A14A4AC9FF3333FBFF0000ECFF0000
                E7FF0000E4FF0000E0FF0000DCFF0000D9FF0000D2FF0000DFFF0303E1FF0B0B
                D2FF1212D8FF1A1ADBFF2323E0FF2A2AE3FF3131E7FF3636EAFF5D5DF9FF5757
                DCFF040474B600000A1000000000000000000000000000000000000000000000
                00000000000000000000000000000101080E0B0B59A24141C4FF2C2CF6FF0000
                E8FF0000E4FF0000E0FF0000DCFF0000D8FF0000D5FF0000CFFF0303CEFF0B0B
                D4FF1212D8FF1A1ADBFF2323E0FF2A2AE3FF2F2FE6FF5252F6FF4A4AD7FF0404
                76B9000010190000000000000000000000000000000000000000000000000000
                000000000000000000000000000000000000000003050909539A3939C3FF2626
                F6FF0000E5FF0000DFFF0000DCFF0000D7FF0000D4FF0000CEFF0000CEFF0808
                D3FF1111D8FF1A1ADBFF2323DFFF2828E2FF4747F3FF4141D5FF02026EB10000
                090E000000000000000000000000000000000000000000000000000000000000
                00000000000000000000000000000000000000000000000004070B0B579E3535
                C9FF1F1FF3FF0000E0FF0000DBFF0000D7FF0707D6FF0B0BD4FF0C0CD3FF0D0D
                D5FF0F0FD7FF1818DBFF2121DEFF3B3BF0FF3B3BD7FF04046EB400000B120000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000003060C0C
                64B82F2FC7FF1313ECFF1919E5FF5656F5FF6060F7FF6464F8FF6565F8FF6060
                F7FF5A5AF4FF3333E5FF2929EAFF3434D6FF06067ACA0000070B000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000010109101010
                6CC22A2ACDFF1818EDFF5B5BF6FF8989FFFF8383FFFF8282FFFF8282FFFF8383
                FFFF8686FFFF6D6DF8FF3535EDFF3131D9FF0B0B82D100000F19000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000001010912111164B73434
                D1FF1B1BF3FF5E5EF5FF9191FFFF8989FFFF8989FFFF8A8AFFFF8A8AFFFF8989
                FFFF8989FFFF8F8FFFFF7474F7FF3F3FF1FF3D3DDDFF0A0A7DCA010114210000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000101070E10105EB13939CBFF2020
                F7FF6464F6FF9E9EFFFF9494FFFF9393FFFF9494FFFF9A9AFFFF9C9CFFFF9494
                FFFF9393FFFF9393FFFF9B9BFFFF7D7DF8FF4B4BF4FF4545DBFF09097BC80000
                121E000000000000000000000000000000000000000000000000000000000000
                000000000000000000000000000002020D19141463B94242CCFF2828F8FF6E6E
                F9FFA8A8FFFFA0A0FFFF9F9FFFFFA0A0FFFFAAAAFFFF6C6CEFFF6161EBFFA8A8
                FFFFA0A0FFFF9F9FFFFF9E9EFFFFA5A5FFFF8888F9FF5454F6FF5050DCFF0D0D
                80CE000016250000000000000000000000000000000000000000000000000000
                0000000000000000000001010810151560B64B4BD1FF2929FCFF7474F9FFB7B7
                FFFFAAAAFFFFA9A9FFFFAAAAFFFFB9B9FFFF7A7AF0FF0606E3FF0101E3FF6B6B
                ECFFB7B7FFFFACACFFFFA9A9FFFFAAAAFFFFB2B2FFFF9191FAFF5F5FFAFF5D5D
                E0FF0E0E80CD0000131F00000000000000000000000000000000000000000000
                0000000000000202091313135BB45151CBFF2D2DFFFF7878FBFFC1C1FFFFB6B6
                FFFFB4B4FFFFB5B5FFFFC1C1FFFF8080F1FF0A0AE8FF0707CBFF0A0AC5FF0A0A
                E7FF7373EEFFC0C0FFFFB5B5FFFFB4B4FFFFB5B5FFFFBCBCFFFF9B9BFBFF6A6A
                FDFF6262DEFF0A0A7CC90000121E000000000000000000000000000000000000
                000002020912151559B35858C7FF3333FEFF8080FBFFCCCCFFFFBFBFFFFFBFBF
                FFFFC0C0FFFFD0D0FFFF8A8AF4FF0D0DECFF0D0DD0FF0F0F6DC30E0E65B91010
                C8FF1414ECFF8181F1FFCECEFFFFC1C1FFFFBFBFFFFFBFBFFFFFC7C7FFFFA4A4
                FCFF7474FEFF6A6ADBFF0B0B7CC9010114210000000000000000000000000000
                00001414509D5B5BC7FF4545FFFF8989FEFFD9D9FFFFCCCCFFFFCACAFFFFCACA
                FFFFDADAFFFF8F8FF4FF1616EDFF1414CAFF101064B601010A12010104070B0B
                579E1616C2FF2424ECFF8888F1FFD6D6FFFFCCCCFFFFCACAFFFFCBCBFFFFD3D3
                FFFFAFAFFEFF8888FFFF7474DDFF0C0C6FB10000000000000000000000000000
                00002B2B77DB5959F2FF4949FFFFEAEAFFFFD8D8FFFFD5D5FFFFD7D7FFFFE6E6
                FFFF9494F6FF1616F2FF1D1DCBFF111160B401010A1200000000000000000101
                04080B0B549A2020C4FF2B2BF1FF8F8FF4FFE1E1FFFFD7D7FFFFD5D5FFFFD6D6
                FFFFE4E4FFFF9696FFFF8F8FFEFF2E2E9CE50000000000000000000000000000
                00000F0F42865858B8FF4747FFFF7B7BFFFFF2F2FFFFE3E3FFFFF2F2FFFF9C9C
                F7FF1B1BF5FF2424CFFF131361B6010108100000000000000000000000000000
                0000000002040B0B58A12727C8FF3636F3FF9B9BF5FFEEEEFFFFE2E2FFFFEDED
                FFFFB0B0FEFF8484FFFF6767D1FF07075F9E0000000000000000000000000000
                00000101050B101047965353B5FF3A3AFBFF8282FCFFFFFFFFFFA4A4F9FF2020
                F6FF2D2DCAFF141461B902020D19000000000000000000000000000000000000
                0000000000000101080E0B0B59A22D2DC4FF4545F4FFA8A8F8FFFDFDFFFFB6B6
                FCFF7575FDFF5C5CCDFF070766AE01010D160000000000000000000000000000
                000000000000000001020E0E428E4B4BB6FF3B3BFDFF5757FBFF3232FBFF3333
                C6FF13135AB10101070E00000000000000000000000000000000000000000000
                00000000000000000000000003050808539A3232C3FF5757F9FF8888FAFF7272
                FEFF5454CCFF05055EA500000508000000000000000000000000000000000000
                0000000000000000000000000102101047954747B9FF3838EDFF3A3AC7FF1515
                5AB4020209120000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000004070A0A579E3E3EC7FF5A5AEFFF5050
                CDFF0A0A63AD0000060B00000000000000000000000000000000000000000000
                00000000000000000000000000000101050A0F0F4286252575D61313509C0202
                0810000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000101060B0A0A5190191988DF0A0A
                5A9F01010A110000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000000000000000
                0000000000000000000000000000000000000000000000000000}
              SpeedButtonOptions.Flat = True
            end
          end
        end
        object lcbCliente: TJvDBLookupCombo
          Left = 7
          Top = 26
          Width = 98
          Height = 23
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clWhite
          DataField = 'CODCFO'
          DataSource = dmTabelaPreco.dsCadastro
          FieldsDelimiter = '|'
          LookupField = 'CODCFO'
          LookupDisplay = 'CODCFO;NOME'
          LookupSource = dmTabelaPreco.dsCliente
          TabOrder = 2
          OnChange = lcbClienteChange
          OnEnter = lcbClienteEnter
          OnMouseMove = lcbCodBemMouseMove
        end
        object lcbNomeCliente: TJvDBLookupCombo
          Left = 111
          Top = 26
          Width = 427
          Height = 23
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clWhite
          DataField = 'CODCFO'
          DataSource = dmTabelaPreco.dsCadastro
          FieldsDelimiter = '|'
          LookupField = 'CODCFO'
          LookupDisplay = 'CODCFO;NOME'
          LookupDisplayIndex = 1
          LookupSource = dmTabelaPreco.dsCliente
          TabOrder = 3
          OnChange = lcbNomeClienteChange
          OnEnter = lcbNomeClienteEnter
          OnMouseMove = lcbCodBemMouseMove
        end
        object dbPercentual: TDBEdit
          Left = 544
          Top = 26
          Width = 120
          Height = 21
          DataField = 'PERCENTUALCLIENTE'
          DataSource = dmTabelaPreco.dsCadastro
          TabOrder = 4
        end
        object lcbFCXA: TJvDBLookupCombo
          Left = 7
          Top = 74
          Width = 89
          Height = 23
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clWhite
          DataField = 'CODCXAGERENCIAL'
          DataSource = dmTabelaPreco.dsCadastro
          FieldsDelimiter = '|'
          LookupField = 'CODCXA'
          LookupDisplay = 'CODCXA'
          LookupSource = dmTabelaPreco.dsFCXA
          TabOrder = 5
          OnEnter = lcbFCXAEnter
        end
        object lcbFCXA2: TJvDBLookupCombo
          Left = 100
          Top = 73
          Width = 234
          Height = 23
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clWhite
          DataField = 'CODCXAGERENCIAL'
          DataSource = dmTabelaPreco.dsCadastro
          FieldsDelimiter = '|'
          LookupField = 'CODCXA'
          LookupDisplay = 'DESCRICAO'
          LookupDisplayIndex = 1
          LookupSource = dmTabelaPreco.dsFCXA
          TabOrder = 6
          OnEnter = lcbFCXA2Enter
        end
        object lcbGCCUSTO: TJvDBLookupCombo
          Left = 339
          Top = 73
          Width = 89
          Height = 23
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clWhite
          DataField = 'CODCCUSTOGERENCIAL'
          DataSource = dmTabelaPreco.dsCadastro
          FieldsDelimiter = '|'
          LookupField = 'CODCCUSTO'
          LookupDisplay = 'CODCCUSTO'
          LookupSource = dmTabelaPreco.dsGCCUSTO
          TabOrder = 7
          OnEnter = lcbGCCUSTOEnter
        end
        object lcbGCCUSTO2: TJvDBLookupCombo
          Left = 432
          Top = 72
          Width = 234
          Height = 23
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clWhite
          DataField = 'CODCCUSTOGERENCIAL'
          DataSource = dmTabelaPreco.dsCadastro
          FieldsDelimiter = '|'
          LookupField = 'CODCCUSTO'
          LookupDisplay = 'NOME'
          LookupDisplayIndex = 1
          LookupSource = dmTabelaPreco.dsGCCUSTO
          TabOrder = 8
          OnEnter = lcbGCCUSTO2Enter
        end
        object lcbTCPG: TJvDBLookupCombo
          Left = 7
          Top = 122
          Width = 89
          Height = 23
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clWhite
          DataField = 'CODCPG'
          DataSource = dmTabelaPreco.dsCadastro
          FieldsDelimiter = '|'
          LookupField = 'CODCPG'
          LookupDisplay = 'CODCPG'
          LookupSource = dmTabelaPreco.dsTCPG
          TabOrder = 9
          OnEnter = lcbTCPGEnter
        end
        object lcbTCPG2: TJvDBLookupCombo
          Left = 100
          Top = 121
          Width = 229
          Height = 23
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clWhite
          DataField = 'CODCPG'
          DataSource = dmTabelaPreco.dsCadastro
          FieldsDelimiter = '|'
          LookupField = 'CODCPG'
          LookupDisplay = 'NOME'
          LookupDisplayIndex = 1
          LookupSource = dmTabelaPreco.dsTCPG
          TabOrder = 10
          OnEnter = lcbTCPG2Enter
        end
        object JvDBLookupCombo1: TJvDBLookupCombo
          Left = 339
          Top = 121
          Width = 89
          Height = 23
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clWhite
          DataField = 'CODCCUSTOGERENCIALCOMPRA'
          DataSource = dmTabelaPreco.dsCadastro
          FieldsDelimiter = '|'
          LookupField = 'CODCCUSTO'
          LookupDisplay = 'CODCCUSTO'
          LookupSource = dmTabelaPreco.dsGCCUSTO
          TabOrder = 11
          OnEnter = lcbGCCUSTOEnter
        end
        object JvDBLookupCombo2: TJvDBLookupCombo
          Left = 432
          Top = 120
          Width = 234
          Height = 23
          Hint = 'Transportadora'
          DropDownWidth = 500
          Color = clWhite
          DataField = 'CODCCUSTOGERENCIALCOMPRA'
          DataSource = dmTabelaPreco.dsCadastro
          FieldsDelimiter = '|'
          LookupField = 'CODCCUSTO'
          LookupDisplay = 'NOME'
          LookupDisplayIndex = 1
          LookupSource = dmTabelaPreco.dsGCCUSTO
          TabOrder = 12
          OnEnter = lcbGCCUSTO2Enter
        end
      end
    end
  end
  object Panel2: TAdvDockPanel
    Left = 0
    Top = 466
    Width = 692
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
