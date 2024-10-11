object dmMotivo: TdmMotivo
  OldCreateOrder = False
  Left = 567
  Top = 250
  Height = 150
  Width = 215
  object qVisao: TQuery
    AfterOpen = qVisaoAfterOpen
    AfterScroll = qVisaoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMMOTIVONAPROVA'
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 8
    Top = 8
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qVisaoCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMMOTIVONAPROVA.CODCOLIGADA'
    end
    object qVisaoIDMOTIVO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDMOTIVO'
      Origin = 'BD.CRMMOTIVONAPROVA.IDMOTIVO'
    end
    object qVisaoDESCRICAO: TMemoField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMMOTIVONAPROVA.DESCRICAO'
      OnGetText = qVisaoDESCRICAOGetText
      BlobType = ftMemo
    end
    object qVisaoIDENTIFICADOR: TStringField
      Tag = 1
      DisplayLabel = 'Identifica'#231#227'o'
      FieldName = 'IDENTIFICADOR'
      Origin = 'BD.CRMMOTIVONAPROVA.IDENTIFICADOR'
      FixedChar = True
      Size = 50
    end
  end
  object dsVisao: TDataSource
    DataSet = qVisao
    Left = 48
    Top = 8
  end
  object dsCadastro: TDataSource
    DataSet = qCadastro
    Left = 48
    Top = 48
  end
  object qCadastro: TQuery
    DatabaseName = 'BD'
    DataSource = dsVisao
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMMOTIVONAPROVA'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      'AND IDMOTIVO = :IDMOTIVO')
    Left = 8
    Top = 48
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Size = 2
      end
      item
        DataType = ftInteger
        Name = 'IDMOTIVO'
        ParamType = ptUnknown
        Size = 4
      end>
    object qCadastroCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMMOTIVONAPROVA.CODCOLIGADA'
    end
    object qCadastroIDMOTIVO: TIntegerField
      FieldName = 'IDMOTIVO'
      Origin = 'BD.CRMMOTIVONAPROVA.IDMOTIVO'
    end
    object qCadastroDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMMOTIVONAPROVA.DESCRICAO'
      BlobType = ftMemo
    end
    object qCadastroIDENTIFICADOR: TStringField
      FieldName = 'IDENTIFICADOR'
      Origin = 'BD.CRMMOTIVONAPROVA.IDENTIFICADOR'
      FixedChar = True
      Size = 50
    end
  end
end
