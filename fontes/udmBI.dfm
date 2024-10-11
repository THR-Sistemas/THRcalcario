object dmBI: TdmBI
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 195
  Top = 136
  Height = 150
  Width = 215
  object qVisao: TQuery
    AfterOpen = qVisaoAfterOpen
    AfterScroll = qVisaoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMBI'
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 32
    Top = 10
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qVisaoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMBI.CODCOLIGADA'
    end
    object qVisaoIDCRMBI: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMBI'
      Origin = 'BD.CRMBI.IDCRMBI'
    end
    object qVisaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMBI.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qVisaoINSTRUCAO: TMemoField
      FieldName = 'INSTRUCAO'
      Origin = 'BD.CRMBI.INSTRUCAO'
      BlobType = ftMemo
    end
  end
  object dsVisao: TDataSource
    DataSet = qVisao
    Left = 88
    Top = 10
  end
  object dsCadastro: TDataSource
    DataSet = qCadastro
    Left = 88
    Top = 50
  end
  object qCadastro: TQuery
    DatabaseName = 'BD'
    DataSource = dsVisao
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMBI'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      'AND IDCRMBI = :IDCRMBI')
    Left = 32
    Top = 50
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Size = 4
      end
      item
        DataType = ftInteger
        Name = 'IDCRMBI'
        ParamType = ptUnknown
        Size = 4
      end>
    object qCadastroCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMBI.CODCOLIGADA'
    end
    object qCadastroIDCRMBI: TIntegerField
      FieldName = 'IDCRMBI'
      Origin = 'BD.CRMBI.IDCRMBI'
    end
    object qCadastroDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMBI.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qCadastroINSTRUCAO: TMemoField
      FieldName = 'INSTRUCAO'
      Origin = 'BD.CRMBI.INSTRUCAO'
      BlobType = ftMemo
    end
  end
end
