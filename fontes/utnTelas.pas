unit utnTelas;

interface

uses
  Windows, Messages, SysUtils, ShellApi, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  RXCtrls, StdCtrls, Mask, RXDBCtrl, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, RXSplit, formula, ppDBBDE, ppPDFDevice,
  ppStrtch, ppSubRpt, ppModule, raCodMod, ppParameter, JvExControls,
  JvComponent, JvSpeedButton, JvExMask, JvToolEdit, daDataView, daQueryDataView, daDBBDE,
  daDataModule, daSQl, ppEndUsr, ppRegion, ppTypes, DBCtrlsEh, DBLookupEh, TXComp,
  DBSumLst, Menus, MapiControl, JvExExtCtrls, JvSplit, DBCtrls, ToolEdit, JvDBLookup,
  PrnDbgeh, DBGridEhImpExp, GridsEh, JvExStdCtrls, JvEdit, JvValidateEdit,
  Buttons, JvExComCtrls, JvMonthCalendar, JvExtComponent, AdvToolBar,
  AdvGlowButton, JvExDBGrids, JvDBGrid, JvEditorCommon, JvEditor,
  AdvOfficeStatusBar, IBCustomDataSet, IBQuery, dxGDIPlusClasses, ppRichTx,
  jpeg, JvMemoryDataset, JvDBControls, JvRichEdit, Math;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfrmTelas = class(TForm)
    pItens: TPanel;
    Panel1: TPanel;
    btOKItem: TBitBtn;
    dbgItens: TDBGridEh;
    Panel2: TPanel;
    sbPesquisa: TJvSpeedButton;
    sbFiltro: TJvSpeedButton;
    cbCampo: TComboBox;
    ePesquisa: TEdit;
    qProdutos: TQuery;
    dsProdutos: TDataSource;
    mdProdutos: TJvMemoryData;
    mdProdutosFLAG: TIntegerField;
    mdProdutosIDPRD: TIntegerField;
    mdProdutosCODIGOPRD: TStringField;
    mdProdutosNOMEFANTASIA: TStringField;
    mdProdutosALIQUOTA: TFloatField;
    mdProdutosPRECOUNITARIO: TFloatField;
    mdProdutosQUANTIDADE: TFloatField;
    mdProdutosCODUND: TStringField;
    pBotoes: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btOK: TAdvGlowButton;
    btSair: TAdvGlowButton;
    sbAtualizaAnalise: TAdvGlowButton;
    sbPesquisaForm: TAdvGlowButton;
    mdTemp: TJvMemoryData;
    mdTempFLAG: TIntegerField;
    mdTempIDPRD: TIntegerField;
    mdTempCODIGOPRD: TStringField;
    mdTempNOMEFANTASIA: TStringField;
    mdTempALIQUOTA: TFloatField;
    mdTempPRECOUNITARIO: TFloatField;
    mdTempQUANTIDADE: TFloatField;
    mdTempCODUND: TStringField;
    pnlPessagem: TPanel;
    DBGridEh1: TDBGridEh;
    Panel3: TPanel;
    sbFiltroPesagem: TJvSpeedButton;
    cbEscolhaPesagem: TComboBox;
    ePesqPesagem: TEdit;
    qryPesagem: TQuery;
    dtsPesagem: TDataSource;
    qryPesagemNROPESAGEM: TIntegerField;
    qryPesagemIDVEICULO: TIntegerField;
    qryPesagemCODMOTORISTA: TStringField;
    qryPesagemNOME: TStringField;
    qryPesagemDESCRICAOVEICULO: TStringField;
    qryPesagemTARACAMINHAO: TFloatField;
    qryPesagemPESOBRUTO: TFloatField;
    qryPesagemPESOLIQUIDOTOTAL: TFloatField;
    qryPesagemNOMECLIENTE: TStringField;
    qryPesagemHORA: TStringField;
    sbImprimir: TJvSpeedButton;
    pMensagem: TPanel;
    DBGridEh2: TDBGridEh;
    qryMensagem: TQuery;
    dtsMensagem: TDataSource;
    qryMensagemDESCRICAO: TMemoField;
    eEmiIni: TJvDateEdit;
    eEmiFim: TJvDateEdit;
    PrintDBGridEh1: TPrintDBGridEh;
    qryTipoMovimento: TQuery;
    dtsTipoMovimento: TDataSource;
    qryTipoMovimentoCODTMV: TStringField;
    qryTipoMovimentoNOME: TStringField;
    qryFilial: TQuery;
    dtsFilial: TDataSource;
    qryFilialCODFILIAL: TSmallintField;
    qryFilialNOME: TStringField;
    qryCPG: TQuery;
    dtsCPG: TDataSource;
    qryCPGCODCPG: TStringField;
    qryCPGNOME: TStringField;
    qryFaturar: TQuery;
    qryFaturarCODCOLIGADA: TSmallintField;
    qryFaturarCODFILIAL: TSmallintField;
    qryFaturarCODCFO: TStringField;
    qryFaturarCODTMV: TStringField;
    qryFaturarNOME: TStringField;
    qryFaturarNOMEFANTASIA: TStringField;
    qryFaturarPLANOFINANCEIRO: TStringField;
    qryFaturarNUMEROMOV: TStringField;
    qryFaturarCODIGOPRD: TStringField;
    qryFaturarDESCRICAOPRODUTO: TStringField;
    qryFaturarNUMERODOCUMENTO: TStringField;
    qryFaturarVALORORIGINAL: TFloatField;
    qryFaturarDATAVENCIMENTO: TDateTimeField;
    qryFaturarIDFAT: TIntegerField;
    qryFaturarNFOUDUP: TSmallintField;
    dtsFaturar: TDataSource;
    qryFaturarDATAEMISSAO: TDateTimeField;
    qryPreFatura: TQuery;
    dtsPreFatura: TDataSource;
    qryPreFaturaCODTMV: TStringField;
    qryPreFaturaCODCFO: TStringField;
    qryPreFaturaNOME: TStringField;
    qryPreFaturaCODIGOPRD: TStringField;
    qryPreFaturaDESCRICAOPRODUTO: TStringField;
    qryPreFaturaDATAVENCIMENTO: TDateTimeField;
    qryPreFaturaVALORORIGINAL: TFloatField;
    pnlMaeFat: TPanel;
    PageControl1: TPageControl;
    tsFatura: TTabSheet;
    TsMov: TTabSheet;
    pnlFaturamento: TPanel;
    pnlMeio: TPanel;
    dbgItemFaturas: TDBGridEh;
    Panel4: TPanel;
    pnlCabFat: TPanel;
    DBGridEh3: TDBGridEh;
    mdTipoMov: TJvMemoryData;
    mdTipoMovFLAG: TIntegerField;
    mdTipoMovCODTMV: TStringField;
    mdTipoMovNOME: TStringField;
    dtsTipoMov: TDataSource;
    sbtOk: TSpeedButton;
    mdFaturaVisualiza: TJvMemoryData;
    dtsFaturaVizualiza: TDataSource;
    mdFaturaVisualizaFLAG: TIntegerField;
    mdFaturaVisualizaCODTMV: TStringField;
    mdFaturaVisualizaCODCFO: TStringField;
    mdFaturaVisualizaNOME: TStringField;
    mdFaturaVisualizaCODIGOPRD: TStringField;
    mdFaturaVisualizaDESCRICAOPRODUTO: TStringField;
    mdFaturaVisualizaDATAVENCIMENTO: TDateTimeField;
    mdFaturaVisualizaVALORORIGINAL: TFloatField;
    mdFaturaVisualizaPLANOFINANCEIRO: TStringField;
    qryPreFaturaPLANOFINANCEIRO: TStringField;
    qryPreFaturaCODFILIAL: TSmallintField;
    mdFaturaVisualizaCODFILIAL: TIntegerField;
    dtsItmFatura: TDataSource;
    qryItmFatura: TQuery;
    qryItmFaturaCODCOLIGADA: TSmallintField;
    qryItmFaturaCODFILIAL: TSmallintField;
    qryItmFaturaCODCFO: TStringField;
    qryItmFaturaCODTMV: TStringField;
    qryItmFaturaCODCPG: TStringField;
    qryItmFaturaNOME: TStringField;
    qryItmFaturaNOMEFANTASIA: TStringField;
    qryItmFaturaPLANOFINANCEIRO: TStringField;
    qryItmFaturaNUMEROMOV: TStringField;
    qryItmFaturaCODTB1FLX: TStringField;
    qryItmFaturaCODIGOPRD: TStringField;
    qryItmFaturaDESCRICAOPRODUTO: TStringField;
    qryItmFaturaNUMERODOCUMENTO: TStringField;
    qryItmFaturaVALORORIGINAL: TFloatField;
    qryItmFaturaDATAVENCIMENTO: TDateTimeField;
    qryItmFaturaIDFAT: TIntegerField;
    qryItmFaturaNFOUDUP: TSmallintField;
    qryItmFaturaDATAEMISSAO: TDateTimeField;
    qryItmFaturaIDLAN: TIntegerField;
    pnlCabecaFatura: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    SpeedButton1: TSpeedButton;
    Label9: TLabel;
    Label10: TLabel;
    Label7: TLabel;
    lcbCodtmv: TJvDBLookupCombo;
    lcbNomeTMV: TJvDBLookupCombo;
    lcbFilial: TJvDBLookupCombo;
    lcbNomeFilial: TJvDBLookupCombo;
    edDataIni: TJvDateEdit;
    edDataFim: TJvDateEdit;
    lcbCodcpg: TJvDBLookupCombo;
    lcbNomeCPG: TJvDBLookupCombo;
    sbPesquisaFatura: TAdvGlowButton;
    AdvGlowButton1: TAdvGlowButton;
    sbFaturar: TAdvGlowButton;
    edEmissao: TJvDateEdit;
    edFatura: TEdit;
    dbgFaturas: TDBGridEh;
    pnlCFOP: TPanel;
    Panel6: TPanel;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    AdvGlowButton2: TAdvGlowButton;
    AdvGlowButton3: TAdvGlowButton;
    DBGridEh4: TDBGridEh;
    Panel8: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    Panel11: TPanel;
    qryCFOPdelphi: TQuery;
    dtsCFOPdelphi: TDataSource;
    qryCFOPRM: TQuery;
    dtsCfopRM: TDataSource;
    qryCFOPRMIDNAT: TIntegerField;
    qryCFOPRMCODNAT: TStringField;
    qryCFOPRMNOME: TStringField;
    mdAmarraNatureza: TJvMemoryData;
    dtsAmarraNatureza: TDataSource;
    mdAmarraNaturezaCODCOLIGADA: TSmallintField;
    mdAmarraNaturezaIDLIGACAO: TIntegerField;
    mdAmarraNaturezaIDNAT: TIntegerField;
    mdAmarraNaturezaNOPCOD: TIntegerField;
    qryCFOPdelphiNOPNUM3: TStringField;
    qryCFOPdelphiNOPCOD: TIntegerField;
    qryCFOPdelphiNOPNOME: TStringField;
    pnlFaturas: TPanel;
    DBGridEh5: TDBGridEh;
    Query1: TQuery;
    qryFaturas: TQuery;
    dtsFaturas: TDataSource;
    qryFaturasCODCOLIGADA: TSmallintField;
    qryFaturasIDLAN: TIntegerField;
    qryFaturasIDFAT: TIntegerField;
    qryFaturasNUMERODOCUMENTO: TStringField;
    qryFaturasCODCFO: TStringField;
    qryFaturasNOME: TStringField;
    qryFaturasVALORORIGINAL: TFloatField;
    pmFatura: TPopupMenu;
    Apagar1: TMenuItem;
    Panel5: TPanel;
    JvDateEdit1: TJvDateEdit;
    Label11: TLabel;
    JvDateEdit2: TJvDateEdit;
    Button1: TButton;
    cbRegerar: TCheckBox;
    qryFaturarIDLAN: TIntegerField;
    qFinanceiro: TQuery;
    qFinanceiroNUMERODOCUMENTO: TStringField;
    qFinanceiroDATAVENCIMENTO: TDateTimeField;
    qFinanceiroDATABAIXA: TDateTimeField;
    qFinanceiroDIAS: TIntegerField;
    qFinanceiroDATAEMISSAO: TDateTimeField;
    qFinanceiroHISTORICO: TStringField;
    qFinanceiroCODCXA: TStringField;
    dsFinanceiro: TDataSource;
    qMovimentos: TQuery;
    dsMovimentos: TDataSource;
    qCliPorCNPJ: TQuery;
    dsCliPorCNPJ: TDataSource;
    qGrupoCliente: TQuery;
    qGrupoClienteCODCFO: TStringField;
    qGrupoClienteGRUPOCF: TStringField;
    qGrupoClienteNOMEFANTASIA: TStringField;
    dsGrupoCliente: TDataSource;
    qContato: TQuery;
    qContatoCODCOLIGADA: TSmallintField;
    qContatoCODCFO: TStringField;
    qContatoIDCONTATO: TIntegerField;
    qContatoNOME: TStringField;
    qContatoEMAIL: TStringField;
    qContatoTELEFONE: TStringField;
    qContatoRAMAL: TStringField;
    qContatoFAX: TStringField;
    qContatoFUNCAO: TStringField;
    qContatoOBSERVACAO: TStringField;
    qContatoCODUSUARIO: TStringField;
    qContatoRUA: TStringField;
    qContatoNUMERO: TStringField;
    qContatoCOMPLEMENTO: TStringField;
    qContatoBAIRRO: TStringField;
    qContatoCIDADE: TStringField;
    qContatoCODETD: TStringField;
    qContatoCEP: TStringField;
    qContatoPAIS: TStringField;
    qContatoUSUARIOALTERACAO: TStringField;
    qContatoDATAALTERACAO: TDateTimeField;
    qContatoATIVO: TSmallintField;
    qContatoDATANASCIMENTO: TDateTimeField;
    qContatoDEFAUTPARAEMAIL: TSmallintField;
    qContatoCODAPLIC: TStringField;
    qContatoCODMUNICIPIO: TStringField;
    qContatoLOCALIDADE: TStringField;
    dsContato: TDataSource;
    pConsultaLim: TPanel;
    PageControl2: TPageControl;
    tsMovimentacao: TTabSheet;
    Panel7: TPanel;
    sbFiltroMov: TJvSpeedButton;
    JvSpeedButton1: TJvSpeedButton;
    Label12: TLabel;
    Label13: TLabel;
    sbAlterarItens: TJvSpeedButton;
    deDataInicial: TJvDateEdit;
    deDataFinal: TJvDateEdit;
    cbPesquisaMov: TComboBox;
    ePesquisaMov: TEdit;
    pMovimentos: TPanel;
    dbgMovEntrada: TDBGridEh;
    dbgSaida: TDBGridEh;
    Pane: TPanel;
    Label14: TLabel;
    Label15: TLabel;
    sbConfirmaMov: TJvSpeedButton;
    dbgMovimentosLC: TDBGridEh;
    Panel12: TPanel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    lbMensagem: TLabel;
    veValorFrete: TJvValidateEdit;
    veTotalItens: TJvValidateEdit;
    veTotalIPI: TJvValidateEdit;
    veQuantidade: TJvValidateEdit;
    rbEmAberto: TRadioButton;
    rbFinalizado: TRadioButton;
    rbTodos: TRadioButton;
    tsLancamentos: TTabSheet;
    Panel13: TPanel;
    Label16: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    lMesAno: TLabel;
    lClienteLim: TLabel;
    edVlUltCompra: TJvValidateEdit;
    edMaiorCompra: TJvValidateEdit;
    edMaiorAcumulo: TJvValidateEdit;
    edQtdeTot: TJvValidateEdit;
    edDataCadastro: TJvDateEdit;
    edDataUltcompra: TJvDateEdit;
    rgFiltro: TRadioGroup;
    dbgLancamentos: TDBGridEh;
    GroupBox1: TGroupBox;
    lMensagem1: TLabel;
    veTotal: TJvValidateEdit;
    tsCliente: TTabSheet;
    Label26: TLabel;
    Label27: TLabel;
    lNomeCliente: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    veLimiteCredito: TJvValidateEdit;
    cbBloqueado: TCheckBox;
    mMensagem: TMemo;
    btAtualizaDados: TBitBtn;
    veTotalEmAberto: TJvValidateEdit;
    veTotalGeral: TJvValidateEdit;
    vePedidosemAberto: TJvValidateEdit;
    veEmAbertoVencido: TJvValidateEdit;
    veConsignacaoAberto: TJvValidateEdit;
    tsDossie: TTabSheet;
    Panel14: TPanel;
    btAtualizaDossie: TBitBtn;
    dbImprimirDossie: TBitBtn;
    mDossie: TJvRichEdit;
    tsClientePorCNPJ: TTabSheet;
    lClientePorCNPJ: TLabel;
    dbgClientePorCNPJ: TDBGridEh;
    tsGrupoCliFor: TTabSheet;
    dbggrupos: TDBGridEh;
    Panel15: TPanel;
    lGrupoCF: TLabel;
    tsContato: TTabSheet;
    Panel16: TPanel;
    lContatoPrincipal: TLabel;
    sbAlteraColunasContatos: TJvSpeedButton;
    dbgContatos: TDBGridEh;
    mdMovEntrada: TJvMemoryData;
    mdMovEntradaFLAG: TIntegerField;
    mdMovEntradaCODTMV: TStringField;
    mdMovEntradaDESCRICAO: TStringField;
    dsMovEntrada: TDataSource;
    mdMovSaida: TJvMemoryData;
    mdMovSaidaFLAG: TIntegerField;
    mdMovSaidaCODTMV: TStringField;
    mdMovSaidaDESCRICAO: TStringField;
    dsMovSaida: TDataSource;
    qRelDossie: TQuery;
    qRelDossieDOSSIE: TMemoField;
    qRelDossieCLIENTE: TStringField;
    qRelDossieCGCCFO: TStringField;
    qRelDossieRUA: TStringField;
    qRelDossieCIDADE: TStringField;
    qRelDossieCONTATO: TStringField;
    qRelDossieEMAIL: TStringField;
    qRelDossieINSCRESTADUAL: TStringField;
    qRelDossieTELEFONE: TStringField;
    bdeRelDossie: TppBDEPipeline;
    bdeRelDossieppField1: TppField;
    bdeRelDossieppField2: TppField;
    bdeRelDossieppField3: TppField;
    bdeRelDossieppField4: TppField;
    bdeRelDossieppField5: TppField;
    bdeRelDossieppField6: TppField;
    bdeRelDossieppField7: TppField;
    bdeRelDossieppField8: TppField;
    bdeRelDossieppField9: TppField;
    ppRelDossie: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape1: TppShape;
    ppSystemVariable1: TppSystemVariable;
    ppImage1: TppImage;
    ppLabel1: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppDBText1: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppLabel7: TppLabel;
    ppDBText6: TppDBText;
    ppLabel8: TppLabel;
    ppDBText7: TppDBText;
    ppLabel2: TppLabel;
    ppDBText2: TppDBText;
    ppDetailBand1: TppDetailBand;
    ppDBRichText1: TppDBRichText;
    ppFooterBand1: TppFooterBand;
    ppLine1: TppLine;
    ppLabel6: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppParameterList1: TppParameterList;
    dsRelDossie: TDataSource;
    qDadosCliente: TQuery;
    qDadosClienteDATACRIACAO: TDateTimeField;
    qDadosClienteDATAULTMOVIMENTO: TDateTimeField;
    qDataUltCompra: TQuery;
    qDataUltCompraDATAEMISSAO: TDateTimeField;
    qQtdeTotal: TQuery;
    qMAcumulo: TQuery;
    qTotalEmAberto: TQuery;
    qMCompra: TQuery;
    qUltCompra: TQuery;
    Query2: TQuery;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    qFilial: TQuery;
    qFilialCODFILIAL: TSmallintField;
    qFilialNOME: TStringField;
    dsFilial: TDataSource;
    qCxa: TQuery;
    qCxaCODCOLIGADA: TSmallintField;
    qCxaCODCXA: TStringField;
    qCxaDESCRICAO: TStringField;
    dsCxa: TDataSource;
    dsExpedicao: TDataSource;
    qExpedicao: TQuery;
    qExpedicaoCODFILIAL: TSmallintField;
    qExpedicaoNUMEROMOV: TStringField;
    qExpedicaoDATAEMISSAO: TDateTimeField;
    qExpedicaoCODCFO: TStringField;
    qExpedicaoNOME: TStringField;
    qExpedicaoCODIGOPRD: TStringField;
    qExpedicaoNOMEFANTASIA: TStringField;
    qExpedicaoNUMLOTE: TStringField;
    qExpedicaoCODTRA: TStringField;
    qExpedicaoNOMETRANSP: TStringField;
    qExpedicaoNORDEM: TStringField;
    qExpedicaoQUANTIDADE: TBCDField;
    qExpedicaoPRECOUNITARIO: TBCDField;
    qExpedicaoVALORTOTALITEM: TBCDField;
    qExpedicaoCODTB3FAT: TStringField;
    qExpedicaoDESC_EMBALAGEM: TStringField;
    qCadContatoDados: TQuery;
    qCadContatoDadosCODCOLIGADA: TSmallintField;
    qCadContatoDadosCODCFO: TStringField;
    qCadContatoDadosIDCONTATO: TIntegerField;
    qCadContatoDadosNOME: TStringField;
    qCadContatoDadosEMAIL: TStringField;
    qCadContatoDadosTELEFONE: TStringField;
    qCadContatoDadosRAMAL: TStringField;
    qCadContatoDadosFAX: TStringField;
    qCadContatoDadosFUNCAO: TStringField;
    qCadContatoDadosOBSERVACAO: TStringField;
    qCadContatoDadosCODUSUARIO: TStringField;
    qCadContatoDadosRUA: TStringField;
    qCadContatoDadosNUMERO: TStringField;
    qCadContatoDadosCOMPLEMENTO: TStringField;
    qCadContatoDadosBAIRRO: TStringField;
    qCadContatoDadosCIDADE: TStringField;
    qCadContatoDadosCODETD: TStringField;
    qCadContatoDadosCEP: TStringField;
    qCadContatoDadosPAIS: TStringField;
    qCadContatoDadosUSUARIOALTERACAO: TStringField;
    qCadContatoDadosDATAALTERACAO: TDateTimeField;
    qCadContatoDadosATIVO: TSmallintField;
    qCadContatoDadosDATANASCIMENTO: TDateTimeField;
    qCadContatoDadosDEFAUTPARAEMAIL: TSmallintField;
    qCadContatoDadosCODAPLIC: TStringField;
    qCadContatoDadosCODMUNICIPIO: TStringField;
    qCadContatoDadosLOCALIDADE: TStringField;
    dsCadContatoDados: TDataSource;
    qMovtotal: TQuery;
    dsMovTotal: TDataSource;
    qCidade: TQuery;
    qCidadeCODMUNICIPIO: TStringField;
    qCidadeCODETDMUNICIPIO: TStringField;
    qCidadeNOMEMUNICIPIO: TStringField;
    dsCidade: TDataSource;
    qPais: TQuery;
    qPaisIDPAIS: TSmallintField;
    qPaisCODPAIS: TStringField;
    qPaisDESCRICAO: TStringField;
    dsPais: TDataSource;
    qTotalFin: TQuery;
    qCliente: TQuery;
    qClienteCODCOLIGADA: TSmallintField;
    qClienteCODCFO: TStringField;
    qClienteNOME: TStringField;
    qClienteNOMEFANTASIA: TStringField;
    qClienteCIDADE: TStringField;
    qClienteCGCCFO: TStringField;
    qClienteTELEFONE: TStringField;
    qClientePESSOAFISOUJUR: TStringField;
    qClienteCODETD: TStringField;
    dsCliente: TDataSource;
    pClientes: TPanel;
    Panel17: TPanel;
    sbFiltraCliente: TJvSpeedButton;
    cbPesquisa: TComboBox;
    Edit1: TEdit;
    dbgClientes: TDBGridEh;
    sbAplicar: TAdvGlowButton;
    qDossie: TQuery;
    qDossieDOSSIE: TMemoField;
    qFinanceiroVALORLIQ: TFloatField;
    qFinanceiroVALORORIGINAL: TFloatField;
    qTotalFinTotal: TFloatField;
    qUltCompraVALORLIQUIDO: TFloatField;
    qMCompraVALORLIQUIDO: TFloatField;
    qMAcumuloMES: TIntegerField;
    qMAcumuloANO: TIntegerField;
    qMAcumuloVALORLIQUIDO: TFloatField;
    qQtdeTotalQTDETOTAL: TFloatField;
    qCliPorCNPJCODCFO: TStringField;
    qCliPorCNPJNOME: TStringField;
    qCliPorCNPJLIMITECREDITO: TFloatField;
    qCliPorCNPJA_VENCER: TFloatField;
    qCliPorCNPJVENCIDO: TFloatField;
    qCliPorCNPJVALORCONS: TFloatField;
    qCliPorCNPJSALDO: TFloatField;
    qGrupoClienteLIMITECREDITO: TFloatField;
    qGrupoClienteAVENCER: TFloatField;
    qGrupoClienteVENCIDO: TFloatField;
    qGrupoClienteSALDOGERAL: TFloatField;
    qGrupoClienteVALORCONS: TFloatField;
    qMovimentosCODTMV: TStringField;
    qMovimentosIDMOV: TIntegerField;
    qMovimentosDATAEMISSAO: TDateTimeField;
    qMovimentosNUMEROMOV: TStringField;
    qMovimentosNOME: TStringField;
    qMovimentosNORDEM: TStringField;
    qMovimentosVALORLIQUIDO: TFloatField;
    qMovimentosCIFOUFOB: TStringField;
    qMovimentosVALORFRETE: TFloatField;
    qMovimentosVALORDESC: TFloatField;
    qMovimentosVALORDESP: TFloatField;
    qMovimentosCODTRA: TStringField;
    qMovimentosNOMETRA1: TStringField;
    qMovimentosCODTRA2: TStringField;
    qMovimentosNOMETRA2: TStringField;
    qMovimentosCAMPOLIVRE1: TStringField;
    qMovimentosQUANTIDADE: TFloatField;
    qMovimentosPRECOUNITARIO: TFloatField;
    qMovimentosTOTAL_ITEM: TFloatField;
    qMovimentosCODIGOPRD: TStringField;
    qMovimentosDESC_PRODUTO: TStringField;
    qMovimentosDESC_ITEM: TFloatField;
    qMovimentosUNITARIO_DESC: TFloatField;
    qMovimentosTOTCOMDESC: TFloatField;
    qMovimentosCODCFO: TStringField;
    qMovimentosNOMECLI: TStringField;
    qMovimentosDATAENTREGA: TDateTimeField;
    qMovimentosSERIE: TStringField;
    qMovimentosCODFILIAL: TSmallintField;
    qMovimentosNOMEFILIAL: TStringField;
    qMovimentosDATAEXTRA1: TDateTimeField;
    qMovimentosCAMPOLIVRE2: TStringField;
    qMovimentosCAMPOLIVRE: TStringField;
    qMovimentosDATAEXTRA2: TDateTimeField;
    qMovtotalVLFRETE: TFloatField;
    pCadContatos: TPanel;
    dbgCadContatos: TDBGridEh;
    Panel18: TPanel;
    Label39: TLabel;
    DBText1: TDBText;
    Label40: TLabel;
    DBText2: TDBText;
    Label41: TLabel;
    DBText3: TDBText;
    Label42: TLabel;
    DBText4: TDBText;
    Label43: TLabel;
    DBText5: TDBText;
    Label44: TLabel;
    DBText6: TDBText;
    Label46: TLabel;
    DBText7: TDBText;
    Label52: TLabel;
    DBText8: TDBText;
    Label33: TLabel;
    DBText9: TDBText;
    sbCadContatoFiltra: TJvSpeedButton;
    Label49: TLabel;
    DBText10: TDBText;
    pcCadContato: TPageControl;
    tsIdentificacao: TTabSheet;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label45: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    DBEdit12: TDBEdit;
    DBEdit13: TDBEdit;
    btSalvarCadContatos: TBitBtn;
    btCancelarCadContatos: TBitBtn;
    dbAtivo: TDBCheckBox;
    dbDataNascimento: TJvDBDateEdit;
    lcbCodCidade: TJvDBLookupCombo;
    lcbPais: TJvDBLookupCombo;
    pmCadContatos: TPopupMenu;
    Novo1: TMenuItem;
    Editar1: TMenuItem;
    Excluir1: TMenuItem;
    AlterarColunas1: TMenuItem;
    qClienteCadContato: TQuery;
    qClienteCadContatoCODCOLIGADA: TSmallintField;
    qClienteCadContatoCODCFO: TStringField;
    qClienteCadContatoNOME: TStringField;
    qClienteCadContatoNOMEFANTASIA: TStringField;
    qClienteCadContatoCGCCFO: TStringField;
    qClienteCadContatoRUA: TStringField;
    qClienteCadContatoCIDADE: TStringField;
    qClienteCadContatoCONTATO: TStringField;
    qClienteCadContatoEMAIL: TStringField;
    qClienteCadContatoINSCRESTADUAL: TStringField;
    qClienteCadContatoTELEFONE: TStringField;
    dsClienteCadContato: TDataSource;
    pmCadastro: TPopupMenu;
    Inserir1: TMenuItem;
    pmImprimir: TPopupMenu;
    Imprimir1: TMenuItem;
    Horizontal1: TMenuItem;
    Vertical1: TMenuItem;
    N1: TMenuItem;
    SalvarComo1: TMenuItem;
    Save: TSaveDialog;
    qryPesagemDATACRIACAO: TDateTimeField;
    pmFaturamento: TPopupMenu;
    Seleciona1: TMenuItem;
    DesmarcarTodos1: TMenuItem;
    pnlProgresso: TPanel;
    pbProgresso: TProgressBar;
    lbInfo: TLabel;
    mdFaturaVisualizaCODCPG: TStringField;
    qryPreFaturaCODCPG: TStringField;
    qryFaturarIDMOV: TIntegerField;
    qryFaturarCODCPG: TStringField;
    qryFaturarCODTB1FLX: TStringField;
    qryItmFaturaIDMOV: TIntegerField;
    Label3: TLabel;
    lcbCODCFO: TJvDBLookupCombo;
    lcbCODCFO2: TJvDBLookupCombo;
    DataSource1: TDataSource;
    Query3: TQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    qClienteFAX: TStringField;
    qClienteEMAIL: TStringField;
    SmallintField1: TSmallintField;
    StringField5: TStringField;
    StringField6: TStringField;
    StringField7: TStringField;
    qClienteATIVO: TSmallintField;
    qClienteCFOIMOB: TSmallintField;
    qClienteCODTCF: TStringField;
    qryMensagemIDENTIFICADOR: TStringField;
    mdFaturaVisualizaIDLAN: TStringField;
    qryFaturarIDLANFLAN: TIntegerField;
    qryFaturarFLAG: TSmallintField;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    mdFaturaVisualizaVALORORIGINAL2: TFloatField;
    procedure FormShow(Sender: TObject);
    procedure sbPesquisaClick(Sender: TObject);
    procedure sbFiltroClick(Sender: TObject);
    procedure btOKItemClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btSairClick(Sender: TObject);
    procedure sbFiltroPesagemClick(Sender: TObject);
    procedure sbImprimirClick(Sender: TObject);
    procedure qryMensagemDESCRICAOGetText(Sender: TField; var Text: String;
      DisplayText: Boolean);
    procedure DBGridEh2DblClick(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure DBGridEh1TitleClick(Column: TColumnEh);
    procedure lcbCodtmvEnter(Sender: TObject);
    procedure lcbNomeTMVEnter(Sender: TObject);
    procedure lcbCodtmvChange(Sender: TObject);
    procedure lcbNomeTMVChange(Sender: TObject);
    procedure lcbFilialEnter(Sender: TObject);
    procedure lcbNomeFilialEnter(Sender: TObject);
    procedure lcbFilialChange(Sender: TObject);
    procedure lcbNomeFilialChange(Sender: TObject);
    procedure lcbCodcpgEnter(Sender: TObject);
    procedure lcbNomeCPGEnter(Sender: TObject);
    procedure lcbCodcpgChange(Sender: TObject);
    procedure lcbNomeCPGChange(Sender: TObject);
    procedure sbPesquisaFaturaClick(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure CarregaTiposdeMovimentos;
    procedure sbtOkClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure sbFaturarClick(Sender: TObject);
    procedure mdFaturaVisualizaAfterOpen(DataSet: TDataSet);
    procedure AdvGlowButton3Click(Sender: TObject);
    procedure AdvGlowButton2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Apagar1Click(Sender: TObject);
    procedure dbgItemFaturasDblClick(Sender: TObject);
    procedure sbFiltroMovClick(Sender: TObject);
    procedure sbConfirmaMovClick(Sender: TObject);
    procedure sbAlterarItensClick(Sender: TObject);
    procedure JvSpeedButton1Click(Sender: TObject);
    procedure btAtualizaDadosClick(Sender: TObject);
    procedure btAtualizaDossieClick(Sender: TObject);
    procedure dbImprimirDossieClick(Sender: TObject);
    procedure sbAtualizaAnaliseClick(Sender: TObject);
    procedure rgFiltroClick(Sender: TObject);
    procedure sbFiltraClienteClick(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure cbPesquisaChange(Sender: TObject);
    procedure dbgClientesDblClick(Sender: TObject);
    procedure sbAplicarClick(Sender: TObject);
    procedure sbPesquisaFormClick(Sender: TObject);
    procedure Novo1Click(Sender: TObject);
    procedure Editar1Click(Sender: TObject);
    procedure btSalvarCadContatosClick(Sender: TObject);
    procedure sbAlteraColunasContatosClick(Sender: TObject);
    procedure lcbCodCidadeChange(Sender: TObject);
    procedure AlterarColunas1Click(Sender: TObject);
    procedure Excluir1Click(Sender: TObject);
    procedure sbCadContatoFiltraClick(Sender: TObject);
    procedure Inserir1Click(Sender: TObject);
    procedure btCancelarCadContatosClick(Sender: TObject);
    procedure Horizontal1Click(Sender: TObject);
    procedure Vertical1Click(Sender: TObject);
    procedure SalvarComo1Click(Sender: TObject);
    procedure Seleciona1Click(Sender: TObject);
    procedure DesmarcarTodos1Click(Sender: TObject);
    procedure lcbCODCFOEnter(Sender: TObject);
    procedure lcbCODCFO2Enter(Sender: TObject);
    procedure lcbCODCFOChange(Sender: TObject);
    procedure lcbCODCFO2Change(Sender: TObject);
    procedure VerificaFinanceiroNotas;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);

  private
    { Private declarations }
     cOrdemPesagem, cTipoMovimentos: String;
     flagPesagem, flag: integer;
     codtmv, cgc: string;
     procedure MontaTela;

  public
     View, codcolcfo, tipo_consulta: integer;
     codcfo, tipoCliente: string;
    { Public declarations }
  end;

var
  frmTelas: TfrmTelas;

implementation

uses uMain, uDM, untTelasGerais, uVisaoMovimento, uFuncCustom,
  uCadastroMovimento, uCadastroControleBalanca, uConfiguraColuna;

{$R *.dfm}

procedure TfrmTelas.FormShow(Sender: TObject);
var i : integer;
    Desc_Estado, cOrdem1 : string;
begin
  qCliente.Close;
  qCliente.Params[0].Value := fMain.Empresa;
  qCliente.Open;

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  //Consulta Produtos
  if view = 1 then
  begin
     pItens.Visible := true;
     pItens.Align := alClient;
     fTelasGerais.Caption := ' [F00019] - Consulta de Produtos ';
     Height := 392;
     Width := 709;

     mdProdutos.Close;
     mdProdutos.Open;

     btOK.Visible := false;
  end
  else
  if view = 2 then
  begin
     pnlPessagem.Visible := true;
     pnlPessagem.Align := alClient;
     fTelasGerais.Caption := ' [F00022] - Consulta de Pesagens ';
     Height := 392;
     Width := 709;

     flagPesagem := 0;

     cOrdemPesagem := OrdemGrid( DBGridEh1 );

     eEmiIni.Date := trunc( now );
     eEmiFim.Date := trunc( now );

     btOK.Visible := false;
  end
  else
  if view = 3 then
  begin
     pMensagem.Visible := true;
     pMensagem.Align := alClient;

     qryMensagem.Close;
     qryMensagem.Params[0].Value := fMain.Empresa;
     qryMensagem.Open;

     fTelasGerais.Caption := ' [F00023] - Consulta de Mensagens ';
     Height := 392;
     Width := 709;
  end
  else
  if view = 4 then
  begin
    WindowState := wsMaximized;

    pnlMaeFat.Visible := true;
    pnlMaeFat.Align := alClient;

    Caption :=  ' [F00039] - Faturamento ';

    qryTipoMovimento.Close;
    qryTipoMovimento.Params[0].Value := fMain.Empresa;
    qryTipoMovimento.Open;

    lcbCodtmv.KeyValue  := '2.2.10';
    lcbNomeTMV.KeyValue := '2.2.10';

    CarregaTiposdeMovimentos;    

    qryFilial.Close;
    qryFilial.Params[0].Value := fMain.Empresa;
    qryFilial.Open;

    qryCPG.Close;
    qryCPG.Params[0].Value := fMain.Empresa;
    qryCPG.Open;

    lcbCodcpg.KeyValue  := '001';
    lcbNomeCPG.KeyValue := '001';

    edDataIni.Date := Now - 16;
    edDataFim.Date := Now - 1;
    edEmissao.Date := Now - 1;

    VerificaFinanceiroNotas;
  end
  else
  if view = 5 then
  begin

    pnlCFOP.Visible := true;
    pnlCFOP.Align := alClient;

    Caption :=  ' [F00059] - Amarração de natureza ';

    pBotoes.Visible := false;

    MontaTela;

    Height := 410;
    Width := 986;
  end
  else
  if view = 6 then
  begin

    pnlFaturas.Visible := true;
    pnlFaturas.Align := alClient;

    Caption :=  ' [F00060] - Extorno de Faturas ';

    pBotoes.Visible := false;

    JvDateEdit1.Date := NOW - 15;
    JvDateEdit2.Date := NOW;

    Button1Click(Sender);

    btOK.Visible := false;

    Height := 410;
    Width := 986;
  end
  else
  if view = 7 then
  begin
     pConsultaLim.Visible := true;
     pConsultaLim.Align := alClient;
     Caption := ' [F00022] - Consulta de Limite de Crédito ';

     PageControl2.Pages[0].TabVisible := true;
     PageControl2.Pages[1].TabVisible := true;
     PageControl2.Pages[2].TabVisible := true;
     PageControl2.Pages[3].TabVisible := true;
     PageControl2.Pages[4].TabVisible := true;
     PageControl2.Pages[5].TabVisible := true;
     PageControl2.Pages[6].TabVisible := true;


     Position := poScreenCenter;

     Height := 532;
     Width := 910;

     btOK.Visible := false;
     sbAtualizaAnalise.Visible := true;
     sbAplicar.Visible := true;
     sbPesquisaForm.Visible := true;

     PageControl1.ActivePage := tsMovimentacao;

     CarregaGrid( dbgMovimentosLC);
     //ColocaFooterValores(dbgMovimentosLC, 'VALORLIQUIDO');

     CarregaGrid( dbgContatos );

     deDataInicial.Date := trunc(now) - 1095;
     deDataFinal.Date := trunc(now);

     cbPesquisaMov.Items.Clear;
     For I:= 0 to TQuery(dbgMovimentosLC.DataSource.DataSet).FieldCount -1 do
     begin
         If TQuery(dbgMovimentosLC.DataSource.DataSet).Fields[I].Tag = 1 then
         begin
            cbPesquisaMov.Items.Add(TQuery(dbgMovimentosLC.DataSource.DataSet).Fields[I].DisplayLabel);
            cbPesquisaMov.Text := TQuery(dbgMovimentosLC.DataSource.DataSet).Fields[I].DisplayLabel;
         end;
     end;

     cbPesquisaMov.Text := 'Desc. Produto';

     qDossie.Close;
     qDossie.ParamByName('P_CODCFO').AsString := codcfo;
     qDossie.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
     qDossie.ParamByName('P_CODCOLIGADA').AsInteger := fMain.Empresa;
     qDossie.Open;

     mDossie.Text := qDossieDOSSIE.Value;

     flag := 0;

     if FormAtivo(fCadastroMovimento) then
        sbAplicar.Visible := false;

     if fMain.A050201.Enabled then
     begin
        PageControl2.Pages[0].TabVisible := true;
        sbFiltroMovClick( sender );

        sbConfirmaMovClick( sender );
        dbgMovimentosLC.SetFocus;
     end
     else
     begin
        PageControl2.Pages[0].TabVisible := false;
     end;

     if fMain.A050202.Enabled then
     begin
        PageControl2.Pages[1].TabVisible := true;
     end
     else
        PageControl2.Pages[1].TabVisible := false;

     if fMain.A050203.Enabled then
     begin
        PageControl2.Pages[2].TabVisible := true;
     end
     else
        PageControl2.Pages[2].TabVisible := false;

     if fMain.A050204.Enabled then
     begin
        PageControl2.Pages[3].TabVisible := true;
     end
     else
        PageControl2.Pages[3].TabVisible := false;

     if fMain.A050205.Enabled then
     begin
        PageControl2.Pages[4].TabVisible := true;
     end
     else
        PageControl2.Pages[4].TabVisible := false;

     if fMain.A050206.Enabled then
     begin
        PageControl2.Pages[5].TabVisible := true;
     end
     else
        PageControl2.Pages[5].TabVisible := false;

     if fMain.A050207.Enabled then
     begin
        PageControl2.Pages[6].TabVisible := true;
     end
     else
        PageControl2.Pages[6].TabVisible := false;

     if not fMain.A020401.Enabled then
        sbAplicar.Visible := false
     else
        sbAplicar.Visible := true;

     if fMain.A050201.Enabled then
     begin
        PageControl2.ActivePage := tsMovimentacao;

        if dbgMovimentosLC.CanFocus then
           dbgMovimentosLC.SetFocus;
     end
     else
     if fMain.A050202.Enabled then
     begin
        PageControl2.ActivePage := tsLancamentos;
        sbAtualizaAnaliseClick( sender );
     end
     else
     if fMain.A050203.Enabled then
     begin
        PageControl2.ActivePage := tsCliente;
        sbAtualizaAnaliseClick( sender );
     end
     else
     if fMain.A050204.Enabled then
     begin
        PageControl2.ActivePage := tsDossie;
        sbAtualizaAnaliseClick( sender );
     end
     else
     if fMain.A050205.Enabled then
     begin
        PageControl2.ActivePage := tsClientePorCNPJ;
        sbAtualizaAnaliseClick( sender );
     end
     else
     if fMain.A050206.Enabled then
     begin
        PageControl2.ActivePage := tsGrupoCliFor;
        sbAtualizaAnaliseClick( sender );
     end
     else
     if fMain.A050207.Enabled then
     begin
        PageControl2.ActivePage := tsContato;
        sbAtualizaAnaliseClick( sender );
     end;
  end
  else
  //Cliente da Análise
  if view = 8 then
  begin
     pClientes.Visible := true;
     pClientes.Align := alClient;
     Caption := ' [F00023] - Consulta de Cliente ';

     Height := 532;
     Width := 910;

     cbPesquisa.ItemIndex := 0;

     sbAtualizaAnalise.Visible := false;
     sbAplicar.Visible := false;
     sbPesquisaForm.Visible := false;

  end
  else
  if view = 9 then
  begin
     pCadContatos.Visible := true;
     pCadContatos.Align := alClient;
     
     Caption := ' [F00030] - Cadastro de Contatos ';

     Position := poScreenCenter;

     Height := 535;
     Width := 926;

     sbAtualizaAnalise.Visible := false;
     sbAplicar.Visible := false;
     sbPesquisa.Visible := true;

     qPais.Close;
     qPais.Open;

     qCidade.Close;
     qCidade.Open;

     CarregaGrid(dbgCadContatos);

     sbCadContatoFiltraClick( Self );
  end;
end;



procedure TfrmTelas.sbPesquisaClick(Sender: TObject);
var qTrbPrd : TQuery;
    SQL: String;
begin
  mdProdutos.Close;
  mdProdutos.Open;

  SQL := 'SELECT ISNULL( ALIQUOTA , 0 ) ALIQUOTA FROM TTRBPRD WHERE CODCOLIGADA =:P_CODCOLIGADA AND ' +
         ' IDPRD =:P_IDPRD AND CODTRB = ''IPI'' ';

  qProdutos.Close;
  qProdutos.SQL.Clear;
  qProdutos.SQL.Add( ' SELECT IDPRD, CODIGOPRD, NOMEFANTASIA, CODUNDCONTROLE FROM TPRD WHERE ' );
  qProdutos.SQL.Add( ' CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qProdutos.SQL.Add( ' AND INATIVO = 0 ' );

  IF cbCampo.ItemIndex = 0 then
     qProdutos.SQL.Add( ' AND CODIGOPRD LIKE ''' + ePesquisa.Text + '%''' )
  ELSE
  IF cbCampo.ItemIndex = 1 then
     qProdutos.SQL.Add( ' AND NOMEFANTASIA LIKE ''%' + ePesquisa.Text + '%''' );
  qProdutos.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRM.sql');
  qProdutos.Open;

  if qProdutos.IsEmpty then
     Application.MessageBox('Aviso: Nenhum Produto encontrado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK)
  else
  begin
     while not qProdutos.Eof do
     begin
        qTrbPrd:= TQuery.Create(nil);
        qTrbPrd.DatabaseName := DM.CRM.DatabaseName;

        qTrbPrd.Close;
        qTrbPrd.SQL.Add( SQL );
        qTrbPrd.Params[0].Value := fMain.Empresa;
        qTrbPrd.Params[1].Value := qProdutos.FieldByName('IDPRD').AsInteger;
        qTrbPrd.Open;

        mdProdutos.Append;
        mdProdutosIDPRD.Value := qProdutos.FieldByName('IDPRD').AsInteger;
        mdProdutosCODIGOPRD.Value := qProdutos.FieldByName('CODIGOPRD').AsString;
        mdProdutosNOMEFANTASIA.Value := qProdutos.FieldByName('NOMEFANTASIA').AsString;
        mdProdutosCODUND.Value := qProdutos.FieldByName('CODUNDCONTROLE').AsString;
        mdProdutosFLAG.Value := 0;
        mdProdutosALIQUOTA.Value := qTrbPrd.FieldByName( 'ALIQUOTA' ).AsFloat;
        mdProdutosPRECOUNITARIO.Value := 0;
        mdProdutosQUANTIDADE.Value := 0;
        mdProdutos.Post;

        qTrbPrd.Close;
        qTrbPrd.Free;

        qProdutos.Next;
     end;
  end;

  mdProdutos.First;

end;

procedure TfrmTelas.sbFiltroClick(Sender: TObject);
begin
  mdProdutos.First;

  mdTemp.Close;
  mdTemp.Open;

  while not mdProdutos.Eof do
  begin

    if mdProdutosFLAG.Value = 1 then
    BEGIN
      mdTemp.Append;
      mdTempFLAG.Value := 1;
      mdTempIDPRD.Value := mdProdutosIDPRD.Value;
      mdTempCODIGOPRD.Value := mdProdutosCODIGOPRD.Value;
      mdTempNOMEFANTASIA.Value := mdProdutosNOMEFANTASIA.Value;
      mdTempALIQUOTA.Value := mdProdutosALIQUOTA.Value;
      mdTempPRECOUNITARIO.Value := mdProdutosPRECOUNITARIO.Value;
      mdTempQUANTIDADE.Value := mdProdutosQUANTIDADE.Value;
      mdTempCODUND.Value := mdProdutosCODUND.Value;
      mdTemp.Post;
    END;

    mdProdutos.Next;
  end;

  mdProdutos.Close;
  mdProdutos.Open;

  mdTemp.First;

  while not mdTemp.Eof do
  begin
    mdProdutos.Append;
    mdProdutosFLAG.Value := 1;
    mdProdutosIDPRD.Value := mdTempIDPRD.Value;
    mdProdutosCODIGOPRD.Value := mdTempCODIGOPRD.Value;
    mdProdutosNOMEFANTASIA.Value := mdTempNOMEFANTASIA.Value;
    mdProdutosALIQUOTA.Value := mdTempALIQUOTA.Value;
    mdProdutosPRECOUNITARIO.Value := mdTempPRECOUNITARIO.Value;
    mdProdutosQUANTIDADE.Value := mdTempQUANTIDADE.Value;
    mdProdutosCODUND.Value := mdTempCODUND.Value;
    mdProdutos.Post;

    mdTemp.Next;
  end;
end;

procedure TfrmTelas.btOKItemClick(Sender: TObject);
var qSelect : TQuery;
    qtde, qtdetotal, PRECOCHEIO, ValorTabela, ValorFrete : Real;
    teste, CAMPO, SERIE : STRING;
    idnat: integer;

    Procedure ChecaPalet(qtde :double);
    begin
      qtdetotal := 0;
      qtdetotal := mdProdutosQUANTIDADE.Value / qtde;
      qtdetotal := qtdetotal - trunc(qtdetotal);
      if (qtdetotal > 0) then
        Application.MessageBox( ' Aviso: Quantidade Fora de Paletização ! ','CRMi',MB_OK or MB_ICONEXCLAMATION );
    end;

begin
  qSelect := TQuery.Create( nil );
  qSelect.DatabaseName := DM.CRM.DatabaseName;

  mdProdutos.First;

  SERIE := '';

(*  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM TPRD WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND IDPRD = ' + IntToStr( mdProdutosIDPRD.AsInteger ) );
  DM.QAux.SQL.Add( ' AND CODIGOPRD = ' + QuotedStr( '01.00001' ) );
  DM.QAux.Open;   *)

//  IF NOT DM.QAux.IsEmpty THEN
  begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
//    DM.QAux.SQL.Add( ' SELECT * FROM CRMSERIECALCFILIAL WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
//    DM.QAux.SQL.Add( ' AND CODFILIAL = ' + IntToStr( DM.qMovimentoCODFILIAL.AsInteger ) );
    DM.QAux.SQL.Add( ' SELECT D.SERIE ' +
                     '   FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, TPRODUTO C, CRMSERIECALCFILIAL D ' +
                     ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                     '   AND A.IDMOV = B.IDMOV ' +
                     '   AND B.CODCOLIGADA = C.CODCOLPRD ' +
                     '   AND B.IDPRD = C.IDPRD ' +
                     '   AND A.CODCOLIGADA = D.CODCOLIGADA ' +
                     '   AND A.CODFILIAL = D.CODFILIAL ' +
                     '   AND C.IDPRD = ' + IntToStr(mdProdutosIDPRD.AsInteger) +
//                     '   AND C.CODIGOPRD IN (''01.00001'', ''01.00010'') ' +
                     '   AND D.CODFILIAL = ' + IntToStr(DM.qMovimentoCODFILIAL.AsInteger) +
                     '   AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    DM.QAux.Open;

    if (DM.QAux.IsEmpty) and (mdProdutosCODIGOPRD.AsString <> '01.00010') then
    begin
      Application.MessageBox( 'Aviso: Série não Cadastrada para a Filial Informada!','CRMi', MB_OK + MB_ICONEXCLAMATION );
      Abort;
    end
    { SE FOR LAJAO E FILIAL <> 1 }
    else if ((mdProdutosCODIGOPRD.AsString = '01.00013') or (mdProdutosCODIGOPRD.AsString = '01.00014') or (mdProdutosCODIGOPRD.AsString = '01.00010') or (mdProdutosCODIGOPRD.AsString = '01.00011'))
        and (DM.qMovimentoCODFILIAL.AsInteger <> 1) then
      SERIE := ''
    else
      SERIE := DM.QAux.FieldByName( 'SERIE' ).AsString;
  END;
  
  while not mdProdutos.Eof do
  begin
    if mdProdutosFLAG.Value = 1 then
    begin
      qtde := 0;

      qSelect.Close;
      qSelect.SQL.Clear;
      qSelect.SQL.Add( ' SELECT ISNULL(MULTIPLOPRD,0) MULTIPLO  FROM TPRD WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qSelect.SQL.Add( ' AND IDPRD = ' + IntToStr(mdProdutosIDPRD.Value) );
      qSelect.Open;

      qtde := qSelect.FieldByName('MULTIPLO').AsFloat;

      qtdetotal := 0;

      if qtde > 0 then
      begin
         qtdetotal := mdProdutosQUANTIDADE.Value / qtde;

         qtdetotal := qtdetotal - trunc(qtdetotal);

         if qtdetotal > 0 then
         begin
            ShowMessage('[00391] - Aviso: Produto ' + mdProdutosCODIGOPRD.Value + ' - ' + mdProdutosNOMEFANTASIA.Value + ' com Multiplo ' + qSelect.FieldByName('MULTIPLO').AsString);
            exit;
         end;
      end;
    end;
    mdProdutos.Next;
  end;

  mdProdutos.First;

  while not mdProdutos.Eof do
  begin
     ValorTabela := 0;
     ValorFrete := 0;

     if mdProdutosFLAG.Value = 1 then
     begin
       DM.QAux.Close;
       DM.QAux.SQL.Clear;
       DM.QAux.SQL.Add(' SELECT B.* ' +
                       '  FROM CRMINDEX A, ' +
                       '       CRMITMINDEX B ' +
                       ' WHERE A.CODCOLIGADA = ' + IntToStr(DM.qMovimentoCODCOLIGADA.AsInteger) +
                       '   AND A.CODCFO = ' + QuotedStr(DM.qMovimentoCODCFO.AsString) +
                       '   AND B.IDPRD = ' + IntToStr(mdProdutosIDPRD.AsInteger) +
                       '   AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                       '   AND A.IDINDEX = B.IDINDEX ' +
                       ' ORDER BY UNITARIO ');

       if DM.qMovimentoFRETECIFOUFOB.AsInteger = 1 then
         DM.QAux.SQL.Add(' DESC ');

       DM.QAux.Open;

       ValorTabela := DM.QAux.FieldByName('VROP1').AsFloat;
       ValorFrete := DM.QAux.FieldByName('VRFRETE').AsFloat;

       DM.QAux.Close;
       DM.QAux.SQL.Clear;
       DM.QAux.SQL.Add( ' SELECT ISNULL( MAX( NSEQITMMOV ), 0 )+1 ULTIMO FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
       DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( DM.qMovimentoIDMOV.Value ) );
       DM.QAux.Open;

       nSeq := DM.QAux.FIELDBYNAME('ULTIMO').Value;

       DM.QAux.Close;
       DM.QAux.SQL.Clear;
       DM.QAux.SQL.Add( ' SELECT DN.IDNAT ' );
       DM.QAux.SQL.Add( ' FROM DNATUREZA DN, CRMCFOCFOP CR ' );
       DM.QAux.SQL.Add( ' WHERE DN.CODCOLIGADA = CR.CODCOLIGADA ' );
       DM.QAux.SQL.Add( ' AND DN.IDNAT = CR.IDNAT ' );
       DM.QAux.SQL.Add( ' AND CR.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
       DM.QAux.SQL.Add( ' AND ( CR.IDPRD = ' + IntToStr( mdProdutosIDPRD.AsInteger ) + ' OR CR.IDPRD IS NULL OR CR.IDPRD = 0 ) ' );
       DM.QAux.SQL.Add( ' AND ( CR.CODTCF = ' + QuotedStr( fCadastroMovimento.qClienteCODTCF.AsString ) + ' OR CR.CODTCF IS NULL ) ' );
       DM.QAux.SQL.Add( ' AND ( CR.IDREGIAO IN ( SELECT IDREGIAO FROM DETDREGIAO WHERE CODCOLIGADA = CR.CODCOLIGADA ' );
       DM.QAux.SQL.Add( ' AND CODETD = ' + QuotedStr( fCadastroMovimento.qClienteCODETD.AsString ) + ' ) OR ' );
       DM.QAux.SQL.Add( ' CODETDREGIAO = ' + QuotedStr( fCadastroMovimento.qClienteCODETD.AsString )+ ' ) ' );
       DM.QAux.SQL.Add( ' AND CR.IDTIPONF = ' + IntToStr( fCadastroMovimento.lcbTipoNf.KeyValue ) );       
       DM.QAux.Open;

       IF ( DM.QAux.IsEmpty ) and ( fMain.TipoMov <> '3' ) THEN
       BEGIN
         Application.MessageBox( 'Aviso: o Produto selecionado não está amarrado a nenhuma natureza Fiscal! Processo Não foi Salvo.', 'CRMi', MB_OK or MB_ICONHAND );
         Exit;
       END;

       idnat := DM.QAux.FieldByName( 'IDNAT' ).AsInteger;

       IF not( DM.qMovimento.State IN [dsEdit, dsInsert ] ) then
         dm.qMovimento.Edit;

       dm.qMovimentoIDNAT.AsInteger := DM.QAux.FieldByName( 'IDNAT' ).AsInteger;


       InsertMov('CRMITMMOVIMENTO', 'CODCOLIGADA;IDMOV;NSEQITMMOV;IDPRD;QUANTIDADE;PRECOUNITARIO;VALORTOTALUNITARIO;CODUND;QUANTIDADEARECEBER;VALORTOTALITEM;MOEDA;' +
                                    'BASECALCULOIPI;ALIQUOTA;VALORIPI;VROP1;IDNAT;SERIE;VLTABELA;VLFRETE',
                                    VarArrayOf( [ fMain.Empresa, DM.qMovimentoIDMOV.AsFloat, nseq, mdProdutosIDPRD.Value,
                                                  StringReplace(StringReplace(FloatToStr(mdProdutosQUANTIDADE.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  StringReplace(StringReplace(FloatToStr(mdProdutosPRECOUNITARIO.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  StringReplace(StringReplace(FloatToStr(mdProdutosPRECOUNITARIO.Value * mdProdutosQUANTIDADE.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  mdProdutosCODUND.Value,
                                                  StringReplace(StringReplace(FloatToStr(mdProdutosQUANTIDADE.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  StringReplace(StringReplace(FloatToStr(mdProdutosPRECOUNITARIO.Value * mdProdutosQUANTIDADE.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  'R$',
                                                  StringReplace(StringReplace(FloatToStr(mdProdutosPRECOUNITARIO.Value * mdProdutosQUANTIDADE.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  StringReplace(StringReplace(FloatToStr(mdProdutosALIQUOTA.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  StringReplace(StringReplace(FloatToStr((mdProdutosPRECOUNITARIO.Value * mdProdutosQUANTIDADE.Value) * (mdProdutosALIQUOTA.Value / 100)), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  StringReplace(StringReplace(FloatToStr(mdProdutosPRECOUNITARIO.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                                  idnat, SERIE, ValorTabela, ValorFrete
                                                 ] ));

     end;

     mdProdutos.Next;
  end;
  mdProdutos.Close;

  fVisaoMovimento.qVisaoItens.Close;
  fVisaoMovimento.qVisaoItens.Params[0].Value := dm.qMovimentoIDMOVORIGEM.AsInteger;
  fVisaoMovimento.qVisaoItens.Params[1].Value := fMain.Empresa;
  fVisaoMovimento.qVisaoItens.Params[2].Value := dm.qMovimentoIDMOV.AsInteger;
  fVisaoMovimento.qVisaoItens.Open;

end;

procedure TfrmTelas.FormKeyPress(Sender: TObject; var Key: Char);
begin
   fmain.flag_comp := false;
   fmain.flag_comp_enter := false;

   AchaComponente( Self );

  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    if dbgItens.Focused then
       dbgItens.Perform(WM_KeyDown,VK_Tab,0)
    else
    if ePesquisa.Focused then
       sbFiltroClick(nil)
    else
    if ePesqPesagem.Focused then
       sbFiltroPesagemClick( nil )
    else
    begin
      Key := #0;
      Perform(Wm_NextDlgCtl,0,0);
    end;
  end;

  if (key = #27) and not ( fmain.flag_comp ) then
     Self.Close;

end;

procedure TfrmTelas.btSairClick(Sender: TObject);
begin
  if( ( view = 1 ) or ( view = 2 ) or ( View = 4 ) ) then
     Self.Close
  else
  if view = 3 then
  begin
    fMain.flag_cancela := true;
    Self.Close;
  end
  else
    Self.Close;
end;

procedure TfrmTelas.sbFiltroPesagemClick(Sender: TObject);
begin
  qryPesagem.Close;
  qryPesagem.SQL[23] := ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa );
  case cbEscolhaPesagem.ItemIndex OF
  -1: qryPesagem.SQL[24] := ' AND IDVEICULO = ( SELECT IDVEICULO FROM CRMVEICULO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' AND PLACA =' + QuotedStr( ePesqPesagem.Text ) + ' ) ';
  0 : qryPesagem.SQL[24] := ' AND IDVEICULO = ( SELECT IDVEICULO FROM CRMVEICULO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' AND PLACA =' + QuotedStr( ePesqPesagem.Text ) + ' ) ';
  1 : qryPesagem.SQL[24] := ' AND DATACRIACAO = ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', TRUNC( StrToDate( ePesqPesagem.Text ) ) ) );
  2 : qryPesagem.SQL[24] := ' AND NOMECLIENTE LIKE ' + QuotedStr( '%' + ePesqPesagem.Text + '%' );

  END;
  qryPesagem.SQL[25] := ' AND DATACRIACAO BETWEEN ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , trunc( eEmiIni.Date ) ) ) + ' AND ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , trunc( eEmiFim.Date ) ) );

  if cOrdemPesagem <> '' then
     qryPesagem.SQL[26] := ' ORDER BY ' + cOrdemPesagem;

  qryPesagem.Open;

end;

procedure TfrmTelas.sbImprimirClick(Sender: TObject);
begin
  if fMain.TipoMov = '1' then
     dm.qControleBalanca.RequestLive := fMain.A060013.Enabled
  else
     dm.qControleBalanca.RequestLive := fMain.A060113.Enabled;

  DM.qControleBalanca.Close;
  DM.qControleBalanca.Params[0].Value := fMain.Empresa;
  DM.qControleBalanca.Params[1].Value := qryPesagemNROPESAGEM.AsInteger;
  DM.qControleBalanca.Open;

  fMain.tipopesagem := '1';

  IF DM.qControleBalanca.IsEmpty THEN
  BEGIN
    Application.MessageBox( 'Aviso: N.º Pesagem Inexistente !', 'CRMi', MB_OK or MB_USERICON );
    Exit;
  END;

    if fCadastroControleBalanca = nil then
  begin
    Application.CreateForm( TfCadastroControleBalanca, fCadastroControleBalanca );
    fMain.AdicionaMenu( fCadastroControleBalanca );
    fCadastroControleBalanca.Show;
  end
  else
    fCadastroControleBalanca.Show;

  dm.qControleBalanca.RequestLive := true;

  close;
end;

procedure TfrmTelas.qryMensagemDESCRICAOGetText(Sender: TField;
  var Text: String; DisplayText: Boolean);
begin
   Text := Copy(qryMensagemDESCRICAO.AsString, 1, 50);
end;

procedure TfrmTelas.DBGridEh2DblClick(Sender: TObject);
begin
  fMain.mMensagem := qryMensagemDESCRICAO.AsString;
  Self.Close;
end;

procedure TfrmTelas.btOKClick(Sender: TObject);
begin
  if View = 3 then
  begin
    DBGridEh2DblClick(Sender);
  end;

  if View = 4 then
     Self.Close;

  IF view = 8 then
  begin


{    if tipo_consulta = 2 then
    begin
      codcolcfo := qClienteCODCOLIGADA.Value;
      codcfo := qClienteCODCFO.Value;
      cgc := qClienteCGCCFO.Value;
      tipoCliente := qClientePESSOAFISOUJUR.Value;

      DM.qControleVisitaCODCOLCFO.Value := codcolcfo;
      DM.qControleVisitaCODCFO.Value := codcfo;

      Self.Close;
    end
    else
    if tipo_consulta = 3 then
    begin
      codcolcfo := qClienteCODCOLIGADA.Value;
      codcfo := qClienteCODCFO.Value;
      cgc := qClienteCGCCFO.Value;
      tipoCliente := qClientePESSOAFISOUJUR.Value;

      DM.qItmControleVisitaCODCOLCFO.Value := codcolcfo;
      DM.qItmControleVisitaCODCFO.Value := codcfo;

      Self.Close;
    end
    else    }
    begin
      codcolcfo := qClienteCODCOLIGADA.Value;
      codcfo := qClienteCODCFO.Value;
      cgc := qClienteCGCCFO.Value;
      tipoCliente := qClientePESSOAFISOUJUR.Value;

      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' SELECT MSGBLOQUEIO FROM FCFOCOMPL' );
      DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(codcolcfo) );
      DM.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr(codcfo) );
      DM.QAux.Open;

      if DM.QAux.FieldByName('MSGBLOQUEIO').AsString <> '' then
         ShowMessage(DM.QAux.FieldByName('MSGBLOQUEIO').AsString);

      mMensagem.Lines.Clear;
      mMensagem.Lines.Add( DM.QAux.FieldByName('MSGBLOQUEIO').AsString );

      pClientes.Visible := false;

      view := 7;

      FormShow( sender );

      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' SELECT CODCFO + ''-'' + NOME + '' - '' + CGCCFO + '' /  FONE: '' + TELEFONE CLIENTE, CFOIMOB, LIMITECREDITO, CONTATO FROM FCFO ' );
      DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(codcolcfo) );
      DM.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr(codcfo) );
      DM.QAux.Open;

      lNomeCliente.Caption := DM.QAux.FieldByName('CLIENTE').AsString;
      lClienteLim.Caption := DM.QAux.FieldByName('CLIENTE').AsString;
      lClientePorCNPJ.Caption := DM.QAux.FieldByName('CLIENTE').AsString;
      veLimiteCredito.Value := DM.QAux.FieldByName('LIMITECREDITO').AsFloat;
      lContatoPrincipal.Caption := DM.QAux.FieldByName('CONTATO').AsString;

      Caption := DM.QAux.FieldByName('CLIENTE').AsString;
      //veLimiteCreditoPorCNPJ.Value := DM.QAux.FieldByName('LIMITECREDITO').AsFloat;

      IF DM.QAux.FieldByName('CFOIMOB').AsInteger = 1 then
         cbBloqueado.Checked := true
      else
         cbBloqueado.Checked := false;
    end;
  end
  else
  if View = 9 then
  begin
    pCadContatos.Visible := false;
    view := 7;
    FormShow(Self);
  end;


end;

procedure TfrmTelas.DBGridEh1TitleClick(Column: TColumnEh);
var I,IdColuna : integer;
begin
   //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;

   //heranca
   colUltColuna := Column;

   if flagPesagem = 1 then
   begin
     cOrdemPesagem := Column.FieldName;
     flagPesagem := 0;
   end
   else
   begin
      cOrdemPesagem := Column.FieldName + ' DESC';
      flagPesagem := 1;
   end;

   For i := 0 to DBGridEh1.Columns.Count -1 do
     DBGridEh1.Columns[i].Title.Font.Color := clNavy;

   DBGridEh1.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGrid ( DBGridEh1, True, flagPesagem );

   sbFiltroPesagemClick(Self);

end;

procedure TfrmTelas.lcbCodtmvEnter(Sender: TObject);
begin
  qryTipoMovimento.Close;
  qryTipoMovimento.Params[0].Value := fMain.Empresa;
  qryTipoMovimento.SQL[10] := ' ORDER BY CODTMV ';
  qryTipoMovimento.Open;
end;

procedure TfrmTelas.lcbNomeTMVEnter(Sender: TObject);
begin
  qryTipoMovimento.Close;
  qryTipoMovimento.Params[0].Value := fMain.Empresa;
  qryTipoMovimento.SQL[10] := ' ORDER BY NOME ';
  qryTipoMovimento.Open;
end;

procedure TfrmTelas.lcbCodtmvChange(Sender: TObject);
begin
  lcbNomeTMV.KeyValue := lcbCodtmv.KeyValue;
end;

procedure TfrmTelas.lcbNomeTMVChange(Sender: TObject);
begin
  lcbCodtmv.KeyValue := lcbNomeTMV.KeyValue;
end;

procedure TfrmTelas.lcbFilialEnter(Sender: TObject);
begin
  qryFilial.Close;
  qryFilial.Params[0].Value := fMain.Empresa;
  qryFilial.SQL[10] := ' ORDER BY CODFILIAL ';
  qryFilial.Open;

end;

procedure TfrmTelas.lcbNomeFilialEnter(Sender: TObject);
begin
  qryFilial.Close;
  qryFilial.Params[0].Value := fMain.Empresa;
  qryFilial.SQL[10] := ' ORDER BY NOME ';
  qryFilial.Open;
end;

procedure TfrmTelas.lcbFilialChange(Sender: TObject);
begin
  lcbNomeFilial.KeyValue := lcbFilial.KeyValue;

  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add( ' SELECT VALAUTOINC FROM GAUTOINC WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CODSISTEMA = ''Z'' AND CODAUTOINC = ' + QuotedStr( lcbFilial.KeyValue + '  IDFATURA'  ) );
  dm.QAux.Open;

  edFatura.Text := IntToStr( dm.QAux.fieldByName( 'VALAUTOINC' ).AsInteger +1  );
end;

procedure TfrmTelas.lcbNomeFilialChange(Sender: TObject);
begin
  lcbFilial.KeyValue := lcbNomeFilial.KeyValue;
end;

procedure TfrmTelas.lcbCodcpgEnter(Sender: TObject);
begin
  qryCPG.Close;
  qryCPG.Params[0].Value := fMain.Empresa;
  qryCPG.SQL[10] := ' ORDER BY CODCPG ';
  qryCPG.Open;
end;

procedure TfrmTelas.lcbNomeCPGEnter(Sender: TObject);
begin
  qryCPG.Close;
  qryCPG.Params[0].Value := fMain.Empresa;
  qryCPG.SQL[10] := ' ORDER BY NOME ';
  qryCPG.Open;
end;

procedure TfrmTelas.lcbCodcpgChange(Sender: TObject);
begin
  lcbNomeCPG.KeyValue := lcbCodcpg.KeyValue;
end;

procedure TfrmTelas.lcbNomeCPGChange(Sender: TObject);
begin
  lcbCodcpg.KeyValue := lcbNomeCPG.KeyValue;
end;

procedure TfrmTelas.sbPesquisaFaturaClick(Sender: TObject);
var qryUpdate, qConsulta, qryAux: TQuery;
    valorliquido, SomaParcelas, Diferenca, VlParcela: real;
    i, idmov, total: integer;

begin
  qryAux := TQuery.Create(nil);
  qryAux.DatabaseName := DM.CRM.DatabaseName;

  if ( lcbCodtmv.Text = '' ) AND ( cTipoMovimentos = '' ) then
  begin
    Application.MessageBox( ' Aviso: Tipo de Movimento não informado! ', 'CRMi', MB_OK or MB_ICONHAND );
    Exit;
  end;

  if ( lcbFilial.Text =  '' ) then
  begin
    Application.MessageBox( ' Aviso: Filial não informado! ', 'CRMi', MB_OK or MB_ICONHAND );
    Exit;
  end;

  if ( edDataIni.Date = 0 ) and ( edDataFim.Date = 0 )  then
  begin
    Application.MessageBox( ' Aviso: Período não informado! ', 'CRMi', MB_OK or MB_ICONHAND );
    Exit;
  end;

  qryAux.Close;
  qryAux.SQL.Clear;
  qryAux.SQL.Add( ' SELECT IDMOV, CODTMV FROM TMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qryAux.SQL.Add( ' AND DATAEMISSAO BETWEEN ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , trunc( edDataIni.Date ) ) ) +  ' AND ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , trunc( edDataFim.Date ) ) ) );

//  if not cbRegerar.Checked then
  qryAux.SQL.Add( ' AND IDMOV NOT IN ( SELECT IDMOV FROM FLAN WHERE IDFAT IS NOT NULL AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ' );

  IF cTipoMovimentos = '' THEN
    qryAux.SQL.Add( ' AND CODTMV = ' + QuotedStr( lcbCodtmv.KeyValue ) )
  ELSE
    qryAux.SQL.Add( ' AND CODTMV IN ( ' + cTipoMovimentos + ' ) ' );

  qryAux.SQL.Add( ' AND CODCPG <> ' + QuotedStr( lcbCodcpg.KeyValue ) );

  if lcbCODCFO.Text <> '' then
    qryAux.SQL.Add( ' AND CODCFO = ' + QuotedStr( lcbCODCFO.KeyValue ) );

  qryAux.SQL.Add( ' AND STATUS <> ''C'' AND STATUS <> ''Q'' ' );
  qryAux.SQL.Add( ' AND CODFILIAL = ' + IntToStr( lcbFilial.KeyValue ) );

  qryAux.Open;

  fMain.NFouPed := 1;

  pbProgresso.Position := 0;
  pbProgresso.Max := qryAux.RecordCount;

  if not qryAux.IsEmpty then
  begin
    lbInfo.Caption := 'Gerando informações no Financeiro';
    pnlProgresso.Visible := True;
  end;

  WHILE NOT qryAux.Eof DO
  BEGIN
    try
      geraFinanceiro( qryAux.FieldByName( 'IDMOV' ).AsInteger, qryAux.FieldByName( 'CODTMV' ).AsString );
    except
      DecimalSeparator := ',';
      ThousandSeparator := '.';
    end;

    qryAux.Next;
    pbProgresso.Position := pbProgresso.Position + 1;
    Application.ProcessMessages;
  END;

  lbInfo.Caption := '';
  pnlProgresso.Visible := False;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT IDMOV, COUNT(IDLAN) TOTAL, VALORLIQUIDO FROM ( SELECT B.IDMOV, B.IDLAN, B.VALORORIGINAL, A.VALORLIQUIDO FROM TMOV A, FLAN B ' );
  DM.QAux.SQL.Add( ' WHERE A.CODCOLIGADA =  B.CODCOLIGADA AND A.IDMOV = B.IDMOV '  );
  DM.QAux.SQL.Add( ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND A.CODCPG <> ' + QuotedStr( lcbCodcpg.KeyValue ) );
  DM.QAux.SQL.Add( ' AND A.CODFILIAL = ' + IntToStr( lcbFilial.KeyValue ) );
  DM.QAux.SQL.Add( ' AND A.DATAEMISSAO BETWEEN ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , trunc( edDataIni.Date ) ) ) +  ' AND ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , trunc( edDataFim.Date ) ) ) );

  IF cTipoMovimentos = '' THEN
    DM.QAux.SQL.Add( '  AND A.CODTMV = ' + QuotedStr( lcbCodtmv.KeyValue ) )
  ELSE
    DM.QAux.SQL.Add( ' AND A.CODTMV IN ( ' + cTipoMovimentos + ' ) ' );

  DM.QAux.SQL.Add( ' AND STATUS <> ''C'' GROUP BY B.IDMOV, B.IDLAN, B.VALORORIGINAL, A.VALORLIQUIDO ) X WHERE VALORORIGINAL <> VALORLIQUIDO GROUP BY IDMOV, VALORLIQUIDO ' );
  DM.QAux.Open;

  qryUpdate := TQuery.Create(nil);
  qryUpdate.DatabaseName := DM.CRM.DatabaseName;

  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  pbProgresso.Position := 0;
  pbProgresso.Max := DM.QAux.RecordCount;

  if not DM.QAux.IsEmpty then
  begin
    lbInfo.Caption := 'Atualizando Lançamentos Financeiros';
    pnlProgresso.Visible := True;
  end;


  while not DM.QAux.Eof do
  begin
    SomaParcelas := 0;
    idmov        := DM.QAux.FieldByName( 'IDMOV' ).AsInteger;
    valorliquido := RoundTo(DM.QAux.FieldByName( 'VALORLIQUIDO' ).AsFloat, -2);
    total        := DM.QAux.FieldByName( 'TOTAL' ).AsInteger;
    VlParcela := RoundTo(valorliquido / total, -2);

    qConsulta.Close;
    qConsulta.SQL.Clear;
    qConsulta.SQL.Add( ' SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
    qConsulta.Open;

    i := 1;

    while not qConsulta.Eof do
    begin
      SomaParcelas := SomaParcelas + VlParcela;

      if SomaParcelas > valorLiquido then
        Diferenca := SomaParcelas - ValorLiquido
      else if (i = Total) and (SomaParcelas < valorLiquido) then
        Diferenca := SomaParcelas - ValorLiquido
      else
        Diferenca := 0;

      qryUpdate.Close;
      qryUpdate.SQL.Clear;
      qryUpdate.SQL.Add( ' UPDATE FLAN SET VALORORIGINAL = ' + Decimal( VlParcela - Diferenca ) );
      qryUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      qryUpdate.SQL.Add( ' AND IDLAN = ' + IntToStr( qConsulta.FieldByName( 'IDLAN' ).AsInteger ) );
      qryUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
      qryUpdate.ExecSQL;

      qConsulta.Next;

      Inc(i);
    end;

    DM.QAux.Next;
    pbProgresso.Position := pbProgresso.Position + 1;
    Application.ProcessMessages;
  end;

  lbInfo.Caption := '';
  pnlProgresso.Visible := False;

  qryUpdate.Close;
  qryUpdate.Free;

  qConsulta.Close;
  qConsulta.Free;

  qryFaturar.Close;
  qryFaturar.SQL[28] := ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa );
  qryFaturar.SQL[29] := ' AND CODFILIAL = ' + lcbFilial.KeyValue;

  IF cTipoMovimentos = '' THEN
     qryFaturar.SQL[30] := ' AND CODTMV = ' + QuotedStr( lcbCodtmv.KeyValue )
  ELSE
     qryFaturar.SQL[30] := ' AND CODTMV IN ( ' + cTipoMovimentos + ' ) ' ;

  qryFaturar.SQL[31] := ' AND DATAEMISSAO BETWEEN ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , trunc( edDataIni.Date ) ) ) +  ' AND ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY' , trunc( edDataFim.Date ) ) );

  IF lcbCodcpg.Text <> '' THEN
     qryFaturar.SQL[32] := ' AND CODCPG <> ' + QuotedStr( lcbCodcpg.KeyValue );

  if lcbCODCFO.Text <> '' then
  begin
    qryFaturar.SQL[34] := ' AND CODCFO = ' + QuotedStr( lcbCODCFO.KeyValue );
    qryFaturar.SQL[35] := ' ORDER BY CODTMV, CODCFO, CODIGOPRD, DATAVENCIMENTO';
  end
  else
    qryFaturar.SQL[34] := ' ORDER BY CODTMV, CODCFO, CODIGOPRD, DATAVENCIMENTO';

  qryFaturar.Open;

  if Not qryFaturar.IsEmpty then
    AdvGlowButton1.Enabled := TRUE;
end;

procedure TfrmTelas.AdvGlowButton1Click(Sender: TObject);
var qInsere, qUpdate, qConsulta: TQuery;
    idLan : String;
begin
  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qryPreFatura.SQL.Clear;
  qryPreFatura.SQL.Add( ' SELECT CODTMV, CODCFO, NOME, CODIGOPRD, CODCPG, DESCRICAOPRODUTO, DATAVENCIMENTO, CODTB1FLX PLANOFINANCEIRO, CODFILIAL, SUM( VALORORIGINAL ) VALORORIGINAL FROM ( ' );
  qryPreFatura.SQL.Add( StringReplace( qryFaturar.SQL.Text, ' ORDER BY CODTMV, CODCFO, CODIGOPRD, DATAVENCIMENTO','', [rfReplaceAll,rfIgnoreCase ] ) );
  qryPreFatura.SQL.Add( ' )F WHERE F.FLAG = 0 ' );
  qryPreFatura.SQL.Add( ' GROUP BY CODTMV, CODCFO, NOME, CODIGOPRD, CODCPG, DESCRICAOPRODUTO, DATAVENCIMENTO, CODTB1FLX, CODFILIAL ' );
  qryPreFatura.SQL.Add( ' ORDER BY CODTMV, CODCFO, CODIGOPRD, DATAVENCIMENTO ' );
  qryPreFatura.Open;

  qConsulta.SQL.Clear;
  qConsulta.SQL.Add( ' SELECT IDLANFLAN, IDLAN, CODCFO, CODCPG, CODTMV, DATAVENCIMENTO FROM ( ' );
  qConsulta.SQL.Add( StringReplace( qryFaturar.SQL.Text, ' ORDER BY CODTMV, CODCFO, CODIGOPRD, DATAVENCIMENTO','', [rfReplaceAll,rfIgnoreCase ] ) );
  qConsulta.SQL.Add( ' )F WHERE F.FLAG = 0 ' );
  qConsulta.SQL.Add( ' ORDER BY CODTMV, CODCFO, CODIGOPRD, DATAVENCIMENTO ' );
  qConsulta.Open;

  mdFaturaVisualiza.Close;
  mdFaturaVisualiza.Open;

  qryPreFatura.First;

  CodCfo := '';

  WHILE Not qryPreFatura.Eof DO
  BEGIN
    qConsulta.Filtered := False;
    qConsulta.Filter := ' CODCPG =  ' + QuotedStr(qryPreFaturaCODCPG.AsString) + ' AND CODCFO = ' + QuotedStr(qryPreFaturaCODCFO.AsString) + ' AND DATAVENCIMENTO = ' + QuotedStr(FormatDateTime('DD/MM/YYYY', qryPreFaturaDATAVENCIMENTO.AsDateTime));
    qConsulta.Filtered := True;

    idLan := '';

    while not qConsulta.Eof do
    begin
      IdLan := IdLan + qConsulta.FieldByName('IDLANFLAN').AsString + ',';

      qConsulta.Next;
    end;

    Delete(IdLan, Length(IdLan), 1);

    mdFaturaVisualiza.Append;

    mdFaturaVisualizaFLAG.AsInteger            := 1;
    mdFaturaVisualizaCODTMV.Value              := qryPreFaturaCODTMV.AsString;
    mdFaturaVisualizaCODCFO.Value              := qryPreFaturaCODCFO.AsString;
    mdFaturaVisualizaNOME.Value                := qryPreFaturaNOME.AsString;
    mdFaturaVisualizaCODIGOPRD.AsString        := qryPreFaturaCODIGOPRD.AsString;
    mdFaturaVisualizaDESCRICAOPRODUTO.Value    := qryPreFaturaDESCRICAOPRODUTO.AsString;
    mdFaturaVisualizaDATAVENCIMENTO.AsDateTime := qryPreFaturaDATAVENCIMENTO.AsDateTime;
    mdFaturaVisualizaVALORORIGINAL.AsFloat     := RoundTo(qryPreFaturaVALORORIGINAL.AsFloat, -2);
//    mdFaturaVisualizaVALORORIGINAL2.AsFloat     := qryPreFaturaVALORORIGINAL.AsFloat + Diferenca;
    mdFaturaVisualizaPLANOFINANCEIRO.AsString  := qryPreFaturaPLANOFINANCEIRO.AsString;
    mdFaturaVisualizaCODFILIAL.AsInteger       := qryPreFaturaCODFILIAL.AsInteger;
    mdFaturaVisualizaCODCPG.AsString           := qryPreFaturaCODCPG.AsString;
    mdFaturaVisualizaIDLAN.AsString            := IdLan;

//    Diferenca := qryPreFaturaVALORORIGINAL.AsFloat - RoundTo(qryPreFaturaVALORORIGINAL.AsFloat, -2);

    mdFaturaVisualiza.Post;

    qryPreFatura.Next;
  END;

  sbFaturar.Enabled:= TRUE;

  qConsulta.Free;
end;

procedure TfrmTelas.CarregaTiposdeMovimentos;
begin
  cTipoMovimentos := '';

  DM.QAux.Close;
  DM.QAux.SQL.Clear;

  DM.QAux.SQL.Add( ' SELECT TIPOMOVIMENTOS FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.Open;

  cTipoMovimentos := DM.QAux.FieldByName( 'TIPOMOVIMENTOS' ).AsString;

  mdTipoMov.Close;
  mdTipoMov.Open;

  qryTipoMovimento.First;

  WHILE NOT qryTipoMovimento.Eof DO
  BEGIN
    DM.QAux.Close;
    DM.QAux.SQL.Clear;

    DM.QAux.SQL.Add( ' SELECT CODTMV FROM TTMV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODTMV IN ( ' + cTipoMovimentos + ' ) ' );
    DM.QAux.SQL.Add( ' AND CODTMV = ' + QuotedStr( qryTipoMovimentoCODTMV.AsString ) );
    try
      DM.QAux.Open;
    except
    end;

    mdTipoMov.Append;

    IF DM.QAux.IsEmpty THEN
       mdTipoMovFLAG.AsInteger := 0
    ELSE
       mdTipoMovFLAG.AsInteger := 1;

    mdTipoMovCODTMV.Value := qryTipoMovimentoCODTMV.AsString;
    mdTipoMovNOME.Value := qryTipoMovimentoNOME.AsString;

    mdTipoMov.Post;

    qryTipoMovimento.Next;
  END;

  mdTipoMov.First;

end;

procedure TfrmTelas.sbtOkClick(Sender: TObject);
begin
  cTipoMovimentos := '';

  mdTipoMov.First;
  mdTipoMov.DisableControls;

  WHILE NOT mdTipoMov.Eof DO
  BEGIN

    if mdTipoMovFLAG.AsInteger = 1 THEN
    BEGIN
      if cTipoMovimentos <> '' THEN cTipoMovimentos := cTipoMovimentos + ',';

      cTipoMovimentos := cTipoMovimentos + QuotedStr( mdTipoMovCODTMV.AsString );
    END;

    mdTipoMov.Next;
  END;

  mdTipoMov.EnableControls;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;

  DM.QAux.SQL.Add( ' UPDATE CRMPARAMETROS SET TIPOMOVIMENTOS = ' + QuotedStr( cTipoMovimentos ) );
  DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.ExecSQL;

  mdTipoMov.DisableControls;
  CarregaTiposdeMovimentos;
  mdTipoMov.EnableControls;

  PageControl1.ActivePage := tsFatura;

  TsMov.TabVisible := FALSE;

end;

procedure TfrmTelas.SpeedButton1Click(Sender: TObject);
begin
  TsMov.TabVisible := TRUE;

  PageControl1.ActivePage := TsMov;
end;

procedure TfrmTelas.sbFaturarClick(Sender: TObject);
var idfat,idlancrm, idlanrm, idlan: integer;
    nfat: string;
    qUpdate: TQuery;
    ValorFaturas, ValorLancamentos : Real;
begin
  mdFaturaVisualiza.First;

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.CRM.DatabaseName;

  pbProgresso.Position := 0;
  pbProgresso.Max := mdFaturaVisualiza.RecordCount;

  if not mdFaturaVisualiza.IsEmpty then
  begin
    lbInfo.Caption := 'Gerando faturamento';
    pnlProgresso.Visible := True;
  end;

  while not mdFaturaVisualiza.Eof do
  begin
    IF mdFaturaVisualizaFLAG.AsInteger = 1 THEN
    BEGIN
      idfat := valorAutomatico( 'IDFAT', 'F' );

      IF edFatura.Text <> '' THEN
         nfat  := edFatura.Text
      ELSE
         nfat  := IntToStr( valorAutomatico( mdFaturaVisualizaCODFILIAL.AsString + '  IDFATURA', 'Z' ) );

      idlancrm := valorAutomatico( 'IDLAN', 'Z' );

      idlanrm := valorAutomatico( 'IDLAN', 'F' );

      InsertMov( 'CRMNFSFATURA', 'CODCOLIGADA;IDLAN;CODFILIAL;DATAEMISSAO;CODCFO;NFATURA;VALOR;FLAG',
                                 VarArrayOf([fMain.Empresa, idlancrm, mdFaturaVisualizaCODFILIAL.AsInteger,
                                             FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW) ),
                                             mdFaturaVisualizaCODCFO.AsString, nfat, Decimal( mdFaturaVisualizaVALORORIGINAL.AsFloat ), 1]));

      InsertMov('CRMLANCAMENTO', 'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;HISTORICO;DATACRIACAO;' +
                          'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                          'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                          'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                          'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                          'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;IDFAT;CODTB1FLX',
                          VarArrayOf( [ fMain.Empresa, mdFaturaVisualizaCODFILIAL.AsInteger , idlancrm, nfat ,
                                        2, 0, 1, 1, 'FATURA No. ' + NFAT  , FormatDateTime('MM/DD/YYYY', trunc(now)),
                                        FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(mdFaturaVisualizaDATAVENCIMENTO.AsDateTime), mdFaturaVisualizaCODCPG.AsString, 1) ) , // FormatDateTime('MM/DD/YYYY', TRUNC( mdFaturaVisualizaDATAVENCIMENTO.AsDateTime )  ),
                                        FormatDateTime('MM/DD/YYYY', trunc( edEmissao.Date )),
                                        FormatDateTime('MM/DD/YYYY', RetornaDataComDiaFixo(trunc(mdFaturaVisualizaDATAVENCIMENTO.AsDateTime), mdFaturaVisualizaCODCPG.AsString, 1) ) , // FormatDateTime('MM/DD/YYYY', TRUNC( mdFaturaVisualizaDATAVENCIMENTO.AsDateTime )  ),
                                        StringReplace(StringReplace(FloatToStr(mdFaturaVisualizaVALORORIGINAL.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        StringReplace(StringReplace(FloatToStr(mdFaturaVisualizaVALORORIGINAL.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        fmain.empresa, mdFaturaVisualizaCODCFO.AsString ,
                                        1, '900', 'FAT', '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                        1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                        0, 0, 0, idfat, mdFaturaVisualizaPLANOFINANCEIRO.AsString
                                       ] ) );

      InsertMov('FFAT',   'CODCOLIGADA;CODFILIAL;CODCFO;NUMERODOCUMENTO;SERIEDOCUMENTO;SEGUNDONUMERO;PAGREC;DATAVENCIMENTO;'+
                          'DATAPREVBAIXA;DATAEMISSAO;SIMBMOEDA;VALORORIGINAL;STATUSLAN;CODCOLCFO;'+
                          'IDFAT',
                          VarArrayOf( [ fMain.Empresa, mdFaturaVisualizaCODFILIAL.AsInteger , mdFaturaVisualizaCODCFO.AsString, NFAT, '@@@' ,
                                        idfat  , 1, FormatDateTime('MM/DD/YYYY', trunc(mdFaturaVisualizaDATAVENCIMENTO.AsDateTime)),
                                        FormatDateTime('MM/DD/YYYY', TRUNC( mdFaturaVisualizaDATAVENCIMENTO.AsDateTime )  ),
                                        FormatDateTime('MM/DD/YYYY', trunc(edEmissao.Date)), 'R$',
                                        StringReplace(StringReplace(FloatToStr(mdFaturaVisualizaVALORORIGINAL.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        0, fmain.empresa, idfat
                                       ] ) );

      InsertMov('FLAN',   'CODCOLIGADA;CODFILIAL;IDLAN;NUMERODOCUMENTO;NFOUDUP;CLASSIFICACAO;PAGREC;STATUSLAN;DATACRIACAO;' +
                          'DATAVENCIMENTO;DATAEMISSAO;DATAPREVBAIXA;VALORORIGINAL;VALORBASEIRRF;CODCOLCFO;CODCFO;CODCOLCXA;CODCXA;' +
                          'CODTDO;SERIEDOCUMENTO;TIPOCONTABILLAN;CODMOEVALORORIGINAL;LIBAUTORIZADA;' +
                          'STATUSEXPORTACAO;STATUSEXTRATO;CNABACEITE;CNABSTATUS;REEMBOLSAVEL;USUARIO;BAIXAAUTORIZADA;TEMCHEQUEPARCIAL;' +
                          'NUMBLOQUEIOS;USUARIOCRIACAO;DATAALTERACAO;ALTERACAOBLOQUEADA;PERCENTBASEINSS;PERCBASEINSSEMPREGADO;' +
                          'IMPOSTOEDITADO;REUTILIZACAO;INSSEMOUTRAEMPRESA;VALORSERVICO;TAXASVENDOR;JUROSVENDOR;CODTB1FLX;IDFAT;CODAPLICACAO',
                          VarArrayOf( [ fMain.Empresa, mdFaturaVisualizaCODFILIAL.AsInteger , idlanrm, nfat ,
                                        2, 0, 1, 0, FormatDateTime('MM/DD/YYYY', trunc(now)),
                                        FormatDateTime('MM/DD/YYYY', TRUNC( mdFaturaVisualizaDATAVENCIMENTO.AsDateTime )  ),
                                        FormatDateTime('MM/DD/YYYY', trunc(edEmissao.Date)), FormatDateTime('MM/DD/YYYY', TRUNC( mdFaturaVisualizaDATAVENCIMENTO.AsDateTime ) ),
                                        StringReplace(StringReplace(FloatToStr(mdFaturaVisualizaVALORORIGINAL.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        StringReplace(StringReplace(FloatToStr(mdFaturaVisualizaVALORORIGINAL.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                        fmain.empresa, mdFaturaVisualizaCODCFO.AsString ,
                                        1, '900',
                                        'FAT', '@@@', 2, 'R$', 0, 0, 0, 0, 0, 0, fMain.Usuario,
                                        1, 0, 0, fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(now)), 0, 100, 100, 0, 0, 0,
                                        0, 0, 0, mdFaturaVisualizaPLANOFINANCEIRO.AsString , idfat, 'Z'
                                       ] ) );

      InsertMov('FLANCOMPL', 'CODCOLIGADA;IDLAN',
                        VarArrayOf( [ fMain.Empresa, idlanrm ] ) );

      qryItmFatura.Close;
      qryItmFatura.Params[0].Value := mdFaturaVisualizaCODTMV.AsString;
      qryItmFatura.Params[1].Value := mdFaturaVisualizaCODCFO.AsString;
      qryItmFatura.Params[2].Value := mdFaturaVisualizaCODIGOPRD.AsStrinG;
      qryItmFatura.Params[3].Value := mdFaturaVisualizaDATAVENCIMENTO.AsDateTime;
      qryItmFatura.Params[4].Value := mdFaturaVisualizaPLANOFINANCEIRO.AsString;
      qryItmFatura.Params[5].Value := mdFaturaVisualizaCODFILIAL.AsInteger;
      qryItmFatura.Params[6].Value := edDataIni.Date;
      qryItmFatura.Params[7].Value := edDataFim.Date;
      qryItmFatura.Params[8].Value := lcbCodcpg.KeyValue;      
      qryItmFatura.Open;

      while not qryItmFatura.Eof do
      begin
        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT * FROM CRMLANCAMENTO ' );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.SQL.Add( ' AND IDLAN = ' + IntToStr( qryItmFaturaIDLAN.AsInteger ) );
        DM.QAux.Open;

        qUpdate.SQL.Clear;
        qUpdate.SQL.Add( ' UPDATE TMOV SET STATUS = ''F'' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
        qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(DM.QAux.FieldByName( 'IDMOV' ).AsInteger) );
        qUpdate.ExecSQL;

        { ROTINA NOVA PRECISA DE APRIMORAMENTO }
        DM.QAux1.Close;
        DM.QAux1.SQL.Clear;
        DM.QAux1.SQL.Add( ' UPDATE FLAN SET STATUSLAN = 1 ' );
        DM.QAux1.SQL.Add( ' , IDFAT = ' + IntToStr( idfat ) );
        DM.QAux1.SQL.Add( ' , NFOUDUP = 1 ' );
        DM.QAux1.SQL.Add( ' , CODTB1FLX = ' + QuotedStr( qryItmFaturaCODTB1FLX.AsString ));
        DM.QAux1.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux1.SQL.Add( ' AND NFOUDUP <> 2 ');
        DM.QAux1.SQL.Add( ' AND PAGREC = 1 ');
        DM.QAux1.SQL.Add( ' AND IDLAN IN (' + mdFaturaVisualizaIDLAN.AsString + ') ');
        DM.QAux1.SQL.Add( ' AND CODFILIAL = ' + qryItmFaturaCODFILIAL.AsString +
                          ' AND CODCFO = ' + QuotedStr(qryItmFaturaCODCFO.AsString) +
                          ' AND DATAVENCIMENTO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD', qryItmFaturaDATAVENCIMENTO.AsDateTime)));
        DM.QAux1.SQL.Add( ' AND IDMOV IN (SELECT A.IDMOV FROM TMOV A, TITMMOV B WHERE A.DATAEMISSAO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', edDataIni.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', edDataFim.Date)) + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) +
                                         ' AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                                         ' AND A.IDMOV = B.IDMOV ' +
                                         ' AND A.CODCFO = ' + QuotedStr(qryItmFaturaCODCFO.AsString) +
                                         ' AND A.CODTMV = ' + QuotedStr(qryItmFaturaCODTMV.AsString) +
                                         ' AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                                         ' AND B.IDPRD = (SELECT IDPRD FROM TPRODUTO WHERE CODIGOPRD = ' + QuotedStr(qryItmFaturaCODIGOPRD.AsString) + ' AND CODCOLPRD = ' + qryItmFaturaCODCOLIGADA.AsString + ') ' +
                                         ' AND A.STATUS <> ''C'' ' +
                                         ' AND A.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.51'', ''2.2.61'')) ');
        DM.QAux1.ExecSQL;

        DM.QAux1.Close;
        DM.QAux1.SQL.Clear;
        DM.QAux1.SQL.Add( ' UPDATE CRMLANCAMENTO SET STATUSLAN = 1 ' );
        DM.QAux1.SQL.Add( ' , IDFAT = ' + IntToStr( idfat ) );
        DM.QAux1.SQL.Add( ' , NFOUDUP = 1 ' );
        DM.QAux1.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux1.SQL.Add( ' AND IDLAN = ' + IntToStr( qryItmFaturaIDLAN.AsInteger ) );
        DM.QAux1.ExecSQL;

        qryItmFatura.Next;

      end;

      InsertMov( 'CRMFATURASGERADAS', 'CODCOLIGADA;CODFILIAL;IDFATURA;IDLANCRM;IDLANRM;VALORFATURA',
                                 VarArrayOf( [ fMain.Empresa, mdFaturaVisualizaCODFILIAL.AsInteger, idfat, idlancrm, idlanrm, Decimal( mdFaturaVisualizaVALORORIGINAL.AsFloat )
                                              ] ) );


    end;

    try
      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr( StrToInt( nfat ) ) );
      DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      DM.QAux.SQL.Add( ' AND CODSISTEMA = ''Z'' AND CODAUTOINC = ' + QuotedStr( mdFaturaVisualizaCODFILIAL.AsString + '  IDFATURA' ) );
      DM.QAux.ExecSQL;

      edFatura.Text := IntToStr( StrToInt( nfat ) + 1 );
    except
    end;
    mdFaturaVisualiza.Next;

    pbProgresso.Position := pbProgresso.Position + 1;
    Application.ProcessMessages;
  end;

  lbInfo.Caption := '';
  pnlProgresso.Visible := False;

  qUpdate.Close;
  qUpdate.Free;

  sbPesquisaFaturaClick( Sender );

  AdvGlowButton1.Enabled := False;
  sbFaturar.Enabled := False;
end;

procedure TfrmTelas.mdFaturaVisualizaAfterOpen(DataSet: TDataSet);
begin
  {
  qryItmFatura.Close;
  qryItmFatura.Params[0].Value := mdFaturaVisualizaCODTMV.AsString;
  qryItmFatura.Params[1].Value := mdFaturaVisualizaCODCFO.AsString;
  qryItmFatura.Params[2].Value := mdFaturaVisualizaCODIGOPRD.AsStrinG;
  qryItmFatura.Params[3].Value := mdFaturaVisualizaDATAVENCIMENTO.AsDateTime;
  qryItmFatura.Params[4].Value := mdFaturaVisualizaPLANOFINANCEIRO.AsString;
  qryItmFatura.Params[5].Value := mdFaturaVisualizaCODFILIAL.AsInteger;
  qryItmFatura.Open;
  }
end;

procedure TfrmTelas.MontaTela;
begin
    qryCFOPRM.Close;
    qryCFOPRM.ParamByName( 'CODCOLIGADA' ).AsInteger := fMain.Empresa;
    qryCFOPRM.Open;

    DBGridEh4.Columns[2].PickList.Clear;
    DBGridEh4.Columns[2].KeyList.Clear;

    qryCFOPRM.First;

    while not qryCFOPRM.Eof do
    begin
      DBGridEh4.Columns[2].KeyList.Add( qryCFOPRMIDNAT.AsString );
      DBGridEh4.Columns[2].PickList.Add( qryCFOPRMCODNAT.AsString +'-' + qryCFOPRMNOME.AsString );

      qryCFOPRM.Next;
    end;

    mdAmarraNatureza.Close;
    mdAmarraNatureza.Open;

    qryCFOPRM.First;

    while not qryCFOPRM.Eof do
    begin
      mdAmarraNatureza.Append;
      mdAmarraNaturezaCODCOLIGADA.AsInteger := fMain.Empresa;
      mdAmarraNaturezaIDNAT.AsInteger       := qryCFOPRMIDNAT.AsInteger;
      mdAmarraNatureza.Post;

      qryCFOPRM.Next;
    end;

    qryCFOPdelphi.Close;
    qryCFOPdelphi.Open;

    DBGridEh4.Columns[3].PickList.Clear;
    DBGridEh4.Columns[3].KeyList.Clear;

    qryCFOPdelphi.First;

    while not qryCFOPdelphi.Eof do
    begin
      DBGridEh4.Columns[3].KeyList.Add( qryCFOPdelphiNOPCOD.AsString );
      DBGridEh4.Columns[3].PickList.Add( qryCFOPdelphiNOPNUM3.AsString +'-' + qryCFOPdelphiNOPNOME.AsString );

      qryCFOPdelphi.Next;
    end;

    mdAmarraNatureza.First;
end;

procedure TfrmTelas.AdvGlowButton3Click(Sender: TObject);
begin
  Close;
end;

procedure TfrmTelas.AdvGlowButton2Click(Sender: TObject);
begin
  mdAmarraNatureza.DisableControls;

  if ( Application.MessageBox( ' Aviso: Deseja Amarrar as Naturezas Selecionadas? ', 'CRMi' , MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
  begin
    mdAmarraNatureza.First;

    while not mdAmarraNatureza.Eof do
    begin
      if mdAmarraNaturezaNOPCOD.AsInteger > 0 then
      begin
        InsertMov( 'CRMCFOPDELPHI', 'CODCOLIGADA;IDLIGACAO;IDNAT;NOPCOD',
                   VarArrayOf( [ fMain.Empresa, valorAutomatico( 'IDLIGACAO', 'Z' ),
                                 mdAmarraNaturezaIDNAT.AsInteger,
                                 mdAmarraNaturezaNOPCOD.Value
                               ]
                   ) );

      end;
      mdAmarraNatureza.Next;
    end;
    Application.MessageBox( ' Aviso: Naturezas selecionadas, amarradas com sucesso! ', 'CRMi' , MB_OK or MB_ICONQUESTION );
  end;

  MontaTela;
  mdAmarraNatureza.EnableControls;
end;

procedure TfrmTelas.Button1Click(Sender: TObject);
begin
  qryFaturas.Close;
  qryFaturas.Params[0].Value := fMain.Empresa;
  qryFaturas.Params[1].Value := JvDateEdit1.Date;
  qryFaturas.Params[2].Value := JvDateEdit2.Date;
  qryFaturas.Open;
end;

procedure TfrmTelas.Apagar1Click(Sender: TObject);
begin
  if ( Application.MessageBox( 'Aviso: Deseja Excluir a Fatura Selecionada ?', 'CRMi',  mb_yesno or mb_iconquestion ) = mryes ) then
  begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FLANCOMPL WHERE IDLAN IN ( SELECT IDLAN FROM FLAN ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND NFOUDUP = 2 ');
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) + ' ) ' );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FLOGVALORES WHERE IDLAN IN ( SELECT IDLAN FROM FLAN ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND NFOUDUP = 2 ');
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) + ' ) ' );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE TMOVLAN WHERE IDLAN IN ( SELECT IDLAN FROM FLAN ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND NFOUDUP = 2 ');
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) + ' ) ' );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.ExecSQL; 

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FRETORNOBANCARIOITEM WHERE IDLAN IN ( SELECT IDLAN FROM FLAN ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) + ' ) ' );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FLANREMESSA WHERE IDLAN IN ( SELECT IDLAN FROM FLAN ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) + ' ) ' );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FLANBOLETO WHERE IDLAN IN ( SELECT IDLAN FROM FLAN ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) + ' ) ' );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FLANBAIXA WHERE IDLAN IN ( SELECT IDLAN FROM FLAN ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) + ' ) ' );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FTRBLAN WHERE IDLAN IN ( SELECT IDLAN FROM FLAN ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) + ' ) ' );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FLOGVALORES WHERE IDLAN IN ( SELECT IDLAN FROM FLAN ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) + ' ) ' );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FLAN ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) );
    DM.QAux.SQL.Add( ' AND NFOUDUP = 2 ');
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE FLAN SET STATUSLAN = 0, NFOUDUP = 0, IDFAT = NULL ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) );
    DM.QAux.SQL.Add( ' AND NFOUDUP = 1 ');
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE CRMLANCAMENTO ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) );
    DM.QAux.SQL.Add( ' AND CODTDO = ''FAT'' ' );    
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FFAT ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) );
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE TMOV SET STATUS = ''N'' ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDMOV IN (SELECT IDMOV FROM CRMLANCAMENTO WHERE IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ')');
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE CRMLANCAMENTO SET STATUSLAN = 0, IDFAT = NULL ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDFAT = ' + IntToStr( qryFaturasIDFAT.Value ) );
    DM.QAux.ExecSQL;

    Button1Click(Sender);
  end;
end;

procedure TfrmTelas.dbgItemFaturasDblClick(Sender: TObject);
var qModify: TQuery;
    FLAG: INTEGER;
    CAMPO: STRING;
begin
  Exit;

  qModify := TQuery.Create(nil);
  qModify.DatabaseName := DM.CRM.DatabaseName;

  if qryFaturarFLAG.AsInteger = 1 then
    FLAG := 0
  else
    FLAG := 1;

  qModify.SQL.Clear;
  qModify.SQL.Add( ' UPDATE CRMLANCAMENTO SET FLAG = ' +IntToStr( FLAG ) );
  qModify.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qModify.SQL.Add( ' AND IDLAN = ' + IntToStr( qryFaturarIDLAN.AsInteger ) );
  qModify.ExecSQL;

  qModify.Close;
  qModify.Free;

  CAMPO :=   IntToStr( qryFaturarIDLAN.AsInteger ) ;

  qryFaturar.Close;
  qryFaturar.Open;

  try
    qryFaturar.Locate( 'IDLAN',CAMPO, [ loCaseInsensitive, loPartialKey ] );
  except
  end;
end;

procedure TfrmTelas.sbFiltroMovClick(Sender: TObject);
begin
  mdMovEntrada.Close;
  mdMovEntrada.Open;

  mdMovSaida.Close;
  mdMovSaida.open;

  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add( ' SELECT CODTMV, NOME FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  dm.QAux.SQL.Add( ' AND LEN(CODTMV) = 6 AND CODTMV LIKE ''1%''' );
  dm.QAux.SQL.Add( ' ORDER BY CODTMV' );
  dm.QAux.Open;

  while not DM.QAux.Eof do
  begin
     mdMovEntrada.Append;

     if ((DM.QAux.FieldByName('CODTMV').AsString = '1.2.49') or (DM.QAux.FieldByName('CODTMV').AsString = '1.2.50') or
         (DM.QAux.FieldByName('CODTMV').AsString = '1.2.51') or (DM.QAux.FieldByName('CODTMV').AsString = '1.2.01') or
         (DM.QAux.FieldByName('CODTMV').AsString = '1.2.02') or (DM.QAux.FieldByName('CODTMV').AsString = '1.2.03') or
         (DM.QAux.FieldByName('CODTMV').AsString = '1.2.04') or (DM.QAux.FieldByName('CODTMV').AsString = '1.2.05') or
         (DM.QAux.FieldByName('CODTMV').AsString = '1.2.07') or (DM.QAux.FieldByName('CODTMV').AsString = '1.2.10') or
         (DM.QAux.FieldByName('CODTMV').AsString = '1.2.11')) then
       mdMovEntradaFLAG.Value := 1
     else
       mdMovEntradaFLAG.Value := 0;

     mdMovEntradaCODTMV.Value := DM.QAux.FieldByName('CODTMV').AsString;
     mdMovEntradaDESCRICAO.Value := DM.QAux.FieldByName('NOME').AsString;
     mdMovEntrada.Post;

     DM.QAux.Next;
  end;

  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add( ' SELECT CODTMV, NOME FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  dm.QAux.SQL.Add( ' AND LEN(CODTMV) = 6 AND CODTMV LIKE ''2%''' );
  dm.QAux.SQL.Add( ' ORDER BY CODTMV' );
  dm.QAux.Open;

  while not DM.QAux.Eof do
  begin
    mdMovSaida.Append;

    if ( (DM.QAux.FieldByName('CODTMV').AsString = '2.2.10') or (DM.QAux.FieldByName('CODTMV').AsString = '2.2.20') ) then
      mdMovSaidaFLAG.Value := 1
    else
      mdMovSaidaFLAG.Value := 0;

    mdMovSaidaCODTMV.Value := DM.QAux.FieldByName('CODTMV').AsString;
    mdMovSaidaDESCRICAO.Value := DM.QAux.FieldByName('NOME').AsString;
    mdMovSaida.Post;

    dm.QAux.Next;
  end;

  pMovimentos.Visible := true;
  pMovimentos.BringToFront;
  pMovimentos.Align := alClient;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMUSUARIO WHERE CODUSUARIO = ' + QuotedStr(fMain.Usuario) );
  DM.QAux.Open;

  IF DM.QAux.FieldByName('VENDAS').AsInteger = 0 THEN
     dbgSaida.Visible := false
  else
  begin
     dbgSaida.Visible := true;
     dbgSaida.Width := 600;
  end;

  IF DM.QAux.FieldByName('COMPRAS').AsInteger = 0 THEN
     dbgMovEntrada.Visible := false;

  mdMovEntrada.First;
  mdMovSaida.First;

end;

procedure TfrmTelas.sbConfirmaMovClick(Sender: TObject);
begin
  codtmv := '';

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMUSUARIO WHERE CODUSUARIO = ' + QuotedStr(fMain.Usuario) );
  DM.QAux.Open;

  IF DM.QAux.FieldByName('COMPRAS').AsInteger = 1 THEN
  begin
    mdMovEntrada.First;

    while not mdMovEntrada.Eof do
    begin

      if mdMovEntradaFLAG.Value = 1 then
      begin
        if codtmv <> '' then codtmv := codtmv + ' , ';
               codtmv := codtmv + QuotedStr(mdMovEntradaCODTMV.Value);
      end;

      mdMovEntrada.Next;
    end;
  end;

  mdMovSaida.First;

  IF DM.QAux.FieldByName('VENDAS').AsInteger = 1 THEN
  begin

    while not mdMovSaida.Eof do
    begin

      if mdMovSaidaFLAG.Value = 1 then
      begin
        if codtmv <> '' then codtmv := codtmv + ' , ';
               codtmv := codtmv + QuotedStr(mdMovSaidaCODTMV.Value);
      end;

      mdMovSaida.Next;
    end;
  end;

  if codtmv = '' then
  begin
    Application.MessageBox('[00251] - Aviso: Nenhum Movimento Selecionado !', 'RC Vendas', MB_ICONEXCLAMATION or MB_OK);
    exit;
  end;
  pMovimentos.Visible := false;

  sbAtualizaAnaliseClick( sender );
end;

procedure TfrmTelas.sbAlterarItensClick(Sender: TObject);
var i : integer;
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgMovimentosLC;
  fConfiguraColuna.ShowModal;

  for i:= 0 to dbgMovimentosLC.Columns.Count -1 do
  begin
    if ( (dbgMovimentosLC.Columns[i].FieldName = 'VALORLIQUIDO') or (dbgMovimentosLC.Columns[i].FieldName = 'VALORFRETE') OR
         (dbgMovimentosLC.Columns[i].FieldName = 'VALORDESC') OR (dbgMovimentosLC.Columns[i].FieldName = 'VALORDESP') OR
         (dbgMovimentosLC.Columns[i].FieldName = 'QUANTIDADE') OR (dbgMovimentosLC.Columns[i].FieldName = 'TOTAL_ITEM') OR
         (dbgMovimentosLC.Columns[i].FieldName = 'QUANTIDADELOTE') OR (dbgMovimentosLC.Columns[i].FieldName = 'TOTALCOMDESCONTOMAISIPI')  )  THEN
    begin
       dbgMovimentosLC.Columns[i].Footer.ValueType := fvtSum;
    end;

    dbgMovimentosLC.Columns[i].Footer.Color := clBtnFace;
    dbgMovimentosLC.Columns[i].Footer.Font.Style := [fsBold];

  end;

end;

procedure TfrmTelas.JvSpeedButton1Click(Sender: TObject);
begin
  sbAtualizaAnaliseClick( SENDER );
end;

procedure TfrmTelas.btAtualizaDadosClick(Sender: TObject);
begin
   DM.QAux.Close;
   DM.QAux.SQL.Clear;
   DM.QAux.SQL.Add( ' UPDATE FCFO SET LIMITECREDITO = ' + StringReplace(StringReplace(FloatToStr(veLimiteCredito.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );

   if cbBloqueado.Checked then
      DM.QAux.SQL.Add( ' , CFOIMOB = 1 ' )
   else
      DM.QAux.SQL.Add( ' , CFOIMOB = 0 ' );

   DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(codcolcfo) );
   DM.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr(codcfo) );
   DM.QAux.ExecSQL;

   DM.QAux.Close;
   DM.QAux.SQL.Clear;
   DM.QAux.SQL.Add( ' UPDATE FCFOCOMPL SET MSGBLOQUEIO = ' + QuotedStr(mMensagem.Lines.Text) );
   DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(codcolcfo) );
   DM.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr(codcfo) );
   DM.QAux.ExecSQL;
end;

procedure TfrmTelas.btAtualizaDossieClick(Sender: TObject);
begin
   DM.QAux.Close;
   DM.QAux.SQL.Clear;
   DM.QAux.SQL.Add( ' SELECT * FROM CRMDOSSIE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
   DM.QAux.SQL.Add( ' AND CODCOLCFO = ' + IntToStr(codcolcfo) );
   DM.QAux.SQL.Add( ' AND CODCFO =' + QuotedStr(codcfo) );
   DM.QAux.Open;

   if DM.QAux.IsEmpty then
   begin
      InsertMov('CRMDOSSIE', 'CODCOLIGADA;CODCOLCFO;CODCFO;DOSSIE',
                 VarArrayOf( [ fMain.Empresa, codcolcfo, codcfo, mDossie.Lines.Text ] ));
   end
   else
   begin
     DM.QAux.Close;
     DM.QAux.SQL.Clear;
     DM.QAux.SQL.Add( ' UPDATE CRMDOSSIE SET DOSSIE = ' + QuotedStr(mDossie.Lines.Text));
     DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
     DM.QAux.SQL.Add( ' AND CODCOLCFO = ' + IntToStr(codcolcfo) );
     DM.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr(codcfo) );
     DM.QAux.ExecSQL;
   end;
end;

procedure TfrmTelas.dbImprimirDossieClick(Sender: TObject);
begin
  qRelDossie.Close;
  qRelDossie.Params[0].Value := fMain.Empresa;
  qRelDossie.Params[1].Value := codcolcfo;
  qRelDossie.Params[2].Value := codcfo;
  qRelDossie.Open;

  ppRelDossie.Print;
end;

procedure TfrmTelas.sbAtualizaAnaliseClick(Sender: TObject);
VAR I : integer;
begin
  IF pConsultaLim.Visible then
  begin
     qDadosCliente.Close;
     qDadosCliente.Params[0].Value := codcolcfo;
     qDadosCliente.Params[1].Value := codcfo;
     qDadosCliente.Open;

     DM.QAux.Close;
     DM.QAux.SQL.Clear;
     DM.QAux.SQL.Add( ' SELECT COUNT(*) CONTADOR, SUM(VALORORIGINAL) VL FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
     DM.QAux.SQL.Add( ' AND PAGREC = 1 AND STATUSLAN = 0 AND DATAVENCIMENTO < GETDATE() ');
     DM.QAux.SQL.Add( ' AND CODCOLCFO = ' + IntToStr(codcolcfo));
     DM.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr(codcfo));
     DM.QAux.Open;

     if DM.QAux.FieldByName('CONTADOR').AsInteger > 0 THEN
     begin
       lbMensagem.Caption := ' Cliente com ' + DM.QAux.FieldByName('CONTADOR').AsString + ' Parcelas em Atraso no Valor de R$ ' + FloatToStrF(DM.QAux.FieldByName('VL').AsFloat, ffNumber, 15, 2);
       lMensagem1.Caption := ' Cliente com ' + DM.QAux.FieldByName('CONTADOR').AsString + ' Parcelas em Atraso no Valor de R$ ' + FloatToStrF(DM.QAux.FieldByName('VL').AsFloat, ffNumber, 15, 2);
     end
     else
     begin
       lbMensagem.Caption := '';
       lMensagem1.Caption := '';
     end;


     edDataCadastro.Date := qDadosClienteDATACRIACAO.Value;

     qUltCompra.Close;
     qUltCompra.ParamByName('P_CODCFO').AsString := codcfo;
     qUltCompra.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
     qUltCompra.ParamByName('P_CODCOLIGADA').AsInteger := fMain.Empresa;
     qUltCompra.Open;

     edVlUltCompra.Value := qUltCompraVALORLIQUIDO.Value;

     qMCompra.Close;
     qMCompra.ParamByName('P_CODCFO').AsString := codcfo;
     qMCompra.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
     qMCompra.ParamByName('P_CODCOLIGADA').AsInteger := fMain.Empresa;
     qMCompra.Open;

     edMaiorCompra.Value := qMCompraVALORLIQUIDO.Value;

     qMAcumulo.Close;
     qMAcumulo.ParamByName('P_CODCFO').AsString := codcfo;
     qMAcumulo.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
     qMAcumulo.ParamByName('P_CODCOLIGADA').AsInteger := fMain.Empresa;
     qMAcumulo.Open;

     lMesAno.Caption := IntToStr(qMAcumuloMES.Value) + '/' + IntToStr(qMAcumuloANO.Value);
     edMaiorAcumulo.Value := qMAcumuloVALORLIQUIDO.Value;

     qQtdeTotal.Close;
     qQtdeTotal.ParamByName('P_CODCFO').AsString := codcfo;
     qQtdeTotal.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
     qQtdeTotal.ParamByName('P_CODCOLIGADA').AsInteger := fMain.Empresa;
     qQtdeTotal.Open;

     edQtdeTot.Value := qQtdeTotalQTDETOTAL.Value;

     qDataUltCompra.Close;
     qDataUltCompra.ParamByName('P_CODCFO').AsString := codcfo;
     qDataUltCompra.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
     qDataUltCompra.ParamByName('P_CODCOLIGADA').AsInteger := fMain.Empresa;
     qDataUltCompra.Open;

     edDataUltcompra.Date := qDataUltCompraDATAEMISSAO.Value;

     rgFiltroClick( sender );

      //tsCliente
      qTotalEmAberto.Close;
      qTotalEmAberto.SQL.Clear;
      qTotalEmAberto.SQL.Add( ' SELECT SUM( VALORORIGINAL+VALORJUROS-VALORDESCONTO ) AS VALORLIQ ' );
      qTotalEmAberto.SQL.Add( ' FROM FLAN WHERE ' );
      qTotalEmAberto.SQL.Add( ' CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' AND ');
      qTotalEmAberto.SQL.Add( ' CODCFO = ' + QuotedStr(codcfo) + ' AND ');
      qTotalEmAberto.SQL.Add( ' CODCOLCFO = ' + IntToStr(codcolcfo) + ' AND ');
      qTotalEmAberto.SQL.Add( ' STATUSLAN=0 AND PAGREC = 1 AND DATAVENCIMENTO >= GETDATE() ');
      qTotalEmAberto.Open;

      veTotalEmAberto.Value := qTotalEmAberto.FieldByName('VALORLIQ').AsFloat;

      qTotalEmAberto.Close;
      qTotalEmAberto.SQL.Clear;
      qTotalEmAberto.SQL.Add( ' SELECT SUM( VALORORIGINAL+VALORJUROS-VALORDESCONTO ) AS VALORLIQ ' );
      qTotalEmAberto.SQL.Add( ' FROM FLAN WHERE ' );
      qTotalEmAberto.SQL.Add( ' CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' AND ');
      qTotalEmAberto.SQL.Add( ' CODCFO = ' + QuotedStr(codcfo) + ' AND ');
      qTotalEmAberto.SQL.Add( ' CODCOLCFO = ' + IntToStr(codcolcfo) + ' AND ');
      qTotalEmAberto.SQL.Add( ' STATUSLAN=0 AND PAGREC = 1 AND DATAVENCIMENTO < GETDATE() ');
      qTotalEmAberto.Open;

      veEmAbertoVencido.Value := qTotalEmAberto.FieldByName('VALORLIQ').AsFloat;

      qTotalEmAberto.Close;
      qTotalEmAberto.SQL.Clear;
      qTotalEmAberto.SQL.Add( ' SELECT SUM(VALORLIQ) VALORLIQ FROM ( SELECT SUM((TITMMOV.QUANTIDADE * TITMMOV.PRECOUNITARIO) ) + ');
      qTotalEmAberto.SQL.Add( ' (SELECT SUM(VALOR) FROM TTRBMOV X WHERE X.CODCOLIGADA = TITMMOV.CODCOLIGADA AND X.IDMOV = TITMMOV.IDMOV AND TITMMOV.NSEQITMMOV = X.NSEQITMMOV AND CODTRB = ''IPI'') VALORLIQ ');
      qTotalEmAberto.SQL.Add( ' FROM TMOV, TITMMOV WHERE  ');
      qTotalEmAberto.SQL.Add( ' TMOV.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' AND ');
      qTotalEmAberto.SQL.Add( ' TMOV.CODCOLIGADA = TITMMOV.CODCOLIGADA AND TMOV.IDMOV = TITMMOV.IDMOV AND ');
      qTotalEmAberto.SQL.Add( ' CODCFO = ' + QuotedStr(codcfo) + ' AND ');
      qTotalEmAberto.SQL.Add( ' CODCOLCFO = ' + IntToStr(codcolcfo  ) + ' AND ');
      qTotalEmAberto.SQL.Add( ' CODTMV IN (''2.1.10'', ''2.1.20'') AND ');
      qTotalEmAberto.SQL.Add( ' TMOV.STATUS = ''A'' GROUP BY TITMMOV.CODCOLIGADA, TITMMOV.IDMOV, TITMMOV.NSEQITMMOV ) X ');
      //qTotalEmAberto.SQL.SaveToFile('c:\sql.sql');
      qTotalEmAberto.Open;

      vePedidosemAberto.Value := qTotalEmAberto.FieldByName('VALORLIQ').AsFloat;

      qTotalEmAberto.Close;
      qTotalEmAberto.SQL.Clear;
      qTotalEmAberto.SQL.Add( ' SELECT SUM(VALORLIQUIDO) VALORLIQ ');
      qTotalEmAberto.SQL.Add( ' FROM TMOV WHERE  ');
      qTotalEmAberto.SQL.Add( ' TMOV.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' AND ');
      qTotalEmAberto.SQL.Add( ' CODCFO = ' + QuotedStr(codcfo) + ' AND ');
      qTotalEmAberto.SQL.Add( ' CODCOLCFO = ' + IntToStr(codcolcfo  ) + ' AND ');
      qTotalEmAberto.SQL.Add( ' CODTMV IN (''2.1.95'') AND ');
      qTotalEmAberto.SQL.Add( ' TMOV.STATUS = ''A'' ');
      //qTotalEmAberto.SQL.SaveToFile('c:\sql.sql');
      qTotalEmAberto.Open;

      veConsignacaoAberto.Value := qTotalEmAberto.FieldByName('VALORLIQ').AsFloat;

      veTotalGeral.Value := veLimiteCredito.Value - (veTotalEmAberto.Value + vePedidosemAberto.Value + veEmAbertoVencido.Value + veConsignacaoAberto.Value);

      //tsCliPorCNPJ
      qCliPorCNPJ.Close;
      if tipoCliente = 'J' then
         qCliPorCNPJ.SQL[30] := 'WHERE CGCCFO LIKE ''' + copy(cgc, 1, 10) + '%'''
      else
         qCliPorCNPJ.SQL[30] := 'WHERE CGCCFO = ' + QuotedStr(cgc);
      qCliPorCNPJ.ParamByName('P_CODCOLIGADA').AsInteger := fMain.Empresa;
      qCliPorCNPJ.Open;

       //tsGrupo
       qGrupoCliente.Close;
       qGrupoCliente.ParamByName('P_CODCOLIGADA').AsInteger := fMain.Empresa;
       qGrupoCliente.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
       qGrupoCliente.ParamByName('P_CODCFO').AsString := codcfo;
       qGrupoCliente.Open;

       //tsContatos
       qContato.Close;
       qContato.Params[0].Value := codcolcfo;
       qContato.Params[1].Value := codcfo;
       qContato.Open;

       DM.QAux.Close;
       DM.QAux.SQL.Clear;
       DM.QAux.SQL.Add( ' SELECT * FROM TGRUPOCF WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
       DM.QAux.SQL.Add( ' AND GRUPOCF = ' + QuotedStr(qGrupoClienteGRUPOCF.Value) );
       DM.QAux.Open;

       lGrupoCF.Caption := DM.QAux.FieldByName('GRUPOCF').AsString + ' - ' + DM.QAux.FieldByName('DESCRICAO').AsString;

       //tsMovimentacao
       if codtmv = '' then
          sbFiltroMovClick( sender )
       else
       begin
          qMovimentos.close;
          qMovimentos.Params[0].Value := fMain.Empresa;
          qMovimentos.Params[1].Value := codcfo;
          qMovimentos.Params[2].Value := codcolcfo;
          qMovimentos.SQL[43] := ' AND TMOV.CODTMV IN ( ' + codtmv + ') ';
          qMovimentos.SQL[45] := ' AND TMOV.DATAEMISSAO >=  ' + QuotedStr(FormatDateTime('MM/DD/YYYY', deDataInicial.Date));
          qMovimentos.SQL[46] := ' AND TMOV.DATAEMISSAO <= '+ QuotedStr(FormatDateTime('MM/DD/YYYY', deDataFinal.Date));

          //IF not fMain.flag_userPr then
          //   qMovimentos.SQL[48] := ' AND TMOV.CODRPR IN ( '+ fMain.codrprGeral + ' )';

          if rbEmAberto.Checked then
             qMovimentos.SQL[47] := ' AND TMOV.STATUS = ''A'''
          ELSE
          if rbFinalizado.Checked then
             qMovimentos.SQL[47] := ' AND TMOV.STATUS NOT IN ( ''C'', ''A'') '
          else
          if rbTodos.Checked then
             qMovimentos.SQL[47] := ' AND TMOV.STATUS <> ''C''';

          For I:= 0 to TQuery(dbgMovimentosLC.DataSource.DataSet).FieldCount -1 do
          begin
            If TQuery(dbgMovimentosLC.DataSource.DataSet).Fields[I].DisplayLabel = cbPesquisaMov.Text then
               qMovimentos.SQL[67] := ' WHERE ' + TQuery(dbgMovimentosLC.DataSource.DataSet).Fields[I].FieldName + ' LIKE ''%' + ePesquisaMov.Text + '%''';
          end;

          qMovimentos.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRM.sql');
          qMovimentos.OPEN;

          qMovtotal.close;
          qMovtotal.Params[0].Value := fMain.Empresa;
          qMovtotal.Params[1].Value := codcfo;
          qMovtotal.Params[2].Value := codcolcfo;

          //IF not fMain.flag_userPr then
          //   qMovtotal.SQL[54] := ' AND TMOV.CODRPR IN ( '+ fMain.codrprGeral + ' ) ';
             
          qMovtotal.SQL[62] := ' AND TMOV.CODTMV IN ( ' + codtmv + ') ';
          qMovtotal.SQL[63] := ' AND TMOV.DATAEMISSAO >=  ' + QuotedStr(FormatDateTime('MM/DD/YYYY', deDataInicial.Date));
          qMovtotal.SQL[64] := ' AND TMOV.DATAEMISSAO <= '+ QuotedStr(FormatDateTime('MM/DD/YYYY', deDataFinal.Date));

          if rbEmAberto.Checked then
             qMovtotal.SQL[65] := ' AND TMOV.STATUS = ''A'''
          ELSE
          if rbFinalizado.Checked then
             qMovtotal.SQL[65] := ' AND TMOV.STATUS IN ( ''F'', ''N'')'
          else
          if rbTodos.Checked then
             qMovtotal.SQL[65] := ' AND TMOV.STATUS <> ''C''';

          For I:= 0 to TQuery(dbgMovimentosLC.DataSource.DataSet).FieldCount -1 do
          begin
            If TQuery(dbgMovimentosLC.DataSource.DataSet).Fields[I].DisplayLabel = cbPesquisaMov.Text then
               qMovtotal.SQL[80] := ' WHERE ' + TQuery(dbgMovimentosLC.DataSource.DataSet).Fields[I].FieldName + ' LIKE ''%' + ePesquisaMov.Text + '%''';
          end;

          qMovtotal.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRM.sql');
          qMovtotal.OPEN;

          veValorFrete.Value := qMovtotalVLFRETE.Value;

          for i:= 0 to dbgMovimentosLC.Columns.Count -1 do
          begin
            if ( (dbgMovimentosLC.Columns[i].FieldName = 'VALORLIQUIDO') or (dbgMovimentosLC.Columns[i].FieldName = 'VALORFRETE') OR
                 (dbgMovimentosLC.Columns[i].FieldName = 'VALORDESC') OR (dbgMovimentosLC.Columns[i].FieldName = 'VALORDESP') OR
                 (dbgMovimentosLC.Columns[i].FieldName = 'QUANTIDADE') OR (dbgMovimentosLC.Columns[i].FieldName = 'TOTAL_ITEM') ) THEN
            begin
               dbgMovimentosLC.Columns[i].Footer.ValueType := fvtSum;
            end;

            dbgMovimentosLC.Columns[i].Footer.Color := clBtnFace;
            dbgMovimentosLC.Columns[i].Footer.Font.Style := [fsBold];

          end;
       end;
  end;


end;

procedure TfrmTelas.rgFiltroClick(Sender: TObject);
begin
  qFinanceiro.Close;
  qFinanceiro.SQL.Clear;
  qFinanceiro.SQL.Add( DM.sqlLanAC );
  
  if rgFiltro.ItemIndex = 0 then
  begin
     qFinanceiro.SQL.Add (' AND STATUSLAN <> 2 ');
     qTotalFin.SQL[12] := ' AND STATUSLAN <> 2 ';
     //cOpt := 'Total Geral: ';
  end
  else if rgFiltro.ItemIndex = 1 then
  begin
     qFinanceiro.SQL.Add (' AND STATUSLAN = 0 AND DATAVENCIMENTO >= GETDATE() ');
     qTotalFin.SQL[12] := ' AND STATUSLAN = 0 AND DATAVENCIMENTO >= GETDATE() ';
     //cOpt := 'Total em Aberto Não Vencido: ';
  end
  else if rgFiltro.ItemIndex = 2 then
  begin
     qFinanceiro.SQL.Add (' AND STATUSLAN = 0 AND DATAVENCIMENTO < GETDATE()');
     qTotalFin.SQL[12] := ' AND STATUSLAN = 0 AND DATAVENCIMENTO < GETDATE()';
     //cOpt := 'Total em Aberto Vencido: ';
  end
  else
  begin
     qFinanceiro.SQL.Add (' AND STATUSLAN = 1 AND DATABAIXA > DATAVENCIMENTO ');
     qTotalFin.SQL[12] := ' AND STATUSLAN = 1 AND DATABAIXA > DATAVENCIMENTO ';
     //cOpt := 'Total Baixado em Atraso: ';
  end;

  qFinanceiro.ParamByName('P_CODCFO').AsString       := codcfo;
  qFinanceiro.ParamByName('P_CODCOLIGADA').AsInteger := fMain.Empresa;
  qFinanceiro.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
  qFinanceiro.Open;

  qTotalFin.Close;
  qTotalFin.ParamByName('P_CODCFO').AsString       := codcfo;
  qTotalFin.ParamByName('P_CODCOLIGADA').AsInteger := fMain.Empresa;
  qTotalFin.ParamByName('P_CODCOLCFO').AsInteger := codcolcfo;
  qTotalFin.Open;

  veTotal.Value := qTotalFin.FieldByName('TOTAL').AsFloat;

end;

procedure TfrmTelas.sbFiltraClienteClick(Sender: TObject);
begin
  if cbPesquisa.ItemIndex = 0 then
  begin
    qCliente.Close;
    qCliente.Params[0].Value := fMain.Empresa;
    qCliente.SQL[10] := ' AND ( NOME LIKE ''%' + Edit1.Text + '%'' OR NOMEFANTASIA LIKE ''%' + Edit1.Text + '%'' )';
    qCliente.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRM.sql');
    qCliente.Open;
  end
  ELSE
  if cbPesquisa.ItemIndex = 1 then
  begin
    qCliente.Close;
    qCliente.Params[0].Value := fMain.Empresa;
    qCliente.SQL[10] := ' AND CIDADE LIKE ''%' + Edit1.Text + '%''';
    qCliente.Open;
  end
  else
  if cbPesquisa.ItemIndex = 2 then
  begin
    qCliente.Close;
    qCliente.Params[0].Value := fMain.Empresa;
    qCliente.SQL[10] := ' AND CGCCFO LIKE ''%' + Edit1.Text + '%''';
    qCliente.Open;
  end
  ELSE
  if cbPesquisa.ItemIndex = 3 then
  begin
    qCliente.Close;
    qCliente.Params[0].Value := fMain.Empresa;
    qCliente.SQL[10] := ' AND CODETD LIKE ''%' + Edit1.Text + '%''';
    qCliente.Open;
  end
  ELSE
  if cbPesquisa.ItemIndex = 4 then
  begin
    qCliente.Close;
    qCliente.Params[0].Value := fMain.Empresa;
    qCliente.SQL[10] := ' AND CODCFO LIKE ''%' + Edit1.Text + '%''';
    qCliente.Open;
  end
  ELSE
  if cbPesquisa.ItemIndex = 5 then
  begin
    qCliente.Close;
    qCliente.Params[0].Value := fMain.Empresa;
    qCliente.SQL[10] := ' AND TELEFONE LIKE ''%' + Edit1.Text + '%''';
    qCliente.Open;
  end;

end;

procedure TfrmTelas.Edit1Change(Sender: TObject);
begin
  sbFiltraClienteClick( SENDER );
end;

procedure TfrmTelas.cbPesquisaChange(Sender: TObject);
begin
  if ePesquisa.CanFocus then
     ePesquisa.SetFocus;
end;

procedure TfrmTelas.dbgClientesDblClick(Sender: TObject);
begin
  btOKClick( sender );
end;

procedure TfrmTelas.sbAplicarClick(Sender: TObject);
begin
  if FormAtivo(fVisaoMovimento) then
  begin
     fVisaoMovimento.sbNovoClick( sender );

     DM.qMovimentoCODCFO.Value := codcfo;
     DM.qMovimentoCODCOLCFO.Value := codcolcfo;

     Self.Close

  end;
end;

procedure TfrmTelas.sbPesquisaFormClick(Sender: TObject);
begin
  if ( ( view = 7 ) or ( view = 9 ) ) then
  begin
    PageControl2.Pages[0].TabVisible := true;
    PageControl2.Pages[1].TabVisible := true;
    PageControl2.Pages[2].TabVisible := true;
    PageControl2.Pages[3].TabVisible := true;
    PageControl2.Pages[4].TabVisible := true;
    PageControl2.Pages[5].TabVisible := true;
    PageControl2.Pages[6].TabVisible := true;

    pConsultaLim.Visible := false;

    view := 8;
    tipo_consulta := 1;

    ePesquisa.Text := '';

    FormShow( sender );
    qCliente.Close;

    if ePesquisa.CanFocus then
       ePesquisa.SetFocus;
  end;
end;

procedure TfrmTelas.Novo1Click(Sender: TObject);
begin
  qCadContatoDados.Append;

  qCadContatoDadosCODCOLIGADA.Value := codcolcfo;
  qCadContatoDadosCODCFO.Value := codcfo;
  qCadContatoDadosATIVO.Value := 1;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT ISNULL(MAX(IDCONTATO), 0) + 1 ULTIMO FROM FCFOCONTATO WHERE CODCOLIGADA = ' + IntToStr(codcolcfo) );
  DM.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr(codcfo) );
  DM.QAux.Open;

  qCadContatoDadosIDCONTATO.Value := DM.QAux.FieldByName('ULTIMO').AsInteger;

  dbgCadContatos.Enabled := false;
  pcCadContato.Visible := true;
  pBotoes.Enabled := false;
end;

procedure TfrmTelas.Editar1Click(Sender: TObject);
begin
  dbgCadContatos.Enabled := false;
  pcCadContato.Visible := true;
  pBotoes.Enabled := false;
end;

procedure TfrmTelas.btSalvarCadContatosClick(Sender: TObject);
begin

  if qCadContatoDados.State in [dsEdit, dsInsert] then
  begin
    qCadContatoDadosDATAALTERACAO.Value := now;
    qCadContatoDadosUSUARIOALTERACAO.Value := fmain.Usuario;
    qCadContatoDados.Post;
  end;

  dbgCadContatos.Enabled := true;
  pcCadContato.Visible := false;
  pBotoes.Enabled := true;

  sbCadContatoFiltraClick( sender );

end;

procedure TfrmTelas.sbAlteraColunasContatosClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgContatos;
  fConfiguraColuna.ShowModal;
end;

procedure TfrmTelas.lcbCodCidadeChange(Sender: TObject);
begin
  qCadContatoDadosCODMUNICIPIO.Value := qCidadeCODMUNICIPIO.Value;
  qCadContatoDadosCODETD.Value := qCidadeCODETDMUNICIPIO.Value;
end;

procedure TfrmTelas.AlterarColunas1Click(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgCadContatos;
  fConfiguraColuna.ShowModal;
end;

procedure TfrmTelas.Excluir1Click(Sender: TObject);
begin
  if (Application.MessageBox('[00306] - Aviso: Deseja Excluir o Contato Selecionado ?', 'CRMi', MB_ICONQUESTION or MB_YESNO or MB_DEFBUTTON2) = idYes) then
  begin
     qCadContatoDados.Delete;

     qCadContatoDados.Close;
     qCadContatoDados.Open;
  end;
end;

procedure TfrmTelas.sbCadContatoFiltraClick(Sender: TObject);
begin
  qClienteCadContato.Close;
  qClienteCadContato.Params[0].Value := codcolcfo;
  qClienteCadContato.Params[1].Value := codcfo;
  qClienteCadContato.Open;

  qCadContatoDados.Close;
  qCadContatoDados.Params[0].Value := codcolcfo;
  qCadContatoDados.Params[1].Value := codcfo;
  qCadContatoDados.Open;
end;

procedure TfrmTelas.Inserir1Click(Sender: TObject);
begin
      pConsultaLim.Visible := false;

      view := 9;

      FormShow( sender );
end;

procedure TfrmTelas.btCancelarCadContatosClick(Sender: TObject);
begin
  if qCadContatoDados.State in [dsEdit, dsInsert] then
     qCadContatoDados.Cancel;

  dbgCadContatos.Enabled := true;
  pcCadContato.Visible := false;
  pBotoes.Enabled := true;

end;

procedure TfrmTelas.Horizontal1Click(Sender: TObject);
begin
   Imprimir( 0, DBGridEh1, PrintDBGridEh1 );
end;

procedure TfrmTelas.Vertical1Click(Sender: TObject);
begin
   Imprimir( 1, DBGridEh1, PrintDBGridEh1 );
end;

procedure TfrmTelas.SalvarComo1Click(Sender: TObject);
begin
  If Save.Execute then
  begin
    If Save.FilterIndex = 1 then
    begin
      Save.FileName := Save.FileName + '.txt';
      SaveDBGridEhToExportFile(TDBGridEhExportAsText,DBGridEh1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 2 then
    begin
      Save.FileName := Save.FileName + '.csv';
      SaveDBGridEhToExportFile(TDBGridEhExportAsCSV,DBGridEh1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 3 then
    begin
      Save.FileName := Save.FileName + '.xls';
      SaveDBGridEhToExportFile(TDBGridEhExportAsXLS,DBGridEh1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 4 then
    begin
      Save.FileName := Save.FileName + '.rtf';
      SaveDBGridEhToExportFile(TDBGridEhExportAsRTF,DBGridEh1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 5 then
    begin
      Save.FileName := Save.FileName + '.htm';
      SaveDBGridEhToExportFile(TDBGridEhExportAsHTML,DBGridEh1,Save.FileName,true);
    end;

    Save.FileName := 'Arquivo';
  end;
end;

procedure TfrmTelas.Seleciona1Click(Sender: TObject);
VAR qModify: TQuery;
    FLAG: INTEGER;
    CAMPO: STRING;
begin
  qModify := TQuery.Create(nil);
  qModify.DatabaseName := DM.CRM.DatabaseName;

  qryFaturar.First;
  qryFaturar.DisableControls;

  while not qryFaturar.Eof do
  begin

    qModify.SQL.Clear;
    qModify.SQL.Add( ' UPDATE CRMLANCAMENTO SET FLAG = 1' );
    qModify.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qModify.SQL.Add( ' AND IDLAN = ' + IntToStr( qryFaturarIDLAN.AsInteger ) );
    qModify.ExecSQL;

    qryFaturar.Next;
  end;

  qModify.Close;
  qModify.Free;

  qryFaturar.Close;
  qryFaturar.Open;

  qryFaturar.First;
  qryFaturar.EnableControls;
end;

procedure TfrmTelas.DesmarcarTodos1Click(Sender: TObject);
VAR qModify: TQuery;
    FLAG: INTEGER;
    CAMPO: STRING;
begin
  qModify := TQuery.Create(nil);
  qModify.DatabaseName := DM.CRM.DatabaseName;

  qryFaturar.First;
  qryFaturar.DisableControls;

  while not qryFaturar.Eof do
  begin

    qModify.SQL.Clear;
    qModify.SQL.Add( ' UPDATE CRMLANCAMENTO SET FLAG = 0' );
    qModify.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qModify.SQL.Add( ' AND IDLAN = ' + IntToStr( qryFaturarIDLAN.AsInteger ) );
    qModify.ExecSQL;

    qryFaturar.Next;
  end;

  qModify.Close;
  qModify.Free;

  qryFaturar.Close;
  qryFaturar.Open;

  qryFaturar.First;

  qryFaturar.EnableControls;

end;


procedure TfrmTelas.lcbCODCFOEnter(Sender: TObject);
begin
  qCliente.Close;
  qCliente.Params[0].Value := fMain.Empresa;
  qCliente.SQL[12] := ' ORDER BY CODCFO ';
  qCliente.Open;
end;

procedure TfrmTelas.lcbCODCFO2Enter(Sender: TObject);
begin
  qCliente.Close;
  qCliente.Params[0].Value := fMain.Empresa;
  qCliente.SQL[12] := ' ORDER BY NOME ';
  qCliente.Open;
end;

procedure TfrmTelas.lcbCODCFOChange(Sender: TObject);
begin
  lcbCODCFO2.KeyValue := lcbCODCFO.KeyValue;
end;

procedure TfrmTelas.lcbCODCFO2Change(Sender: TObject);
begin
  lcbCODCFO.KeyValue := lcbCODCFO2.KeyValue;
end;

procedure TfrmTelas.VerificaFinanceiroNotas;
var qryAuxiliar : TQuery;
begin
  qryAuxiliar := TQuery.Create(nil);
  qryAuxiliar.DatabaseName := DM.CRM.DatabaseName;
  qryAuxiliar.Close;
  qryAuxiliar.SQL.Clear;
  qryAuxiliar.SQL.Add(' SELECT A.IDMOV, A.CODTMV  FROM TMOV A, TITMMOV B ' +
                      ' WHERE A.DATAEMISSAO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', edDataIni.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', edDataFim.Date)) +
                      '   AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                      '   AND A.STATUS <> ''C'' ' +
                      '   AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                      '   AND A.IDMOV = B.IDMOV ' +
                      '   AND A.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.51'', ''2.2.61'') ' +
                      '   AND A.IDMOV NOT IN (SELECT ISNULL(IDMOV, 0) FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND DATAEMISSAO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', edDataIni.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', edDataFim.Date)) + ' GROUP BY IDMOV) ');
  qryAuxiliar.Open;

  if (not qryAuxiliar.IsEmpty) then
  begin

    while not qryAuxiliar.Eof do
    begin
      geraFinanceiro(qryAuxiliar.FieldByName('IDMOV').AsInteger, qryAuxiliar.FieldByName('CODTMV').AsString, True);

      qryAuxiliar.Next;
    end;
  end;

  qryAuxiliar.Free;
end;

procedure TfrmTelas.BitBtn1Click(Sender: TObject);
begin
  edDataIni.Date := edDataIni.Date - 1;
  edDataFim.Date := edDataFim.Date - 1;
  edEmissao.Date := edEmissao.Date - 1;
end;

procedure TfrmTelas.BitBtn2Click(Sender: TObject);
begin
  edDataIni.Date := edDataIni.Date + 1;
  edDataFim.Date := edDataFim.Date + 1;
  edEmissao.Date := edEmissao.Date + 1;
end;

end.
