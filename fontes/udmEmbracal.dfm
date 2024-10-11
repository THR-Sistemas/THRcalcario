object dmEmbracal: TdmEmbracal
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Left = 1303
  Top = 539
  Height = 150
  Width = 215
  object dbIB: TDatabase
    AliasName = 'SGA'
    DatabaseName = 'DBSGA'
    LoginPrompt = False
    Params.Strings = (
      'USER NAME=sysdba'
      'PASSWORD=583164')
    SessionName = 'Default'
    Left = 32
    Top = 8
  end
  object qCultura: TQuery
    DatabaseName = 'DBSGA'
    SQL.Strings = (
      'SELECT * FROM CULTURA'
      'ORDER BY CULTNOME'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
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
    Left = 96
    Top = 67
    object qCulturaCULTCOD: TIntegerField
      FieldName = 'CULTCOD'
      Origin = 'SGA.CULTURA.CULTCOD'
    end
    object qCulturaCULTNOME: TStringField
      FieldName = 'CULTNOME'
      Origin = 'SGA.CULTURA.CULTNOME'
      Size = 40
    end
    object qCulturaCULTCENTCHAVE: TIntegerField
      FieldName = 'CULTCENTCHAVE'
      Origin = 'SGA.CULTURA.CULTCENTCHAVE'
    end
  end
  object dsCultura: TDataSource
    DataSet = qCultura
    Left = 40
    Top = 67
  end
end
