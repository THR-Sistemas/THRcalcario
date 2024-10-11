object dmFormaPgto: TdmFormaPgto
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 334
  Top = 327
  Height = 242
  Width = 215
  object dsFormaPgto: TDataSource
    DataSet = qFormaPgto
    Left = 121
    Top = 21
  end
  object qFormaPgto: TQuery
    AfterInsert = qFormaPgtoAfterInsert
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMPLANODELPHIRM'
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 49
    Top = 21
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Size = 2
      end>
    object qFormaPgtoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMPLANODELPHIRM.CODCOLIGADA'
    end
    object qFormaPgtoCODCPG: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo CPG'
      FieldName = 'CODCPG'
      Origin = 'BD.CRMPLANODELPHIRM.CODCPG'
      FixedChar = True
      Size = 5
    end
    object qFormaPgtoPEDPGTOTIPO: TStringField
      Tag = 1
      FieldName = 'PEDPGTOTIPO'
      Origin = 'BD.CRMPLANODELPHIRM.PEDPGTOTIPO'
      FixedChar = True
      Size = 5
    end
    object qFormaPgtoPEDPGTONPARC: TStringField
      Tag = 1
      FieldName = 'PEDPGTONPARC'
      Origin = 'BD.CRMPLANODELPHIRM.PEDPGTONPARC'
      FixedChar = True
      Size = 5
    end
    object qFormaPgtoPEDPGTOVENC: TDateTimeField
      Tag = 1
      FieldName = 'PEDPGTOVENC'
      Origin = 'BD.CRMPLANODELPHIRM.PEDPGTOVENC'
    end
    object qFormaPgtoPEDCOBTIPO: TStringField
      Tag = 1
      FieldName = 'PEDCOBTIPO'
      Origin = 'BD.CRMPLANODELPHIRM.PEDCOBTIPO'
      FixedChar = True
      Size = 5
    end
    object qFormaPgtoPEDCOBBANCO: TStringField
      Tag = 1
      FieldName = 'PEDCOBBANCO'
      Origin = 'BD.CRMPLANODELPHIRM.PEDCOBBANCO'
      FixedChar = True
      Size = 10
    end
    object qFormaPgtoPEDPGTOPRAZOST: TStringField
      Tag = 1
      FieldName = 'PEDPGTOPRAZOST'
      Origin = 'BD.CRMPLANODELPHIRM.PEDPGTOPRAZOST'
      FixedChar = True
      Size = 50
    end
  end
  object qCPG: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM TCPG A '
      'WHERE ISNULL(A.INATIVO, 0) = 0'
      '  AND A.CODCOLIGADA = :CODCOLIGADA'
      'ORDER BY CODCPG')
    Left = 49
    Top = 157
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qCPGCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.TCPG.CODCOLIGADA'
    end
    object qCPGCODCPG: TStringField
      FieldName = 'CODCPG'
      Origin = 'BD.TCPG.CODCPG'
      FixedChar = True
      Size = 5
    end
    object qCPGNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.TCPG.NOME'
      FixedChar = True
      Size = 100
    end
    object qCPGARREDPRIMOUULT: TStringField
      FieldName = 'ARREDPRIMOUULT'
      Origin = 'BD.TCPG.ARREDPRIMOUULT'
      FixedChar = True
      Size = 1
    end
    object qCPGARREDDEZOUCENT: TStringField
      FieldName = 'ARREDDEZOUCENT'
      Origin = 'BD.TCPG.ARREDDEZOUCENT'
      FixedChar = True
      Size = 1
    end
    object qCPGNUMVETCONDICOES: TSmallintField
      FieldName = 'NUMVETCONDICOES'
      Origin = 'BD.TCPG.NUMVETCONDICOES'
    end
    object qCPGVALORPAGAMENTO1: TFloatField
      FieldName = 'VALORPAGAMENTO1'
      Origin = 'BD.TCPG.VALORPAGAMENTO1'
    end
    object qCPGQUANTASVEZES1: TSmallintField
      FieldName = 'QUANTASVEZES1'
      Origin = 'BD.TCPG.QUANTASVEZES1'
    end
    object qCPGPERIODOEMDIAS1: TSmallintField
      FieldName = 'PERIODOEMDIAS1'
      Origin = 'BD.TCPG.PERIODOEMDIAS1'
    end
    object qCPGPRAZO1: TSmallintField
      FieldName = 'PRAZO1'
      Origin = 'BD.TCPG.PRAZO1'
    end
    object qCPGCONTAGEMDIAS1: TStringField
      FieldName = 'CONTAGEMDIAS1'
      Origin = 'BD.TCPG.CONTAGEMDIAS1'
      FixedChar = True
      Size = 1
    end
    object qCPGTIPO1: TStringField
      FieldName = 'TIPO1'
      Origin = 'BD.TCPG.TIPO1'
      FixedChar = True
      Size = 1
    end
    object qCPGVALORPAGAMENTO2: TFloatField
      FieldName = 'VALORPAGAMENTO2'
      Origin = 'BD.TCPG.VALORPAGAMENTO2'
    end
    object qCPGQUANTASVEZES2: TSmallintField
      FieldName = 'QUANTASVEZES2'
      Origin = 'BD.TCPG.QUANTASVEZES2'
    end
    object qCPGPERIODOEMDIAS2: TSmallintField
      FieldName = 'PERIODOEMDIAS2'
      Origin = 'BD.TCPG.PERIODOEMDIAS2'
    end
    object qCPGPRAZO2: TSmallintField
      FieldName = 'PRAZO2'
      Origin = 'BD.TCPG.PRAZO2'
    end
    object qCPGCONTAGEMDIAS2: TStringField
      FieldName = 'CONTAGEMDIAS2'
      Origin = 'BD.TCPG.CONTAGEMDIAS2'
      FixedChar = True
      Size = 1
    end
    object qCPGTIPO2: TStringField
      FieldName = 'TIPO2'
      Origin = 'BD.TCPG.TIPO2'
      FixedChar = True
      Size = 1
    end
    object qCPGVALORPAGAMENTO3: TFloatField
      FieldName = 'VALORPAGAMENTO3'
      Origin = 'BD.TCPG.VALORPAGAMENTO3'
    end
    object qCPGQUANTASVEZES3: TSmallintField
      FieldName = 'QUANTASVEZES3'
      Origin = 'BD.TCPG.QUANTASVEZES3'
    end
    object qCPGPERIODOEMDIAS3: TSmallintField
      FieldName = 'PERIODOEMDIAS3'
      Origin = 'BD.TCPG.PERIODOEMDIAS3'
    end
    object qCPGPRAZO3: TSmallintField
      FieldName = 'PRAZO3'
      Origin = 'BD.TCPG.PRAZO3'
    end
    object qCPGCONTAGEMDIAS3: TStringField
      FieldName = 'CONTAGEMDIAS3'
      Origin = 'BD.TCPG.CONTAGEMDIAS3'
      FixedChar = True
      Size = 1
    end
    object qCPGTIPO3: TStringField
      FieldName = 'TIPO3'
      Origin = 'BD.TCPG.TIPO3'
      FixedChar = True
      Size = 1
    end
    object qCPGVALORPAGAMENTO4: TFloatField
      FieldName = 'VALORPAGAMENTO4'
      Origin = 'BD.TCPG.VALORPAGAMENTO4'
    end
    object qCPGQUANTASVEZES4: TSmallintField
      FieldName = 'QUANTASVEZES4'
      Origin = 'BD.TCPG.QUANTASVEZES4'
    end
    object qCPGPERIODOEMDIAS4: TSmallintField
      FieldName = 'PERIODOEMDIAS4'
      Origin = 'BD.TCPG.PERIODOEMDIAS4'
    end
    object qCPGPRAZO4: TSmallintField
      FieldName = 'PRAZO4'
      Origin = 'BD.TCPG.PRAZO4'
    end
    object qCPGCONTAGEMDIAS4: TStringField
      FieldName = 'CONTAGEMDIAS4'
      Origin = 'BD.TCPG.CONTAGEMDIAS4'
      FixedChar = True
      Size = 1
    end
    object qCPGTIPO4: TStringField
      FieldName = 'TIPO4'
      Origin = 'BD.TCPG.TIPO4'
      FixedChar = True
      Size = 1
    end
    object qCPGVALORPAGAMENTO5: TFloatField
      FieldName = 'VALORPAGAMENTO5'
      Origin = 'BD.TCPG.VALORPAGAMENTO5'
    end
    object qCPGQUANTASVEZES5: TSmallintField
      FieldName = 'QUANTASVEZES5'
      Origin = 'BD.TCPG.QUANTASVEZES5'
    end
    object qCPGPERIODOEMDIAS5: TSmallintField
      FieldName = 'PERIODOEMDIAS5'
      Origin = 'BD.TCPG.PERIODOEMDIAS5'
    end
    object qCPGPRAZO5: TSmallintField
      FieldName = 'PRAZO5'
      Origin = 'BD.TCPG.PRAZO5'
    end
    object qCPGCONTAGEMDIAS5: TStringField
      FieldName = 'CONTAGEMDIAS5'
      Origin = 'BD.TCPG.CONTAGEMDIAS5'
      FixedChar = True
      Size = 1
    end
    object qCPGTIPO5: TStringField
      FieldName = 'TIPO5'
      Origin = 'BD.TCPG.TIPO5'
      FixedChar = True
      Size = 1
    end
    object qCPGDEFLATOR: TFloatField
      FieldName = 'DEFLATOR'
      Origin = 'BD.TCPG.DEFLATOR'
    end
    object qCPGAPLICACAOFRM: TStringField
      FieldName = 'APLICACAOFRM'
      Origin = 'BD.TCPG.APLICACAOFRM'
      FixedChar = True
      Size = 1
    end
    object qCPGCODFRMPRECO1: TStringField
      FieldName = 'CODFRMPRECO1'
      Origin = 'BD.TCPG.CODFRMPRECO1'
      FixedChar = True
      Size = 8
    end
    object qCPGCODFRMPRECO2: TStringField
      FieldName = 'CODFRMPRECO2'
      Origin = 'BD.TCPG.CODFRMPRECO2'
      FixedChar = True
      Size = 8
    end
    object qCPGDIACARENCIA: TSmallintField
      FieldName = 'DIACARENCIA'
      Origin = 'BD.TCPG.DIACARENCIA'
    end
    object qCPGTAXAJUROS: TFloatField
      FieldName = 'TAXAJUROS'
      Origin = 'BD.TCPG.TAXAJUROS'
    end
    object qCPGJUROSCOMPOSTO: TSmallintField
      FieldName = 'JUROSCOMPOSTO'
      Origin = 'BD.TCPG.JUROSCOMPOSTO'
    end
    object qCPGPLANOPAGTO: TSmallintField
      FieldName = 'PLANOPAGTO'
      Origin = 'BD.TCPG.PLANOPAGTO'
    end
    object qCPGCAPITALIZMENSAL: TFloatField
      FieldName = 'CAPITALIZMENSAL'
      Origin = 'BD.TCPG.CAPITALIZMENSAL'
    end
    object qCPGPLANOCOMPRA: TSmallintField
      FieldName = 'PLANOCOMPRA'
      Origin = 'BD.TCPG.PLANOCOMPRA'
    end
    object qCPGPLANOVENDA: TSmallintField
      FieldName = 'PLANOVENDA'
      Origin = 'BD.TCPG.PLANOVENDA'
    end
    object qCPGDIASVENCSEMANA: TIntegerField
      FieldName = 'DIASVENCSEMANA'
      Origin = 'BD.TCPG.DIASVENCSEMANA'
    end
    object qCPGCODFRMPRIMPARCELA: TStringField
      FieldName = 'CODFRMPRIMPARCELA'
      Origin = 'BD.TCPG.CODFRMPRIMPARCELA'
      FixedChar = True
      Size = 8
    end
    object qCPGINATIVO: TSmallintField
      FieldName = 'INATIVO'
      Origin = 'BD.TCPG.INATIVO'
    end
    object qCPGRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Origin = 'BD.TCPG.RECCREATEDBY'
      FixedChar = True
      Size = 50
    end
    object qCPGRECCREATEDON: TDateTimeField
      FieldName = 'RECCREATEDON'
      Origin = 'BD.TCPG.RECCREATEDON'
    end
    object qCPGRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Origin = 'BD.TCPG.RECMODIFIEDBY'
      FixedChar = True
      Size = 50
    end
    object qCPGRECMODIFIEDON: TDateTimeField
      FieldName = 'RECMODIFIEDON'
      Origin = 'BD.TCPG.RECMODIFIEDON'
    end
  end
  object dsCPG: TDataSource
    DataSet = qCPG
    Left = 121
    Top = 157
  end
  object dsVisaoFormaPgto: TDataSource
    DataSet = qVisaoFormaPgto
    Left = 121
    Top = 85
  end
  object qVisaoFormaPgto: TQuery
    AfterScroll = qVisaoFormaPgtoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.*, B.NOME FROM CRMPLANODELPHIRM A, TCPG B'
      'WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '  AND A.CODCOLIGADA = B.CODCOLIGADA'
      '  AND A.CODCPG = B.CODCPG')
    Left = 49
    Top = 85
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Size = 2
      end>
    object qVisaoFormaPgtoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMPLANODELPHIRM.CODCOLIGADA'
    end
    object qVisaoFormaPgtoCODCPG: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCPG'
      Origin = 'BD.CRMPLANODELPHIRM.CODCPG'
      FixedChar = True
      Size = 5
    end
    object qVisaoFormaPgtoPEDPGTOTIPO: TStringField
      Tag = 1
      FieldName = 'PEDPGTOTIPO'
      Origin = 'BD.CRMPLANODELPHIRM.PEDPGTOTIPO'
      FixedChar = True
      Size = 5
    end
    object qVisaoFormaPgtoPEDPGTONPARC: TStringField
      Tag = 1
      FieldName = 'PEDPGTONPARC'
      Origin = 'BD.CRMPLANODELPHIRM.PEDPGTONPARC'
      FixedChar = True
      Size = 5
    end
    object qVisaoFormaPgtoPEDPGTOVENC: TDateTimeField
      Tag = 1
      FieldName = 'PEDPGTOVENC'
      Origin = 'BD.CRMPLANODELPHIRM.PEDPGTOVENC'
    end
    object qVisaoFormaPgtoPEDCOBTIPO: TStringField
      Tag = 1
      FieldName = 'PEDCOBTIPO'
      Origin = 'BD.CRMPLANODELPHIRM.PEDCOBTIPO'
      FixedChar = True
      Size = 5
    end
    object qVisaoFormaPgtoPEDCOBBANCO: TStringField
      Tag = 1
      FieldName = 'PEDCOBBANCO'
      Origin = 'BD.CRMPLANODELPHIRM.PEDCOBBANCO'
      FixedChar = True
      Size = 10
    end
    object qVisaoFormaPgtoPEDPGTOPRAZOST: TStringField
      Tag = 1
      FieldName = 'PEDPGTOPRAZOST'
      Origin = 'BD.CRMPLANODELPHIRM.PEDPGTOPRAZOST'
      FixedChar = True
      Size = 50
    end
    object qVisaoFormaPgtoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.TCPG.NOME'
      FixedChar = True
      Size = 100
    end
  end
end
