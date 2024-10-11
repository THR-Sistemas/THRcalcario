object fVisaoGerencial: TfVisaoGerencial
  Left = 159
  Top = 170
  Width = 1088
  Height = 425
  Caption = '[F00041] - Vis'#227'o Gerencial'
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
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 14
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
      Width = 1034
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
      object AdvToolBarContainer1: TAdvToolBarContainer
        Left = 51
        Top = 2
        Width = 784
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
        object Label1: TLabel
          Left = 454
          Top = 11
          Width = 32
          Height = 14
          Caption = 'Nome'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label2: TLabel
          Left = 193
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
          Left = 687
          Top = 23
          Width = 83
          Height = 24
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
          TabOrder = 4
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
        object edtCliente: TEdit
          Left = 454
          Top = 25
          Width = 224
          Height = 22
          Hint = 'Nome Cliente'
          CharCase = ecUpperCase
          ParentShowHint = False
          ShowHint = True
          TabOrder = 3
          OnKeyDown = edtClienteKeyDown
        end
        object lcbFilial: TJvDBLookupCombo
          Left = 193
          Top = 25
          Width = 250
          Height = 22
          Hint = 'Filial'
          LookupField = 'CODFILIAL'
          LookupDisplay = 'NOMEFANTASIA'
          LookupSource = dmGerencial.dsFilial
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
        end
      end
      object AdvToolBarContainer2: TAdvToolBarContainer
        Left = 835
        Top = 2
        Width = 185
        Height = 61
        Color.Color = clWhite
        Color.ColorTo = clBtnFace
        Color.Direction = gdHorizontal
        LineColor = clSilver
        Line3D = True
        object btRelatorio: TAdvGlowButton
          Left = 11
          Top = 23
          Width = 77
          Height = 24
          Caption = 'Relat'#243'rio'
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
            FFFFFFFFFFFFFFFFFFFFFFFF9A9A9A9999999898989797979696969595959494
            94949494939393929292919191919191FFFFFFFFFFFFFFFFFFFFFFFF9C9C9CDD
            DDDDDBDBDBD9D9D9D8D8D8D6D6D6D4D4D4D2D2D2D1D1D1CFCFCFCDCDCD919191
            FFFFFFFFFFFFFFFFFF6969697D7D7DC8C8C8C6C6C6C5C5C5C3C3C3C2C2C2C0C0
            C0BFBFBFBDBDBDBCBCBCBBBBBB777777656565FFFFFF6A6A6AA0A0A07E7E7E7D
            7D7D7C7C7C7C7C7C7C7C7C7B7B7B7A7A7A7A7A7A797979787878787878787878
            9393936565656A6A6AA1A1A1A1A1A19F9F9F9F9F9F9D9D9D9C9C9C9B9B9B9A9A
            9A9999999898989797979696969595959494946565656B6B6BB8B8B8B6B6B6B5
            B5B5B4B4B4B2B2B2B1B1B1AFAFAFAEAEAEADADADABABABAAAAAAA9A9A9A8A8A8
            A6A6A66565656C6C6CD6D6D6D4D4D4D2D2D2D1D1D1CFCFCFCDCDCDCCCCCCCACA
            CAC8C8C8C6C6C67B7B7BC3C3C37A7A7AC0C0C06666666C6C6CD8D8D8D7D7D7D5
            D5D5D3D3D3D2D2D2D0D0D0CECECECDCDCDCBCBCBC9C9C9C7C7C7C6C6C6C4C4C4
            C2C2C26767676C6C6CDADADA8383838282828181818181818181818080807F7F
            7F7F7F7F7E7E7E7D7D7D7C7C7C7C7C7CC5C5C5676767FFFFFF6C6C6CBDBDBDA7
            A7A7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9E9E9EAFAFAF
            686868FFFFFFFFFFFFFFFFFFBFBFBFA8A8A8FFFFFFF5F5F5F2F2F2F0F0F0EFEF
            EFEDEDEDEBEBEBFFFFFF9F9F9FB2B2B2FFFFFFFFFFFFFFFFFFFFFFFFC0C0C0AA
            AAAAFFFFFFF7F7F7F5F5F5F3F3F3F2F2F2F0F0F0EEEEEEFFFFFFA1A1A1B4B4B4
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFABABABFFFFFFF9F9F9F7F7F7F6F6F6F5F5
            F5F2F2F2F0F0F0FFFFFFA3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAC
            ACACFFFFFFFCFCFCFAFAFAF9F9F9F7F7F7F5F5F5F3F3F3FFFFFFA4A4A4FFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFADADADACACACABABABABABABABABABA9A9
            A9A8A8A8A8A8A8A7A7A7A6A6A6FFFFFFFFFFFFFFFFFF}
          TabOrder = 0
          OnClick = btRelatorioClick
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
          Left = 96
          Top = 23
          Width = 77
          Height = 24
          Caption = 'Resumo'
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
            FFFFFFFFFFFFFFFFFFFFFFFF9A9A9A9999999898989797979696969595959494
            94949494939393929292919191919191FFFFFFFFFFFFFFFFFFFFFFFF9C9C9CDD
            DDDDDBDBDBD9D9D9D8D8D8D6D6D6D4D4D4D2D2D2D1D1D1CFCFCFCDCDCD919191
            FFFFFFFFFFFFFFFFFF6969697D7D7DC8C8C8C6C6C6C5C5C5C3C3C3C2C2C2C0C0
            C0BFBFBFBDBDBDBCBCBCBBBBBB777777656565FFFFFF6A6A6AA0A0A07E7E7E7D
            7D7D7C7C7C7C7C7C7C7C7C7B7B7B7A7A7A7A7A7A797979787878787878787878
            9393936565656A6A6AA1A1A1A1A1A19F9F9F9F9F9F9D9D9D9C9C9C9B9B9B9A9A
            9A9999999898989797979696969595959494946565656B6B6BB8B8B8B6B6B6B5
            B5B5B4B4B4B2B2B2B1B1B1AFAFAFAEAEAEADADADABABABAAAAAAA9A9A9A8A8A8
            A6A6A66565656C6C6CD6D6D6D4D4D4D2D2D2D1D1D1CFCFCFCDCDCDCCCCCCCACA
            CAC8C8C8C6C6C67B7B7BC3C3C37A7A7AC0C0C06666666C6C6CD8D8D8D7D7D7D5
            D5D5D3D3D3D2D2D2D0D0D0CECECECDCDCDCBCBCBC9C9C9C7C7C7C6C6C6C4C4C4
            C2C2C26767676C6C6CDADADA8383838282828181818181818181818080807F7F
            7F7F7F7F7E7E7E7D7D7D7C7C7C7C7C7CC5C5C5676767FFFFFF6C6C6CBDBDBDA7
            A7A7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9E9E9EAFAFAF
            686868FFFFFFFFFFFFFFFFFFBFBFBFA8A8A8FFFFFFF5F5F5F2F2F2F0F0F0EFEF
            EFEDEDEDEBEBEBFFFFFF9F9F9FB2B2B2FFFFFFFFFFFFFFFFFFFFFFFFC0C0C0AA
            AAAAFFFFFFF7F7F7F5F5F5F3F3F3F2F2F2F0F0F0EEEEEEFFFFFFA1A1A1B4B4B4
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFABABABFFFFFFF9F9F9F7F7F7F6F6F6F5F5
            F5F2F2F2F0F0F0FFFFFFA3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAC
            ACACFFFFFFFCFCFCFAFAFAF9F9F9F7F7F7F5F5F5F3F3F3FFFFFFA4A4A4FFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFADADADACACACABABABABABABABABABA9A9
            A9A8A8A8A8A8A8A7A7A7A6A6A6FFFFFFFFFFFFFFFFFF}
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
      object AdvToolBarContainer3: TAdvToolBarContainer
        Left = 2
        Top = 2
        Width = 49
        Height = 61
        Color.Color = clWhite
        Color.ColorTo = clBtnFace
        Color.Direction = gdHorizontal
        LineColor = clSilver
        Line3D = True
        object sbAlteraColuna: TAdvToolBarButton
          Left = 9
          Top = 18
          Width = 31
          Height = 31
          Hint = 'Altera Colunas'
          AutoSize = False
          Appearance.CaptionFont.Charset = DEFAULT_CHARSET
          Appearance.CaptionFont.Color = clWindowText
          Appearance.CaptionFont.Height = -11
          Appearance.CaptionFont.Name = 'Segoe UI'
          Appearance.CaptionFont.Style = []
          Caption = 'Acesso - Altera Colunas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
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
          GlyphDisabled.Data = {
            A2070000424DA207000000000000360000002800000019000000190000000100
            1800000000006C07000000000000000000000000000000000000C0C0C0C0C0C0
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
            C0C0606060606060606060606060606060606060606060606060606060606060
            606060606060606060606060606060C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C000C0C0C0C0C0C0C0C0C0C0C0C0606060DFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
            DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF606060C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0606060DFDFDF
            DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF8A8A8A8A8A8A8A8A8A8A8A8ADFDF
            DFDFDFDF606060C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0
            C0C0C0C0C0C0606060DFDFDFDFDFDF8A8A8ADFDFDFDFDFDF8A8A8A8A8A8ADFDF
            DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF606060C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0606060DFDFDFDFDFDF8A8A8A8A8A
            8A8A8A8ADFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF606060C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C06060
            60DFDFDFDFDFDF8A8A8A8A8A8A8A8A8ADFDFDFDFDFDF8A8A8A8A8A8A8A8A8A8A
            8A8ADFDFDFDFDFDF606060C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0
            C0C0C0C0C0C0C0C0C0C0606060DFDFDFDFDFDF8A8A8A8A8A8A8A8A8A8A8A8ADF
            DFDFDFDFDF8A8A8A8A8A8A8A8A8ADFDFDFDFDFDF606060C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0606060DFDFDFDFDFDFDF
            DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF8A8A8A8A8A8A8A8A8ADFDFDFDFDFDF
            606060C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0
            C0C0606060DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF8A8A8A8A8A8ADFDFDF
            DFDFDF8A8A8ADFDFDFDFDFDF606060C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0
            C000C0C0C0C0C0C0C0C0C0C0C0C0606060DFDFDFDFDFDF8A8A8A8A8A8A8A8A8A
            8A8A8ADFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF606060C0C0C0C0C0
            C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0606060DFDFDF
            DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
            DFDFDFDF606060C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0
            C0C0C0C0C0C06060606060606060606060606060606060606060606060606060
            60606060606060606060606060606060606060C0C0C0C0C0C0C0C0C0C0C0C0C0
            C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C0606060DFDFDFDFDFDFDFDFDFDFDF
            DF606060DFDFDFDFDFDFDFDFDF606060DFDFDFDFDFDFDFDFDFDFDFDF606060C0
            C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C06060
            60DFDFDFDFDFDFDFDFDFDFDFDF606060DFDFDFDFDFDFDFDFDF606060DFDFDFDF
            DFDFDFDFDFDFDFDF606060C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0
            C0C0C0C0C0C0C0C0C0C0606060DFDFDFDFDFDFDFDFDFDFDFDF606060DFDFDFDF
            DFDFDFDFDF606060DFDFDFDFDFDFDFDFDFDFDFDF606060C0C0C0C0C0C0C0C0C0
            C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0C0C060606060606060606060
            6060606060606060606060606060606060606060606060606060606060606060
            606060C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C000C0C0C0C0C0C0C0C0C0C0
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
          ParentFont = False
          Position = daTop
          Version = '3.1.9.0'
          OnClick = sbAlteraColunaClick
        end
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 369
    Width = 1080
    Height = 22
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    object lbTotalCliente: TLabel
      Left = 7
      Top = 4
      Width = 258
      Height = 14
      AutoSize = False
      Caption = '0 Cliente(s) listado(s)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 4934475
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 80
    Width = 1080
    Height = 289
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object pgcPrincipal: TPageControl
      Left = 0
      Top = 0
      Width = 1080
      Height = 289
      ActivePage = TabSheet1
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnChange = pgcPrincipalChange
      object TabSheet1: TTabSheet
        Caption = 'Vendas / Compras / Frete '#224' Receber'
        object dbgGerencial: TJvDBGrid
          Tag = 19
          Left = 0
          Top = 0
          Width = 1072
          Height = 260
          Align = alClient
          DataSource = dmGerencial.dsVisaoResumo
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
          OnDblClick = dbgGerencialDblClick
          OnTitleClick = dbgGerencialTitleClick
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
              FieldName = 'CODCFO'
              Width = 89
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NOME'
              Width = 349
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'QTDEPESAGEM'
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'VALORPESAGEM'
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'QTDECOMNOTA'
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'VALORCOMNOTA'
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'QTDEPESAGEM_COMPRA'
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'VALORPESAGEM_COMPRA'
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'QTDEFRETE'
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'VALORFRETE'
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'QTDEDIFERENCA'
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'VALORDIFERENCA'
              Width = 110
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'PORC_PESAGEM'
              Width = 88
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'PORC_VALOR'
              Width = 80
              Visible = True
            end>
        end
      end
      object TabSheet2: TTabSheet
        Caption = 'Frete '#224' Pagar'
        ImageIndex = 1
        object JvDBGrid1: TJvDBGrid
          Tag = 19
          Left = 0
          Top = 0
          Width = 1072
          Height = 260
          Align = alClient
          DataSource = dmGerencial.dsVisaoResumoFrete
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
          OnDblClick = JvDBGrid1DblClick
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
              FieldName = 'CODCFO_TRA'
              Width = 95
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TRANSPORTADORA'
              Width = 531
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'QTDE'
              Width = 87
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'VALOR'
              Width = 109
              Visible = True
            end>
        end
      end
    end
  end
end
