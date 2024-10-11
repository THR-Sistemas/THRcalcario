object fSelecionaRelatorios: TfSelecionaRelatorios
  Left = 445
  Top = 341
  Width = 417
  Height = 366
  Caption = ' [00017] - Sele'#231#227'o de Relat'#243'rio para Impress'#227'o'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 409
    Height = 298
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    object Label5: TLabel
      Left = 10
      Top = 179
      Width = 67
      Height = 13
      Caption = 'Produto Inicial'
    end
    object Label6: TLabel
      Left = 10
      Top = 219
      Width = 62
      Height = 13
      Caption = 'Produto Final'
    end
    object Panel3: TPanel
      Left = 2
      Top = 2
      Width = 405
      Height = 63
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object Label1: TLabel
        Left = 8
        Top = 8
        Width = 42
        Height = 13
        Caption = 'Relat'#243'rio'
      end
      object lcbRelatorio: TJvDBLookupCombo
        Left = 8
        Top = 24
        Width = 393
        Height = 21
        LookupField = 'ITEM_ID'
        LookupDisplay = 'ITEM_NAME'
        LookupSource = dsRelatorio
        TabOrder = 0
        OnChange = lcbRelatorioChange
      end
    end
    object Panel4: TPanel
      Left = 2
      Top = 65
      Width = 405
      Height = 57
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object Label2: TLabel
        Left = 8
        Top = 8
        Width = 53
        Height = 13
        Caption = 'Data Inicial'
      end
      object Label3: TLabel
        Left = 176
        Top = 8
        Width = 48
        Height = 13
        Caption = 'Data Final'
      end
      object edDataIni: TJvDateEdit
        Left = 8
        Top = 24
        Width = 121
        Height = 21
        TabOrder = 0
      end
      object edDataFim: TJvDateEdit
        Left = 160
        Top = 24
        Width = 121
        Height = 21
        TabOrder = 1
      end
    end
    object Panel5: TPanel
      Left = 2
      Top = 122
      Width = 405
      Height = 55
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 2
      object Label4: TLabel
        Left = 8
        Top = 8
        Width = 32
        Height = 13
        Caption = 'Cliente'
      end
      object lcbNomeClie: TJvDBLookupCombo
        Left = 112
        Top = 24
        Width = 289
        Height = 21
        EmptyValue = 'Todos'
        LookupField = 'CODCFO'
        LookupDisplay = 'CODCFO;NOME'
        LookupDisplayIndex = 1
        LookupSource = dsClientes
        TabOrder = 0
        OnChange = lcbNomeClieChange
        OnEnter = lcbNomeClieEnter
      end
      object lcbCodClie: TJvDBLookupCombo
        Left = 9
        Top = 24
        Width = 101
        Height = 21
        EmptyValue = 'Todos'
        LookupField = 'CODCFO'
        LookupDisplay = 'CODCFO;NOME'
        LookupSource = dsClientes
        TabOrder = 1
        OnChange = lcbCodClieChange
        OnEnter = lcbCodClieEnter
      end
    end
    object lcbCodProdIni: TJvDBLookupCombo
      Left = 11
      Top = 195
      Width = 101
      Height = 21
      EmptyValue = 'Todos'
      LookupField = 'CODIGOPRD'
      LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
      LookupSource = dsProd
      TabOrder = 3
      OnChange = lcbCodProdIniChange
      OnEnter = lcbCodProdIniEnter
    end
    object lcbNomeProdIni: TJvDBLookupCombo
      Left = 114
      Top = 195
      Width = 289
      Height = 21
      EmptyValue = 'Todos'
      LookupField = 'CODIGOPRD'
      LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
      LookupDisplayIndex = 1
      LookupSource = dsProd
      TabOrder = 4
      OnChange = lcbNomeProdIniChange
      OnEnter = lcbNomeProdIniEnter
    end
    object lcbCodProdFim: TJvDBLookupCombo
      Left = 11
      Top = 235
      Width = 101
      Height = 21
      EmptyValue = 'Todos'
      LookupField = 'CODIGOPRD'
      LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
      LookupSource = dsProd
      TabOrder = 5
      OnChange = lcbCodProdFimChange
      OnEnter = lcbCodProdFimEnter
    end
    object lcbNomeProdFim: TJvDBLookupCombo
      Left = 112
      Top = 235
      Width = 289
      Height = 21
      EmptyValue = 'Todos'
      LookupField = 'CODIGOPRD'
      LookupDisplay = 'CODIGOPRD;NOMEFANTASIA'
      LookupDisplayIndex = 1
      LookupSource = dsProd
      TabOrder = 6
      OnChange = lcbNomeProdFimChange
      OnEnter = lcbNomeProdFimEnter
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 298
    Width = 409
    Height = 34
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    object btOK: TBitBtn
      Left = 4
      Top = 4
      Width = 75
      Height = 25
      Caption = '&OK'
      TabOrder = 0
      OnClick = btOKClick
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
    object btSair: TBitBtn
      Left = 84
      Top = 4
      Width = 75
      Height = 25
      Caption = '&Sair'
      TabOrder = 1
      OnClick = btSairClick
      Glyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        08000000000000010000120B0000120B00000001000008000000000000006699
        CC007F7F7F00FFFFFF0000FFFF00BFBFBF0066CCCC00FFFFFF00000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000020700000002
        0702070207020702070205000001000502050205020502050207000001010004
        0303000000000000000000010101000303040007070707070707000101010003
        0303000707070707070700010001000403030007000007070707000100000003
        0304000006000707070700010001000303030006060000000000000101010004
        0300060606060606060000010101000300060606060606060600000101010003
        0300060606060606060000010100000303040006060000000000000100000304
        0303000006000707070700000000030303030007000007070707000003030403
        0304000707070707070700000000000000000007070707070707}
    end
  end
  object dsRelatorio: TDataSource
    DataSet = qRelatorio
    Left = 32
    Top = 16
  end
  object qRelatorio: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT FOLDER_ID, ITEM_NAME, ITEM_ID'
      'FROM CRMITEM'
      'ORDER BY ITEM_NAME')
    Left = 64
    Top = 16
    object qRelatorioFOLDER_ID: TIntegerField
      FieldName = 'FOLDER_ID'
      Origin = 'BD.RCITEM.FOLDER_ID'
    end
    object qRelatorioITEM_NAME: TStringField
      FieldName = 'ITEM_NAME'
      Origin = 'BD.RCITEM.ITEM_NAME'
      FixedChar = True
      Size = 60
    end
    object qRelatorioITEM_ID: TAutoIncField
      FieldName = 'ITEM_ID'
      Origin = 'BD.RCITEM.ITEM_ID'
    end
  end
  object qClientes: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCFO, NOME, NOMEFANTASIA'
      ''
      'FROM FCFO '
      'WHERE ( CODCOLIGADA = :CODCOLIGADA OR CODCOLIGADA = 0 )'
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
    Left = 328
    Top = 64
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qClientesCODCFO: TStringField
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qClientesNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qClientesNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
  end
  object dsClientes: TDataSource
    DataSet = qClientes
    Left = 296
    Top = 64
  end
  object qProd: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODIGOPRD, NOMEFANTASIA'
      ''
      'FROM TPRD '
      'WHERE ( CODCOLIGADA = :CODCOLIGADA )'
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
    Left = 328
    Top = 104
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qProdCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      Origin = 'BD.TPRD.CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qProdNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.TPRD.NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
  end
  object dsProd: TDataSource
    DataSet = qProd
    Left = 296
    Top = 104
  end
end
