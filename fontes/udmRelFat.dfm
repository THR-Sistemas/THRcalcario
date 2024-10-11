object dmRelFat: TdmRelFat
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 365
  Top = 221
  Height = 309
  Width = 497
  object qryVisao: TQuery
    AfterScroll = qryVisaoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      
        ' SELECT A.* , B.NOME FILIAL, C.DESCRICAO, D.CODIGOPRD, D.NOMEFAN' +
        'TASIA'
      'FROM CRMRELACFATURAMENTO A'
      
        'INNER JOIN GFILIAL B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.CODF' +
        'ILIAL = A.CODFILIAL'
      
        'INNER JOIN FTB1 C ON C.CODCOLIGADA = B.CODCOLIGADA AND C.CODTB1F' +
        'LX = A.CODTB1FL'
      
        'INNER JOIN TPRD D ON D.CODCOLIGADA = C.CODCOLIGADA AND D.IDPRD =' +
        ' A.IDPRD')
    Left = 16
    Top = 16
    object qryVisaoCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
    end
    object qryVisaoIDRELACFATURA: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDRELACFATURA'
    end
    object qryVisaoCODFILIAL: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'd. Filial'
      FieldName = 'CODFILIAL'
    end
    object qryVisaoCODTB1FL: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Plano Financeiro'
      FieldName = 'CODTB1FL'
      FixedChar = True
      Size = 30
    end
    object qryVisaoIDPRD: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. do Produto'
      FieldName = 'IDPRD'
    end
    object qryVisaoFILIAL: TStringField
      Tag = 1
      DisplayLabel = 'Nome Filial'
      FieldName = 'FILIAL'
      FixedChar = True
      Size = 100
    end
    object qryVisaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Decric'#227'o Plano'
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 40
    end
    object qryVisaoCODIGOPRD: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qryVisaoNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
  end
  object dtsVisao: TDataSource
    DataSet = qryVisao
    Left = 56
    Top = 16
  end
  object qryCadastro: TQuery
    DatabaseName = 'BD'
    DataSource = dtsVisao
    RequestLive = True
    SQL.Strings = (
      ' SELECT * '
      'FROM CRMRELACFATURAMENTO '
      'where CODCOLIGADA = :CODCOLIGADA '
      'AND IDRELACFATURA = :IDRELACFATURA')
    Left = 16
    Top = 64
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Size = 2
      end
      item
        DataType = ftInteger
        Name = 'IDRELACFATURA'
        ParamType = ptUnknown
        Size = 4
      end>
    object qryCadastroCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMRELACFATURAMENTO.CODCOLIGADA'
    end
    object qryCadastroIDRELACFATURA: TIntegerField
      DisplayLabel = '&1. Identificador'
      FieldName = 'IDRELACFATURA'
      Origin = 'BD.CRMRELACFATURAMENTO.IDRELACFATURA'
    end
    object qryCadastroCODFILIAL: TIntegerField
      DisplayLabel = '&2. Filial'
      FieldName = 'CODFILIAL'
      Origin = 'BD.CRMRELACFATURAMENTO.CODFILIAL'
    end
    object qryCadastroCODTB1FL: TStringField
      DisplayLabel = '&3. Plano Financeiro'
      FieldName = 'CODTB1FL'
      Origin = 'BD.CRMRELACFATURAMENTO.CODTB1FL'
      FixedChar = True
      Size = 30
    end
    object qryCadastroIDPRD: TIntegerField
      DisplayLabel = '&4. Produto'
      FieldName = 'IDPRD'
      Origin = 'BD.CRMRELACFATURAMENTO.IDPRD'
    end
  end
  object dtsCadastro: TDataSource
    DataSet = qryCadastro
    Left = 56
    Top = 64
  end
  object qryFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODFILIAL , NOME'
      'FROM GFILIAL'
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
      ''
      ''
      '')
    Left = 208
    Top = 24
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryFilialCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
      Origin = 'BD.GFILIAL.CODFILIAL'
    end
    object qryFilialNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.GFILIAL.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object qryPlano: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODTB1FLX, DESCRICAO'
      'FROM FTB1'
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
      ''
      ''
      '')
    Left = 208
    Top = 88
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryPlanoCODTB1FLX: TStringField
      FieldName = 'CODTB1FLX'
      Origin = 'BD.FTB1.CODTB1FLX'
      FixedChar = True
      Size = 25
    end
    object qryPlanoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.FTB1.DESCRICAO'
      FixedChar = True
      Size = 40
    end
  end
  object qryProduto: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDPRD, CODIGOPRD, NOMEFANTASIA '
      'FROM TPRD'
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
      '')
    Left = 208
    Top = 144
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryProdutoIDPRD: TIntegerField
      FieldName = 'IDPRD'
      Origin = 'BD.TPRD.IDPRD'
    end
    object qryProdutoCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      Origin = 'BD.TPRD.CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qryProdutoNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.TPRD.NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
  end
  object dtsFilial: TDataSource
    DataSet = qryFilial
    Left = 256
    Top = 24
  end
  object dtsPlano: TDataSource
    DataSet = qryPlano
    Left = 256
    Top = 88
  end
  object dtsProduto: TDataSource
    DataSet = qryProduto
    Left = 248
    Top = 144
  end
end
