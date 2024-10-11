object dmFilialDePara: TdmFilialDePara
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 278
  Top = 299
  Height = 168
  Width = 441
  object qFilialDePara: TQuery
    OnNewRecord = qFilialDeParaNewRecord
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM CRMFILIALDEPARA'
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
      '')
    Left = 48
    Top = 47
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qFilialDeParaCODCOLIGADA: TIntegerField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFILIALDEPARA.CODCOLIGADA'
    end
    object qFilialDeParaCODFILIALDE: TIntegerField
      Tag = 1
      DisplayLabel = 'Filial De'
      FieldName = 'CODFILIALDE'
      Origin = 'BD.CRMFILIALDEPARA.CODFILIALDE'
    end
    object qFilialDeParaCODFILIALPARA: TIntegerField
      Tag = 1
      DisplayLabel = 'Filial Para'
      FieldName = 'CODFILIALPARA'
      Origin = 'BD.CRMFILIALDEPARA.CODFILIALPARA'
    end
  end
  object dsFilialDePara: TDataSource
    DataSet = qFilialDePara
    Left = 128
    Top = 47
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCOLIGADA, CODFILIAL, NOMEFANTASIA FROM GFILIAL '
      'WHERE CODCOLIGADA = :CODCOLIGADA '
      'ORDER BY NOMEFANTASIA')
    Left = 225
    Top = 18
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFilialCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.GFILIAL.CODCOLIGADA'
    end
    object qFilialNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.GFILIAL.NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
    object qFilialCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
      Origin = 'BD.GFILIAL.CODFILIAL'
    end
  end
  object dsFilial: TDataSource
    DataSet = qFilial
    Left = 224
    Top = 66
  end
  object qFilial2: TQuery
    DatabaseName = 'BD2'
    SQL.Strings = (
      'SELECT CODCOLIGADA, CODFILIAL, NOMEFANTASIA FROM GFILIAL '
      'WHERE CODCOLIGADA = :CODCOLIGADA '
      'ORDER BY NOMEFANTASIA'
      '')
    Left = 321
    Top = 18
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFilial2CODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD2.GFILIAL.CODCOLIGADA'
    end
    object qFilial2NOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD2.GFILIAL.NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
    object qFilial2CODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
      Origin = 'BD2.GFILIAL.CODFILIAL'
    end
  end
  object dsFilial2: TDataSource
    DataSet = qFilial2
    Left = 320
    Top = 66
  end
  object qAux: TQuery
    OnNewRecord = qFilialDeParaNewRecord
    DatabaseName = 'BD'
    Left = 392
    Top = 47
  end
end
