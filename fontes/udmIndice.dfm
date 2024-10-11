object dmIndice: TdmIndice
  OldCreateOrder = False
  Left = 812
  Top = 537
  Height = 298
  Width = 452
  object qIndice: TQuery
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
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
      '')
    Left = 48
    Top = 8
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qIndiceCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMINDICE.CODCOLIGADA'
    end
    object qIndiceCODINDICE: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Indice'
      FieldName = 'CODINDICE'
      Origin = 'BD.CRMINDICE.CODINDICE'
      FixedChar = True
      Size = 30
    end
    object qIndiceDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMINDICE.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qIndiceINDICE: TFloatField
      Tag = 1
      DisplayLabel = 'Indice'
      FieldName = 'INDICE'
      Origin = 'BD.CRMINDICE.INDICE'
      DisplayFormat = '##,###,###0.00'
    end
  end
  object dsIndice: TDataSource
    DataSet = qIndice
    Left = 96
    Top = 8
  end
end
