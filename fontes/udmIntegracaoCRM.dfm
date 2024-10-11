object dmIntegracaoCRM: TdmIntegracaoCRM
  OldCreateOrder = False
  Top = 96
  Height = 637
  Width = 1366
  object cdsCRMVEICULO: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMVEICULO'
    Left = 88
    Top = 16
  end
  object dspCRMVEICULO: TDataSetProvider
    DataSet = qCRMVEICULO
    Left = 240
    Top = 16
  end
  object qCRMVEICULO: TQuery
    DatabaseName = 'BD'
    Left = 392
    Top = 16
  end
  object cdsCRMVEICULO2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMVEICULO2'
    Left = 632
    Top = 16
  end
  object dspCRMVEICULO2: TDataSetProvider
    DataSet = qCRMVEICULO2
    OnUpdateError = dspCRMVEICULO2UpdateError
    Left = 792
    Top = 16
  end
  object qCRMVEICULO2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMVEICULO '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDVEICULO = :IDVEICULO')
    Left = 960
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDVEICULO'
        ParamType = ptInput
      end>
  end
  object cdsCRMTRANSPORTADORA: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMTRANSPORTADORA'
    Left = 88
    Top = 80
  end
  object dspCRMTRANSPORTADORA: TDataSetProvider
    DataSet = qCRMTRANSPORTADORA
    Left = 240
    Top = 80
  end
  object qCRMTRANSPORTADORA: TQuery
    DatabaseName = 'BD'
    Left = 392
    Top = 80
  end
  object cdsCRMTRANSPORTADORA2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMTRANSPORTADORA2'
    Left = 632
    Top = 80
  end
  object dspCRMTRANSPORTADORA2: TDataSetProvider
    DataSet = qCRMTRANSPORTADORA2
    OnUpdateError = dspCRMTRANSPORTADORA2UpdateError
    Left = 792
    Top = 80
  end
  object qCRMTRANSPORTADORA2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMTRANSPORTADORA '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODTRANSPORTADORA = :CODTRANSPORTADORA')
    Left = 960
    Top = 80
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODTRANSPORTADORA'
        ParamType = ptInput
      end>
  end
  object cdsCRMVEICULOTRANSPORTADORA: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMVEICULOTRANSPORTADORA'
    Left = 88
    Top = 208
  end
  object dspCRMVEICULOTRANSPORTADORA: TDataSetProvider
    DataSet = qCRMVEICULOTRANSPORTADORA
    Left = 240
    Top = 208
  end
  object qCRMVEICULOTRANSPORTADORA: TQuery
    DatabaseName = 'BD'
    Left = 392
    Top = 208
  end
  object cdsCRMVEICULOTRANSPORTADORA2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMVEICULOTRANSPORTADORA2'
    Left = 632
    Top = 208
  end
  object dspCRMVEICULOTRANSPORTADORA2: TDataSetProvider
    DataSet = qCRMVEICULOTRANSPORTADORA2
    OnUpdateError = dspCRMVEICULOTRANSPORTADORA2UpdateError
    Left = 792
    Top = 208
  end
  object qCRMVEICULOTRANSPORTADORA2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMVEICULOTRANSPORTADORA '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODTRANSPORTADORA = :CODTRANSPORTADORA'
      '    AND IDVEICULO = :IDVEICULO'
      '    AND CODMOTORISTA = :CODMOTORISTA')
    Left = 960
    Top = 208
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODTRANSPORTADORA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDVEICULO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODMOTORISTA'
        ParamType = ptInput
      end>
  end
  object cdsCRMMOTORISTA: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMMOTORISTA'
    Left = 88
    Top = 144
  end
  object dspCRMMOTORISTA: TDataSetProvider
    DataSet = qCRMMOTORISTA
    Left = 240
    Top = 144
  end
  object qCRMMOTORISTA: TQuery
    DatabaseName = 'BD'
    Left = 392
    Top = 144
  end
  object cdsCRMMOTORISTA2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMMOTORISTA2'
    Left = 632
    Top = 144
  end
  object dspCRMMOTORISTA2: TDataSetProvider
    DataSet = qCRMMOTORISTA2
    OnUpdateError = dspCRMMOTORISTA2UpdateError
    Left = 792
    Top = 144
  end
  object qCRMMOTORISTA2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMMOTORISTA '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODMOTORISTA = :CODMOTORISTA')
    Left = 960
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODMOTORISTA'
        ParamType = ptInput
      end>
  end
  object cdsCRMMOVIMENTO: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMMOVIMENTO'
    Left = 88
    Top = 272
  end
  object dspCRMMOVIMENTO: TDataSetProvider
    DataSet = qCRMMOVIMENTO
    Left = 240
    Top = 272
  end
  object qCRMMOVIMENTO: TQuery
    DatabaseName = 'BD'
    Left = 392
    Top = 272
  end
  object cdsCRMMOVIMENTO2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMMOVIMENTO2'
    Left = 632
    Top = 272
  end
  object dspCRMMOVIMENTO2: TDataSetProvider
    DataSet = qCRMMOVIMENTO2
    OnUpdateError = dspCRMMOVIMENTO2UpdateError
    Left = 792
    Top = 272
  end
  object qCRMMOVIMENTO2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMMOVIMENTO '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV')
    Left = 960
    Top = 272
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsCRMITMMOVIMENTO: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMITMMOVIMENTO'
    Left = 88
    Top = 336
  end
  object dspCRMITMMOVIMENTO: TDataSetProvider
    DataSet = qCRMITMMOVIMENTO
    Left = 240
    Top = 336
  end
  object qCRMITMMOVIMENTO: TQuery
    DatabaseName = 'BD'
    Left = 392
    Top = 336
  end
  object cdsCRMITMMOVIMENTO2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMITMMOVIMENTO2'
    Left = 632
    Top = 336
  end
  object dspCRMITMMOVIMENTO2: TDataSetProvider
    DataSet = qCRMITMMOVIMENTO2
    OnUpdateError = dspCRMITMMOVIMENTO2UpdateError
    Left = 792
    Top = 336
  end
  object qCRMITMMOVIMENTO2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMITMMOVIMENTO '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV'
      '    AND NSEQITMMOV = :NSEQITMMOV ')
    Left = 960
    Top = 336
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NSEQITMMOV'
        ParamType = ptInput
      end>
  end
  object cdsCRMPESAGEM: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMPESAGEM'
    Left = 88
    Top = 400
  end
  object dspCRMPESAGEM: TDataSetProvider
    DataSet = qCRMPESAGEM
    Left = 240
    Top = 400
  end
  object qCRMPESAGEM: TQuery
    DatabaseName = 'BD'
    Left = 392
    Top = 400
  end
  object cdsCRMPESAGEM2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMPESAGEM2'
    Left = 632
    Top = 400
  end
  object dspCRMPESAGEM2: TDataSetProvider
    DataSet = qCRMPESAGEM2
    OnUpdateError = dspCRMPESAGEM2UpdateError
    Left = 792
    Top = 400
  end
  object qCRMPESAGEM2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMPESAGEM'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDPESAGEM = :IDPESAGEM')
    Left = 960
    Top = 400
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPESAGEM'
        ParamType = ptInput
      end>
  end
  object cdsCRMRELAC: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMRELAC'
    Left = 88
    Top = 464
  end
  object dspCRMRELAC: TDataSetProvider
    DataSet = qCRMRELAC
    Left = 240
    Top = 464
  end
  object qCRMRELAC: TQuery
    DatabaseName = 'BD'
    Left = 392
    Top = 464
  end
  object cdsCRMRELAC2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMRELAC2'
    Left = 632
    Top = 464
  end
  object dspCRMRELAC2: TDataSetProvider
    DataSet = qCRMRELAC2
    OnUpdateError = dspCRMRELAC2UpdateError
    Left = 792
    Top = 464
  end
  object qCRMRELAC2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMRELAC'
      'WHERE CODCOLORIGEM = :CODCOLORIGEM'
      '    AND IDMOVORIGEM = :IDMOVORIGEM'
      '    AND CODCOLDESTINO = :CODCOLDESTINO '
      '    AND IDMOVDESTINO = :IDMOVDESTINO ')
    Left = 960
    Top = 464
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLORIGEM'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOVORIGEM'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLDESTINO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOVDESTINO'
        ParamType = ptInput
      end>
  end
  object cdsCRMLANCAMENTO: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMLANCAMENTO'
    Left = 88
    Top = 528
  end
  object dspCRMLANCAMENTO: TDataSetProvider
    DataSet = qCRMLANCAMENTO
    Left = 240
    Top = 528
  end
  object qCRMLANCAMENTO: TQuery
    DatabaseName = 'BD'
    Left = 392
    Top = 528
  end
  object cdsCRMLANCAMENTO2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCRMLANCAMENTO2'
    Left = 632
    Top = 528
  end
  object dspCRMLANCAMENTO2: TDataSetProvider
    DataSet = qCRMLANCAMENTO2
    OnUpdateError = dspCRMLANCAMENTO2UpdateError
    Left = 792
    Top = 528
  end
  object qCRMLANCAMENTO2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMLANCAMENTO'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDLAN = :IDLAN')
    Left = 960
    Top = 528
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDLAN'
        ParamType = ptInput
      end>
  end
  object cdsIntegracao: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspIntegracao'
    Left = 1130
    Top = 60
  end
  object dspIntegracao: TDataSetProvider
    DataSet = qIntegracao
    OnUpdateError = dspIntegracaoUpdateError
    Left = 1226
    Top = 60
  end
  object qIntegracao: TQuery
    DatabaseName = 'BD'
    Left = 1322
    Top = 60
  end
  object cdsIntegracao2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspIntegracao2'
    Left = 1130
    Top = 116
  end
  object dspIntegracao2: TDataSetProvider
    DataSet = qIntegracao2
    OnUpdateError = dspIntegracao2UpdateError
    Left = 1226
    Top = 116
  end
  object qIntegracao2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMINTEGRACAOFILIAL '
      'WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM'
      '       AND CODFILIALORIGEM = :CODFILIALORIGEM'
      '       AND IDMOVORIGEM = :IDMOVORIGEM')
    Left = 1322
    Top = 116
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADAORIGEM'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIALORIGEM'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOVORIGEM'
        ParamType = ptInput
      end>
  end
end
