object fVizualizaFiltro: TfVizualizaFiltro
  Left = 205
  Top = 184
  Width = 602
  Height = 282
  Caption = ' [00014] -  Visualiza'#231#227'o do Filtro'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 209
    Width = 586
    Height = 35
    Align = alBottom
    TabOrder = 0
    object btnFechar: TButton
      Left = 8
      Top = 5
      Width = 75
      Height = 25
      Caption = '&Fechar'
      TabOrder = 0
      OnClick = btnFecharClick
    end
  end
  object m: TMemo
    Left = 0
    Top = 0
    Width = 586
    Height = 209
    Align = alClient
    Lines.Strings = (
      'm')
    ReadOnly = True
    TabOrder = 1
  end
end
