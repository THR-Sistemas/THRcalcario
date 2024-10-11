object dmAmarraCFOP: TdmAmarraCFOP
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 385
  Top = 134
  Height = 468
  Width = 669
  object qryVisao: TQuery
    AfterOpen = qryVisaoAfterOpen
    AfterScroll = qryVisaoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT A.*, B.CODIGOPRD, B.NOMEFANTASIA DESCRICAOPRODUTO, C.CODR' +
        'EGIAO, '
      'C.DESCRICAO DESCRICAOREGIAO,'
      'F.DESCRICAO DESCRICAOTCF, D.CODNAT, D.NOME DESCRNAT '
      'FROM CRMCFOCFOP A, TPRD B, DREGIAO C, FTCF F, DNATUREZA D'
      'WHERE A.CODCOLIGADA = :CODCOLIGADA'
      'AND A.CODCOLIGADA = B.CODCOLIGADA'
      'AND A.IDPRD = B.IDPRD'
      'AND A.CODCOLIGADA = C.CODCOLIGADA'
      'AND A.IDREGIAO = C.IDREGIAO'
      'AND F.CODTCF = A.CODTCF'
      'AND A.CODCOLIGADA = F.CODCOLIGADA'
      ''
      ''
      '')
    Left = 16
    Top = 24
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryVisaoCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCFOCFOP.CODCOLIGADA'
    end
    object qryVisaoIDCFOCFOP: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDCFOCFOP'
      Origin = 'BD.CRMCFOCFOP.IDCFOCFOP'
    end
    object qryVisaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMCFOCFOP.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qryVisaoIDPRD: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. Produto'
      FieldName = 'IDPRD'
      Origin = 'BD.CRMCFOCFOP.IDPRD'
    end
    object qryVisaoCODTCF: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd TCF'
      FieldName = 'CODTCF'
      Origin = 'BD.CRMCFOCFOP.CODTCF'
      FixedChar = True
      Size = 30
    end
    object qryVisaoIDREGIAO: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. da Regi'#227'o'
      FieldName = 'IDREGIAO'
      Origin = 'BD.CRMCFOCFOP.IDREGIAO'
    end
    object qryVisaoCODIGOPRD: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      Origin = 'BD.TPRD.CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qryVisaoDESCRICAOPRODUTO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'DESCRICAOPRODUTO'
      Origin = 'BD.TPRD.NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
    object qryVisaoCODREGIAO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd . Regi'#227'o'
      FieldName = 'CODREGIAO'
      Origin = 'BD.DREGIAO.CODREGIAO'
      FixedChar = True
      Size = 2
    end
    object qryVisaoDESCRICAOREGIAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o Regi'#227'o'
      FieldName = 'DESCRICAOREGIAO'
      Origin = 'BD.DREGIAO.DESCRICAO'
      FixedChar = True
      Size = 50
    end
    object qryVisaoDESCRICAOTCF: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o TCF'
      FieldName = 'DESCRICAOTCF'
      Origin = 'BD.FTCF.DESCRICAO'
      FixedChar = True
      Size = 40
    end
    object qryVisaoIDNAT: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. Natureza'
      FieldName = 'IDNAT'
      Origin = 'BD.CRMCFOCFOP.IDNAT'
    end
    object qryVisaoCODETDREGIAO: TStringField
      Tag = 1
      DisplayLabel = 'Estado'
      FieldName = 'CODETDREGIAO'
      Origin = 'BD.CRMCFOCFOP.CODETDREGIAO'
      FixedChar = True
      Size = 2
    end
    object qryVisaoCODNAT: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Natureza'
      FieldName = 'CODNAT'
      Origin = 'BD.DNATUREZA.CODNAT'
      FixedChar = True
    end
    object qryVisaoDESCRNAT: TStringField
      Tag = 1
      DisplayLabel = 'Descr. natureza'
      FieldName = 'DESCRNAT'
      Origin = 'BD.DNATUREZA.NOME'
      FixedChar = True
      Size = 50
    end
  end
  object dtsVisao: TDataSource
    DataSet = qryVisao
    Left = 64
    Top = 24
  end
  object qryCadastro: TQuery
    AfterInsert = qryCadastroAfterInsert
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *'
      'FROM CRMCFOCFOP '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      'AND IDCFOCFOP = :IDCFOCFOP')
    Left = 16
    Top = 72
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'IDCFOCFOP'
        ParamType = ptUnknown
        Size = 4
      end>
    object qryCadastroCODCOLIGADA: TSmallintField
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCFOCFOP.CODCOLIGADA'
    end
    object qryCadastroIDCFOCFOP: TIntegerField
      DisplayLabel = 'Identificador'
      FieldName = 'IDCFOCFOP'
      Origin = 'BD.CRMCFOCFOP.IDCFOCFOP'
    end
    object qryCadastroDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMCFOCFOP.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qryCadastroIDPRD: TIntegerField
      DisplayLabel = 'Id. Produto'
      FieldName = 'IDPRD'
      Origin = 'BD.CRMCFOCFOP.IDPRD'
    end
    object qryCadastroCODTCF: TStringField
      DisplayLabel = 'C'#243'd. TCF'
      FieldName = 'CODTCF'
      Origin = 'BD.CRMCFOCFOP.CODTCF'
      FixedChar = True
      Size = 30
    end
    object qryCadastroIDREGIAO: TIntegerField
      DisplayLabel = 'Id. Regi'#227'o'
      FieldName = 'IDREGIAO'
      Origin = 'BD.CRMCFOCFOP.IDREGIAO'
    end
    object qryCadastroCODETDREGIAO: TStringField
      FieldName = 'CODETDREGIAO'
      Origin = 'BD.CRMCFOCFOP.CODCOLIGADA'
      FixedChar = True
      Size = 2
    end
    object qryCadastroIDNAT: TIntegerField
      FieldName = 'IDNAT'
      Origin = 'BD.CRMCFOCFOP.IDNAT'
    end
    object qryCadastroEOUR: TSmallintField
      FieldName = 'EOUR'
      Origin = 'BD.CRMCFOCFOP.EOUR'
    end
    object qryCadastroIDTIPONF: TIntegerField
      FieldName = 'IDTIPONF'
      Origin = 'BD.CRMCFOCFOP.IDTIPONF'
    end
    object qryCadastroIDNATALTERNATIVO: TIntegerField
      FieldName = 'IDNATALTERNATIVO'
      Origin = 'BD.CRMCFOCFOP.IDNATALTERNATIVO'
    end
  end
  object dtsCadastro: TDataSource
    DataSet = qryCadastro
    Left = 64
    Top = 72
  end
  object qryProduto: TQuery
    DatabaseName = 'bd'
    SQL.Strings = (
      'SELECT IDPRD, CODIGOPRD, NOMEFANTASIA'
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
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 16
    Top = 128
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
  object dtsProduto: TDataSource
    DataSet = qryProduto
    Left = 64
    Top = 128
  end
  object qryTCF: TQuery
    DatabaseName = 'bd'
    SQL.Strings = (
      'SELECT CODTCF, DESCRICAO'
      'FROM FTCF'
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
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 16
    Top = 184
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryTCFCODTCF: TStringField
      FieldName = 'CODTCF'
      Origin = 'BD.FTCF.CODTCF'
      FixedChar = True
      Size = 25
    end
    object qryTCFDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.FTCF.DESCRICAO'
      FixedChar = True
      Size = 40
    end
  end
  object dtsTCF: TDataSource
    DataSet = qryTCF
    Left = 64
    Top = 184
  end
  object qryRegiao: TQuery
    DatabaseName = 'bd'
    SQL.Strings = (
      'SELECT IDREGIAO, CODREGIAO, DESCRICAO'
      'FROM DREGIAO'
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
      ''
      ''
      '')
    Left = 16
    Top = 232
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryRegiaoIDREGIAO: TSmallintField
      FieldName = 'IDREGIAO'
      Origin = 'BD.DREGIAO.IDREGIAO'
    end
    object qryRegiaoCODREGIAO: TStringField
      FieldName = 'CODREGIAO'
      Origin = 'BD.DREGIAO.CODREGIAO'
      FixedChar = True
      Size = 2
    end
    object qryRegiaoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.DREGIAO.DESCRICAO'
      FixedChar = True
      Size = 50
    end
  end
  object dtsRegiao: TDataSource
    DataSet = qryRegiao
    Left = 64
    Top = 232
  end
  object dtsNat: TDataSource
    DataSet = qryNat
    Left = 64
    Top = 280
  end
  object qryNat: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDNAT, CODNAT, NOME'
      'FROM DNATUREZA'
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
      ''
      ''
      '')
    Left = 16
    Top = 280
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryNatIDNAT: TIntegerField
      FieldName = 'IDNAT'
      Origin = 'BD.DNATUREZA.IDNAT'
    end
    object qryNatCODNAT: TStringField
      FieldName = 'CODNAT'
      Origin = 'BD.DNATUREZA.CODNAT'
      FixedChar = True
    end
    object qryNatNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.DNATUREZA.NOME'
      FixedChar = True
      Size = 50
    end
  end
  object dtsTipoNF: TDataSource
    DataSet = qryTipoNF
    Left = 64
    Top = 320
  end
  object qryTipoNF: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDTIPONF, DESCRICAO'
      'FROM CRMTIPONF'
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
      ''
      ''
      '')
    Left = 16
    Top = 320
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qryTipoNFIDTIPONF: TIntegerField
      FieldName = 'IDTIPONF'
      Origin = 'BD.CRMTIPONF.IDTIPONF'
    end
    object qryTipoNFDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMTIPONF.DESCRICAO'
      FixedChar = True
      Size = 40
    end
  end
end
