object dmDePara: TdmDePara
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 444
  Top = 339
  Height = 273
  Width = 354
  object qVisao: TQuery
    AfterOpen = qVisaoAfterOpen
    AfterScroll = qVisaoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'select A.*, B.NOME, B.NOMEFANTASIA'
      'from CRMCLIENTEDEPARAPRODUTO A, FCFO B'
      'WHERE A.CODCFO = B.CODCFO'
      'AND A.CODCOLCFO = B.CODCOLIGADA')
    Left = 48
    Top = 8
    object qVisaoCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCLIENTEDEPARAPRODUTO.CODCOLIGADA'
    end
    object qVisaoIDCLIENTEDEPARA: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDCLIENTEDEPARA'
      Origin = 'BD.CRMCLIENTEDEPARAPRODUTO.IDCLIENTEDEPARA'
    end
    object qVisaoCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CODCFO'
      Origin = 'BD.CRMCLIENTEDEPARAPRODUTO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qVisaoCODCOLCFO: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada Cliente'
      FieldName = 'CODCOLCFO'
      Origin = 'BD.CRMCLIENTEDEPARAPRODUTO.CODCOLCFO'
    end
    object qVisaoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.FCFO.NOME'
      FixedChar = True
      Size = 60
    end
    object qVisaoNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.FCFO.NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
  end
  object dsVisao: TDataSource
    DataSet = qVisao
    Left = 16
    Top = 8
  end
  object dsCadastro: TDataSource
    DataSet = qCadastro
    Left = 16
    Top = 56
  end
  object qCadastro: TQuery
    AfterOpen = qCadastroAfterOpen
    AfterScroll = qCadastroAfterScroll
    DatabaseName = 'BD'
    DataSource = dsVisao
    RequestLive = True
    SQL.Strings = (
      'SELECT * '
      'FROM CRMCLIENTEDEPARAPRODUTO'
      'WHERE CODCOLIGADA =:CODCOLIGADA'
      '      AND IDCLIENTEDEPARA= :IDCLIENTEDEPARA')
    Left = 56
    Top = 56
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'IDCLIENTEDEPARA'
        ParamType = ptUnknown
        Size = 4
      end>
    object qCadastroCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCLIENTEDEPARAPRODUTO.CODCOLIGADA'
    end
    object qCadastroIDCLIENTEDEPARA: TIntegerField
      FieldName = 'IDCLIENTEDEPARA'
      Origin = 'BD.CRMCLIENTEDEPARAPRODUTO.IDCLIENTEDEPARA'
    end
    object qCadastroCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.CRMCLIENTEDEPARAPRODUTO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qCadastroCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
      Origin = 'BD.CRMCLIENTEDEPARAPRODUTO.CODCOLCFO'
    end
  end
  object qCliente: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCOLIGADA, CODCFO, NOME'
      'FROM FCFO'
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
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 224
    Top = 8
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qClienteCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCFO.CODCOLIGADA'
    end
    object qClienteCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.FCFO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qClienteNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.FCFO.NOME'
      FixedChar = True
      Size = 60
    end
  end
  object dsCliente: TDataSource
    DataSet = qCliente
    Left = 192
    Top = 8
  end
  object qVisaoItem: TQuery
    AfterOpen = qVisaoItemAfterOpen
    AfterScroll = qVisaoItemAfterScroll
    DatabaseName = 'BD'
    DataSource = dsCadastro
    SQL.Strings = (
      
        'select A.*, B.CODIGOPRD CODIGODE, B.NOMEFANTASIA DESCRICAOD, C.C' +
        'ODIGOPRD CODIGOPARA, C.NOMEFANTASIA DESCRICAOPARA'
      'from CRMDEPARAPRODUTO A, TPRD B, TPRD C'
      'WHERE A.CODIGOPRDDE = B.CODIGOPRD'
      'AND A.CODCOLIGADA = B.CODCOLIGADA'
      'AND A.CODIGOPRDPARA = C.CODIGOPRD'
      'AND A.CODCOLIGADA = C.CODCOLIGADA'
      'AND A.CODCOLIGADA= :CODCOLIGADA'
      'AND A.IDCLIENTEDEPARA = :IDCLIENTEDEPARA')
    Left = 56
    Top = 112
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Size = 2
      end
      item
        DataType = ftInteger
        Name = 'IDCLIENTEDEPARA'
        ParamType = ptUnknown
        Size = 4
      end>
    object qVisaoItemCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMDEPARAPRODUTO.CODCOLIGADA'
    end
    object qVisaoItemCODIGOPRDDE: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Produto de'
      FieldName = 'CODIGOPRDDE'
      Origin = 'BD.CRMDEPARAPRODUTO.CODIGOPRDDE'
      FixedChar = True
      Size = 30
    end
    object qVisaoItemCODIGOPRDPARA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Produto Para'
      FieldName = 'CODIGOPRDPARA'
      Origin = 'BD.CRMDEPARAPRODUTO.CODIGOPRDPARA'
      FixedChar = True
      Size = 30
    end
    object qVisaoItemIDCLIENTEDEPARA: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDCLIENTEDEPARA'
      Origin = 'BD.CRMDEPARAPRODUTO.IDCLIENTEDEPARA'
    end
    object qVisaoItemCODIGODE: TStringField
      DisplayLabel = 'CODIGO DE'
      FieldName = 'CODIGODE'
      Origin = 'BD.TPRD.CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qVisaoItemDESCRICAOD: TStringField
      Tag = 1
      DisplayLabel = 'Descricao De'
      FieldName = 'DESCRICAOD'
      Origin = 'BD.TPRD.NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
    object qVisaoItemCODIGOPARA: TStringField
      DisplayLabel = 'CODIGO PARA'
      FieldName = 'CODIGOPARA'
      Origin = 'BD.TPRD.CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qVisaoItemDESCRICAOPARA: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o Para'
      FieldName = 'DESCRICAOPARA'
      Origin = 'BD.TPRD.NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
  end
  object dsVisaoItem: TDataSource
    DataSet = qVisaoItem
    Left = 24
    Top = 112
  end
  object qProduto: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDPRD, CODIGOPRD, NOMEFANTASIA'
      'FROM TPRD'
      'WHERE ( CODCOLIGADA = :CODCOLIGADA  )'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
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
    Top = 48
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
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
  object dsProduto: TDataSource
    DataSet = qProduto
    Left = 192
    Top = 48
  end
  object qIndice: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODINDICE, DESCRICAO'
      'FROM CRMINDICE'
      'WHERE ( CODCOLIGADA = :CODCOLIGADA  )'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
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
    Top = 96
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
      Size = 30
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
    Left = 192
    Top = 96
  end
  object qCadastroItem: TQuery
    AfterInsert = qCadastroItemAfterInsert
    AfterPost = qCadastroItemAfterPost
    DatabaseName = 'BD'
    DataSource = dsVisaoItem
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM CRMDEPARAPRODUTO '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      'AND IDCLIENTEDEPARA =:IDCLIENTEDEPARA'
      'AND CODIGOPRDDE = :CODIGOPRDDE'
      'AND CODIGOPRDPARA  = :CODIGOPRDPARA')
    Left = 56
    Top = 152
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Size = 2
      end
      item
        DataType = ftInteger
        Name = 'IDCLIENTEDEPARA'
        ParamType = ptUnknown
        Size = 4
      end
      item
        DataType = ftFixedChar
        Name = 'CODIGOPRDDE'
        ParamType = ptUnknown
        Size = 31
      end
      item
        DataType = ftFixedChar
        Name = 'CODIGOPRDPARA'
        ParamType = ptUnknown
        Size = 31
      end>
    object qCadastroItemCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMDEPARAPRODUTO.CODCOLIGADA'
    end
    object qCadastroItemCODIGOPRDDE: TStringField
      FieldName = 'CODIGOPRDDE'
      Origin = 'BD.CRMDEPARAPRODUTO.CODIGOPRDDE'
      FixedChar = True
      Size = 30
    end
    object qCadastroItemCODIGOPRDPARA: TStringField
      FieldName = 'CODIGOPRDPARA'
      Origin = 'BD.CRMDEPARAPRODUTO.CODIGOPRDPARA'
      FixedChar = True
      Size = 30
    end
    object qCadastroItemIDCLIENTEDEPARA: TIntegerField
      FieldName = 'IDCLIENTEDEPARA'
      Origin = 'BD.CRMDEPARAPRODUTO.IDCLIENTEDEPARA'
    end
  end
  object dsCadastroItem: TDataSource
    DataSet = qCadastroItem
    Left = 24
    Top = 152
  end
end
