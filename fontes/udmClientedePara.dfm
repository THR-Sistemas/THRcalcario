object dmClientedePara: TdmClientedePara
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 192
  Top = 116
  Height = 192
  Width = 286
  object qryVisaoClientedePara: TQuery
    AfterOpen = qryVisaoClientedeParaAfterOpen
    AfterScroll = qryVisaoClientedeParaAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT DEPARA.*, DE.NOME NOMEDE, DE.NOMEFANTASIA NOMEFANTASIADE,'
      'PARA.NOME NOMEPARA, PARA.NOMEFANTASIA NOMEFANTASIAPARA'
      'FROM CRMCLIENTEDEPARA DEPARA, FCFO DE, FCFO PARA'
      'WHERE DEPARA.CODCFODE = DE.CODCFO'
      'AND DEPARA.CODCOLCFODE = DE.CODCOLIGADA'
      'AND DEPARA.CODCFOPARA = PARA.CODCFO'
      'AND DEPARA.CODCOLCFOPARA = PARA.CODCOLIGADA'
      'AND DEPARA.CODCOLIGADA = :CODCOLIGADA')
    Left = 24
    Top = 8
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryVisaoClientedeParaCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCLIENTEDEPARA.CODCOLIGADA'
    end
    object qryVisaoClientedeParaIDCLIENTE: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDCLIENTE'
      Origin = 'BD.CRMCLIENTEDEPARA.IDCLIENTE'
    end
    object qryVisaoClientedeParaCODCFODE: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Cliente de'
      FieldName = 'CODCFODE'
      Origin = 'BD.CRMCLIENTEDEPARA.CODCFODE'
      FixedChar = True
      Size = 25
    end
    object qryVisaoClientedeParaCODCOLCFODE: TSmallintField
      Tag = 1
      DisplayLabel = 'Cod. Coligada Cliente de'
      FieldName = 'CODCOLCFODE'
      Origin = 'BD.CRMCLIENTEDEPARA.CODCOLCFODE'
    end
    object qryVisaoClientedeParaCODCFOPARA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Cliente Para'
      FieldName = 'CODCFOPARA'
      Origin = 'BD.CRMCLIENTEDEPARA.CODCFOPARA'
      FixedChar = True
      Size = 25
    end
    object qryVisaoClientedeParaCODCOLCFOPARA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada Cliente Para'
      FieldName = 'CODCOLCFOPARA'
      Origin = 'BD.CRMCLIENTEDEPARA.CODCOLCFOPARA'
    end
    object qryVisaoClientedeParaNOMEDE: TStringField
      Tag = 1
      DisplayLabel = 'Nome de'
      FieldName = 'NOMEDE'
      Origin = 'BD.FCFO.NOME'
      FixedChar = True
      Size = 60
    end
    object qryVisaoClientedeParaNOMEFANTASIADE: TStringField
      Tag = 1
      DisplayLabel = 'Nome Fantasia de '
      FieldName = 'NOMEFANTASIADE'
      Origin = 'BD.FCFO.NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qryVisaoClientedeParaNOMEPARA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Para'
      FieldName = 'NOMEPARA'
      Origin = 'BD.FCFO.NOME'
      FixedChar = True
      Size = 60
    end
    object qryVisaoClientedeParaNOMEFANTASIAPARA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Fantasia Para'
      FieldName = 'NOMEFANTASIAPARA'
      Origin = 'BD.FCFO.NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
  end
  object dtsVisaoClientedePara: TDataSource
    DataSet = qryVisaoClientedePara
    Left = 80
    Top = 8
  end
  object qryCadastro: TQuery
    AfterInsert = qryCadastroAfterInsert
    DatabaseName = 'BD'
    DataSource = dtsVisaoClientedePara
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM CRMCLIENTEDEPARA '
      'WHERE CODCFODE = :CODCFODE'
      'AND CODCOLCFODE = :CODCOLCFODE '
      'AND CODCFOPARA = :CODCFOPARA '
      'AND CODCOLCFOPARA = :CODCOLCFOPARA '
      'AND CODCOLIGADA = :CODCOLIGADA')
    Left = 24
    Top = 56
    ParamData = <
      item
        DataType = ftFixedChar
        Name = 'CODCFODE'
        ParamType = ptUnknown
        Size = 26
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLCFODE'
        ParamType = ptUnknown
        Size = 2
      end
      item
        DataType = ftFixedChar
        Name = 'CODCFOPARA'
        ParamType = ptUnknown
        Size = 26
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLCFOPARA'
        ParamType = ptUnknown
        Size = 2
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryCadastroCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCLIENTEDEPARA.CODCOLIGADA'
    end
    object qryCadastroIDCLIENTE: TIntegerField
      FieldName = 'IDCLIENTE'
      Origin = 'BD.CRMCLIENTEDEPARA.IDCLIENTE'
    end
    object qryCadastroCODCFODE: TStringField
      FieldName = 'CODCFODE'
      Origin = 'BD.CRMCLIENTEDEPARA.CODCFODE'
      FixedChar = True
      Size = 25
    end
    object qryCadastroCODCOLCFODE: TSmallintField
      FieldName = 'CODCOLCFODE'
      Origin = 'BD.CRMCLIENTEDEPARA.CODCOLCFODE'
    end
    object qryCadastroCODCFOPARA: TStringField
      FieldName = 'CODCFOPARA'
      Origin = 'BD.CRMCLIENTEDEPARA.CODCFOPARA'
      FixedChar = True
      Size = 25
    end
    object qryCadastroCODCOLCFOPARA: TSmallintField
      FieldName = 'CODCOLCFOPARA'
      Origin = 'BD.CRMCLIENTEDEPARA.CODCOLCFOPARA'
    end
  end
  object dtsCadastro: TDataSource
    DataSet = qryCadastro
    Left = 80
    Top = 56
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
end
