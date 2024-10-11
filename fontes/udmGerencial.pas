unit udmGerencial;

interface

uses
  SysUtils, Classes, DB, DBTables, ppDB, ppDBPipe, ppDBBDE, ppParameter,
  ppCtrls, ppBands, ppClass, ppVar, Graphics, ppPrnabl, ppCache, ppComm,
  ppRelatv, ppProd, ppReport, Variants, ppStrtch, ppSubRpt, ppRegion;

type
  TdmGerencial = class(TDataModule)
    dsVisaoResumo: TDataSource;
    qVisaoDetalhe: TQuery;
    dsVisaoDetalhe: TDataSource;
    pprGerencial: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape4: TppShape;
    ppLabel1: TppLabel;
    ppLabel9: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLabel10: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLabel14: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppDBText3: TppDBText;
    ppLabel2: TppLabel;
    ppLine1: TppLine;
    ppLabel4: TppLabel;
    ppShape2: TppShape;
    ppLabel19: TppLabel;
    pplbPeriodo: TppLabel;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppShape3: TppShape;
    ppLabel21: TppLabel;
    ppParameterList1: TppParameterList;
    dsGerencial: TDataSource;
    qGerencial: TQuery;
    ppShape5: TppShape;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppShape6: TppShape;
    ppLabel8: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppShape7: TppShape;
    ppLabel13: TppLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    qGerencialCODCFO: TStringField;
    qGerencialNOME: TStringField;
    qGerencialCODIGOPRD: TStringField;
    qGerencialDESCRICAO: TStringField;
    qGerencialQTDEPESAGEM: TFloatField;
    qGerencialVALORPESAGEM: TFloatField;
    qGerencialQTDECOMNOTA: TFloatField;
    qGerencialVALORCOMNOTA: TFloatField;
    qGerencialQTDEDIFERENCA: TFloatField;
    qGerencialVALORDIFERENCA: TFloatField;
    ppdbGerencial: TppDBPipeline;
    ppSummaryBand1: TppSummaryBand;
    ppShape8: TppShape;
    ppLabel18: TppLabel;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppDBCalc9: TppDBCalc;
    ppDBCalc10: TppDBCalc;
    ppDBCalc11: TppDBCalc;
    ppDBCalc12: TppDBCalc;
    ppShape9: TppShape;
    ppLabel20: TppLabel;
    ppShape10: TppShape;
    ppLabel22: TppLabel;
    ppShape11: TppShape;
    ppLabel23: TppLabel;
    pplbQuinzena: TppLabel;
    ppShape1: TppShape;
    dsLiberacao: TDataSource;
    qFCFO: TQuery;
    dsFCFO: TDataSource;
    qFCFOCODCOLIGADA: TSmallintField;
    qFCFOCODCFO: TStringField;
    qFCFONOMEFANTASIA: TStringField;
    qFCFONOME: TStringField;
    qFCFOCGCCFO: TStringField;
    qFCFOINSCRESTADUAL: TStringField;
    qFCFOPAGREC: TSmallintField;
    qFCFORUA: TStringField;
    qFCFONUMERO: TStringField;
    qFCFOCOMPLEMENTO: TStringField;
    qFCFOBAIRRO: TStringField;
    qFCFOCIDADE: TStringField;
    qFCFOCODETD: TStringField;
    qFCFOCEP: TStringField;
    qFCFOTELEFONE: TStringField;
    qFCFORUAPGTO: TStringField;
    qFCFONUMEROPGTO: TStringField;
    qFCFOCOMPLEMENTOPGTO: TStringField;
    qFCFOBAIRROPGTO: TStringField;
    qFCFOCIDADEPGTO: TStringField;
    qFCFOCODETDPGTO: TStringField;
    qFCFOCEPPGTO: TStringField;
    qFCFOTELEFONEPGTO: TStringField;
    qFCFORUAENTREGA: TStringField;
    qFCFONUMEROENTREGA: TStringField;
    qFCFOCOMPLEMENTREGA: TStringField;
    qFCFOBAIRROENTREGA: TStringField;
    qFCFOCIDADEENTREGA: TStringField;
    qFCFOCODETDENTREGA: TStringField;
    qFCFOCEPENTREGA: TStringField;
    qFCFOTELEFONEENTREGA: TStringField;
    qFCFOFAX: TStringField;
    qFCFOTELEX: TStringField;
    qFCFOEMAIL: TStringField;
    qFCFOCONTATO: TStringField;
    qFCFOCODTCF: TStringField;
    qFCFOATIVO: TSmallintField;
    qFCFOLIMITECREDITO: TFloatField;
    qFCFOVALORULTIMOLAN: TFloatField;
    qFCFOTIPOINSCRCNAB: TSmallintField;
    qFCFOSIMBMOEDAINDEX: TStringField;
    qFCFODATAULTALTERACAO: TDateTimeField;
    qFCFODATACRIACAO: TDateTimeField;
    qFCFODATAULTMOVIMENTO: TDateTimeField;
    qFCFOCONTEVENTOCONTAB: TSmallintField;
    qFCFOCAMPOLIVRE: TStringField;
    qFCFOCAMPOALFAOP1: TStringField;
    qFCFOCAMPOALFAOP2: TStringField;
    qFCFOCAMPOALFAOP3: TStringField;
    qFCFOVALOROP1: TFloatField;
    qFCFOVALOROP2: TFloatField;
    qFCFOVALOROP3: TFloatField;
    qFCFODATAOP1: TDateTimeField;
    qFCFODATAOP2: TDateTimeField;
    qFCFODATAOP3: TDateTimeField;
    qFCFOCODTRA: TStringField;
    qFCFOCHAPA: TStringField;
    qFCFOSTATUSCOTACAO: TStringField;
    qFCFODTINICATIVIDADES: TDateTimeField;
    qFCFOPATRIMONIO: TFloatField;
    qFCFONUMFUNCIONARIOS: TIntegerField;
    qFCFOCODCOLCHAVESESTRANG: TSmallintField;
    qFCFOCODCOLTCF: TSmallintField;
    qFCFOFAXDEDICADO: TSmallintField;
    qFCFOCODMUNICIPIO: TStringField;
    qFCFOCODCOLCONTAGER: TSmallintField;
    qFCFOCODCONTAGER: TStringField;
    qFCFOFORMAPAGAMENTO: TSmallintField;
    qFCFOIDENTPORCNPJ: TSmallintField;
    qFCFOINSCRMUNICIPAL: TStringField;
    qFCFOPESSOAFISOUJUR: TStringField;
    qFCFOCONTATOPGTO: TStringField;
    qFCFOCONTATOENTREGA: TStringField;
    qFCFOPAIS: TStringField;
    qFCFOPAISPAGTO: TStringField;
    qFCFOPAISENTREGA: TStringField;
    qFCFOULTIMODOCUMENTO: TStringField;
    qFCFOCONTRIBUINTE: TSmallintField;
    qFCFOCFOIMOB: TSmallintField;
    qFCFOTIPODOC: TStringField;
    qFCFOCODFINALIDADE: TSmallintField;
    qFCFOAGRUPCOB: TStringField;
    qFCFOCODCARGO: TStringField;
    qFCFOCODVINCULO: TStringField;
    qFCFOENDCOBC: TStringField;
    qFCFOCIDENTIDADE: TStringField;
    qFCFOCI_ORGAO: TStringField;
    qFCFOCI_UF: TStringField;
    qFCFOCODPROF: TIntegerField;
    qFCFOCODPAGTOGPS: TStringField;
    qFCFOFAXENTREGA: TStringField;
    qFCFOEMAILENTREGA: TStringField;
    qFCFOFAXPGTO: TStringField;
    qFCFOEMAILPGTO: TStringField;
    qFCFOSATISFACAO: TIntegerField;
    qFCFOVALFRETE: TFloatField;
    qFCFOTPTOMADOR: TSmallintField;
    qFCFOCONTRIBUINTEISS: TSmallintField;
    qFCFONUMDEPENDENTES: TIntegerField;
    qFCFOEMPRESA: TStringField;
    qFCFOESTADOCIVIL: TStringField;
    qFCFOCODCOLCXA: TSmallintField;
    qFCFOCODCXA: TStringField;
    qFCFOPRODUTORRURAL: TStringField;
    qFCFOUSUARIOALTERACAO: TStringField;
    qFCFOSUFRAMA: TStringField;
    qFCFOCODMUNICIPIOPGTO: TStringField;
    qFCFOCODMUNICIPIOENTREGA: TStringField;
    qFCFOORGAOPUBLICO: TSmallintField;
    qFCFOTELEFONECOMERCIAL: TStringField;
    qFCFOCAIXAPOSTAL: TStringField;
    qFCFOCAIXAPOSTALENTREGA: TStringField;
    qFCFOCAIXAPOSTALPAGAMENTO: TStringField;
    qFCFOCATEGORIAAUTONOMO: TSmallintField;
    qFCFOCBOAUTONOMO: TStringField;
    qFCFOCIAUTONOMO: TStringField;
    qFCFOIDCFO: TIntegerField;
    qFCFOCODIGOINSS: TStringField;
    qFCFOVROUTRASDEDUCOESIRRF: TFloatField;
    qFCFOCODRECEITA: TStringField;
    qFCFOCEI: TStringField;
    qFCFOOPTANTEPELOSIMPLES: TSmallintField;
    qFCFOTIPORUA: TSmallintField;
    qFCFOTIPOBAIRRO: TSmallintField;
    qFCFOREGIMEISS: TStringField;
    qFCFORETENCAOISS: TSmallintField;
    qFCFODTNASCIMENTO: TDateTimeField;
    qFCFOUSUARIOCRIACAO: TStringField;
    qFCFOTIPOOPCOMBUSTIVEL: TSmallintField;
    qFCFOINSCRESTADUALST: TStringField;
    qFCFOLOCALIDADE: TStringField;
    qFCFOLOCALIDADEPGTO: TStringField;
    qFCFOLOCALIDADEENTREGA: TStringField;
    qFCFOTIPORUAPGTO: TSmallintField;
    qFCFOTIPORUAENTREGA: TSmallintField;
    qFCFOTIPOBAIRROPGTO: TSmallintField;
    qFCFOTIPOBAIRROENTREGA: TSmallintField;
    qFCFOPORTE: TSmallintField;
    qFCFORAMOATIV: TIntegerField;
    qFCFONIT: TStringField;
    qFCFOCEPCAIXAPOSTAL: TStringField;
    qFCFONUMDIASATRASO: TIntegerField;
    qFCFOIDPAIS: TSmallintField;
    qFCFOIDPAISPGTO: TSmallintField;
    qFCFOIDPAISENTREGA: TSmallintField;
    qFCFOTIPOCONTRIBUINTEINSS: TSmallintField;
    qFCFONACIONALIDADE: TSmallintField;
    qFCFOCODCOLCFOFISCAL: TSmallintField;
    qFCFOIDCFOFISCAL: TIntegerField;
    qFCFOEMAILFISCAL: TStringField;
    qFCFOCALCULAAVP: TSmallintField;
    qFCFOCODUSUARIOACESSO: TStringField;
    qFCFORECCREATEDBY: TStringField;
    qFCFORECCREATEDON: TDateTimeField;
    qFCFORECMODIFIEDBY: TStringField;
    qFCFORECMODIFIEDON: TDateTimeField;
    qCadastroLiberacao: TQuery;
    dsCadastroLiberacao: TDataSource;
    qCadastroLiberacaoCODCOLIGADA: TIntegerField;
    qCadastroLiberacaoCODFILIAL: TIntegerField;
    qCadastroLiberacaoIDCRMANALISEFECHAMENTO: TIntegerField;
    qCadastroLiberacaoDATAVENCIMENTO: TDateTimeField;
    qCadastroLiberacaoNUMERODOCUMENTO: TStringField;
    qCadastroLiberacaoDATAPREVBAIXA: TDateTimeField;
    qCadastroLiberacaoCODTDO: TStringField;
    qCadastroLiberacaoCODTB1FLX: TStringField;
    qCadastroLiberacaoVALORORIGINAL: TFloatField;
    qCadastroLiberacaoCODCFO: TStringField;
    qCadastroLiberacaoCODCOLCFO: TStringField;
    qCadastroLiberacaoDATACRIACAO: TDateTimeField;
    qCadastroLiberacaoUSUARIOCRIACAO: TStringField;
    qTDO: TQuery;
    dsTDO: TDataSource;
    qTDOCODCOLIGADA: TSmallintField;
    qTDOCODTDO: TStringField;
    qTDODESCRICAO: TStringField;
    qTDOPAGREC: TSmallintField;
    qTDOCODCFO: TStringField;
    qTDOULTIMONUMERO: TStringField;
    qTDOESPECIECNAB: TSmallintField;
    qTDOULTIMONUMEROFAT: TStringField;
    qTDOSEPARADORSEQ: TStringField;
    qTDOTIPOSEQ: TStringField;
    qTDOCODCOLCFO: TSmallintField;
    qTDOVENDEDOROBRIG: TSmallintField;
    qTDOCODMODDOC: TStringField;
    qTDOEDEVOLUCAO: TSmallintField;
    qTDOEADIANTAMENTO: TSmallintField;
    qTDOBAIXAVEL: TSmallintField;
    qTDOCODEVENTO: TSmallintField;
    qTDOCODEVENTOBX: TSmallintField;
    qTDONUMDOCSEQUENCIAL: TSmallintField;
    qTDOUSARPARAMETROSGERAIS: TSmallintField;
    qTDOGERAREXTCOMPNABAIXA: TSmallintField;
    qTDOCODEVENTOBXCONT: TSmallintField;
    qTDOALIQUOTAIRRF: TFloatField;
    qTDOCONSIDERARNORAZAO: TSmallintField;
    qTDODATAGERACAOIRRF: TSmallintField;
    qTDONAOCONTABILIZABX0: TSmallintField;
    qTDOAPLICFORMULA: TStringField;
    qTDODFFORMULAJUROS: TStringField;
    qTDODFFORMULADESCONTO: TStringField;
    qTDODFFORMULAMULTA: TStringField;
    qTDODFFORMULACAPITALIZACAO: TStringField;
    qTDODFFORMULAVALOROP1: TStringField;
    qTDODFFORMULAVALOROP2: TStringField;
    qTDODFFORMULAVALOROP3: TStringField;
    qTDODFFORMULAVALOROP4: TStringField;
    qTDODFFORMULAVALOROP5: TStringField;
    qTDODFFORMULAVALOROP6: TStringField;
    qTDODFFORMULAVALOROP7: TStringField;
    qTDODFFORMULAVALOROP8: TStringField;
    qTDOSERIEDOCUMENTO: TStringField;
    qTDODESVINCBXDACOMPENSACAO: TSmallintField;
    qTDOCONSISTECLIFOR: TSmallintField;
    qTDOGERANUMDOC: TIntegerField;
    qTDOCODEVENTOCRT: TSmallintField;
    qTDOCODEVENTOBXACORDO: TSmallintField;
    qTDOCODEVENTOGERADOACORDO: TSmallintField;
    qTDOCALCULAAVP: TSmallintField;
    qTDOREUTILIZACAO: TIntegerField;
    qTDORECCREATEDBY: TStringField;
    qTDORECCREATEDON: TDateTimeField;
    qTDORECMODIFIEDBY: TStringField;
    qTDORECMODIFIEDON: TDateTimeField;
    qFTB1: TQuery;
    dsFTB1: TDataSource;
    qFTB1CODCOLIGADA: TSmallintField;
    qFTB1CODTB1FLX: TStringField;
    qFTB1DESCRICAO: TStringField;
    qFTB1CAMPOLIVRE: TStringField;
    qFTB1CODDEPARTAMENTO: TStringField;
    qFTB1CODCCUSTO: TStringField;
    qFTB1CODFILIAL: TSmallintField;
    qFTB1DESCONTO: TFloatField;
    qFTB1CODEVENTO: TSmallintField;
    qFTB1CODEVENTOBX: TSmallintField;
    qFTB1CODEVENTOBXCONT: TSmallintField;
    qFTB1CODEVENTOXCX: TSmallintField;
    qFTB1PERMITELANC: TSmallintField;
    qFTB1ATIVO: TSmallintField;
    qFTB1CODBENEFICIO: TStringField;
    qFTB1CODEVENTOCRT: TSmallintField;
    qFTB1CODEVENTOBXACORDO: TSmallintField;
    qFTB1CODEVENTOGERADOACORDO: TSmallintField;
    qFTB1RECCREATEDBY: TStringField;
    qFTB1RECCREATEDON: TDateTimeField;
    qFTB1RECMODIFIEDBY: TStringField;
    qFTB1RECMODIFIEDON: TDateTimeField;
    qLiberacao: TQuery;
    qLiberacaoCODCOLIGADA: TIntegerField;
    qLiberacaoCODFILIAL: TIntegerField;
    qLiberacaoIDCRMANALISEFECHAMENTO: TIntegerField;
    qLiberacaoDATAVENCIMENTO: TDateTimeField;
    qLiberacaoNUMERODOCUMENTO: TStringField;
    qLiberacaoDATAPREVBAIXA: TDateTimeField;
    qLiberacaoCODTDO: TStringField;
    qLiberacaoCODTB1FLX: TStringField;
    qLiberacaoVALORORIGINAL: TFloatField;
    qLiberacaoCODCFO: TStringField;
    qLiberacaoCODCOLCFO: TStringField;
    qLiberacaoDATACRIACAO: TDateTimeField;
    qLiberacaoUSUARIOCRIACAO: TStringField;
    qLiberacaoNOME: TStringField;
    qLiberacaoDESCRICAO: TStringField;
    qLiberacaoDESCRICAOTIPODOC: TStringField;
    qAux: TQuery;
    qVisaoDetalheCODFILIAL: TSmallintField;
    qVisaoDetalheCODCOLIGADA: TSmallintField;
    qVisaoDetalheCODCFO: TStringField;
    qVisaoDetalheNOME: TStringField;
    qVisaoDetalheCODIGOPRD: TStringField;
    qVisaoDetalheIDPRD: TIntegerField;
    qVisaoDetalheDESCRICAO: TStringField;
    qVisaoDetalheQTDEPESAGEM: TFloatField;
    qVisaoDetalheVALORPESAGEM: TFloatField;
    qVisaoDetalheQTDECOMNOTA: TFloatField;
    qVisaoDetalheVALORCOMNOTA: TFloatField;
    qVisaoDetalheQTDEDIFERENCA: TFloatField;
    qVisaoDetalheVALORDIFERENCA: TFloatField;
    qCadastroLiberacaoIDLAN: TIntegerField;
    qLiberacaoIDLAN: TIntegerField;
    qFilial: TQuery;
    dsFilial: TDataSource;
    qFilialCODFILIAL: TSmallintField;
    qFilialNOMEFANTASIA: TStringField;
    qVisaoDetalhePORC_PESAGEM: TFloatField;
    qVisaoDetalhePORC_VALOR: TFloatField;
    qAux2: TQuery;
    qAuxAlias2: TQuery;
    qCadastroLiberacaoCODCXAGERENCIAL: TStringField;
    qCadastroLiberacaoCODCCUSTOGERENCIAL: TStringField;
    dsFCXA: TDataSource;
    qFCXA: TQuery;
    qFCXACODCXA: TStringField;
    qFCXADESCRICAO: TStringField;
    dsGCCUSTO: TDataSource;
    qGCCUSTO: TQuery;
    qGCCUSTOCODCCUSTO: TStringField;
    qGCCUSTONOME: TStringField;
    pprRelLiberacao: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppShape12: TppShape;
    ppLabel3: TppLabel;
    ppLabel24: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppLabel25: TppLabel;
    ppSystemVariable5: TppSystemVariable;
    ppLabel26: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppShape13: TppShape;
    ppLabel27: TppLabel;
    pplbPeriodo2: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppFooterBand2: TppFooterBand;
    ppLabel30: TppLabel;
    ppSummaryBand2: TppSummaryBand;
    ppParameterList2: TppParameterList;
    ppLabel31: TppLabel;
    ppLabel32: TppLabel;
    ppLabel33: TppLabel;
    ppLabel34: TppLabel;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppLabel37: TppLabel;
    ppLabel38: TppLabel;
    ppLabel39: TppLabel;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppDBText13: TppDBText;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppDBText16: TppDBText;
    ppDBText18: TppDBText;
    ppDBText17: TppDBText;
    ppdbRelLiberacao: TppDBPipeline;
    pplbLiberado: TppLabel;
    dsTCPG: TDataSource;
    qTCPG: TQuery;
    qTCPGCODCPG: TStringField;
    qTCPGNOME: TStringField;
    qCadastroLiberacaoCODCPG: TStringField;
    qVisaoDetalheQTDEPESAGEM_COMPRA: TFloatField;
    qVisaoDetalheVALORPESAGEM_COMPRA: TFloatField;
    qGerencialQTDEPESAGEM_COMPRA: TFloatField;
    qGerencialVALORPESAGEM_COMPRA: TFloatField;
    ppShape14: TppShape;
    ppLabel15: TppLabel;
    ppLabel28: TppLabel;
    ppLabel29: TppLabel;
    ppDBText10: TppDBText;
    ppDBText19: TppDBText;
    ppDBCalc13: TppDBCalc;
    ppDBCalc14: TppDBCalc;
    ppShape15: TppShape;
    ppLabel40: TppLabel;
    ppLabel41: TppLabel;
    ppDBText20: TppDBText;
    ppDBCalc15: TppDBCalc;
    ppDBCalc16: TppDBCalc;
    ppDBCalc17: TppDBCalc;
    ppShape17: TppShape;
    ppLabel42: TppLabel;
    ppDBCalc19: TppDBCalc;
    ppShape16: TppShape;
    ppLabel43: TppLabel;
    qGerencialQTDEFRETE: TFloatField;
    qGerencialVALORFRETE: TFloatField;
    qVisaoDetalheQTDEFRETE: TFloatField;
    qVisaoDetalheVALORFRETE: TFloatField;
    qVisaoResumo: TQuery;
    qVisaoResumoPORC_PESAGEM: TFloatField;
    qVisaoResumoPORC_VALOR: TFloatField;
    qVisaoResumoCODCFO: TStringField;
    qVisaoResumoCODCOLCFO: TSmallintField;
    qVisaoResumoNOME: TStringField;
    qVisaoResumoQTDEPESAGEM: TFloatField;
    qVisaoResumoVALORPESAGEM: TFloatField;
    qVisaoResumoQTDECOMNOTA: TFloatField;
    qVisaoResumoVALORCOMNOTA: TFloatField;
    qVisaoResumoQTDEFRETE: TFloatField;
    qVisaoResumoVALORFRETE: TFloatField;
    qVisaoResumoQTDEPESAGEM_COMPRA: TFloatField;
    qVisaoResumoVALORPESAGEM_COMPRA: TFloatField;
    qVisaoResumoQTDEDIFERENCA: TFloatField;
    qVisaoResumoVALORDIFERENCA: TFloatField;
    qVisaoResumoCODCXAGERENCIAL: TStringField;
    qVisaoResumoCODCPG: TStringField;
    qVisaoResumoCODCCUSTOGERENCIAL: TStringField;
    pprRelDemonstrativo: TppReport;
    ppHeaderBand3: TppHeaderBand;
    ppShape18: TppShape;
    ppLabel44: TppLabel;
    ppLabel45: TppLabel;
    ppSystemVariable7: TppSystemVariable;
    ppLabel46: TppLabel;
    ppSystemVariable8: TppSystemVariable;
    ppLabel47: TppLabel;
    ppSystemVariable9: TppSystemVariable;
    ppShape19: TppShape;
    ppLabel48: TppLabel;
    pplbPeriodoDemonstrativo: TppLabel;
    ppLabel50: TppLabel;
    ppLabel54: TppLabel;
    ppLabel55: TppLabel;
    ppLabel56: TppLabel;
    ppDetailBand3: TppDetailBand;
    ppDBText24: TppDBText;
    ppDBText25: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppSummaryBand3: TppSummaryBand;
    ppParameterList3: TppParameterList;
    ppShape20: TppShape;
    ppLabel57: TppLabel;
    ppLabel51: TppLabel;
    ppLabel52: TppLabel;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppDBCalc18: TppDBCalc;
    ppDBCalc20: TppDBCalc;
    pplbUnitario: TppLabel;
    pplbLiquido: TppLabel;
    ppShape26: TppShape;
    ppLabel62: TppLabel;
    ppLabel68: TppLabel;
    pplbVencimentoGerencial: TppLabel;
    qRelDemonstrativo: TQuery;
    dsRelDemonstrativo: TDataSource;
    ppDBText29: TppDBText;
    ppDBText26: TppDBText;
    qCadastroLiberacaoPAGREC: TIntegerField;
    ppdbRelDemonstrativo: TppDBPipeline;
    qVisaoDetalheCODCPG: TStringField;
    dsRelDemonstrativoCompra: TDataSource;
    qRelDemonstrativoCompra: TQuery;
    dsRelDemonstrativoFrete: TDataSource;
    qRelDemonstrativoFrete: TQuery;
    qGerencialCODCPG: TStringField;
    qRelDemonstrativoCODFILIAL: TSmallintField;
    qRelDemonstrativoCODCOLIGADA: TSmallintField;
    qRelDemonstrativoCODCFO: TStringField;
    qRelDemonstrativoNOME: TStringField;
    qRelDemonstrativoCODIGOPRD: TStringField;
    qRelDemonstrativoIDPRD: TIntegerField;
    qRelDemonstrativoDESCRICAO: TStringField;
    qRelDemonstrativoCODCPG: TStringField;
    qRelDemonstrativoQTDEPESAGEM: TFloatField;
    qRelDemonstrativoVALORPESAGEM: TFloatField;
    qRelDemonstrativoQTDECOMNOTA: TFloatField;
    qRelDemonstrativoVALORCOMNOTA: TFloatField;
    qRelDemonstrativoQTDEPESAGEM_COMPRA: TFloatField;
    qRelDemonstrativoVALORPESAGEM_COMPRA: TFloatField;
    qRelDemonstrativoQTDEFRETE: TFloatField;
    qRelDemonstrativoVALORFRETE: TFloatField;
    qRelDemonstrativoQTDEDIFERENCA: TFloatField;
    qRelDemonstrativoVALORDIFERENCA: TFloatField;
    qRelDemonstrativoCompraCODFILIAL: TSmallintField;
    qRelDemonstrativoCompraCODCOLIGADA: TSmallintField;
    qRelDemonstrativoCompraCODCFO: TStringField;
    qRelDemonstrativoCompraNOME: TStringField;
    qRelDemonstrativoCompraCODIGOPRD: TStringField;
    qRelDemonstrativoCompraIDPRD: TIntegerField;
    qRelDemonstrativoCompraDESCRICAO: TStringField;
    qRelDemonstrativoCompraCODCPG: TStringField;
    qRelDemonstrativoFreteCODFILIAL: TSmallintField;
    qRelDemonstrativoFreteCODCOLIGADA: TSmallintField;
    qRelDemonstrativoFreteCODCFO: TStringField;
    qRelDemonstrativoFreteNOME: TStringField;
    qRelDemonstrativoFreteCODIGOPRD: TStringField;
    qRelDemonstrativoFreteIDPRD: TIntegerField;
    qRelDemonstrativoFreteDESCRICAO: TStringField;
    qRelDemonstrativoFreteCODCPG: TStringField;
    qRelDemonstrativoFreteQTDEPESAGEM: TFloatField;
    qRelDemonstrativoFreteVALORPESAGEM: TFloatField;
    qRelDemonstrativoFreteQTDECOMNOTA: TFloatField;
    qRelDemonstrativoFreteVALORCOMNOTA: TFloatField;
    qRelDemonstrativoFreteQTDEPESAGEM_COMPRA: TFloatField;
    qRelDemonstrativoFreteVALORPESAGEM_COMPRA: TFloatField;
    qRelDemonstrativoFreteQTDEFRETE: TFloatField;
    qRelDemonstrativoFreteVALORFRETE: TFloatField;
    qRelDemonstrativoFreteQTDEDIFERENCA: TFloatField;
    qRelDemonstrativoFreteVALORDIFERENCA: TFloatField;
    qRelDemonstrativoCompraQTDEPESAGEM: TFloatField;
    qRelDemonstrativoCompraVALORPESAGEM: TFloatField;
    qRelDemonstrativoCompraQTDECOMNOTA: TFloatField;
    qRelDemonstrativoCompraVALORCOMNOTA: TFloatField;
    qRelDemonstrativoCompraQTDEPESAGEM_COMPRA: TFloatField;
    qRelDemonstrativoCompraVALORPESAGEM_COMPRA: TFloatField;
    qRelDemonstrativoCompraQTDEFRETE: TFloatField;
    qRelDemonstrativoCompraVALORFRETE: TFloatField;
    qRelDemonstrativoCompraQTDEDIFERENCA: TFloatField;
    qRelDemonstrativoCompraVALORDIFERENCA: TFloatField;
    ppDBRelDemonstrativoCompra: TppDBPipeline;
    ppDBRelDemonstrativoFrete: TppDBPipeline;
    ppSubReport1: TppSubReport;
    ppChildReport1: TppChildReport;
    ppTitleBand1: TppTitleBand;
    ppDetailBand4: TppDetailBand;
    ppSummaryBand4: TppSummaryBand;
    ppLabel49: TppLabel;
    ppLabel58: TppLabel;
    ppLabel59: TppLabel;
    ppLine4: TppLine;
    ppLabel61: TppLabel;
    ppDBText21: TppDBText;
    ppDBText22: TppDBText;
    ppDBText27: TppDBText;
    pplbUnitarioCompra: TppLabel;
    ppLabel60: TppLabel;
    ppSubReport3: TppSubReport;
    ppChildReport3: TppChildReport;
    ppDetailBand6: TppDetailBand;
    ppSummaryBand6: TppSummaryBand;
    ppShape21: TppShape;
    ppLabel53: TppLabel;
    ppLabel70: TppLabel;
    ppLabel71: TppLabel;
    ppLabel72: TppLabel;
    ppLabel73: TppLabel;
    ppLine6: TppLine;
    pplbTotalCompra: TppLabel;
    pplbTotalVenda: TppLabel;
    pplbTotalFrete: TppLabel;
    pplbTotalGeral: TppLabel;
    ppShape23: TppShape;
    ppLabel64: TppLabel;
    pplbVencimento2: TppLabel;
    ppDBCalc21: TppDBCalc;
    ppLabel74: TppLabel;
    qCadastroLiberacaoDATAEMISSAO: TDateTimeField;
    dsVisaoResumoFrete: TDataSource;
    qVisaoResumoFrete: TQuery;
    qVisaoDetalheFrete: TQuery;
    dsVisaoDetalheFrete: TDataSource;
    qVisaoResumoFreteCODCOLIGADA: TSmallintField;
    qVisaoResumoFreteTRANSPORTADORA: TStringField;
    qVisaoResumoFreteCODCFO_TRA: TStringField;
    qVisaoResumoFreteQTDE: TFloatField;
    qVisaoResumoFreteVALOR: TFloatField;
    qVisaoDetalheFreteCODCOLIGADA: TSmallintField;
    qVisaoDetalheFreteCODFILIAL: TSmallintField;
    qVisaoDetalheFreteTRANSPORTADORA: TStringField;
    qVisaoDetalheFreteCODCPG: TStringField;
    qVisaoDetalheFreteCODCCUSTO: TStringField;
    qVisaoDetalheFretePRODUTO: TStringField;
    qVisaoDetalheFreteCODCFO_TRA: TStringField;
    qVisaoDetalheFreteCODTB1FLX: TStringField;
    qVisaoDetalheFreteDESCRICAO: TStringField;
    qVisaoDetalheFreteQTDE: TFloatField;
    qVisaoDetalheFreteVALOR: TFloatField;
    pprRelGerencialFretePagar: TppReport;
    ppHeaderBand4: TppHeaderBand;
    ppShape22: TppShape;
    ppLabel75: TppLabel;
    ppLabel76: TppLabel;
    ppSystemVariable10: TppSystemVariable;
    ppLabel77: TppLabel;
    ppSystemVariable11: TppSystemVariable;
    ppLabel78: TppLabel;
    ppSystemVariable12: TppSystemVariable;
    ppShape24: TppShape;
    ppLabel79: TppLabel;
    pplbPeriodo3: TppLabel;
    pplbQuinzena2: TppLabel;
    ppShape30: TppShape;
    ppLabel86: TppLabel;
    ppLabel95: TppLabel;
    ppLine3: TppLine;
    ppLabel96: TppLabel;
    ppLabel97: TppLabel;
    ppShape31: TppShape;
    ppLabel98: TppLabel;
    ppLabel99: TppLabel;
    ppDetailBand7: TppDetailBand;
    ppDBText33: TppDBText;
    ppDBText42: TppDBText;
    pplbVencimentoGerencial2: TppLabel;
    ppSummaryBand7: TppSummaryBand;
    ppLabel101: TppLabel;
    ppDBCalc31: TppDBCalc;
    ppShape37: TppShape;
    ppLabel106: TppLabel;
    ppGroup4: TppGroup;
    ppGroupHeaderBand4: TppGroupHeaderBand;
    ppShape38: TppShape;
    ppDBText43: TppDBText;
    ppGroupFooterBand4: TppGroupFooterBand;
    ppShape39: TppShape;
    ppLabel107: TppLabel;
    ppDBCalc40: TppDBCalc;
    ppParameterList4: TppParameterList;
    ppdbRelGerencialFretePagar: TppDBPipeline;
    pplbValorLiquidoTotal: TppLabel;
    ppDBCalc23: TppDBCalc;
    ppDBCalc24: TppDBCalc;
    qLiberacaoTIPO: TStringField;
    qLiberacaoCODCPG: TStringField;
    qLiberacaoPAGREC: TIntegerField;
    qLiberacaoDATAEMISSAO: TDateTimeField;
    qLiberacaoIDCRMANALISEFECHAMENTOPAI: TIntegerField;
    ppSubReport2: TppSubReport;
    ppChildReport2: TppChildReport;
    ppTitleBand2: TppTitleBand;
    ppLabel63: TppLabel;
    ppLabel65: TppLabel;
    ppLabel66: TppLabel;
    ppLine5: TppLine;
    ppLabel67: TppLabel;
    ppLabel69: TppLabel;
    ppDetailBand5: TppDetailBand;
    ppDBText28: TppDBText;
    ppDBText30: TppDBText;
    ppDBText31: TppDBText;
    pplbUnitarioFrete: TppLabel;
    ppSummaryBand5: TppSummaryBand;
    ppDBCalc22: TppDBCalc;
    ppDBCalc25: TppDBCalc;
    qVisaoDetalheDATAVENCIMENTO: TDateTimeField;
    qGerencialDESCRICAOCOMPLETA: TStringField;
    qVisaoDetalheOBSERVACAOPRODUTO: TStringField;
    qGerencialOBSERVACAOPRODUTO: TStringField;
    qRelDemonstrativoDESCRICAOCOMPLETA: TStringField;
    qRelDemonstrativoOBSERVACAOPRODUTO: TStringField;
    qLiberacaoOBSERVACAOPRODUTO: TStringField;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppLine2: TppLine;
    ppLine7: TppLine;
    ppDBText32: TppDBText;
    procedure DataModuleCreate(Sender: TObject);
    procedure qVisaoDetalheAfterOpen(DataSet: TDataSet);
    procedure ppHeaderBand1BeforeGenerate(Sender: TObject);
    procedure qLiberacaoAfterOpen(DataSet: TDataSet);
    procedure qLiberacaoAfterScroll(DataSet: TDataSet);
    procedure qVisaoDetalheCalcFields(DataSet: TDataSet);
    procedure ppDetailBand2BeforeGenerate(Sender: TObject);
    procedure ppHeaderBand2BeforeGenerate(Sender: TObject);
    procedure qVisaoResumoCalcFields(DataSet: TDataSet);
    procedure qVisaoResumoAfterOpen(DataSet: TDataSet);
    procedure ppHeaderBand3BeforeGenerate(Sender: TObject);
    procedure ppDetailBand3BeforeGenerate(Sender: TObject);
    procedure ppDetailBand1BeforeGenerate(Sender: TObject);
    procedure ppDetailBand4BeforeGenerate(Sender: TObject);
    procedure ppDetailBand5BeforeGenerate(Sender: TObject);
    procedure ppSummaryBand6BeforeGenerate(Sender: TObject);
    procedure ppHeaderBand4BeforeGenerate(Sender: TObject);
    procedure ppDetailBand7BeforeGenerate(Sender: TObject);
    procedure qGerencialCalcFields(DataSet: TDataSet);
    procedure qRelDemonstrativoCalcFields(DataSet: TDataSet);
    procedure ppGroupFooterBand3BeforeGenerate(Sender: TObject);
  private
    { Private declarations }
    TotalVenda, TotalCompra, TotalFrete, ValorLiquidoTotal : Real;
    CodCPG : String;
  public
    { Public declarations }
    Periodo, sqlResumoFrete, sqlResumoFretePagar, sqlResumoSN, sqlResumoCN, sqlResumoCalcario, sqlResumoCompra,
    sqlDetalheFrete, sqlDetalheFretePagar, sqlDetalheSN, sqlDetalheCN, sqlDetalheCalcario, sqlDetalheCompra,
    sqlLiberacao,TipoImpressao : String;
  end;

var
  dmGerencial: TdmGerencial;

implementation

uses untVisaoGerencial, untVisaoGerencialDetalhe, uVisaoLiberacaoGerencial,
  uMain, JvToolEdit, uFuncCustom, uDM;

{$R *.dfm}

procedure TdmGerencial.DataModuleCreate(Sender: TObject);
begin
  TipoImpressao := '';
  Periodo := '';

  sqlResumoFrete := ' SELECT A.CODCOLIGADA, ' +
                    '        A.CODFILIAL, ' +
                    '        A.CODCFO , ' +
                    '        A.CODCOLCFO, ' + 
                    '        E.NOME, ' +
                    '        0.0 QTDEPESAGEM , ' +
                    '        0.0 VALORPESAGEM, ' +
                    '        0.0 QTDECOMNOTA, ' +
                    '        0.0 VALORCOMNOTA, ' +
                    '        0.0 QTDEPESAGEM_COMPRA, ' +
                    '        0.0 VALORPESAGEM_COMPRA, ' +
                    '        CAST (SUM(C.PESOLIQUIDOTOTAL/1000) AS FLOAT) AS QTDEFRETE, ' +
                    '        CAST (SUM(CASE WHEN I.IDTIPOVEICULO=''1'' THEN ((C.PESOLIQUIDOTOTAL/1000)* ISNULL(G.VRFRETE,0)) ELSE ' +
                    '              CASE WHEN I.IDTIPOVEICULO=''3'' THEN ((C.PESOLIQUIDOTOTAL/1000)* ISNULL(G.VRFRETE2,0)) ELSE 0 END END )AS FLOAT) AS VALORFRETE, ' +
                    '        MAX(F.CODCXAGERENCIAL) CODCXAGERENCIAL, ' +
                    '        MAX(F.CODCPG) CODCPG, ' + 
                    '        MAX(F.CODCCUSTOGERENCIAL) CODCCUSTOGERENCIAL ' + 
                    ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO E, ' + 
                    '      CRMINDEX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H , CRMVEICULO I, CRMVEICULOTRANSPORTADORA J, CRMCALCFRETE K ' +
                    ' WHERE       A.CODCOLIGADA = B.CODCOLIGADA ' +
                    '         AND A.IDMOV = B.IDMOV ' +
                    '         AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                    '         AND B.IDPESAGEM = C.IDPESAGEM ' + 
                    '         AND B.IDPRD = D.IDPRD ' + 
                    '         AND B.CODCOLIGADA = D.CODCOLIGADA ' + 
                    '         AND A.CODCFO = E.CODCFO ' + 
                    '         AND A.CODCOLCFO = E.CODCOLIGADA ' + 
                    '         AND A.CODCFO = F.CODCFO ' + 
                    '         AND A.CODCOLIGADA = F.CODCOLIGADA ' + 
                    '         AND F.CODCOLIGADA = G.CODCOLIGADA ' +
                    '         AND F.IDINDEX = G.IDINDEX ' +
                    '         AND G.CODCOLIGADA = C.CODCOLIGADA ' + 
                    '         AND E.CODCOLIGADA = H.CODCOLCFO ' + 
                    '         AND E.CODCFO = H.CODCFO ' + 
                    '         AND C.CODCOLIGADA=I.CODCOLIGADA ' + 
                    '         AND C.IDVEICULO=I.IDVEICULO ' + 
                    '         AND I.CODCOLIGADA=J.CODCOLIGADA ' + 
                    '         AND I.IDVEICULO=J.IDVEICULO ' +
                    '         AND A.CODCOLCFO = K.CODCOLCFO ' +
                    '         AND A.CODCFO = K.CODCFO ' +
                    '         AND J.CODTRANSPORTADORA = K.CODTRANSPORTADORA ' +
//                    '         AND J.CODTRANSPORTADORA = ''000032'' ' +
                    '         AND CAST(G.IDPRD2 AS VARCHAR ) + ''-'' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2 ' +
                    '         AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                    '         AND C.IDPESAGEM NOT IN (SELECT IDPESAGEM FROM CRMPESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                    '         AND A.CODCOLIGADA = :CODCOLIGADA ' +
                    '         AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                    '         AND A.CODFILIAL = :CODFILIAL ' +
                    '         AND A.TIPOMOVIMENTO <> ''3'' ' +
                    '         AND C.STATUS <> ''2'' ';

  sqlResumoSN := ' SELECT A.CODCOLIGADA, ' +
                 '        A.CODFILIAL, ' +
                 '        A.CODCFO , ' +
                 '        A.CODCOLCFO, ' +
                 '        E.NOME, ' +
                 '        CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM , ' +
                 '        CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * CASE ISNULL(ROUND(G.VROP2, 2), 0) WHEN 0 THEN ROUND(G.VROP1, 2) ELSE ROUND(G.VROP2, 2) END) AS FLOAT) as VALORPESAGEM, ' +
                 '        0.0 QTDECOMNOTA, ' +
                 '        0.0 VALORCOMNOTA, ' +
                 '        0.0 QTDEPESAGEM_COMPRA, ' +
                 '        0.0 VALORPESAGEM_COMPRA, ' +
                 '        0.0 QTDEFRETE, ' +
                 '        0.0 VALORFRETE, ' +
                 '        MAX(F.CODCXAGERENCIAL) CODCXAGERENCIAL, ' +
                 '        MAX(F.CODCPG) CODCPG, ' +
                 '        MAX(F.CODCCUSTOGERENCIAL) CODCCUSTOGERENCIAL ' +
                 ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO E, CRMINDEX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H ' +
                 ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '   AND A.IDMOV = B.IDMOV ' +
                 '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                 '   AND B.IDPESAGEM = C.IDPESAGEM ' +
                 '   AND B.IDPRD = D.IDPRD ' +
                 '   AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                 '   AND A.CODCFO = E.CODCFO ' +
                 '   AND A.CODCOLCFO = E.CODCOLIGADA ' +
                 '   AND A.CODCFO = F.CODCFO ' +
                 '   AND A.CODCOLIGADA = F.CODCOLIGADA ' +
                 '   AND F.CODCOLIGADA = G.CODCOLIGADA ' +
                 '   AND F.IDINDEX = G.IDINDEX ' +
                 '   AND G.CODCOLIGADA = C.CODCOLIGADA ' +
                 '   AND E.CODCOLIGADA = H.CODCOLCFO ' +
                 '   AND E.CODCFO = H.CODCFO ' +
                 '   AND CAST(G.IDPRD2 AS VARCHAR ) + ''-'' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2 ' +
                 '   AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                 '   AND C.IDPESAGEM NOT IN (SELECT IDPESAGEM FROM CRMPESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                 '   AND A.CODCOLIGADA = :CODCOLIGADA ' +
                 '   AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                 '   AND A.CODFILIAL = :CODFILIAL ' +
                 '   AND A.TIPOMOVIMENTO <> ''3'' ' +
                 '   AND C.STATUS <> ''2'' ';

  sqlResumoCN := ' SELECT A.CODCOLIGADA, ' +
                 '        A.CODFILIAL, ' +
                 '        D.CODCFO, ' +
                 '        A.CODCOLCFO, ' +
                 '        D.NOME, ' +
                 '        0.0 QTDEPESAGEM, ' +
                 '        0.0 VALORPESAGEM, ' +
                 '        SUM(B.QUANTIDADE) QTDECOMNOTA, ' +
                 '        SUM(B.VALORTOTALITEM) VALORCOMNOTA, ' +
                 '        0.0 QTDEPESAGEM_COMPRA, ' +
                 '        0.0 VALORPESAGEM_COMPRA, ' +
                 '        0.0 QTDEFRETE, ' +
                 '        0.0 VALORFRETE, ' +
                 '        NULL CODCXAGERENCIAL, ' +
                 '        NULL CODCPG, ' +
                 '        NULL CODCCUSTOGERENCIAL ' +
                 ' FROM TMOV A, TITMMOV B, TPRD C,  FCFO D, CRMCLIENTEDEPARAPRODUTO F ' +
                 ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '   AND A.IDMOV = B.IDMOV ' +
                 '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                 '   AND B.IDPRD = C.IDPRD ' +
                 '   AND A.CODCOLCFO = D.CODCOLIGADA ' +
                 '   AND A.CODCFO = D.CODCFO ' +
                 '   AND D.CODCOLIGADA = F.CODCOLCFO ' +
                 '   AND D.CODCFO = F.CODCFO ' +
                 '   AND A.CODFILIAL IN (1,5) ' +
                 '   AND A.CODCOLIGADA = :CODCOLIGADA ' +
                 '   AND A.DATAEMISSAO BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                 '   AND A.CODTMV IN (''2.2.10'', ''2.2.12'', ''2.2.20'',''2.2.21'', ''2.2.30'') ' +
                 '   AND A.STATUS <> ''C'' ' +
//                 '   AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE CODCOLIGADA = A.CODCOLIGADA AND STATUS = ''A'') ' +
                 '   AND A.IDMOV NOT IN (SELECT IDMOV FROM TMOVGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
//                 '   AND A.CODCOLIGADA = E.CODCOLDESTINO ' +
//                 '   AND A.IDMOV = E.IDMOVDESTINO ' +
                 '   AND A.IDMOV NOT IN (SELECT IDMOVDESTINO FROM TMOVRELAC WHERE TIPORELAC = ''V'') ' +
                 '   AND A.CODFILIAL = :CODFILIAL ';

  sqlResumoCalcario := ' SELECT A.CODCOLIGADA, ' +
                       '        A.CODFILIAL, ' +
                       '        E.CODCFO, ' +
                       '        A.CODCOLCFO, ' +
                       '        E.NOME, ' +
                       '        CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM , ' +
                       '        CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * isnull(B.PRECOUNITARIO, 0)) AS FLOAT) as VALORPESAGEM, ' +
                       '        0.0 QTDECOMNOTA, ' +
                       '        0.0 VALORCOMNOTA, ' +
                       '        0.0 QTDEPESAGEM_COMPRA, ' +
                       '        0.0 VALORPESAGEM_COMPRA, ' +
                       '        0.0 QTDEFRETE, ' +
                       '        0.0 VALORFRETE, ' +
                       '        NULL CODCXAGERENCIAL, ' +
                       '        NULL CODCPG, ' +
                       '        NULL CODCCUSTOGERENCIAL ' +
                       ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO E, CRMCLIENTEDEPARAPRODUTO F ' +
                       ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                       '   AND A.IDMOV = B.IDMOV ' +
                       '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                       '   AND B.IDPESAGEM = C.IDPESAGEM ' +
                       '   AND B.IDPRD = D.IDPRD  ' +
                       '   AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                       '   AND A.CODCFO = E.CODCFO ' +
                       '   AND A.CODCOLCFO = E.CODCOLIGADA ' +
                       '   AND A.CODCOLIGADA = :CODCOLIGADA ' +
                       '   AND E.CODCOLIGADA = F.CODCOLCFO ' +
                       '   AND E.CODCFO = F.CODCFO ' +
                       '   AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                       '   AND C.IDPESAGEM NOT IN (SELECT IDPESAGEM FROM CRMPESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                       '   AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                       '   AND C.STATUS <> ''2'' ' +
                       '   AND A.TIPOMOVIMENTO = ''2'' ' +
                       '   AND A.CODFILIAL = :CODFILIAL ';

  sqlResumoCompra := ' SELECT A.CODCOLIGADA, ' +
                     '        A.CODFILIAL, ' +
                     '        A.CODCFO , ' +
                     '        A.CODCOLCFO, ' +
                     '        E.NOME, ' +
                     '        0.0 QTDEPESAGEM , ' +
                     '        0.0 VALORPESAGEM, ' +
                     '        0.0 QTDECOMNOTA, ' +
                     '        0.0 VALORCOMNOTA, ' +
                     '        CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM_COMPRA , ' +
                     '        CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * ISNULL(B.PRECOUNITARIO, 0)) AS FLOAT) as VALORPESAGEM_COMPRA, ' +
//                     '        CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * CASE ISNULL(ROUND(G.VROP2, 2), 0) WHEN 0 THEN ROUND(G.VROP1, 2) ELSE ROUND(G.VROP2, 2) END) AS FLOAT) as VALORPESAGEM_COMPRA, ' +
                     '        0.0 QTDEFRETE, ' +
                     '        0.0 VALORFRETE, ' +
                     '        MAX(F.CODCXAGERENCIAL) CODCXAGERENCIAL, ' +
                     '        MAX(F.CODCPG) CODCPG, ' +
                     '        MAX(F.CODCCUSTOGERENCIAL) CODCCUSTOGERENCIAL ' +
                     ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO E, CRMINDEX F , CRMCLIENTEDEPARAPRODUTO H ' +
                     ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                     '   AND A.IDMOV = B.IDMOV ' +
                     '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                     '   AND B.IDPESAGEM = C.IDPESAGEM ' +
                     '   AND B.IDPRD = D.IDPRD ' +
                     '   AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                     '   AND A.CODCFO = E.CODCFO ' +
                     '   AND A.CODCOLCFO = E.CODCOLIGADA ' +
                     '   AND A.CODCFO = F.CODCFO ' +
                     '   AND A.CODCOLIGADA = F.CODCOLIGADA ' +
//                     '   AND F.CODCOLIGADA = G.CODCOLIGADA ' +
//                     '   AND F.IDINDEX = G.IDINDEX ' +
//                     '   AND G.CODCOLIGADA = C.CODCOLIGADA ' +
                     '   AND E.CODCOLIGADA = H.CODCOLCFO ' +
                     '   AND E.CODCFO = H.CODCFO ' +
//                     '   AND CAST(G.IDPRD2 AS VARCHAR ) + ''-'' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2 ' +
                     '   AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
//                     '   AND C.IDPESAGEM NOT IN (SELECT IDPESAGEM FROM CRMPESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                     '   AND A.CODCOLIGADA = :CODCOLIGADA ' +
                     '   AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                     '   AND A.TIPOMOVIMENTO = ''3'' ' +
                     '   AND A.CODFILIAL = :CODFILIAL ' +
                     '   AND C.STATUS <> ''2'' ';

  sqlResumoFretePagar := ' SELECT X.CODCOLIGADA, ' +
                         '        X.TRANSPORTADORA, ' +
                         '        X.CODCFO_TRA, ' +
                         '        SUM(X.PESOLIQUIDOTOTAL) QTDE, ' + 
                         '        SUM(X.FRETEBRUTO)VALOR ' +
                         '   FROM( ' +
                         '         SELECT A.CODCOLIGADA, ' +
                         '                H.NOME TRANSPORTADORA, ' +
                         '                H.CODCFO CODCFO_TRA, ' +
                         '                C.DATACRIACAO, ' +
                         '                F.CODCFO, ' + 
                         '                F.NOMEFANTASIA NOME, ' +
                         '                (C.PESOLIQUIDOTOTAL / 1000 ) PESOLIQUIDOTOTAL, ' +
                         '                E.PLACA PLACA, ' +
                         '                D.CODIGOPRD, ' + 
                         '                D.NOMEFANTASIA PRODUTO, ' + 
                         '                D.CODTB4FAT CODTB1FLX, ' +
                         '                A.CODFILIAL, ' +
                         '                CASE ' +
                         '                  WHEN D.CODIGOPRD IN (''01.00001'') THEN ' +
                         '                    (A.VALORFRETE2 * ( C.PESOLIQUIDOTOTAL / 1000) ) * I.FATOR1 ' +
                         '                  WHEN D.CODIGOPRD IN (''01.00010'',''01.00040'') THEN ' +
                         '                    (A.VALORFRETE2 * ( C.PESOLIQUIDOTOTAL / 1000) ) * I.FATOR2 ' +
                         '                  WHEN D.CODIGOPRD IN (''01.00013'',''01.00014'') THEN ' +
                         '                    (A.VALORFRETE2 * ( C.PESOLIQUIDOTOTAL / 1000) ) * I.FATOR3 ' +
                         '                  ELSE 0 ' +
                         '                END AS FRETEBRUTO ' +
                         '          FROM CRMMOVIMENTO A, ' + 
                         '               CRMITMMOVIMENTO B, ' +
                         '               CRMPESAGEM C, ' + 
                         '               TPRD D, ' + 
                         '               CRMVEICULO E, ' + 
                         '               FCFO F, ' + 
                         '               CRMVEICULOTRANSPORTADORA G, ' + 
                         '               CRMTRANSPORTADORA H, ' + 
                         '               CRMPARAMETROS I ' +
                         '         WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                         '           AND A.IDMOV = B.IDMOV ' +
                         '           AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                         '           AND B.IDPESAGEM = C.IDPESAGEM ' +
                         '           AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                         '           AND B.IDPRD = D.IDPRD ' +
                         '           AND C.CODCOLIGADA = E.CODCOLIGADA ' +
                         '           AND C.IDVEICULO = E.IDVEICULO ' +
                         '           AND A.CODCOLCFO = F.CODCOLIGADA ' +
                         '           AND A.CODCFO = F.CODCFO ' +
                         '           AND E.CODCOLIGADA = G.CODCOLIGADA ' + 
                         '           AND E.IDVEICULO = G.IDVEICULO ' + 
                         '           AND G.CODCOLIGADA = H.CODCOLIGADA ' + 
                         '           AND G.CODTRANSPORTADORA = H.CODTRANSPORTADORA ' +
                         '           AND A.CODCOLIGADA = I.CODCOLIGADA ' + 
                         '           AND A.CODFILIAL = C.CODFILIAL ' +
                         '           AND A.TIPOMOVIMENTO <> ''3'' ' +
                         '           AND A.VALORFRETE2 > 0 ' +
                         '           AND C.STATUS <> 2 ' +
                         '           AND C.CODFILIAL in (1,5) ' +
                         '           AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                         '           AND C.IDPESAGEM NOT IN (SELECT IDPESAGEM FROM CRMPESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                         '           AND H.CONTROLAFRETE = ''S'' ' +
                         '           AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                         '           AND A.CODCOLIGADA = :CODCOLIGADA' +
                         '           AND ISNULL(H.CONTROLAFRETE,''S'') = ''S'') X ';

  sqlDetalheFrete := '  SELECT A.CODFILIAL, ' +
                     '         A.CODCOLIGADA, ' +
                     '         E.CODCFO, ' + 
                     '         E.NOME, ' + 
                     '         D.CODIGOPRD, ' + 
                     '         D.IDPRD, ' + 
                     '         D.DESCRICAO, ' +
                     '         NULL QTDEPESAGEM , ' + 
                     '         NULL as VALORPESAGEM, ' + 
                     '         NULL QTDECOMNOTA, ' + 
                     '         NULL VALORCOMNOTA, ' + 
                     '         NULL QTDEPESAGEM_COMPRA, ' +
                     '         NULL VALORPESAGEM_COMPRA, ' +
                     '         CAST (SUM(C.PESOLIQUIDOTOTAL/1000)AS FLOAT) AS QTDEFRETE, ' +
                     '         CAST (SUM(CASE WHEN I.IDTIPOVEICULO=''1'' THEN ((C.PESOLIQUIDOTOTAL/1000)* ISNULL(G.VRFRETE,0)) ELSE ' +
                     '                    CASE WHEN I.IDTIPOVEICULO=''3'' THEN ((C.PESOLIQUIDOTOTAL/1000)* ISNULL(G.VRFRETE2,0)) ELSE 0 END END )AS FLOAT) AS VALORFRETE, ' +
//                     '         (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG, ' +
                     '         A.CODCPG, ' +
                     '         MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' +
                     '  FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, ' +
                     '        FCFO E, CRMINDEX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H ,  CRMVEICULO I, CRMVEICULOTRANSPORTADORA J, CRMCALCFRETE K ' +
                     '  WHERE  A.CODCOLIGADA = B.CODCOLIGADA ' + 
                     '         AND A.IDMOV = B.IDMOV ' + 
                     '         AND B.CODCOLIGADA = C.CODCOLIGADA ' + 
                     '         AND B.IDPESAGEM = C.IDPESAGEM ' + 
                     '         AND B.IDPRD = D.IDPRD ' + 
                     '         AND B.CODCOLIGADA = D.CODCOLIGADA ' + 
                     '         AND A.CODCFO = E.CODCFO ' + 
                     '         AND A.CODCOLCFO = E.CODCOLIGADA ' + 
                     '         AND A.CODCFO = F.CODCFO ' + 
                     '         AND A.CODCOLIGADA = F.CODCOLIGADA ' + 
                     '         AND F.CODCOLIGADA = G.CODCOLIGADA ' + 
                     '         AND F.IDINDEX = G.IDINDEX ' + 
                     '         AND G.CODCOLIGADA = C.CODCOLIGADA ' + 
                     '         AND E.CODCOLIGADA = H.CODCOLCFO ' + 
                     '         AND E.CODCFO = H.CODCFO ' + 
                     '         AND C.CODCOLIGADA=I.CODCOLIGADA ' + 
                     '         AND C.IDVEICULO=I.IDVEICULO ' + 
                     '         AND I.CODCOLIGADA=J.CODCOLIGADA ' + 
                     '         AND I.IDVEICULO=J.IDVEICULO ' +
                     '         AND A.CODCOLCFO = K.CODCOLCFO ' +
                     '         AND A.CODCFO = K.CODCFO ' +
                     '         AND J.CODTRANSPORTADORA = K.CODTRANSPORTADORA ' +
                     '         AND CAST(G.IDPRD2 AS VARCHAR ) + ''-'' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2 ' +
                     '         AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                     '         AND C.IDPESAGEM NOT IN (SELECT IDPESAGEM FROM CRMPESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' + 
                     '         AND A.CODCOLIGADA = :CODCOLIGADA ' +
                     '         AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                     '         AND A.CODFILIAL = :CODFILIAL ' +
                     '         AND A.TIPOMOVIMENTO<>''3'' ' +
                     '         AND C.STATUS <> ''2'' ';

  sqlDetalheFretePagar := ' SELECT X.CODCOLIGADA, ' +
                          '        X.CODFILIAL, ' +
                          '        X.TRANSPORTADORA, ' +
                          '        X.CODCPG, ' +
                          '        X.CODCCUSTO, ' +
                          '        X.PRODUTO, ' +
                          '        X.CODCFO_TRA, ' +
                          '        X.CODTB1FLX, ' +
                          '        (SELECT K.DESCRICAO FROM FTB1 K WHERE K.CODCOLIGADA = X.CODCOLIGADA AND K.CODTB1FLX = X.CODTB1FLX)DESCRICAO, ' +
                          '        SUM(X.PESOLIQUIDOTOTAL) QTDE, ' +
                          '        SUM(X.FRETEBRUTO)VALOR ' +
                          '   FROM ( SELECT A.CODCOLIGADA, ' +
                          '                 CASE A.CODFILIAL ' +
                          '                   WHEN 5 THEN 1 ' +
                          '                   ELSE A.CODFILIAL ' +
                          '                 END AS CODFILIAL,  ' +
                          '                 H.NOME TRANSPORTADORA, ' +
                          '                 H.CODCPG, ' +
                          '                 H.CODCCUSTO, ' +
                          '                 H.CODCFO CODCFO_TRA, ' +
                          '                 C.DATACRIACAO, ' +
                          '                 F.CODCFO, ' +
                          '                 F.NOMEFANTASIA NOME, ' +
                          '                 (C.PESOLIQUIDOTOTAL / 1000 ) PESOLIQUIDOTOTAL, ' +
                          '                 E.PLACA PLACA, ' +
                          '                 CASE WHEN D.CODIGOPRD IN (''01.00010'', ''01.00040'') THEN ''01.00010'' ' +
                          '                      WHEN D.CODIGOPRD IN (''01.00013'', ''01.00014'') THEN ''01.00013'' ' +
                          '                      WHEN D.CODIGOPRD = ''01.00001'' THEN D.CODIGOPRD ' +
                          '                      ELSE ''O'' ' +
                          '                 END AS CODIGOPRD, ' +
                          '                 CASE WHEN D.CODIGOPRD IN (''01.00010'', ''01.00040'')THEN ''PEDRA BRITADA (LAJÃO)'' ' +
                          '                      WHEN D.CODIGOPRD IN (''01.00013'', ''01.00014'')THEN ''LAJÃO BRUTO'' ' +
                          '                      WHEN D.CODIGOPRD = ''01.00001'' THEN D.NOMEFANTASIA ' +
                          '                      ELSE  ''O'' ' +
                          '                 END  AS  PRODUTO, ' +
                          '                 D.CODTB4FAT CODTB1FLX, ' +
                          '                 CASE ' +
                          '                   WHEN D.CODIGOPRD IN (''01.00001'') THEN ' +
                          '                     (A.VALORFRETE2 * ( C.PESOLIQUIDOTOTAL / 1000) ) * I.FATOR1 ' +
                          '                   WHEN D.CODIGOPRD IN (''01.00010'',''01.00040'') THEN ' +
                          '                     (A.VALORFRETE2 * ( C.PESOLIQUIDOTOTAL / 1000) ) * I.FATOR2 ' +
                          '                   WHEN D.CODIGOPRD IN (''01.00013'',''01.00014'') THEN ' +
                          '                     (A.VALORFRETE2 * ( C.PESOLIQUIDOTOTAL / 1000) ) * I.FATOR3 ' + 
                          '                   ELSE 0 ' + 
                          '                 END AS FRETEBRUTO ' +   
                          '            FROM CRMMOVIMENTO A, ' + 
                          '                 CRMITMMOVIMENTO B, ' + 
                          '                 CRMPESAGEM C, ' + 
                          '                 TPRD D, ' +
                          '                 CRMVEICULO E, ' + 
                          '                 FCFO F, ' + 
                          '                 CRMVEICULOTRANSPORTADORA G, ' +
                          '                 CRMTRANSPORTADORA H, ' + 
                          '                 CRMPARAMETROS I ' +
                          '           WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                          '             AND A.IDMOV = B.IDMOV ' +
                          '             AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                          '             AND B.IDPESAGEM = C.IDPESAGEM ' +
                          '             AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                          '             AND B.IDPRD = D.IDPRD ' +
                          '             AND C.CODCOLIGADA = E.CODCOLIGADA ' +
                          '             AND C.IDVEICULO = E.IDVEICULO ' +
                          '             AND A.CODCOLCFO = F.CODCOLIGADA ' +
                          '             AND A.CODCFO = F.CODCFO ' +
                          '             AND E.CODCOLIGADA = G.CODCOLIGADA ' +
                          '             AND E.IDVEICULO = G.IDVEICULO ' +
                          '             AND G.CODCOLIGADA = H.CODCOLIGADA ' +
                          '             AND G.CODTRANSPORTADORA = H.CODTRANSPORTADORA ' +
                          '             AND A.CODCOLIGADA = I.CODCOLIGADA ' +
                          '             AND A.CODFILIAL = C.CODFILIAL ' +
                          '             AND A.TIPOMOVIMENTO <> ''3'' ' +
                          '             AND A.VALORFRETE2 > 0 ' +
                          '             AND C.STATUS <> 2 ' +
                          '             AND C.CODFILIAL IN (1,5) ' +
                          '             AND H.CONTROLAFRETE = ''S'' ' +
                          '             AND A.CODCOLIGADA = :CODCOLIGADA ' +
                          '             AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                          '             AND C.IDPESAGEM NOT IN (SELECT IDPESAGEM FROM CRMPESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                          '             AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                          '             AND ISNULL(H.CONTROLAFRETE, ''S'') = ''S'') X ' +
                          '    WHERE X.CODCFO_TRA = :CODCFO_TRA ';


  sqlDetalheSN := ' SELECT A.CODFILIAL, ' +
                  '        A.CODCOLIGADA, ' +
                  '        E.CODCFO, ' +
                  '        E.NOME, ' +
                  '        D.CODIGOPRD, ' +
                  '        D.IDPRD, ' +
                  '        D.DESCRICAO, ' +
                  '        CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM , ' +
                  '        CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * CASE ISNULL(ROUND(G.VROP2, 2), 0) WHEN 0 THEN ROUND(G.VROP1, 2) ELSE ROUND(G.VROP2, 2) END) AS FLOAT) as VALORPESAGEM, ' +
                  '        NULL QTDECOMNOTA, ' +
                  '        NULL VALORCOMNOTA, ' +
                  '        NULL QTDEPESAGEM_COMPRA, ' +
                  '        NULL VALORPESAGEM_COMPRA, ' +
                  '        NULL QTDEFRETE, ' +
                  '        NULL VALORFRETE, ' +
                  '        A.CODCPG, ' +
                  '        MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' +
//                  '        (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG ' +
                  ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO E, CRMINDEX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H ' +
                  ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                  '   AND A.IDMOV = B.IDMOV ' +
                  '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                  '   AND B.IDPESAGEM = C.IDPESAGEM ' +
                  '   AND B.IDPRD = D.IDPRD ' +
                  '   AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                  '   AND A.CODCFO = E.CODCFO ' +
                  '   AND A.CODCOLCFO = E.CODCOLIGADA ' +
                  '   AND A.CODCFO = F.CODCFO ' +
                  '   AND A.CODCOLIGADA = F.CODCOLIGADA ' +
                  '   AND F.CODCOLIGADA = G.CODCOLIGADA ' +
                  '   AND F.IDINDEX = G.IDINDEX ' +
                  '   AND G.CODCOLIGADA = C.CODCOLIGADA ' +
                  '   AND E.CODCOLIGADA = H.CODCOLCFO ' +
                  '   AND E.CODCFO = H.CODCFO ' +
                  '   AND CAST(G.IDPRD2 AS VARCHAR ) + ''-'' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2 ' +
                  '   AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                  '   AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                  '   AND A.CODCOLIGADA = :CODCOLIGADA ' +
                  '   AND C.STATUS <> ''2'' ' +
                  '   AND A.TIPOMOVIMENTO <> ''3'' ' +
                  '   AND A.CODFILIAL = :CODFILIAL ';

  sqlDetalheCN := ' SELECT A.CODFILIAL, ' +
                  '        A.CODCOLIGADA, ' +
                  '        D.CODCFO, ' +
                  '        D.NOME, ' +
                  '        (SELECT H.CODIGOPRD ' +
                  '        FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                  '        WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                  '              F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                  '              G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                  '              G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                  '              F.CODCFO=D.CODCFO AND ' +
                  '              G.CODIGOPRDDE=C.CODIGOPRD) AS CODIGOPRD, ' +
                  '        (SELECT H.IDPRD ' +
                  '        FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                  '        WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                  '              F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                  '              G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                  '              G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                  '              F.CODCFO=D.CODCFO AND ' +
                  '              G.CODIGOPRDDE=C.CODIGOPRD) AS IDPRD, ' +
                  '        (SELECT H.DESCRICAO ' +
                  '        FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                  '        WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                  '              F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                  '              G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                  '              G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                  '              F.CODCFO=D.CODCFO AND ' +
                  '              G.CODIGOPRDDE=C.CODIGOPRD) AS DESCRICAO, ' +
                  '        NULL QTDEPESAGEM, ' +
                  '        NULL VALORPESAGEM, ' +
                  '        SUM(B.QUANTIDADE) QTDECOMNOTA, ' +
                  '        SUM(B.VALORTOTALITEM) VALORCOMNOTA, ' +
                  '        NULL QTDEPESAGEM_COMPRA, ' +
                  '        NULL VALORPESAGEM_COMPRA, ' +
                  '        NULL QTDEFRETE, ' +
                  '        NULL VALORFRETE, ' +
                  '        A.CODCPG, ' +
                  '        NULL OBSERVACAOPRODUTO ' +
//                  '        (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG ' +
                  ' FROM TMOV A, TITMMOV B, TPRD C,  FCFO D, CRMCLIENTEDEPARAPRODUTO F ' +
                  ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                  '   AND A.IDMOV = B.IDMOV ' +
                  '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                  '   AND B.IDPRD = C.IDPRD ' +
                  '   AND A.CODCOLCFO = D.CODCOLIGADA ' +
                  '   AND A.CODCFO = D.CODCFO ' +
                  '   AND A.CODFILIAL IN (1,5) ' +
//                  '   AND A.CODCOLIGADA = E.CODCOLDESTINO ' +
//                  '   AND A.IDMOV = E.IDMOVDESTINO ' +
                  '   AND D.CODCOLIGADA = F.CODCOLCFO ' +
                  '   AND D.CODCFO = F.CODCFO ' +
                  '   AND A.CODCOLIGADA = :CODCOLIGADA ' +
                  '   AND A.DATAEMISSAO BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                  '   AND A.IDMOV NOT IN (SELECT IDMOV FROM TMOVGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                  '   AND A.CODTMV IN (''2.2.10'', ''2.2.12'', ''2.2.20'',''2.2.21'', ''2.2.30'') ' +
                  '   AND A.STATUS <> ''C'' ' +
//                  '   AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE CODCOLIGADA = A.CODCOLIGADA AND STATUS = ''A'') ' +
                  '   AND A.IDMOV NOT IN (SELECT IDMOVDESTINO FROM TMOVRELAC WHERE TIPORELAC = ''V'') ' +
                  '   AND A.CODFILIAL = :CODFILIAL ';

  sqlDetalheCalcario := ' SELECT A.CODFILIAL, ' +
                        '        A.CODCOLIGADA, ' +
                        '        E.CODCFO, ' +
                        '        E.NOME, ' +
                        '        (SELECT H.CODIGOPRD ' +
                        '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                        '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                        '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                        '                G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                        '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                        '                F.CODCFO=E.CODCFO AND ' +
                        '                G.CODIGOPRDDE=D.CODIGOPRD) AS CODIGOPRD, ' +
                        '        (SELECT H.IDPRD ' +
                        '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                        '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                        '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                        '                G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                        '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                        '                F.CODCFO=E.CODCFO AND ' +
                        '                G.CODIGOPRDDE=D.CODIGOPRD) AS IDPRD, ' +
                        '        (SELECT H.DESCRICAO ' +
                        '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
                        '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' +
                        '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' +
                        '                G.CODCOLIGADA=H.CODCOLIGADA AND ' +
                        '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' +
                        '                F.CODCFO=E.CODCFO AND ' +
                        '                G.CODIGOPRDDE=D.CODIGOPRD) AS DESCRICAO, ' +
                        '        CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM , ' +
                        '        CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * isnull(B.PRECOUNITARIO, 0)) AS FLOAT) as VALORPESAGEM, ' +
                        '        NULL QTDECOMNOTA, ' +
                        '        NULL VALORCOMNOTA, ' +
                        '        NULL QTDEPESAGEM_COMPRA, ' +
                        '        NULL VALORPESAGEM_COMPRA, ' +
                        '        NULL QTDEFRETE, ' +
                        '        NULL VALORFRETE, ' +
                        '        A.CODCPG, ' +
                        '        MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' +
//                        '        (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG ' +
                        ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO E, CRMCLIENTEDEPARAPRODUTO F ' +
                        ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                        '   AND A.IDMOV = B.IDMOV ' +
                        '   AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                        '   AND B.IDPESAGEM = C.IDPESAGEM ' +               
                        '   AND B.IDPRD = D.IDPRD ' +
                        '   AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                        '   AND A.CODCFO = E.CODCFO ' +
                        '   AND A.CODCOLCFO = E.CODCOLIGADA ' +
                        '   AND A.CODCOLIGADA = :CODCOLIGADA ' +
                        '   AND E.CODCOLIGADA = F.CODCOLCFO ' +
                        '   AND E.CODCFO = F.CODCFO ' +
                        '   AND CAST(C.DATACRIACAO AS DATE) BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                        '   AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                        '   AND C.STATUS <> ''2'' ' +
                        '   AND A.TIPOMOVIMENTO = ''2'' ' +
                        '   AND A.CODFILIAL = :CODFILIAL ';

  sqlDetalheCompra := '  SELECT A.CODFILIAL, ' +
                      '         A.CODCOLIGADA, ' +
                      '         E.CODCFO, ' + 
                      '         E.NOME, ' + 
                      '         (SELECT H.CODIGOPRD ' + 
                      '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' + 
                      '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' + 
                      '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' + 
                      '                G.CODCOLIGADA=H.CODCOLIGADA AND ' + 
                      '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' + 
                      '                F.CODCFO=E.CODCFO AND ' + 
                      '                G.CODIGOPRDDE=D.CODIGOPRD) AS CODIGOPRD, ' + 
                      '         (SELECT H.IDPRD ' + 
                      '          FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' + 
                      '          WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' + 
                      '                F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' + 
                      '                G.CODCOLIGADA=H.CODCOLIGADA AND ' + 
                      '                G.CODIGOPRDPARA=H.CODIGOPRD AND ' + 
                      '                F.CODCFO=E.CODCFO AND ' + 
                      '                G.CODIGOPRDDE=D.CODIGOPRD) AS IDPRD, ' + 
                      '          (SELECT H.DESCRICAO ' +
                      '           FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' + 
                      '           WHERE F.CODCOLIGADA=G.CODCOLIGADA AND ' + 
                      '                 F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND ' + 
                      '                 G.CODCOLIGADA=H.CODCOLIGADA AND ' + 
                      '                 G.CODIGOPRDPARA=H.CODIGOPRD AND ' + 
                      '                 F.CODCFO=E.CODCFO AND ' + 
                      '                 G.CODIGOPRDDE=D.CODIGOPRD) AS DESCRICAO, ' + 
                      '           NULL QTDEPESAGEM , ' + 
                      '           NULL VALORPESAGEM, ' + 
                      '           NULL QTDECOMNOTA,  ' +
                      '           NULL VALORCOMNOTA , ' +
                      '           CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM_COMPRA , ' +
                      '           CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * ISNULL(B.PRECOUNITARIO, 0)) AS FLOAT) as VALORPESAGEM_COMPRA, ' +
                      '        NULL QTDEFRETE, ' +
                      '        NULL VALORFRETE, ' +
                      '        A.CODCPG, ' +
                      '        MAX(A.OBSERVACAOPRODUTO) OBSERVACAOPRODUTO ' +
//                      '        (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG ' +
                      ' FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, ' +
                      '      TPRD D, FCFO E, CRMCLIENTEDEPARAPRODUTO F ' + 
                      ' WHERE    A.CODCOLIGADA = B.CODCOLIGADA ' + 
                      '      AND A.IDMOV = B.IDMOV ' +
                      '      AND B.CODCOLIGADA = C.CODCOLIGADA ' + 
                      '      AND B.IDPESAGEM = C.IDPESAGEM ' +
                      '      AND B.IDPRD = D.IDPRD ' + 
                      '      AND B.CODCOLIGADA = D.CODCOLIGADA ' + 
                      '      AND A.CODCFO = E.CODCFO ' + 
                      '      AND A.CODCOLCFO = E.CODCOLIGADA ' + 
                      '      AND A.CODCOLIGADA = :CODCOLIGADA ' + 
                      '      AND E.CODCOLIGADA = F.CODCOLCFO ' + 
                      '      AND E.CODCFO = F.CODCFO ' +
                      '      AND A.TIPOMOVIMENTO = ''3'' ' +
                      '      AND CAST(C.DATACRIACAO AS DATE) BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                      '      AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL) ' +
                      '      AND C.STATUS <> ''2'' ' +
                      '      AND A.CODFILIAL = :CODFILIAL ';

  sqlLiberacao := ' SELECT A.*, ' +
                  '        B.NOME, ' +
                  '        C.DESCRICAO, ' +
                  '        D.DESCRICAO DESCRICAOTIPODOC ' +
                  '   FROM CRMANALISEFECHAMENTO A LEFT OUTER JOIN FTB1 C ON A.CODCOLIGADA = C.CODCOLIGADA AND A.CODTB1FLX = C.CODTB1FLX LEFT OUTER JOIN FTDO D ON A.CODCOLIGADA = D.CODCOLIGADA AND A.CODTDO = D.CODTDO, ' +
                  '        FCFO B ' +
                  '   WHERE ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0)) ' +
                  '     AND A.CODCFO = B.CODCFO ' +
                  '     AND A.CODCOLIGADA = :CODCOLIGADA ';

  qFCFO.Close;
  qFCFO.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
  qFCFO.Open;

  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;

  qFTB1.Close;
  qFTB1.ParamByName('CODCOLIGADA').Value := fmain.Empresa;

  if Trim(DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString) <> '' then
    qFTB1.Open;

  qTDO.Close;
  qTDO.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
  qTDO.Open;

  qFCXA.Close;
  qFCXA.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
  qFCXA.Open;

  qGCCUSTO.Close;
  qGCCUSTO.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
  qGCCUSTO.Open;

  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
  qFilial.Open;

  qTCPG.Close;
  qTCPG.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qTCPG.Open;
end;

procedure TdmGerencial.qVisaoDetalheAfterOpen(DataSet: TDataSet);
begin
  if (fVisaoGerencialDetalhe <> Nil) and (fVisaoGerencial <> Nil) then
  begin
    if fVisaoGerencial.pgcPrincipal.ActivePageIndex = 0 then
      fVisaoGerencialDetalhe.lbTotalItem.Caption := IntToStr(qVisaoDetalhe.RecordCount) + ' Item(ns) listado(s)'
    else if fVisaoGerencial.pgcPrincipal.ActivePageIndex = 1 then
      fVisaoGerencialDetalhe.lbTotalItem.Caption := IntToStr(qVisaoDetalheFrete.RecordCount) + ' Item(ns) listado(s)';
  end
end;

procedure TdmGerencial.ppHeaderBand1BeforeGenerate(Sender: TObject);
var Mes : String;
begin
  if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '01' then
    Mes := 'Janeiro'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '02' then
    Mes := 'Fevereiro'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '03' then
    Mes := 'Março'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '04' then
    Mes := 'Abril'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '05' then
    Mes := 'Maio'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '06' then
    Mes := 'Junho'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '07' then
    Mes := 'Julho'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '08' then
    Mes := 'Agosto'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '09' then
    Mes := 'Setembro'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '10' then
    Mes := 'Outubro'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '11' then
    Mes := 'Novembro'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '12' then
    Mes := 'Dezembro';

  if (StrToInt(FormatDateTime('DD', fVisaoGerencial.dtInicio.Date)) <= 15) and
     (StrToInt(FormatDateTime('DD', fVisaoGerencial.dtFim.Date)) <= 15) and
     (FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = FormatDateTime('MM', fVisaoGerencial.dtFim.Date)) then
    pplbQuinzena.Caption := '1ª quinzena de ' + Mes
  else if (StrToInt(FormatDateTime('DD', fVisaoGerencial.dtInicio.Date)) >= 16) and
          (StrToInt(FormatDateTime('DD', fVisaoGerencial.dtFim.Date)) >= 16) and
          (FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = FormatDateTime('MM', fVisaoGerencial.dtFim.Date)) then
    pplbQuinzena.Caption := '2ª quinzena de ' + Mes
  else
    pplbQuinzena.Caption := 'Período específico';

  pplbPeriodo.Caption := Periodo;
end;

procedure TdmGerencial.qLiberacaoAfterOpen(DataSet: TDataSet);
begin
  if fLiberacaoGerencial <> Nil then
    fLiberacaoGerencial.lbTotalItem.Caption := IntToStr(qLiberacao.RecordCount) + ' Item(ns) listado(s)';
end;

procedure TdmGerencial.qLiberacaoAfterScroll(DataSet: TDataSet);
begin
  qCadastroLiberacao.Close;
  qCadastroLiberacao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qCadastroLiberacao.Open;

  if not qLiberacao.IsEmpty then
    qCadastroLiberacao.Locate('CODCOLIGADA;IDCRMANALISEFECHAMENTO', varArrayOf([fMain.Empresa, qLiberacaoIDCRMANALISEFECHAMENTO.Value]), []);
end;

procedure TdmGerencial.qVisaoDetalheCalcFields(DataSet: TDataSet);
begin
  try
    qVisaoDetalhePORC_PESAGEM.Value := (qVisaoDetalheQTDECOMNOTA.Value / qVisaoDetalheQTDEPESAGEM.Value) * 100;
  except
    qVisaoDetalhePORC_PESAGEM.Value := 0;
  end;

  try
    qVisaoDetalhePORC_VALOR.Value := (qVisaoDetalheVALORCOMNOTA.Value / qVisaoDetalheVALORPESAGEM.Value) * 100;
  except
    qVisaoDetalhePORC_VALOR.Value := 0;
  end;

  if fVisaoGerencial <> Nil then
    try
      qVisaoDetalheDATAVENCIMENTO.Value := RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, qVisaoDetalheCODCPG.AsString);
    except
      qVisaoDetalheDATAVENCIMENTO.Value := 0;
    end;
end;

procedure TdmGerencial.ppDetailBand2BeforeGenerate(Sender: TObject);
begin
  if dmGerencial.qLiberacaoIDLAN.AsString <> '' then
    pplbLiberado.Caption := 'SIM'
  else
    pplbLiberado.Caption := 'NÃO';
end;

procedure TdmGerencial.ppHeaderBand2BeforeGenerate(Sender: TObject);
begin
  if (fLiberacaoGerencial.dtInicio.Date <> 0) and (fLiberacaoGerencial.dtFim.Date <> 0) then
    pplbPeriodo2.Caption := FormatDateTime('DD/MM/YYYY', fLiberacaoGerencial.dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', fLiberacaoGerencial.dtFim.Date)
  else if (fLiberacaoGerencial.dtInicio.Date <> 0) and (fLiberacaoGerencial.dtFim.Date = 0) then
    pplbPeriodo2.Caption := ' À partir de ' + FormatDateTime('DD/MM/YYYY', fLiberacaoGerencial.dtInicio.Date)
  else if (fLiberacaoGerencial.dtInicio.Date = 0) and (fLiberacaoGerencial.dtFim.Date <> 0) then
    pplbPeriodo2.Caption := ' Até ' + FormatDateTime('DD/MM/YYYY', fLiberacaoGerencial.dtFim.Date)
  else
    pplbPeriodo2.Caption := 'Todos';
end;

procedure TdmGerencial.qVisaoResumoCalcFields(DataSet: TDataSet);
begin
  try
    qVisaoResumoPORC_PESAGEM.Value := (qVisaoResumoQTDECOMNOTA.Value / qVisaoResumoQTDEPESAGEM.Value) * 100;
  except
    qVisaoResumoPORC_PESAGEM.Value := 0;
  end;

  try
    qVisaoResumoPORC_VALOR.Value := (qVisaoResumoVALORCOMNOTA.Value / qVisaoResumoVALORPESAGEM.Value) * 100;
  except
    qVisaoResumoPORC_VALOR.Value := 0;
  end;
end;

procedure TdmGerencial.qVisaoResumoAfterOpen(DataSet: TDataSet);
begin
  if fVisaoGerencial <> Nil then
  begin
    if fVisaoGerencial.pgcPrincipal.ActivePageIndex = 0 then
      fVisaoGerencial.lbTotalCliente.Caption := IntToStr(qVisaoResumo.RecordCount) + ' Cliente(s) listado(s)'
    else if fVisaoGerencial.pgcPrincipal.ActivePageIndex = 1 then
      fVisaoGerencial.lbTotalCliente.Caption := IntToStr(qVisaoResumoFrete.RecordCount) + ' Item(ns) listado(s)';
  end
end;

procedure TdmGerencial.ppHeaderBand3BeforeGenerate(Sender: TObject);
begin
  CodCPG := '';
  TotalVenda := 0;
  TotalCompra := 0;
  TotalFrete := 0;
  ValorLiquidoTotal := 0;

  if fLiberacaoGerencial <> Nil then
  begin
    if (fLiberacaoGerencial.dtInicio.Date <> 0) and (fLiberacaoGerencial.dtFim.Date <> 0) then
      pplbPeriodoDemonstrativo.Caption := FormatDateTime('DD/MM/YYYY', fLiberacaoGerencial.dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', fLiberacaoGerencial.dtFim.Date)
    else if (fLiberacaoGerencial.dtInicio.Date <> 0) and (fLiberacaoGerencial.dtFim.Date = 0) then
      pplbPeriodoDemonstrativo.Caption := ' À partir de ' + FormatDateTime('DD/MM/YYYY', fLiberacaoGerencial.dtInicio.Date)
    else if (fLiberacaoGerencial.dtInicio.Date = 0) and (fLiberacaoGerencial.dtFim.Date <> 0) then
      pplbPeriodoDemonstrativo.Caption := ' Até ' + FormatDateTime('DD/MM/YYYY', fLiberacaoGerencial.dtFim.Date)
    else
      pplbPeriodoDemonstrativo.Caption := 'Todos';
  end
  else if fVisaoGerencial <> Nil then
  begin
    if (fVisaoGerencial.dtInicio.Date <> 0) and (fVisaoGerencial.dtFim.Date <> 0) then
      pplbPeriodoDemonstrativo.Caption := FormatDateTime('DD/MM/YYYY', fVisaoGerencial.dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', fVisaoGerencial.dtFim.Date)
    else if (fVisaoGerencial.dtInicio.Date <> 0) and (fVisaoGerencial.dtFim.Date = 0) then
      pplbPeriodoDemonstrativo.Caption := ' À partir de ' + FormatDateTime('DD/MM/YYYY', fVisaoGerencial.dtInicio.Date)
    else if (fVisaoGerencial.dtInicio.Date = 0) and (fVisaoGerencial.dtFim.Date <> 0) then
      pplbPeriodoDemonstrativo.Caption := ' Até ' + FormatDateTime('DD/MM/YYYY', fVisaoGerencial.dtFim.Date)
    else
      pplbPeriodoDemonstrativo.Caption := 'Todos';
  end;
end;

procedure TdmGerencial.ppDetailBand3BeforeGenerate(Sender: TObject);
begin
  CodCPG := dmGerencial.qRelDemonstrativoCODCPG.AsString;
  TotalVenda := TotalVenda + Abs(dmGerencial.qRelDemonstrativoVALORPESAGEM.AsFloat) - Abs(dmGerencial.qRelDemonstrativoVALORCOMNOTA.AsFloat);

  if Abs(dmGerencial.qRelDemonstrativoVALORPESAGEM.AsFloat) > 0 then
    pplbUnitario.Caption := FormatFloat('###,###,##0.00', Abs(dmGerencial.qRelDemonstrativoVALORPESAGEM.AsFloat) / Abs(dmGerencial.qRelDemonstrativoQTDEPESAGEM.AsFloat));

  ValorLiquidoTotal := ValorLiquidoTotal + Abs(dmGerencial.qRelDemonstrativoVALORPESAGEM.AsFloat) - Abs(dmGerencial.qRelDemonstrativoVALORCOMNOTA.AsFloat);
  pplbLiquido.Caption := FormatFloat('###,###,##0.00', Abs(dmGerencial.qRelDemonstrativoVALORPESAGEM.AsFloat) - Abs(dmGerencial.qRelDemonstrativoVALORCOMNOTA.AsFloat));
end;

procedure TdmGerencial.ppDetailBand1BeforeGenerate(Sender: TObject);
begin
  if Trim(dmGerencial.qGerencialCODCPG.AsString) <> '' then
    pplbVencimentoGerencial.Caption := FormatDateTime('DD/MM/YYYY', RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, dmGerencial.qGerencialCODCPG.AsString))
  else
    pplbVencimentoGerencial.Caption := '-';
end;

procedure TdmGerencial.ppDetailBand4BeforeGenerate(Sender: TObject);
begin
  TotalCompra := TotalCompra + Abs(dmGerencial.qRelDemonstrativoCompraVALORPESAGEM_COMPRA.AsFloat);

  if Abs(dmGerencial.qRelDemonstrativoCompraVALORPESAGEM_COMPRA.AsFloat) > 0 then
    pplbUnitarioCompra.Caption := FormatFloat('###,###,##0.00', Abs(dmGerencial.qRelDemonstrativoCompraVALORPESAGEM_COMPRA.AsFloat) / Abs(dmGerencial.qRelDemonstrativoCompraQTDEPESAGEM_COMPRA.AsFloat))
  else
    pplbUnitarioCompra.Caption := FormatFloat('###,###,##0.00', 0);
end;

procedure TdmGerencial.ppDetailBand5BeforeGenerate(Sender: TObject);
begin
  TotalFrete := TotalFrete + Abs(dmGerencial.qRelDemonstrativoFreteVALORFRETE.AsFloat);

  if Abs(dmGerencial.qRelDemonstrativoFreteVALORFRETE.AsFloat) > 0 then
    pplbUnitarioFrete.Caption := FormatFloat('###,###,##0.00', Abs(dmGerencial.qRelDemonstrativoFreteVALORFRETE.AsFloat) / Abs(dmGerencial.qRelDemonstrativoFreteQTDEFRETE.AsFloat))
  else
    pplbUnitarioFrete.Caption := FormatFloat('###,###,##0.00', 0);
end;

procedure TdmGerencial.ppSummaryBand6BeforeGenerate(Sender: TObject);
begin
  if TipoImpressao = 'REIMPRESSAO' then
    pplbVencimento2.Caption := FormatDateTime('DD/MM/YYYY', RetornaDataVencimentoUnico(qLiberacaoDATAEMISSAO.AsDateTime, CodCPG))
  else
    pplbVencimento2.Caption := FormatDateTime('DD/MM/YYYY', RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, CodCPG));

  pplbTotalCompra.Caption := FormatFloat('###,###,##0.00', TotalCompra);
  pplbTotalVenda.Caption := FormatFloat('###,###,##0.00', TotalVenda);
  pplbTotalFrete.Caption := FormatFloat('###,###,##0.00', TotalFrete);
  pplbTotalGeral.Caption := FormatFloat('###,###,##0.00', TotalVenda + TotalFrete - TotalCompra);
end;

procedure TdmGerencial.ppHeaderBand4BeforeGenerate(Sender: TObject);
var Mes : String;
begin
  if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '01' then
    Mes := 'Janeiro'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '02' then
    Mes := 'Fevereiro'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '03' then
    Mes := 'Março'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '04' then
    Mes := 'Abril'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '05' then
    Mes := 'Maio'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '06' then
    Mes := 'Junho'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '07' then
    Mes := 'Julho'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '08' then
    Mes := 'Agosto'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '09' then
    Mes := 'Setembro'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '10' then
    Mes := 'Outubro'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '11' then
    Mes := 'Novembro'
  else if FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = '12' then
    Mes := 'Dezembro';

  if (StrToInt(FormatDateTime('DD', fVisaoGerencial.dtInicio.Date)) <= 15) and
     (StrToInt(FormatDateTime('DD', fVisaoGerencial.dtFim.Date)) <= 15) and
     (FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = FormatDateTime('MM', fVisaoGerencial.dtFim.Date)) then
    pplbQuinzena2.Caption := '1ª quinzena de ' + Mes
  else if (StrToInt(FormatDateTime('DD', fVisaoGerencial.dtInicio.Date)) >= 16) and
          (StrToInt(FormatDateTime('DD', fVisaoGerencial.dtFim.Date)) >= 16) and
          (FormatDateTime('MM', fVisaoGerencial.dtInicio.Date) = FormatDateTime('MM', fVisaoGerencial.dtFim.Date)) then
    pplbQuinzena2.Caption := '2ª quinzena de ' + Mes
  else
    pplbQuinzena2.Caption := 'Período específico';

  pplbPeriodo3.Caption := Periodo;
end;

procedure TdmGerencial.ppDetailBand7BeforeGenerate(Sender: TObject);
begin
  if Trim(dmGerencial.qVisaoDetalheFreteCODCPG.AsString) <> '' then
    pplbVencimentoGerencial2.Caption := FormatDateTime('DD/MM/YYYY', RetornaDataVencimentoUnico(fVisaoGerencial.dtFim.Date, dmGerencial.qVisaoDetalheFreteCODCPG.AsString))
  else
    pplbVencimentoGerencial2.Caption := '-';
end;

procedure TdmGerencial.qGerencialCalcFields(DataSet: TDataSet);
begin
  if qGerencialOBSERVACAOPRODUTO.AsString <> '' then
    qGerencialDESCRICAOCOMPLETA.AsString := qGerencialDESCRICAO.AsString + ' - ' + qGerencialOBSERVACAOPRODUTO.AsString
  else
    qGerencialDESCRICAOCOMPLETA.AsString := qGerencialDESCRICAO.AsString;
end;

procedure TdmGerencial.qRelDemonstrativoCalcFields(DataSet: TDataSet);
begin
  if qRelDemonstrativoOBSERVACAOPRODUTO.AsString <> '' then
    qRelDemonstrativoDESCRICAOCOMPLETA.AsString := qRelDemonstrativoDESCRICAO.AsString + ' - ' + qRelDemonstrativoOBSERVACAOPRODUTO.AsString
  else
    qRelDemonstrativoDESCRICAOCOMPLETA.AsString := qRelDemonstrativoDESCRICAO.AsString;
end;

procedure TdmGerencial.ppGroupFooterBand3BeforeGenerate(Sender: TObject);
begin
  pplbValorLiquidoTotal.Caption := FormatFloat('###,###,##0.00', ValorLiquidoTotal);
end;

end.
