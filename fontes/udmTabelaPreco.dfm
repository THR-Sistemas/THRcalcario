object dmTabelaPreco: TdmTabelaPreco
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 304
  Top = 195
  Height = 292
  Width = 354
  object qVisao: TQuery
    AfterOpen = qVisaoAfterOpen
    AfterScroll = qVisaoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT * FROM( SELECT A.*, C.NOME, C.NOMEFANTASIA FROM CRMINDEX ' +
        'A, FCFO C'
      'WHERE A.CODCFO = C.CODCFO'
      'AND A.CODCOLCFO = C.CODCOLIGADA )X')
    Left = 80
    Top = 8
    object qVisaoCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
    end
    object qVisaoIDINDEX: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDINDEX'
    end
    object qVisaoCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qVisaoCODCOLCFO: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada Cliente'
      FieldName = 'CODCOLCFO'
    end
    object qVisaoDATACRIACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
    end
    object qVisaoUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoDATAALTERACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object qVisaoUSUARIOALTERACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoCODINDICE: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Indice'
      FieldName = 'CODINDICE'
      FixedChar = True
      Size = 30
    end
    object qVisaoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qVisaoNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qVisaoPERCENTUALCLIENTE: TFloatField
      Tag = 1
      DisplayLabel = 'Percentual Cliente'
      FieldName = 'PERCENTUALCLIENTE'
      DisplayFormat = '##,###,###0.00'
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
    AfterInsert = qCadastroAfterInsert
    AfterEdit = qCadastroAfterEdit
    AfterScroll = qCadastroAfterScroll
    DatabaseName = 'BD'
    DataSource = dsVisao
    RequestLive = True
    SQL.Strings = (
      'SELECT * '
      'FROM CRMINDEX'
      'WHERE CODCOLIGADA =:CODCOLIGADA'
      '      AND IDINDEX= :IDINDEX')
    Left = 88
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
        Name = 'IDINDEX'
        ParamType = ptUnknown
        Size = 4
      end>
    object qCadastroCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMINDEX.CODCOLIGADA'
    end
    object qCadastroIDINDEX: TIntegerField
      FieldName = 'IDINDEX'
      Origin = 'BD.CRMINDEX.IDINDEX'
    end
    object qCadastroCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.CRMINDEX.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qCadastroCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
      Origin = 'BD.CRMINDEX.CODCOLCFO'
    end
    object qCadastroDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMINDEX.DATACRIACAO'
    end
    object qCadastroUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMINDEX.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qCadastroDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMINDEX.DATAALTERACAO'
    end
    object qCadastroUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMINDEX.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qCadastroCODINDICE: TStringField
      FieldName = 'CODINDICE'
      Origin = 'BD.CRMINDEX.CODINDICE'
      FixedChar = True
      Size = 30
    end
    object qCadastroPERCENTUALCLIENTE: TFloatField
      FieldName = 'PERCENTUALCLIENTE'
      Origin = 'BD.CRMINDEX.PERCENTUALCLIENTE'
    end
    object qCadastroCODCXAGERENCIAL: TStringField
      FieldName = 'CODCXAGERENCIAL'
      Origin = 'BD.CRMINDEX.CODCXAGERENCIAL'
      FixedChar = True
      Size = 10
    end
    object qCadastroCODCCUSTOGERENCIAL: TStringField
      FieldName = 'CODCCUSTOGERENCIAL'
      Origin = 'BD.CRMINDEX.CODCCUSTOGERENCIAL'
      FixedChar = True
      Size = 25
    end
    object qCadastroCODCPG: TStringField
      FieldName = 'CODCPG'
      Origin = 'BD.CRMINDEX.CODCPG'
      FixedChar = True
      Size = 10
    end
    object qCadastroCODCCUSTOGERENCIALCOMPRA: TStringField
      FieldName = 'CODCCUSTOGERENCIALCOMPRA'
      Origin = 'BD.CRMINDEX.CODCCUSTOGERENCIALCOMPRA'
      FixedChar = True
      Size = 25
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
      
        'SELECT A.*, B.CODIGOPRD, B.NOMEFANTASIA FROM CRMITMINDEX A, TPRD' +
        ' B'
      'WHERE A.CODCOLIGADA = B.CODCOLIGADA'
      'AND A.IDPRD = B.IDPRD'
      'AND A.CODCOLIGADA= :CODCOLIGADA'
      'AND A.IDINDEX = :IDINDEX')
    Left = 88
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
        Name = 'IDINDEX'
        ParamType = ptUnknown
        Size = 4
      end>
    object qVisaoItemCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMITMINDEX.CODCOLIGADA'
    end
    object qVisaoItemIDINDEX: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDINDEX'
      Origin = 'BD.CRMITMINDEX.IDINDEX'
    end
    object qVisaoItemIDPRD: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. Produto'
      FieldName = 'IDPRD'
      Origin = 'BD.CRMITMINDEX.IDPRD'
    end
    object qVisaoItemUNITARIO: TFloatField
      Tag = 1
      DisplayLabel = 'Unit'#225'rio'
      FieldName = 'UNITARIO'
      Origin = 'BD.CRMITMINDEX.UNITARIO'
      DisplayFormat = '##,###,###0.00'
    end
    object qVisaoItemDATACRIACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMITMINDEX.DATACRIACAO'
    end
    object qVisaoItemUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMITMINDEX.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoItemDATAALTERACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMITMINDEX.DATAALTERACAO'
    end
    object qVisaoItemUSUARIOALTERACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMITMINDEX.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoItemCODINDICE: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODINDICE'
      Origin = 'BD.CRMITMINDEX.CODINDICE'
      FixedChar = True
      Size = 30
    end
    object qVisaoItemCODIGOPRD: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      Origin = 'BD.TPRD.CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qVisaoItemNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.TPRD.NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
    object qVisaoItemSEQUENCIAL: TIntegerField
      Tag = 1
      DisplayLabel = 'Sequencial'
      FieldName = 'SEQUENCIAL'
      Origin = 'BD.CRMITMINDEX.SEQUENCIAL'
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
      
        'SELECT * FROM( SELECT TP.IDPRD, cast( TP.IDPRD  as varchar ) + '#39 +
        '-'#39'+cast( tp2.idprd as varchar ) IDPRD2, TP.CODIGOPRD, TP.NOMEFAN' +
        'TASIA + '#39' - '#39' + TP2.NOMEFANTASIA NOMEFANTASIA'
      
        'FROM CRMCLIENTEDEPARAPRODUTO CP, CRMDEPARAPRODUTO PP, TPRD TP,  ' +
        'TPRD TP2'
      'WHERE CP.CODCOLIGADA = PP.CODCOLIGADA'
      'AND CP.IDCLIENTEDEPARA = PP.IDCLIENTEDEPARA'
      'AND TP.CODCOLIGADA = PP.CODCOLIGADA'
      'AND TP.CODIGOPRD = PP.CODIGOPRDPARA'
      'AND TP2.CODCOLIGADA = PP.CODCOLIGADA'
      'AND TP2.CODIGOPRD = PP.CODIGOPRDDE'
      'AND TP.CODCOLIGADA = :CODCOLIGADA'
      'AND CP.CODCFO = :CODCFO'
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
      '')
    Left = 224
    Top = 48
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptUnknown
        Value = ''
      end>
    object qProdutoIDPRD: TIntegerField
      FieldName = 'IDPRD'
      Origin = 'BD.TPRD.IDPRD'
    end
    object qProdutoCODIGOPRD: TStringField
      DisplayWidth = 10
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
    object qProdutoIDPRD2: TStringField
      FieldName = 'IDPRD2'
      FixedChar = True
      Size = 61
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
    AfterEdit = qCadastroItemAfterEdit
    AfterPost = qCadastroItemAfterPost
    DatabaseName = 'BD'
    DataSource = dsVisaoItem
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM CRMITMINDEX'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      'AND IDINDEX =:IDINDEX '
      'AND SEQUENCIAL = :SEQUENCIAL')
    Left = 88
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
        Name = 'IDINDEX'
        ParamType = ptUnknown
        Size = 4
      end
      item
        DataType = ftInteger
        Name = 'SEQUENCIAL'
        ParamType = ptUnknown
        Size = 4
      end>
    object qCadastroItemCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMITMINDEX.CODCOLIGADA'
    end
    object qCadastroItemIDINDEX: TIntegerField
      FieldName = 'IDINDEX'
      Origin = 'BD.CRMITMINDEX.IDINDEX'
    end
    object qCadastroItemIDPRD: TIntegerField
      FieldName = 'IDPRD'
      Origin = 'BD.CRMITMINDEX.IDPRD'
    end
    object qCadastroItemUNITARIO: TFloatField
      FieldName = 'UNITARIO'
      Origin = 'BD.CRMITMINDEX.UNITARIO'
      OnChange = qCadastroItemUNITARIOChange
      DisplayFormat = '##,###,###0.00'
    end
    object qCadastroItemDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMITMINDEX.DATACRIACAO'
    end
    object qCadastroItemUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMITMINDEX.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qCadastroItemDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMITMINDEX.DATAALTERACAO'
    end
    object qCadastroItemUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMITMINDEX.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qCadastroItemCODINDICE: TStringField
      FieldName = 'CODINDICE'
      Origin = 'BD.CRMITMINDEX.CODINDICE'
      FixedChar = True
      Size = 30
    end
    object qCadastroItemSEQUENCIAL: TIntegerField
      FieldName = 'SEQUENCIAL'
      Origin = 'BD.CRMITMINDEX.SEQUENCIAL'
    end
    object qCadastroItemIDPRD2: TStringField
      FieldName = 'IDPRD2'
      Origin = 'BD.CRMITMINDEX.IDPRD2'
      FixedChar = True
      Size = 30
    end
    object qCadastroItemVRUNITFRETE: TFloatField
      FieldName = 'VRUNITFRETE'
      Origin = 'BD.CRMITMINDEX.VRUNITFRETE'
      DisplayFormat = '##,###,###0.00'
    end
    object qCadastroItemCOEFICIENTE: TFloatField
      FieldName = 'COEFICIENTE'
      Origin = 'BD.CRMITMINDEX.COEFICIENTE'
      DisplayFormat = '##,###,###0.00'
    end
    object qCadastroItemVROP1: TFloatField
      FieldName = 'VROP1'
      Origin = 'BD.CRMITMINDEX.VROP1'
      DisplayFormat = '##,###,###0.00'
    end
    object qCadastroItemVROP2: TFloatField
      FieldName = 'VROP2'
      Origin = 'BD.CRMITMINDEX.VROP2'
      DisplayFormat = '##,###,###0.00'
    end
    object qCadastroItemVRFRETE2: TFloatField
      FieldName = 'VRFRETE2'
      Origin = 'BD.CRMITMINDEX.VRFRETE2'
      DisplayFormat = '##,###,###0.00'
    end
    object qCadastroItemVRFRETE: TFloatField
      FieldName = 'VRFRETE'
      Origin = 'BD.CRMITMINDEX.VRFRETE'
      DisplayFormat = '##,###,###0.00'
    end
  end
  object dsCadastroItem: TDataSource
    DataSet = qCadastroItem
    Left = 24
    Top = 152
  end
  object dsFCXA: TDataSource
    DataSet = qFCXA
    Left = 192
    Top = 144
  end
  object qFCXA: TQuery
    DatabaseName = 'BD2'
    SQL.Strings = (
      'SELECT CODCXA, DESCRICAO'
      'FROM FCXA'
      'WHERE CODCOLIGADA = :CODCOLIGADA AND ATIVA = 1'
      'ORDER BY CODCXA')
    Left = 224
    Top = 144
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
  object dsGCCUSTO: TDataSource
    DataSet = qGCCUSTO
    Left = 192
    Top = 200
  end
  object qGCCUSTO: TQuery
    DatabaseName = 'BD2'
    SQL.Strings = (
      'SELECT CODCCUSTO, NOME'
      'FROM GCCUSTO'
      'WHERE CODCOLIGADA = :CODCOLIGADA AND ATIVO = '#39'T'#39
      'ORDER BY CODCCUSTO')
    Left = 224
    Top = 200
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qGCCUSTOCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Origin = 'BD2.GCCUSTO.CODCCUSTO'
      FixedChar = True
      Size = 25
    end
    object qGCCUSTONOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD2.GCCUSTO.NOME'
      FixedChar = True
      Size = 60
    end
  end
  object dsTCPG: TDataSource
    DataSet = qTCPG
    Left = 64
    Top = 200
  end
  object qTCPG: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.CODCPG,'
      '       B.NOME '
      '  FROM CRMPLANODELPHIRM A, '
      '       TCPG B'
      '  WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '    AND A.CODCOLIGADA = B.CODCOLIGADA'
      '    AND A.CODCPG = B.CODCPG'
      '    AND A.PEDPGTONPARC = 1'
      'ORDER BY A.CODCPG')
    Left = 96
    Top = 200
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTCPGCODCPG: TStringField
      FieldName = 'CODCPG'
      Origin = 'BD2.TCPG.CODCPG'
      FixedChar = True
      Size = 5
    end
    object qTCPGNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD2.TCPG.NOME'
      FixedChar = True
      Size = 100
    end
  end
end
