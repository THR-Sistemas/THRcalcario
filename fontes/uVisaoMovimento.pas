unit uVisaoMovimento;
//TAG = 4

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
  AdvOfficeStatusBar, IBCustomDataSet, IBQuery, dxGDIPlusClasses;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfVisaoMovimento = class(TForm)
    ImageList1: TImageList;
    pImprimeGrid: TPopupMenu;
    Save: TSaveDialog;
    Print: TPrintDBGridEh;
    sp: TJvxSplitter;
    qRpr: TQuery;
    dsRpr: TDataSource;
    qRprCODRPR: TStringField;
    qRprNOME: TStringField;
    dsVisaoMovimento: TDataSource;
    qVisaoMovimento: TQuery;
    qVisaoItens: TQuery;
    dsVisaoItens: TDataSource;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    sbNovo: TAdvToolBarButton;
    sbEditar: TAdvToolBarMenuButton;
    sbExcluir: TAdvToolBarButton;
    sbAtualizar: TAdvToolBarButton;
    sbAlteraColuna: TAdvToolBarButton;
    AdvToolBar2: TAdvToolBar;
    RxSpeedButton2: TAdvToolBarButton;
    RxSpeedButton7: TAdvToolBarButton;
    RxSpeedButton8: TAdvToolBarButton;
    RxSpeedButton9: TAdvToolBarButton;
    AdvToolBarSeparator1: TAdvToolBarSeparator;
    AdvToolBarMenuButton2: TAdvToolBarMenuButton;
    AdvToolBarMenuButton3: TAdvToolBarMenuButton;
    AdvToolBarMenuButton4: TAdvToolBarMenuButton;
    cbPesquisa: TComboBox;
    ePesquisa: TEdit;
    sbEnviaCarta: TAdvToolBarButton;
    AdvToolBarMenuButton1: TAdvToolBarMenuButton;
    AdvToolBar3: TAdvToolBar;
    sbIOtens: TAdvToolBarButton;
    sbAlterarItens: TAdvToolBarButton;
    sbFiltro: TAdvToolBarButton;
    AdvToolBar4: TAdvToolBar;
    Label1: TLabel;
    deDataInicial: TJvDateEdit;
    Label2: TLabel;
    deDataFinal: TJvDateEdit;
    JvSpeedButton1: TAdvToolBarButton;
    AdvToolBarMenuButton5: TAdvToolBarMenuButton;
    AdvToolBarMenuButton6: TAdvToolBarMenuButton;
    AdvToolBarMenuButton7: TAdvToolBarMenuButton;
    AdvToolBarMenuButton8: TAdvToolBarMenuButton;
    AdvToolBarMenuButton9: TAdvToolBarMenuButton;
    AdvToolBarMenuButton10: TAdvToolBarMenuButton;
    sbFaturar: TAdvGlowButton;
    JvSpeedButton2: TAdvGlowButton;
    AdvToolBarSeparator2: TAdvToolBarSeparator;
    MLog2: TMemo;
    mLog1: TMemo;
    AdvToolBar5: TAdvToolBar;
    AdvToolBarContainer2: TAdvToolBarContainer;
    Label8: TLabel;
    Label9: TLabel;
    Label12: TLabel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton5: TSpeedButton;
    Label13: TLabel;
    qCliente: TQuery;
    qClienteLIMITECREDITO: TBCDField;
    Imprimir1: TMenuItem;
    Horizontal1: TMenuItem;
    Vertical1: TMenuItem;
    Salvar1: TMenuItem;
    dbgGrid1: TDBGridEh;
    qVisaoItensCODCOLIGADA: TSmallintField;
    qVisaoItensIDMOV: TIntegerField;
    qVisaoItensNSEQITMMOV: TIntegerField;
    qVisaoItensIDPRD: TIntegerField;
    qVisaoItensQUANTIDADE: TFloatField;
    qVisaoItensPRECOUNITARIO: TFloatField;
    qVisaoItensVALORTOTALUNITARIO: TFloatField;
    qVisaoItensVALORDESC: TFloatField;
    qVisaoItensCODUND: TStringField;
    qVisaoItensVALORTOTALITEM: TFloatField;
    qVisaoItensCODINDICE: TStringField;
    qVisaoItensCODIGOPRD: TStringField;
    qVisaoItensNOMEFANTASIA: TStringField;
    qVisaoMovimentoCODCOLIGADA: TSmallintField;
    qVisaoMovimentoIDMOV: TIntegerField;
    qVisaoMovimentoCODFILIAL: TSmallintField;
    qVisaoMovimentoCODCFO: TStringField;
    qVisaoMovimentoSTATUS: TStringField;
    qVisaoMovimentoDATAEMISSAO: TDateTimeField;
    qVisaoMovimentoDATASAIDA: TDateTimeField;
    qVisaoMovimentoNORDEM: TStringField;
    qVisaoMovimentoCODCPG: TStringField;
    qVisaoMovimentoVALORBRUTO: TFloatField;
    qVisaoMovimentoVALORTOTALIPI: TFloatField;
    qVisaoMovimentoQUANTIDADETOTAL: TFloatField;
    qVisaoMovimentoVALORLIQUIDO: TFloatField;
    qVisaoMovimentoOBSERVACAO: TStringField;
    qVisaoMovimentoVALORDESC: TFloatField;
    qVisaoMovimentoPESOLIQUIDO: TFloatField;
    qVisaoMovimentoPESOBRUTO: TFloatField;
    qVisaoMovimentoDATAMOVIMENTO: TDateTimeField;
    qVisaoMovimentoFRETECIFOUFOB: TSmallintField;
    qVisaoMovimentoVALORFRETE: TFloatField;
    qVisaoMovimentoCODTRA: TStringField;
    qVisaoMovimentoCODTRA2: TStringField;
    qVisaoMovimentoCODCOLCFO: TSmallintField;
    qVisaoMovimentoCODUSUARIO: TStringField;
    qVisaoMovimentoDATAENTREGA: TDateTimeField;
    qVisaoMovimentoUSUARIOCRIACAO: TStringField;
    qVisaoMovimentoDATACRIACAO: TDateTimeField;
    qVisaoMovimentoUSUARIOALTERACAO: TStringField;
    qVisaoMovimentoDATAALTERACAO: TDateTimeField;
    qVisaoMovimentoHISTORICOLONGO: TMemoField;
    qVisaoMovimentoVALOREXTRA2: TFloatField;
    qVisaoMovimentoCONTATO: TStringField;
    qVisaoMovimentoMOVIMPRESSO: TSmallintField;
    qVisaoMovimentoCODUSUARIOAPROVACAO: TStringField;
    qVisaoMovimentoDATAAPROVACAO: TDateTimeField;
    qVisaoMovimentoTIPOMOVIMENTO: TSmallintField;
    qVisaoMovimentoIDMOVGERADO: TIntegerField;
    qVisaoMovimentoNORDEMGERADO: TStringField;
    qVisaoMovimentoNUMEROMOVGERADO: TStringField;
    qVisaoMovimentoTRANSP1: TStringField;
    qVisaoMovimentoNOME_CLIENTE: TStringField;
    qVisaoMovimentoNOMEFANTASIA_CLIENTE: TStringField;
    qVisaoMovimentoNOME_TCPG: TStringField;
    qVisaoMovimentoCIDADE: TStringField;
    qVisaoMovimentoCGCCFO: TStringField;
    qVisaoMovimentoNOME_CONTATO: TStringField;
    qVisaoMovimentoMOV_IMPRESSO: TStringField;
    qVisaoMovimentoMOV_ENVIADO: TStringField;
    AdvGlowButton1: TAdvGlowButton;
    AdvToolBarSeparator3: TAdvToolBarSeparator;
    sbAprovar: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    qVisaoItensIDPESAGEM: TIntegerField;
    qVisaoMovimentoIDNAT: TIntegerField;
    SpeedButton4: TSpeedButton;
    Label3: TLabel;
    qVisaoMovimentoFRETEEMITIDO: TSmallintField;
    qVisaoMovimentoCODUSUARIOFRETE: TStringField;
    qVisaoMovimentoDATAFRETE: TDateTimeField;
    EnviaFrete1: TMenuItem;
    N1: TMenuItem;
    SpeedButton6: TSpeedButton;
    Label4: TLabel;
    sbCancel: TAdvToolBarButton;
    SpeedButton7: TSpeedButton;
    Label5: TLabel;
    SpeedButton8: TSpeedButton;
    Label6: TLabel;
    sbReimprimir: TAdvToolBarButton;
    sbCnsulta: TAdvToolBarButton;
    qVisaoMovimentoNOTAMAE: TSmallintField;
    Label7: TLabel;
    SpeedButton9: TSpeedButton;
    qVisaoItensJAPESADO: TFloatField;
    qVisaoMovimentoIDTIPONF: TIntegerField;
    qVisaoItensVROP1: TFloatField;
    qVisaoItensVROP2: TFloatField;
    AdvGlowButton3: TAdvGlowButton;
    qVisaoMovimentoVALORFRETE2: TFloatField;
    qVisaoMovimentoMOVENVIADO: TSmallintField;
    qVisaoMovimentoCODRPR: TStringField;
    qVisaoMovimentoCODVEN: TStringField;
    qVisaoMovimentoIDMOVDESDOBRA: TIntegerField;
    qVisaoMovimentoNUMPROCESSO: TStringField;
    qVisaoMovimentoCULTURA: TStringField;
    qVisaoItensQTDEPESADA: TFloatField;
    qVisaoMovimentoIDMOVORIGEM: TIntegerField;
    qVisaoMovimentoCARREGATTRA: TSmallintField;
    qVisaoMovimentoDATAVENCIMENTO: TDateTimeField;
    qVisaoItensCODFILIAL: TIntegerField;
    qVisaoMovimentoIDPEDIDO: TIntegerField;
    Panel1: TPanel;
    cbDesdobramentos: TCheckBox;
    N2: TMenuItem;
    DesbloquearMovimento1: TMenuItem;
    qAuxMov: TQuery;
    qVisaoMovimentoDATAVALIDADE: TDateTimeField;
    Panel2: TPanel;
    lbTotal: TLabel;
    qVisaoMovimentoFLAGOPERACAOTERCEIRO: TStringField;
    qVisaoMovimentoIDMOVVINCULADO: TIntegerField;
    qVisaoMovimentoVO: TQuery;
    SmallintField1: TSmallintField;
    IntegerField1: TIntegerField;
    SmallintField2: TSmallintField;
    StringField1: TStringField;
    StringField2: TStringField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    StringField3: TStringField;
    StringField4: TStringField;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    StringField5: TStringField;
    FloatField5: TFloatField;
    FloatField6: TFloatField;
    FloatField7: TFloatField;
    DateTimeField3: TDateTimeField;
    SmallintField3: TSmallintField;
    FloatField8: TFloatField;
    FloatField9: TFloatField;
    StringField6: TStringField;
    StringField7: TStringField;
    SmallintField4: TSmallintField;
    StringField8: TStringField;
    DateTimeField4: TDateTimeField;
    StringField9: TStringField;
    DateTimeField5: TDateTimeField;
    StringField10: TStringField;
    DateTimeField6: TDateTimeField;
    MemoField1: TMemoField;
    FloatField10: TFloatField;
    StringField11: TStringField;
    SmallintField5: TSmallintField;
    StringField12: TStringField;
    DateTimeField7: TDateTimeField;
    SmallintField6: TSmallintField;
    IntegerField2: TIntegerField;
    StringField13: TStringField;
    StringField14: TStringField;
    StringField15: TStringField;
    StringField16: TStringField;
    StringField17: TStringField;
    StringField18: TStringField;
    StringField19: TStringField;
    StringField20: TStringField;
    StringField21: TStringField;
    StringField22: TStringField;
    StringField23: TStringField;
    IntegerField3: TIntegerField;
    SmallintField7: TSmallintField;
    StringField24: TStringField;
    DateTimeField8: TDateTimeField;
    SmallintField8: TSmallintField;
    IntegerField4: TIntegerField;
    SmallintField9: TSmallintField;
    StringField25: TStringField;
    StringField26: TStringField;
    IntegerField5: TIntegerField;
    StringField27: TStringField;
    StringField28: TStringField;
    IntegerField6: TIntegerField;
    SmallintField10: TSmallintField;
    DateTimeField9: TDateTimeField;
    IntegerField7: TIntegerField;
    DateTimeField10: TDateTimeField;
    StringField29: TStringField;
    IntegerField8: TIntegerField;
    qVisaoMovimentoMOTIVOCANCELAMENTO: TStringField;
    qVisaoMovimentoFRETECIFOUFOB2: TSmallintField;
    qVisaoMovimentoVALORSERVICO: TFloatField;
    qVisaoMovimentoCODCXA: TStringField;
    qVisaoMovimentoDESTACAFRETE: TSmallintField;
    qVisaoMovimentoMENSAGEMPESAGEM: TMemoField;
    qVisaoMovimentoMENSAGEMNOTA: TMemoField;
    qVisaoMovimentoIDINTEGRACAO: TIntegerField;
    qVisaoMovimentoBLOQUEIO: TStringField;
    qVisaoMovimentoVALORFRETEFOB: TFloatField;
    qVisaoMovimentoNFNFREF: TIntegerField;
    qVisaoMovimentoNFNFREFDATA: TDateTimeField;
    qVisaoMovimentoTRANSP2: TStringField;
    qVisaoMovimentoREPRESENTANTE: TStringField;
    qVisaoMovimentoVENDEDOR: TStringField;
    qVisaoMovimentoCIFOUFOB: TStringField;
    qVisaoMovimentoNOMENOMEFANTASIA: TStringField;
    qVisaoMovimentoVOMOTIVOCANCELAMENTO: TStringField;
    qVisaoMovimentoVOFRETECIFOUFOB2: TSmallintField;
    qVisaoMovimentoVOVALORSERVICO: TFloatField;
    qVisaoMovimentoVOCODCXA: TStringField;
    qVisaoMovimentoVODESTACAFRETE: TSmallintField;
    qVisaoMovimentoVOMENSAGEMPESAGEM: TMemoField;
    qVisaoMovimentoVOMENSAGEMNOTA: TMemoField;
    qVisaoMovimentoVOIDINTEGRACAO: TIntegerField;
    qVisaoMovimentoVOBLOQUEIO: TStringField;
    qVisaoMovimentoVOVALORFRETEFOB: TFloatField;
    qVisaoMovimentoVONFNFREF: TIntegerField;
    qVisaoMovimentoVONFNFREFDATA: TDateTimeField;
    qVisaoMovimentoVOTRANSP2: TStringField;
    qVisaoMovimentoVOREPRESENTANTE: TStringField;
    qVisaoMovimentoVOVENDEDOR: TStringField;
    qVisaoMovimentoVOCIFOUFOB: TStringField;
    qVisaoMovimentoVONOMENOMEFANTASIA: TStringField;
    qVisaoMovimentoVOVALORMEDIO: TFloatField;
    qVisaoMovimentoOBSERVACAOPRODUTO: TStringField;
    qVisaoMovimentoCODUND: TStringField;
    qVisaoMovimentoVOCODUND: TStringField;
    Panel3: TPanel;
    dbgGrid: TJvDBGrid;
    Panel4: TPanel;
    Shape1: TShape;
    Label10: TLabel;
    pnlLateral: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Shape2: TShape;
    Label11: TLabel;
    dbgItens: TJvDBGrid;
    JvxSplitter1: TJvxSplitter;
    Panel8: TPanel;
    Panel9: TPanel;
    Shape3: TShape;
    Label14: TLabel;
    JvDBGrid1: TJvDBGrid;
    reArquivoTexto: TJvEditor;
    N3: TMenuItem;
    EnviarEmailEmbracal1: TMenuItem;
    qVisaoMovimentoNUMEROCONSULTASERASA: TStringField;
    SincronizarMovimentoVnculo1: TMenuItem;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure RxSpeedButton2Click(Sender: TObject);
    procedure RxSpeedButton7Click(Sender: TObject);
    procedure RxSpeedButton8Click(Sender: TObject);
    procedure RxSpeedButton9Click(Sender: TObject);
    procedure sbAtualizarClick(Sender: TObject);
    procedure mePesquisaKeyPress(Sender: TObject; var Key: Char);
    procedure sbPesquisaClick(Sender: TObject);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure dbgGridColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure sbFiltroClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sbNovoClick(Sender: TObject);
    procedure sbEditarClick(Sender: TObject);
    procedure sbExcluirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgGridDblClick(Sender: TObject);
    procedure dbgGridMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure sbEnviaCartaClick(Sender: TObject);
    procedure Horizontal1Click(Sender: TObject);
    procedure Vertical1Click(Sender: TObject);
    procedure Salvar1Click(Sender: TObject);
    procedure sbIOtensClick(Sender: TObject);
    procedure sbAlterarItensClick(Sender: TObject);
    procedure sbFaturarClick(Sender: TObject);
    procedure rbAbertoClick(Sender: TObject);
    procedure sbFiltraClick(Sender: TObject);
    procedure AprovarOramento1Click(Sender: TObject);
    procedure lcbCodRprEnter(Sender: TObject);
    procedure lcbNomeRprEnter(Sender: TObject);
    procedure sbFiltraRPRClick(Sender: TObject);
    procedure qVisaoMovimentoAfterScroll(DataSet: TDataSet);
    procedure ePesquisaExit(Sender: TObject);
    procedure cbSomarClick(Sender: TObject);
    procedure JvSpeedButton1Click(Sender: TObject);
    procedure JvSpeedButton2Click(Sender: TObject);
    procedure dbgGridDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dbgGridTitleClick(Column: TColumn);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure qVisaoItensAfterScroll(DataSet: TDataSet);
    procedure Estorno1Click(Sender: TObject);
    procedure sbCancelarClick(Sender: TObject);
    procedure mnuOrcAprovarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure InsereMovimento( serie, tipoMovimento: string; tipoIntegracao: Integer; Query: TQuery = Nil );
    procedure sbAprovarClick(Sender: TObject);
    procedure AdvGlowButton2Click(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure EnviaFrete1Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure sbCancelClick(Sender: TObject);
    procedure SpeedButton8Click(Sender: TObject);
    procedure SpeedButton7Click(Sender: TObject);
    procedure InformacoesForm;
    procedure sbReimprimirClick(Sender: TObject);
    procedure sbCnsultaClick(Sender: TObject);
    procedure SpeedButton9Click(Sender: TObject);
    procedure AdvGlowButton3Click(Sender: TObject);
    procedure cbDesdobramentosClick(Sender: TObject);
    procedure qVisaoMovimentoAfterOpen(DataSet: TDataSet);
    procedure DesbloquearMovimento1Click(Sender: TObject);
    function RetornaIdMovGerado(IdMovCRM: Integer; TipoMovimento: String): Integer;
    function RetornaNumMov(IdMovCRM: Integer; TipoMovimento: String): String;
    function RetornaHistoricoLongo(IdMovCRM: Integer): String;
    function RetornaNumeroPedidoEmbracal(IdMovCRM: Integer): String;
    procedure EnviarEmailEmbracal1Click(Sender: TObject);
    procedure SincronizarMovimentoVnculo1Click(Sender: TObject);
    function ExisteSaldoVendaMovimento(Coligada, IdMovimento: Integer): Boolean;

  private
    { Private declarations }
    function verificaTransportadora: String;
  public
     data, dataExtra, dataemissaoVO : TDateTime;
     flag_senha, EmitindoNota, InsereTMOVRELAC, EntregaTerceiro : boolean;
     NPedido, sqlWhereTemp, SqlWhere, SqlBotao, negativo, SQLCLASSE, SQLESTOQUE, CODCFO: string;
     idmov, CODCOLCFO, IdPedidoVinculo: integer;
     valorInformado: Double;
     PlacaInformada, nummovVO, codcfoVO : String;
     VetorInformacoesVO : Array[0..10] of Array[0..2] of String;
     IndiceEmissaoVO : Integer;

    { Public declarations }
  end;

var
  fVisaoMovimento: TfVisaoMovimento;
  flag : integer;
  colUltColuna : TColumnEh;
  cOrdem, SQLCOMPRAS, SQLPRINCIPAL, SQLREMESSA, SQLFRETE, CODTRA, sqlVendaOrdem, sqlRemessaVO : String;
  Grid : integer;
  a1, a2, a3, a4, a5, a6, a7 , a8, a9, a10, a11, a12, a13, a14,
  a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27,
  a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40 : Variant;
  aux,UserSend, cCodTmve, cCodTmvs, cCodLoc, numerodoc : string;
  nIdMov, nIdSeqMov, cIdMov, nNovoIdMov, nSeq, xMov, x, y, troca : integer;


implementation

uses uDM, uMain, uFuncCustom, uConfiguraColuna, uSelecionaFiltro, uSelecionaRelatorios,
  uCadastroMovimento, uCadastroItensMovimento, uCadastroControleBalanca,
  Math, utnTelas, ActnList, DateUtils, udmEmbracal, uImpressaoPesagem,
  uPesquisaMovimentoVinculo, udmEmail;

{$R *.dfm}

procedure TfVisaoMovimento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FormAtivo( fCadastroMovimento ) then
  begin
    Action := caNone;
    fCadastroMovimento.Show;
  end
  else
  begin
    fMain.DeletaMenu( Self );
    fVisaoMovimento := nil;
    Action := caFree;
  end;
end;

procedure TfVisaoMovimento.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin
  if fMain.TipoMov = '2' then
  begin
    sbNovo.Action         := fMain.A060101;
    sbEditar.Action       := fMain.A060103;
    sbExcluir.Action      := fMain.A060104;
    sbAtualizar.Action    := fMain.A060105;
    sbAlteraColuna.Action := fMain.A060106;
    sbAprovar.Action      := fMain.A060109;
    AdvGlowButton2.Action := fMain.A060110;
    sbFaturar.Action      := fMain.A060107;
    JvSpeedButton2.Action := fMain.A060108;
    sbReimprimir.Action   := fMain.A060111;
    sbCnsulta.Action      := fMain.A060112;
  end
  else if fMain.TipoMov = '1' then
  begin

    sbNovo.Action         := fMain.A060001;
    sbEditar.Action       := fMain.A060003;
    sbExcluir.Action      := fMain.A060004;
    sbAtualizar.Action    := fMain.A060005;
    sbAlteraColuna.Action := fMain.A060006;
    sbAprovar.Action      := fMain.A060009;
    AdvGlowButton2.Action := fMain.A060010;
    sbFaturar.Action      := fMain.A060007;
    JvSpeedButton2.Action := fMain.A060008;
    sbReimprimir.Action   := fMain.A060011;
    sbCnsulta.Action      := fMain.A060012;
  end
  else if fMain.TipoMov = '3' then
  begin

    sbNovo.Action         := fMain.A060201;
    sbEditar.Action       := fMain.A060203;
    sbExcluir.Action      := fMain.A060204;
    sbAtualizar.Action    := fMain.A060205;
    sbAlteraColuna.Action := fMain.A060206;
    sbAprovar.Action      := fMain.A060209;
    AdvGlowButton2.Action := fMain.A060210;
    sbFaturar.Action      := fMain.A060207;
    JvSpeedButton2.Action := fMain.A060208;
    sbReimprimir.Action   := fMain.A060211;
    sbCnsulta.Action      := fMain.A060212;
  end;

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  qRpr.Close;
  qRpr.Params[0].Value :=  fMain.Empresa;
  qRpr.Open;

  if dbgGrid.CanFocus then dbgGrid.SetFocus;

  SqlWhere := '';

  dm.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMDEFAULTUSUARIO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CODUSUARIO = ' + QuotedStr( fMain.Usuario ) );
  DM.QAux.SQL.Add( ' AND TAGGRID = ' + IntToStr( dbgGrid.Tag ) );
  DM.QAux.Open;

  IF DM.QAux.IsEmpty THEN
  BEGIN
    deDataInicial.Date := trunc(now)-7;
    deDataFinal.Date := trunc(now);
  END
  ELSE
  BEGIN
    deDataInicial.Date := DM.QAux.FIELDBYNAME( 'DATAINICIAL' ).AsDateTime;
    deDataFinal.Date := DM.QAux.FIELDBYNAME( 'DATAFINAL' ).AsDateTime;
  END;

  CarregaGridj( dbgItens );

  CarregaGridj( dbgGrid );

  CarregaGrid( dbgGrid1 );

  ColocaFooterValores(dbgGrid1, 'VALORLIQUIDO, VALORBRUTO, VALORTOTALIPI');

  cOrdem := ' DATAEMISSAO DESC, IDMOV DESC ';

  //if DM.qParTotal.FieldByName('USARFILTROANTES').AsInteger = 1 then
  //   sbFiltroClick( self )
  //else

  Ajustatela( fVisaoMovimento );
  
  SpeedButton1Click( Sender );
  sbAtualizarClick( sender );

  sbNovo.Caption := '';
  sbEditar.Caption := '';
  sbExcluir.Caption := '';
  sbAtualizar.Caption := '';
  sbAlteraColuna.Caption := '';
  sbAprovar.Caption := 'Aprovar';
  AdvGlowButton2.Caption := 'Reprovar';
  sbFaturar.Caption := 'Integra Núcleus';
  JvSpeedButton2.Caption := 'Estorna Núcleus';

  cbPesquisa.Items.Clear;
  For I:= 0 to qVisaoMovimento.FieldCount -1 do
  begin
      If TQuery( dbgGrid.DataSource.DataSet ).Fields[I].Tag = 1  then
      begin
         cbPesquisa.Items.Add(TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DisplayLabel);
         cbPesquisa.Text := TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DisplayLabel;
      end;
  end;

  cbPesquisa.ItemIndex := 0;
  ePesquisa.SetFocus;
  //Removida a maldita opcao pq usuario nao sabe usar
  Imprimir1.Enabled := false;
  Imprimir1.Visible := false;
end;

procedure TfVisaoMovimento.RxSpeedButton2Click(Sender: TObject);
begin
{  dbgItens.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;
 }
  qVisaoMovimento.First;
end;

procedure TfVisaoMovimento.RxSpeedButton7Click(Sender: TObject);
begin
{  dbgItens.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;
 }
  qVisaoMovimento.Prior;
end;

procedure TfVisaoMovimento.RxSpeedButton8Click(Sender: TObject);
begin
{  dbgItens.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;
 }
  qVisaoMovimento.Next;
end;

procedure TfVisaoMovimento.RxSpeedButton9Click(Sender: TObject);
begin
{  dbgItens.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;
 }
  qVisaoMovimento.Last;
end;

procedure TfVisaoMovimento.sbAtualizarClick(Sender: TObject);
var sql, campo, cOrdem1 : string;
    i : integer;
    flag_grid : boolean;
begin

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMUSUARIO ' );
  DM.QAux.SQL.Add( ' WHERE CODUSUARIO = ' + QuotedStr(fMain.Usuario));
  DM.QAux.Open;

{  dbgItens.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;
 }
  flag_grid := false;

  if pnlLateral.Visible then
  begin
     sbIOtensClick( sender );
     flag_grid := true;
  end;

  if ( fVisaoMovimento.SqlBotao = ' STATUS = ''P'' ' ) or ( fVisaoMovimento.SqlBotao = ' STATUS = ''O'' ' )then
  begin
     if fmain.A050501.Enabled then
        AdvGlowButton1.Enabled := true
     else
        AdvGlowButton1.Enabled := false;
  end
  else
    AdvGlowButton1.Enabled := false;

  campo := qVisaoMovimento.FieldByName('IDMOV').AsString;

  qVisaoItens.Close;

  sql := '';
  qVisaoMovimento.Close;
  qVisaoMovimento.SQL.Clear;
  qVisaoMovimento.SQL.Add( ' SELECT * FROM ( ' + DM.sqlMovimento + ' ) X WHERE X.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qVisaoMovimento.SQL.Add( ' AND X.TIPOMOVIMENTO = ' + QuotedStr( fMain.TipoMov ) );

  if SqlBotao <> '' then
     qVisaoMovimento.sql.Add( ' AND ' + SqlBotao );

  if (deDataInicial.Date > 0) and (deDataFinal.Date > 0) then
  begin
    qVisaoMovimento.SQL.Add( ' AND X.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataInicial.Date))) );
    qVisaoMovimento.SQL.Add( ' AND X.DATAEMISSAO <= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataFinal.Date))) );
  end;

  if not cbDesdobramentos.Checked then
    qVisaoMovimento.SQL.Add( ' AND X.IDMOV = X.IDMOVORIGEM ')
  else
    qVisaoMovimento.SQL.Add( ' AND X.IDMOV IN (SELECT MAX(IDMOV) FROM CRMMOVIMENTO WHERE CODCOLIGADA = X.CODCOLIGADA AND IDMOVORIGEM = X.IDMOVORIGEM) ');

  if SqlWhere <> '' then
    qVisaoMovimento.SQL.Add( ' AND ' + SqlWhere );

  if cOrdem <> '' then
     qVisaoMovimento.SQL.Add( ' ORDER BY ' + cOrdem );

  qVisaoMovimento.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRM.sql');
  qVisaoMovimento.Open;


  if qVisaoMovimento.IsEmpty then
  begin
    if Pos( ' - ( ', Caption ) > 0 then
       Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
    Caption := Caption + ' - ( 0 )';
  end
  else
  begin
    if Pos( ' - ( ', Caption ) > 0 then
       Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
    Caption := Caption + ' - ( '+IntToStr( TQuery( dbgGrid.DataSource.DataSet ).RecordCount ) + ' ) ';//DBSumList1.SumCollection[0].SumValue )+' )';
  end;

  if flag_grid then
     sbIOtensClick( sender );

end;

procedure TfVisaoMovimento.mePesquisaKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    sbPesquisaClick( sender );
end;

procedure TfVisaoMovimento.sbPesquisaClick(Sender: TObject);
var I : integer;
begin
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to qVisaoMovimento.FieldCount -1 do
      begin
        If qVisaoMovimento.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (qVisaoMovimento.Fields[I].DataType = ftinteger)  or
             (qVisaoMovimento.Fields[I].DataType = ftsmallint) or
             (qVisaoMovimento.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               qVisaoMovimento.Locate(qVisaoMovimento.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive ]);
          end
          Else
            qVisaoMovimento.Locate(qVisaoMovimento.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;

  For I:= 0 to qVisaoMovimento.FieldCount -1 do
  begin
    If qVisaoMovimento.Fields[I].DisplayLabel = cbPesquisa.Text then
    begin
      if not (qVisaoMovimento.Locate(qVisaoMovimento.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]) ) then
        Application.MessageBox('[00705] - Aviso: Nenhum Registro Encontrado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
    end;
  end;


//  dbgGrid.SelectedRows.CurrentRowSelected := true;

end;

procedure TfVisaoMovimento.sbAlteraColunaClick(Sender: TObject);
VAR I : INTEGER;
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgGrid;
  fConfiguraColuna.ShowModal;

  CarregaGrid( dbgGrid1 );

  ColocaFooterValores(dbgGrid1, 'VALORLIQUIDO, VALORBRUTO, VALORTOTALIPI');
end;

procedure TfVisaoMovimento.dbgGridColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  //SalvaGrid ( dbgGrid, True, flag );
end;

procedure TfVisaoMovimento.sbFiltroClick(Sender: TObject);
begin

  fMain.cTabFiltro := 'CRMMOVIMENTO';
  Application.CreateForm(TfSelecionaFiltro, fSelecionaFiltro );
  fSelecionaFiltro.cCampos     := GetDataField( TQuery( dbgGrid.DataSource.DataSet ), 1 );
  fSelecionaFiltro.cDescCampos := GetDataField( TQuery( dbgGrid.DataSource.DataSet ), 2 );
  fSelecionaFiltro.cTipoCampos := GetDataField( TQuery( dbgGrid.DataSource.DataSet ), 3 );

  fSelecionaFiltro.ShowModal;
  if not fMain.flag_cancela then
  begin
     SqlWhere := fMain.cWhereFiltro;
     sbAtualizarClick(Self);
  end;
end;

procedure TfVisaoMovimento.FormKeyPress(Sender: TObject; var Key: Char);
begin
   fmain.flag_comp := false;
   fmain.flag_comp_enter := false;

   AchaComponente( Self );

  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    if ePesquisa.Focused then
       ePesquisaExit( sender )
    else
    begin
      Key := #0;
      Perform(Wm_NextDlgCtl,0,0);
    end;
  end;

  if (key = #27) and not ( fmain.flag_comp ) then
      Self.Close;

end;

procedure TfVisaoMovimento.sbNovoClick(Sender: TObject);
begin
  DM.BloqueiaEdicao(False);
  
  simula := 0;

  sqlWhereTemp := sqlwhere;

  sbAtualizarClick( sender );

  if pnlLateral.Visible then
     sbIOtensClick( sender );

  if fCadastroMovimento = nil then
  begin

    DM.qMovimento.Close;
    DM.qMovimento.Open;

    Application.CreateForm( TfCadastroMovimento, fCadastroMovimento );
    DM.qMovimento.Append;

    fMain.AdicionaMenu( fCadastroMovimento );
    fCadastroMovimento.dbDataValidade.SetFocus;
    fCadastroMovimento.Show;
  end
  else
    fCadastroMovimento.Show;
end;

procedure TfVisaoMovimento.sbEditarClick(Sender: TObject);
begin
  DM.BloqueiaEdicao(False);
  
  simula:= 0;

  sqlWhereTemp := sqlwhere;

  if pnlLateral.Visible then
     sbIOtensClick( sender );

   DM.qMovimento.Close;
   DM.qMovimento.Params[0].Value := qVisaoMovimentoCODCOLIGADA.Value;
   DM.qMovimento.Params[1].Value := qVisaoMovimentoIDMOV.Value;
   DM.qMovimento.Open;

   qVisaoItens.Close;
   qVisaoItens.Params[0].Value := qVisaoMovimentoIDMOVORIGEM.Value;
   qVisaoItens.Params[1].Value := qVisaoMovimentoCODCOLIGADA.Value;
   qVisaoItens.Params[2].Value := qVisaoMovimentoIDMOV.Value;
   qVisaoItens.Open;

   if fCadastroMovimento = nil then
   begin

     Application.CreateForm( TfCadastroMovimento, fCadastroMovimento );
     fMain.AdicionaMenu( fCadastroMovimento );
     fCadastroMovimento.Show;
   end
   else
     fCadastroMovimento.Show;
end;

procedure TfVisaoMovimento.sbExcluirClick(Sender: TObject);
begin
   DM.QAux.Close;
   DM.QAux.SQL.Clear;
   DM.QAux.SQL.Add( ' SELECT * FROM TMOVRELAC WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
   DM.QAux.SQL.Add( ' AND IDMOVORIGEM = ' + IntToStr(qVisaoMovimentoIDMOVGERADO.AsInteger) );
   DM.QAux.Open;

   IF NOT ( DM.QAux.IsEmpty ) THEN
   BEGIN
     Application.MessageBox('Aviso: Movimento não pode ser estornado pois existem movimentos'+#13+
                            ' desdobrados no RM Nucleus !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
     exit;
   END;

   if qVisaoMovimentoSTATUS.Value = 'F' then
   begin
    Application.MessageBox('Aviso: Movimento Diferente de Em Aberto !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
    exit;
   end;

   if qVisaoMovimentoIDMOVGERADO.AsInteger > 0 then
   begin
     Application.MessageBox('Aviso: Movimento Aprovado não pode ser Excluído !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
     exit;
   end;

   if not ( qVisaoMovimentoSTATUS.Value = 'C' ) then
   begin
     Application.MessageBox('Aviso: Movimento não está cancelado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
     exit;
   end;


  if (Application.MessageBox('Aviso: Excluir o registro selecionado?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
  begin

     DM.QAux.Close;
     DM.QAux.SQL.Clear;
     DM.QAux.SQL.Add( ' DELETE CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
     DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
     DM.QAux.ExecSQL;

     DM.QAux2.Close;
     DM.QAux2.SQL.Clear;
     DM.QAux2.SQL.Add( ' DELETE CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
     DM.QAux2.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
     DM.QAux2.ExecSQL;

     //DM.qMovimento.Delete;
  end;

  sbAtualizarClick( sender );

end;

procedure TfVisaoMovimento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if Key = VK_F6 then
     sbFiltraClick( sender );

  if Key = VK_F1 then
  begin
//    dbgGrid.SelectedRows.CurrentRowSelected := true;
//    dbgItens.SelectedRows.CurrentRowSelected := true;

    if AdvGlowButton1.Enabled then
       AdvGlowButton1Click(nil);
  end;

  if fMain.A020404.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        sbExcluirClick( Sender );
  end;

  if fMain.A020404.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        abort;
  end;

  if fMain.A020403.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
    begin
      sbEditarClick( sender );
    end;
  end;

  if fMain.A020401.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoMovimento.dbgGridDblClick(Sender: TObject);
begin
  if fMain.A020403.Enabled then
     sbEditarClick( sender );
end;

procedure TfVisaoMovimento.dbgGridMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin

  if qVisaoMovimento.IsEmpty then
     exit;

  try
  begin
    with TDBGridEh(Sender) do
    begin
        FirstCol := 1;
        FirstRow := 1;

      // obter a célula através das coordenadas do mouse
      TDrawGrid(TDBGrid(Sender)).MouseToCell(X, Y, ACol, ARow);

      // só irá mostrar os Hints se o mouse estiver sobre uma célula
      if ((ACol < FirstCol) or (ARow < FirstRow))then
      begin
        Cursor:=crDefault;
        Exit;
      end;
    end;


    with TOpenCustomDBGrid(TDBGrid(Sender)) do
    begin
      //localiza o registro de acordo com as coordenadas
      Aux:= DataLink.ActiveRecord;
      //DataLink.ActiveRecord := ARow - FirstRow;
      DataLink.ActiveRecord := aRow - 1;
  //    ShowMessage(InttoStr(dbMovimento.Columns.Items[aCol-1].Index));
      // retorna o valor do registro/coluna sobre qual o mouse está posicionado

      DecimalSeparator := ',';
      if ( (DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
           (DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
      begin
         if DataLink.Fields[ACol-1].DisplayText <> '' then
            s:=DataLink.Fields[ACol-1].DisplayText
      end
      else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType= TStringField then
      begin
         if DataLink.Fields[ACol-1].DisplayText <> '' then
            s:=DataLink.Fields[ACol-1].DisplayText
      end
      else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
      begin
         if DataLink.Fields[ACol-1].DisplayText <> '' then
            s:=DataLink.Fields[ACol-1].DisplayText
      end
      else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
      begin
         if DataLink.Fields[ACol-1].DisplayText <> '' then
            s:=DataLink.Fields[ACol-1].DisplayText
      end
      else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
      begin
         if DataLink.Fields[ACol-1].DisplayText <> '' then
            s :=  DataExtenso( StrToDate( DataLink.Fields[ACol-1].DisplayText) );
      end;

      if (Hint <> S) then
      begin
        Hint:= S;
        ShowHint := false;
        ShowHint := true;;
      end;

      DataLink.ActiveRecord:= Aux;
    end;
  end
  except
  end;

end;

procedure TfVisaoMovimento.sbEnviaCartaClick(Sender: TObject);
var cNomeRel, cId, CAMPO : string;
    folder_id, i : integer;
    lSelectedList: TList;
    lSQL : TdaSQL;
    lFields: TStringList;
    lCriteria: TdaCriteria;
    liIndex: Integer;
begin
//  if dbgGrid.SelectedRows.Count = 0 then
//  begin
//   Application.MessageBox('[00305] - Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
  if qVisaoMovimento.IsEmpty then
    exit;
//  end;

  cId := '';

  CAMPO := IntToStr(qVisaoMovimentoIDMOV.AsInteger);
  qVisaoMovimento.DisableControls;

//  for i := 0 to dbgGrid.SelectedRows.Count - 1 do
//  begin
//    qVisaoMovimento.GotoBookmark(pointer(dbgGrid.SelectedRows.Items[i]));

//    if cId <> '' then
//       cId := cId + ' , ';

    cId := cId + qVisaoMovimento.FieldByName( 'IDMOV' ).AsString;
//  end;

  with DM do
  begin
    qPedido.Close;
    qPedido.SQL.Clear;
    qPedido.SQL.Add(sqlRelatorioMovimento);

    qPedido.SQL.Add(' AND A.IDMOV IN ( ' + cId + ') ');
    qPedido.SQL.Add(' ORDER BY A.IDMOV ');

    qPedido.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qPedido.Open;

    if qPedido.IsEmpty then
      Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONINFORMATION)
    else
      pprPedido.Print;
  end;

(*  fMain.ppReport1.EmailSettings.Recipients.Clear;
  fMain.ppReport1.EmailSettings.Body.Clear;
  fMain.ppReport1.EmailSettings.Attachments.Clear;

  folder_id := 0;

  cNomeRel := '';

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa));
  DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value));
  DM.QAux.SQL.Add( ' AND MOEDA = ''Dolar''');
  DM.QAux.Open;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT R.ITEM_NAME, R.FOLDER_ID FROM CRMPARAMETROS A, CRMITEM R ' );
  DM.QAux2.SQL.Add( ' WHERE A.RELORCAMENTO = R.ITEM_ID ');
  DM.QAux2.SQL.Add( ' AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa));
  DM.QAux2.Open;

  if not DM.QAux2.IsEmpty then
  begin
     cNomeRel  := DM.QAux2.FieldByName( 'ITEM_NAME' ).AsString;
     folder_id := DM.QAux2.FieldByName( 'FOLDER_ID' ).AsInteger;
  end;

  if cNomeRel = '' then
  begin
    //relatorio padrao do sistema
  end
  else
  begin
    //Gerador de Relatórios

     fMain.ppReportExplorer1.LoadReport(cNomeRel, folder_id);
     GetSQLObject(fMain.ppReport1, lSQL);

     lSQL.ClearCriteria;
     lFields := TStringList.Create;
     lSQL.AvailableCriteriaList(lFields);

     for liIndex := 0 to lFields.Count - 1 do
         lFields[liIndex] := TdaField(lFields.Objects[liIndex]).FieldName;

     lSelectedList := TList.Create;

     liIndex := lFields.IndexOf('CODCOLIGADA');
     if (liIndex <> -1) then
     begin
        lCriteria := lSQL.SelectCriteria(liIndex);
        lCriteria.Operator := dacoEqual;
        lCriteria.Value := IntToStr( fMain.Empresa );
     end;

     liIndex := lFields.IndexOf('IDMOV'); //Colocar o Nome da chave primaria
     if (liIndex <> -1) then
     begin
       lCriteria := lSQL.SelectCriteria(liIndex);
       lCriteria.Operator := dacoInList;
       lCriteria.Value := cId;
     end;

     lFields.Free;
     lSelectedList.Free;

     lSQL.MagicSQLText.SaveToFile(ExtractFilePath(Application.ExeName) + 'selectrel.sql');
     fMain.ppReport1.Print;

  end;

  fMain.ppReport1.EmailSettings.Recipients.Clear;
  fMain.ppReport1.EmailSettings.Body.Clear;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET MOVIMPRESSO = 1 ' );
  DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
  DM.QAux.ExecSQL;

  CAMPO := IntToStr(qVisaoMovimentoIDMOV.Value);

  sbAtualizarClick( SENDER );  *)

  qVisaoMovimento.Locate( 'IDMOV',CAMPO,[loCaseInsensitive,loPartialKey] );
  qVisaoMovimento.EnableControls;
end;

procedure TfVisaoMovimento.Horizontal1Click(Sender: TObject);
begin
  Imprimir(0, dbgGrid1, print);
end;

procedure TfVisaoMovimento.Vertical1Click(Sender: TObject);
begin
  Imprimir(1, dbgGrid1, print);
end;

procedure TfVisaoMovimento.Salvar1Click(Sender: TObject);
begin
  If Save.Execute then
  begin
    If Save.FilterIndex = 1 then
    begin
      Save.FileName := Save.FileName + '.txt';
      SaveDBGridEhToExportFile(TDBGridEhExportAsText,dbgGrid1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 2 then
    begin
      Save.FileName := Save.FileName + '.csv';
      SaveDBGridEhToExportFile(TDBGridEhExportAsCSV,dbgGrid1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 3 then
    begin
      Save.FileName := Save.FileName + '.xls';
      SaveDBGridEhToExportFile(TDBGridEhExportAsXLS,dbgGrid1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 4 then
    begin
      Save.FileName := Save.FileName + '.rtf';
      SaveDBGridEhToExportFile(TDBGridEhExportAsRTF,dbgGrid1,Save.FileName,true);
    end
    Else If Save.FilterIndex = 5 then
    begin
      Save.FileName := Save.FileName + '.htm';
      SaveDBGridEhToExportFile(TDBGridEhExportAsHTML,dbgGrid1,Save.FileName,true);
    end;

    Save.FileName := 'Arquivo';
  end;
end;

procedure TfVisaoMovimento.sbIOtensClick(Sender: TObject);
begin
  pnlLateral.Visible := not pnlLateral.Visible;
  sp.Visible := not sp.Visible;
  sbAlterarItens.Visible := not sbAlterarItens.Visible;

  if pnlLateral.Visible then
  begin
    qVisaoItens.Close;
    qVisaoItens.Params[0].Value := qVisaoMovimentoIDMOVORIGEM.Value;
    qVisaoItens.Params[1].Value := qVisaoMovimentoCODCOLIGADA.Value;
    qVisaoItens.Params[2].Value := qVisaoMovimentoIDMOV.Value;
    qVisaoItens.Open;
  end
  else
     qVisaoItens.Close;
end;

procedure TfVisaoMovimento.sbAlterarItensClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgItens;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoMovimento.sbFaturarClick(Sender: TObject);
var idmovorigem, idmovdestino, IDPRD, IDNAT, i : integer;
    Motivo, CODTMVVENDATERCEIRO, CODTMVCLASSE, CODTMVESTOQUE, CODTMVPRINCIPAL, CODTMVFRETE, CODTMVCOMPRAS, CODTMVREMESSA, codTmvVOrdem, CODTMVREMESSAVO,
    SERIECLASSE, SERIEESTOQUE, SERIEPRINCIPAL, SERIEFRETE, SERIECOMPRAS, SERIEREMESSA, serieVendaOrdem, SERIEREMESSAvo: string;
    qSelItem, qUpdate, qConsulta, qryCliente, qryUpdateIb: TQuery;
    qqtordem, qqtpesada: Real;

    procedure verificadesdobra( ident: integer );
    var nseq, idmovdes: integer;
        vlTotalItem : Real;
    begin
      qConsulta := TQuery.Create(nil);
      qConsulta.DatabaseName := DM.CRM.DatabaseName;

      qSelItem := TQuery.Create(nil);
      qSelItem.DatabaseName := DM.CRM.DatabaseName;

      qUpdate := TQuery.Create(nil);
      qUpdate.DatabaseName := DM.CRM.DatabaseName;

      qConsulta.Close;
      qConsulta.SQL.Clear;
      qConsulta.SQL.Add(DM.RetornaSQLAtualizacaoSaldo(fMain.Empresa, ident));
      qConsulta.Open;

      if DM.qMovimentoCARREGATTRA.AsInteger = 1 then
        CodTra := qVisaoMovimentoCODTRA.AsString
      else
        CodTra := 'NULL';

      if not qConsulta.IsEmpty then
      begin
        Application.MessageBox( PChar( 'Aviso: O Pedido n.º ' + qVisaoMovimentoIDMOV.AsString + ' não foi totalmente atendido e será desdobrado. ' ), 'CRMi', MB_OK or MB_ICONINFORMATION );

        idmovdes := valorAutomatico( 'IDMOVVENDA', 'C' );

        InsertMov( 'CRMMOVIMENTO','CODCOLIGADA;IDMOV;CODFILIAL;CODCFO;STATUS;DATAEMISSAO;DATASAIDA;NORDEM;CODCPG;VALORBRUTO;VALORTOTALIPI;QUANTIDADETOTAL;' +
                                  'VALORLIQUIDO;OBSERVACAO;VALORDESC;PESOLIQUIDO;PESOBRUTO;DATAMOVIMENTO;FRETECIFOUFOB;VALORFRETE;CODTRA;CODCOLCFO;CODUSUARIO;' +
                                  'DATAENTREGA;USUARIOCRIACAO;DATACRIACAO;USUARIOALTERACAO;DATAALTERACAO;HISTORICOLONGO;VALOREXTRA2;' +
                                  'TIPOMOVIMENTO;IDMOVDESDOBRA;IDNAT;IDTIPONF;VALORFRETE2;VALORFRETEFOB;NUMPROCESSO;CULTURA;IDMOVORIGEM;CARREGATTRA;DATAVENCIMENTO;IDPEDIDO;NOTAMAE;NFNFREF;' +
                                  'DATAVALIDADE;NFNFREFDATA;IDMOVVINCULADO;FLAGOPERACAOTERCEIRO;OBSERVACAOPRODUTO;MENSAGEMPESAGEM;MENSAGEMNOTA;CODUND;NUMEROCONSULTASERASA',
                                  VarArrayOf( [ fMain.Empresa, idmovdes, qVisaoMovimentoCODFILIAL.AsInteger, qVisaoMovimentoCODCFO.AsString,
                                                fMain.statusMov, FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATAEMISSAO.AsDateTime ), FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATASAIDA.AsDateTime ),
                                                qVisaoMovimentoNORDEM.AsString, qVisaoMovimentoCODCPG.AsString, DECIMAL( qConsulta.FieldByName( 'TOTALBRUTO' ).AsFloat ),
                                                DECIMAL( 0 ),  DECIMAL( qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ), DECIMAL( qConsulta.FieldByName( 'TOTALBRUTO' ).AsFloat ),
                                                qVisaoMovimentoOBSERVACAO.AsString, DECIMAL( 0 ), DECIMAL( qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ),
                                                DECIMAL( qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ), FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATAMOVIMENTO.AsDateTime ),
                                                qVisaoMovimentoFRETECIFOUFOB.AsInteger, DECIMAL( qVisaoMovimentoVALORFRETE.AsFloat ),
                                                CodTra, qVisaoMovimentoCODCOLCFO.AsInteger, qVisaoMovimentoCODUSUARIO.AsString,
                                                FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATAENTREGA.AsDateTime ), qVisaoMovimentoUSUARIOCRIACAO.AsString,
                                                FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATACRIACAO.AsDateTime ), fMain.Usuario, FormatDateTime( 'MM/DD/YYYY HH:NN:SS' , Now ),
                                                RetornaHistoricoLongo(qVisaoMovimentoIDMOV.AsInteger), DECIMAL( qVisaoMovimentoVALOREXTRA2.AsFloat ), qVisaoMovimentoTIPOMOVIMENTO.AsInteger,
                                                ident, qVisaoMovimentoIDNAT.AsInteger, qVisaoMovimentoIDTIPONF.AsInteger, DECIMAL( qVisaoMovimentoVALORFRETE2.AsFloat ), DECIMAL( qVisaoMovimentoVALORFRETEFOB.AsFloat ),
                                                qVisaoMovimentoNUMPROCESSO.AsString, qVisaoMovimentoCULTURA.AsString, qVisaoMovimentoIDMOVORIGEM.AsInteger, qVisaoMovimentoCARREGATTRA.AsInteger,
                                                FormatDateTime( 'MM/DD/YYYY' , TRUNC( qVisaoMovimentoDATAVENCIMENTO.AsDateTime ) ), qVisaoMovimentoIDPEDIDO.AsInteger, qVisaoMovimentoNOTAMAE.AsInteger, qConsulta.FieldByName('NFNFREF').AsString,
                                                FormatDateTime( 'MM/DD/YYYY' , TRUNC( qVisaoMovimentoDATAVALIDADE.AsDateTime ) ), FormatDateTime( 'MM/DD/YYYY' , TRUNC( qConsulta.FieldByName('NFNFREFDATA').AsDateTime ) ), qVisaoMovimentoIDMOVVINCULADO.AsString,
                                                qVisaoMovimentoFLAGOPERACAOTERCEIRO.AsString, qVisaoMovimentoOBSERVACAOPRODUTO.AsString,
                                                qVisaoMovimentoMENSAGEMPESAGEM.AsString, qVisaoMovimentoMENSAGEMNOTA.AsString, qVisaoMovimentoCODUND.AsString, qVisaoMovimentoNUMEROCONSULTASERASA.AsString
                                  ] ) );


        qConsulta.First;

        nseq := 0;

        while not qConsulta.Eof do
        begin
          nseq := nseq + 1;

          DM.qAux3.Close;
          DM.qAux3.SQL.Clear;
          DM.qAux3.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          DM.qAux3.SQL.Add( ' AND IDMOV = ' + IntToStr( ident ) );
          IF qConsulta.FieldByName( 'IDPRD2' ).AsString = '' THEN
            DM.QAux3.SQL.Add( ' AND IDPRD = ' +  qConsulta.FieldByName( 'IDPRD' ).AsString )
          ELSE
            DM.QAux3.SQL.Add( ' AND IDPRD2 = ' + QuotedStr( qConsulta.FieldByName( 'IDPRD2' ).AsString ) );
          DM.qAux3.Open;

          InsertMov( 'CRMITMMOVIMENTO', 'CODCOLIGADA;IDMOV;NSEQITMMOV;IDPRD;QUANTIDADE;PRECOUNITARIO;VALORTOTALUNITARIO;VALORDESC;CODTB3FAT;'+
                                        'CODUND;QUANTIDADEARECEBER;VALORTOTALITEM;MOEDA;BASECALCULOIPI;ALIQUOTA;VALORIPI;HISTORICO;'+
                                        'CLASSEPRODUTO;CODINDICE;VROP1;VROP2;VROP3;IDPRD2;IDNAT;SERIE;CODFILIAL;VLTABELA;VLFRETE',
                                        VarArrayOf( [ DM.qAux3.FieldByName( 'CODCOLIGADA' ).AsInteger, idmovdes, nseq, DM.qAux3.FieldByName( 'IDPRD' ).AsInteger,
                                                      DECIMAL( ( qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ) ), DECIMAL( DM.qAux3.FieldByName( 'PRECOUNITARIO' ).AsFloat ),
                                                      DECIMAL( DM.qAux3.FieldByName( 'VALORTOTALUNITARIO' ).AsFloat ), DECIMAL( DM.qAux3.FieldByName( 'VALORDESC' ).AsFloat ),
                                                      DM.qAux3.FieldByName( 'CODTB3FAT' ).AsString, DM.qAux3.FieldByName( 'CODUND' ).AsString, 0,
                                                      DECIMAL( DM.qAux3.FieldByName( 'PRECOUNITARIO' ).AsFloat*qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ),
                                                      DM.qAux3.FieldByName( 'MOEDA' ).AsString, DECIMAL( DM.qAux3.FieldByName( 'PRECOUNITARIO' ).AsFloat*qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ),
                                                      DECIMAL( DM.qAux3.FieldByName( 'ALIQUOTA' ).AsFloat ),
                                                      DECIMAL( ( DM.qAux3.FieldByName( 'PRECOUNITARIO' ).AsFloat*qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ) * ( DM.qAux3.FieldByName( 'ALIQUOTA' ).AsFloat /100 ) ),
                                                      DM.qAux3.FieldByName( 'HISTORICO' ).AsString, DM.qAux3.FieldByName( 'CLASSEPRODUTO' ).AsString, DM.qAux3.FieldByName( 'CODINDICE' ).AsString,
                                                      DECIMAL( DM.qAux3.FieldByName( 'VROP1' ).AsFloat ), DECIMAL( DM.qAux3.FieldByName( 'VROP2' ).AsFloat ), DECIMAL( DM.qAux3.FieldByName( 'VROP3' ).AsFloat ),
                                                      DM.qAux3.FieldByName( 'IDPRD2' ).AsString, DM.qAux3.FieldByName( 'IDNAT' ).AsInteger, DM.qAux3.FieldByName( 'SERIE' ).AsString,
                                                      DM.qAux3.FieldByName( 'CODFILIAL' ).AsString, DECIMAL( DM.qAux3.FieldByName( 'VLTABELA' ).AsFloat ), DECIMAL( DM.qAux3.FieldByName( 'VLFRETE' ).AsFloat )
                                        ] ) );

          qConsulta.Next;
        end;
      end;
      qSelItem.close;
      qSelItem.SQL.Clear;
      qSelItem.SQL.Add( ' SELECT SUM(PRECOUNITARIO*QUANTIDADE) TOT FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
      qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmovdes) );
      qSelItem.Open;

      vlTotalItem := qSelItem.FieldByName('TOT').AsFloat;

      qSelItem.close;
      qSelItem.SQL.Clear;
      qSelItem.SQL.Add( ' UPDATE CRMMOVIMENTO SET VALORBRUTO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
      qSelItem.SQL.Add( ' , VALORLIQUIDO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
      qSelItem.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
      qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmovdes) );
      qSelItem.ExecSQL;

      qUpdate.Close;
      qUpdate.SQL.Clear;
      qUpdate.SQL.Add( ' UPDATE CRMMOVIMENTO SET VALORBRUTO = ROUND ( VALORBRUTO, 2)'  );
      qUpdate.SQL.Add( ' , VALORLIQUIDO = ROUND ( VALORLIQUIDO, 2)'  );
      qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmovdes));
      qUpdate.ExecSQL;

      geraImposto( idmovdes );

      try
        if qVisaoMovimentoFLAGOPERACAOTERCEIRO.AsString = 'S' then
        begin
          qUpdate.Close;
          qUpdate.SQL.Clear;
          qUpdate.SQL.Add( ' UPDATE CRMMOVIMENTO SET FLAGOPERACAOTERCEIRO = ''S'', IDMOVVINCULADO = ' + IntToStr(qVisaoMovimentoIDMOVVINCULADO.AsInteger) );
          qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmovdes));
          qUpdate.ExecSQL;
        end;
      except
      end;

      qSelItem.Close;
      qSelItem.Free;

      qUpdate.Close;
      qUpdate.Free;
    end;
begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  CODTMVVENDATERCEIRO := Trim(DM.qParTotal.FieldByName('CODTMVSIMPLESREMESSAVOTERC').AsString);

  IF CODTMVVENDATERCEIRO = '' THEN
  BEGIN
    Application.MessageBox( 'Aviso: Tipo de Movimento de Venda de Terceiro não parametrizado!', 'CRMi', MB_OK or MB_ICONWARNING );
    Exit;
  END;

  if PedidoVencido(qVisaoMovimentoIDMOV.AsInteger) then
  begin
    Application.MessageBox('Atenção, Movimento já vencido!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  acertaParcela( qVisaoMovimentoIDMOV.AsInteger, fMain.Empresa );

  with DM do
  begin
    QAux2.Close;
    QAux2.SQL.Clear;
    QAux2.SQL.Add( ' SELECT * FROM FCFO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    QAux2.SQL.Add( ' AND CODCFO = ' + QuotedStr( qVisaoMovimentoCODCFO.AsString) );
    QAux2.Open;

    if QAux2.FieldByName('CFOIMOB').AsInteger = 1 then
    begin
      Application.MessageBox('Atenção, cliente deste movimento encontra-se bloqueado!' + #13 +
                             'Favor entrar em contato com o administrativo.', 'CRMi', MB_ICONWARNING);
      Abort;
    end;
  end;

  fMain.statusMov := qVisaoMovimentoSTATUS.AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( 'SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );
  DM.QAUX.SQL.Add( ' AND STATUS IN( ''P'',''O'' ) ' );
  DM.QAux.Open;

  IF DM.QAux.IsEmpty THEN
  BEGIN
    Application.MessageBox( 'Aviso: Movimento ainda não Aprovado!', 'CRMi', MB_OK or MB_ICONWARNING );
    Exit;
  END;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLPRINCIPAL );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Principal não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVPRINCIPAL := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIEPRINCIPAL  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLESTOQUE );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Estoque não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVESTOQUE := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIEESTOQUE  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLCLASSE );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Classe não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVCLASSE := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIECLASSE  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLFRETE );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Frete não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVFRETE := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIEFRETE  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLREMESSA );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Remessa não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVREMESSA := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIEREMESSA  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLCOMPRAS );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Compras não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVCOMPRAS := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIECOMPRAS  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( sqlVendaOrdem );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Venda Ordem não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  codTmvVOrdem := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  serieVendaOrdem  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( sqlRemessaVO );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Remessa de Venda Ordem não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVREMESSAVO := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIEREMESSAvo  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  if ( ( qVisaoMovimentoSTATUS.Value <> 'P' ) and ( qVisaoMovimentoSTATUS.Value <> 'O' ) ) then
  begin
       Application.MessageBox(' Aviso: Status Diferente de Pendente !', 'CRMi', MB_ICONWARNING or MB_OK);
       exit;
  end;

  if qVisaoMovimentoDATASAIDA.Value < qVisaoMovimentoDATAEMISSAO.Value then
  begin
      Application.MessageBox( 'Aviso: Data de Emissão Maior que a Data de Saída !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
      exit;
  end;

//  if ( qVisaoMovimentoIDMOVGERADO.Value > 0 ) and ( qVisaoMovimentoSTATUS.Value <> 'O' ) then
//  begin
//       Application.MessageBox(' Aviso: Movimento Já Integrado no RM Nucleus !', 'CRMi', MB_ICONWARNING or MB_OK);
//       exit;
//  end;

  if qVisaoMovimentoCODCFO.Value = '' then
  begin
       Application.MessageBox(' Aviso: Cliente em Branco !', 'CRMi', MB_ICONWARNING or MB_OK);
       exit;
  end;

  if Trim(qVisaoMovimentoIDNAT.AsString) = '' then
  begin
       Application.MessageBox(' Aviso: Natureza da Operação em Branco !', 'CRMi', MB_ICONWARNING or MB_OK);
       exit;
  end;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
  DM.QAux.SQL.Add( ' AND PRECOUNITARIO = 0 ' );
  DM.QAux.Open;

  IF not DM.QAux.IsEmpty then
  begin
    Application.MessageBox(' Aviso: Existe(m) Produto(s) com Preço Unitário igual a 0 !', 'CRMi', MB_ICONWARNING or MB_OK);
    exit;
  end;

  if ( fMain.TipoMov = '1' ) or ( fMain.TipoMov = '2' ) then
  begin
    IF ( qVisaoMovimentoNOTAMAE.AsInteger = 0 ) and ( qVisaoMovimentoSTATUS.Value <> 'O'  ) THEN
    BEGIN
      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' SELECT SUM( PESOLIQUIDOTOTAL ) TOTAL FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );
      DM.QAux.Open;

      IF DM.QAux.FieldByName( 'TOTAL' ).AsFloat <= 0 THEN
      BEGIN
        Application.MessageBox( ' Aviso: Produtos não pesados! ', 'CRMi', MB_OK or MB_ICONEXCLAMATION );
        Exit;
      END;

      CODTRA := verificaTransportadora;

      DM.qAux3.Close;
      DM.qAux3.SQL.Clear;
      DM.QAux3.SQL.Add( ' SELECT * FROM CRMCLIENTEDEPARA WHERE CODCFODE = ' + QuotedStr( qVisaoMovimentoCODCFO.AsString  ) );
      DM.QAux3.SQL.Add( ' AND CODCOLCFODE = ' + IntToStr( qVisaoMovimentoCODCOLCFO.AsInteger ) );
      DM.qAux3.Open;

      IF NOT DM.QAux3.IsEmpty THEN
      BEGIN
        CODCFO := DM.qAux3.FIELDBYNAME( 'CODCFOPARA' ).AsString;
        CODCOLCFO := DM.qAux3.FIELDBYNAME( 'CODCOLCFOPARA' ).AsInteger;
      END
      ELSE
      BEGIN
        CODCFO := qVisaoMovimentoCODCFO.AsString;
        CODCOLCFO := qVisaoMovimentoCODCOLCFO.AsInteger;
      END;

      if ( DM.qAux3.IsEmpty ) then
      begin
         InsereMovimento( SERIEPRINCIPAL, CODTMVPRINCIPAL, 1 );   {VENDA}

         idmovorigem := idmov;

      end;

      InsereMovimento( SERIEESTOQUE, CODTMVESTOQUE, 3 );  { VENDA }

      if DM.qAux3.IsEmpty then
        idmovdestino := idmov;

      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
      DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
      DM.QAux.SQL.Add( ' AND VROP2 > 0 ' );
      DM.QAux.Open;

      if DM.qAux3.IsEmpty then
      begin
        if NOT DM.QAux.IsEmpty THEN
        BEGIN
          InsereMovimento( SERIECLASSE, CODTMVCLASSE, 2 );

          idmovdestino := idmov;

        end;

      END;

      DM.QAux.close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET IDMOVGERADO = ' + IntToStr(idmovorigem));
      DM.QAux.SQL.Add( ' , STATUS = ''F'''   );
      DM.QAux.SQL.Add( ' , BLOQUEIO = ''N'''   );
      DM.QAux.SQL.Add( ' , CODUSUARIOAPROVACAO = ' + QuotedStr(fMain.Usuario) );
      DM.QAux.SQL.Add( ' , DATAAPROVACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:MM:SS', now)) );
      DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
      DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
      DM.QAux.ExecSQL;

      verificadesdobra( qVisaoMovimentoIDMOV.AsInteger  );

    end
    else
    begin
      CODTRA := verificaTransportadora;

      CODCFO := qVisaoMovimentoCODCFO.AsString;
      CODCOLCFO := qVisaoMovimentoCODCOLCFO.AsInteger;

      if qVisaoMovimentoSTATUS.Value = 'O' then
      BEGIN
        DM.QAux.close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT ISNULL( SUM( PESOLIQUIDOTOTAL ),0) TOT ' );
        DM.QAux.SQL.Add( ' FROM CRMITMMOVIMENTO ' );
        DM.QAux.SQL.Add( ' WHERE IDMOV IN ( ' );
        DM.QAux.SQL.Add( ' SELECT IDMOVDESTINO FROM CRMRELAC WHERE IDMOVORIGEM = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
        DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.Open;

        qqtpesada := DM.QAux.FieldByName( 'TOT' ).AsFloat;

        DM.QAux.close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT ISNULL( SUM( QUANTIDADE ),0) TOT, ISNULL( SUM( PESOLIQUIDOTOTAL ),0) TOTP ' );
        DM.QAux.SQL.Add( ' FROM CRMITMMOVIMENTO ' );
        DM.QAux.SQL.Add( ' WHERE IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
        DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.Open;

        qqtordem:= DM.QAux.FieldByName( 'TOT' ).AsFloat + DM.QAux.FieldByName( 'TOTP' ).AsFloat;

        IF qqtordem < qqtpesada THEN
        BEGIN
          Application.MessageBox( 'Aviso: A quantidade pesado está excendendo ao pedido! Verifique.', 'CRMi', MB_OK OR MB_ICONHAND );
          Exit;
        END;

        for i := 0 to 10 do
        begin
          VetorInformacoesVO[i, 0] := '';
          VetorInformacoesVO[i, 1] := '';
          VetorInformacoesVO[i, 2] := '';
        end;

        IndiceEmissaoVO := 0;

        if (qVisaoMovimentoFLAGOPERACAOTERCEIRO.AsString = 'S') then
        begin
          InsereTMOVRELAC := True;
          InsereMovimento( SERIEREMESSAvo, CODTMVVENDATERCEIRO, 1 );
          InsereTMOVRELAC := False;

           if (qVisaoMovimentoFLAGOPERACAOTERCEIRO.AsString = 'S') and (DM.qParTotal.FieldByName('CODTMVSIMPLESREMESSAVO').AsString = CODTMVREMESSAVO) then
           begin
             qVisaoMovimentoVO.Close;
             qVisaoMovimentoVO.Params[0].AsInteger := qVisaoMovimentoCODCOLIGADA.AsInteger;
             qVisaoMovimentoVO.Params[1].AsInteger := qVisaoMovimentoIDMOVVINCULADO.AsInteger;
             qVisaoMovimentoVO.Open;

             CODCFO := qVisaoMovimentoVO.FieldByName('CODCFO').AsString;
             CODCOLCFO := qVisaoMovimentoVO.FieldByName('CODCOLCFO').AsInteger;

             EntregaTerceiro := True;
             InsereMovimento( SERIEREMESSAvo, CODTMVREMESSAVO, 1, qVisaoMovimentoVO );
             EntregaTerceiro := False;
           end
           else
             InsereMovimento( SERIEREMESSAvo, CODTMVREMESSAVO, 1 );
        end
        else
          InsereMovimento( SERIEREMESSAvo, CODTMVREMESSAVO, 1 );


        InsereMovimento( SERIEESTOQUE, CODTMVESTOQUE, 3 );

        DM.QAux.close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET IDMOVGERADO = ' + IntToStr(idmovorigem));
        DM.QAux.SQL.Add( ' , STATUS = ''F'''   );
        DM.QAux.SQL.Add( ' , BLOQUEIO = ''N'''   );
        DM.QAux.SQL.Add( ' , CODUSUARIOAPROVACAO = ' + QuotedStr(fMain.Usuario) );
        DM.QAux.SQL.Add( ' , DATAAPROVACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:MM:SS', now)) );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
        DM.QAux.ExecSQL;

        verificadesdobra( qVisaoMovimentoIDMOV.AsInteger  );
        DM.VerificaSaldoPedidoOriginal( qVisaoMovimentoIDMOVVINCULADO.AsInteger  );
      END
      else
      if (dm.qMovimentoIDTIPONF.AsInteger = 3) or (dm.qMovimentoIDTIPONF.AsInteger = 4) then
      begin
        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT SUM( QUANTIDADE ) TOTAL FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );
        DM.QAux.Open;

        IF DM.QAux.FieldByName( 'TOTAL' ).AsFloat <= 0 THEN
        BEGIN
          Application.MessageBox( ' Aviso: Produtos sem quantidade! ', 'CRMi', MB_OK or MB_ICONEXCLAMATION );
          Exit;
        END;

        CODCFO := qVisaoMovimentoCODCFO.AsString;
        CODCOLCFO := qVisaoMovimentoCODCOLCFO.AsInteger;

//        InsereMovimento( SERIEREMESSA, CODTMVREMESSA, 5 );  {TRANSFERENCIA, SIMPLES REMESSA}
        InsereMovimento( SERIEREMESSA, CODTMVREMESSA, 1 );  {TRANSFERENCIA, SIMPLES REMESSA}

        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
        DM.QAux.SQL.Add( ' AND VROP2 > 0 ' );
        DM.QAux.Open;

        if DM.qAux3.IsEmpty then
        begin
          if NOT DM.QAux.IsEmpty THEN
          BEGIN
            InsereMovimento( SERIECLASSE, CODTMVCLASSE, 2 );

            idmovdestino := idmov;

          end;
        END;

        DM.QAux.close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET IDMOVGERADO = ' + IntToStr(idmovorigem));
        DM.QAux.SQL.Add( ' , STATUS = ''F'''   );
        DM.QAux.SQL.Add( ' , BLOQUEIO = ''N'''   );
        DM.QAux.SQL.Add( ' , CODUSUARIOAPROVACAO = ' + QuotedStr(fMain.Usuario) );
        DM.QAux.SQL.Add( ' , DATAAPROVACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:MM:SS', now)) );
        DM.QAux.SQL.Add( ' , IDTIPONF = ' + dm.qMovimentoIDTIPONF.AsString );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
        DM.QAux.ExecSQL;

        verificadesdobra( qVisaoMovimentoIDMOV.AsInteger  );
      end
      else
//      if ( Application.MessageBox( ' Aviso: Deseja gerar uma nota de Remessa Total do Pedido? ', 'CRMi', MB_YESNO or MB_ICONQUESTION ) = mrNo ) then
      begin
        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT SUM( QUANTIDADE ) TOTAL FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );
        DM.QAux.Open;

        IF DM.QAux.FieldByName( 'TOTAL' ).AsFloat <= 0 THEN
        BEGIN
          Application.MessageBox( ' Aviso: Produtos sem quantidade! ', 'CRMi', MB_OK or MB_ICONEXCLAMATION );
          Exit;
        END;

        CODCFO := qVisaoMovimentoCODCFO.AsString;
        CODCOLCFO := qVisaoMovimentoCODCOLCFO.AsInteger;

        InsereMovimento( serieVendaOrdem, codTmvVOrdem, 5 );   {VENDA ORDEM}

        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
        DM.QAux.SQL.Add( ' AND VROP2 > 0 ' );
        DM.QAux.Open;

        qryCliente := TQuery.Create(nil);
        qryCliente.DatabaseName := DM.CRM.DatabaseName;
        qryCliente.SQL.Clear;
        qryCliente.SQL.Add( ' SELECT * FROM FCFO WHERE CODCFO = ' + QuotedStr( qVisaoMovimentoCODCFO.AsString ) );
        qryCliente.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( qVisaoMovimentoCODCOLCFO.AsInteger ) );
        qryCliente.Open;

        DM.QAux.close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT IDPRD FROM CRMITMMOVIMENTO ' );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
        DM.QAux.Open;

        idprd := DM.QAux.FieldByName( 'IDPRD' ).AsInteger;
        
        DM.QAux.Close;
        DM.QAux.SQL.Clear;

        if qVisaoMovimentoFLAGOPERACAOTERCEIRO.AsString = 'S' then
          DM.QAux.SQL.Add( ' SELECT CR.IDNATALTERNATIVO IDNAT ' )
        else
          DM.QAux.SQL.Add( ' SELECT DN.IDNAT ' );

        DM.QAux.SQL.Add( ' FROM DNATUREZA DN, CRMCFOCFOP CR ' );
        DM.QAux.SQL.Add( ' WHERE DN.CODCOLIGADA = CR.CODCOLIGADA ' );
        DM.QAux.SQL.Add( ' AND DN.IDNAT = CR.IDNAT ' );
        DM.QAux.SQL.Add( ' AND CR.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.SQL.Add( ' AND ( CR.IDPRD = ' + IntToStr( idprd ) + ' OR CR.IDPRD IS NULL OR CR.IDPRD = 0 ) ' );
        DM.QAux.SQL.Add( ' AND ( CR.CODTCF = ' + QuotedStr( qryCliente.FieldByName( 'CODTCF' ).AsString ) + ' OR CR.CODTCF IS NULL ) ' );
        DM.QAux.SQL.Add( ' AND ( CR.IDREGIAO IN ( SELECT IDREGIAO FROM DETDREGIAO WHERE CODCOLIGADA = CR.CODCOLIGADA ' );
        DM.QAux.SQL.Add( ' AND CODETD = ' + QuotedStr( qryCliente.FieldByName( 'CODETD' ).AsString ) + ' ) OR ' );
        DM.QAux.SQL.Add( ' CODETDREGIAO = ' + QuotedStr( qryCliente.FieldByName( 'CODETD' ).AsString )+ ' ) ' );
        DM.QAux.SQL.Add( ' AND CR.IDTIPONF = 3 ' );
        DM.QAux.Open;

        qryCliente.Close;
        qryCliente.Free;

        IDNAT := DM.QAux.FieldByName( 'IDNAT' ).AsInteger;

        if IDNAT = 0 then
        begin
          Application.MessageBox(PChar('Atenção, movimento de venda ordem para terceiro.' + #13 +
                                       'Favor parametrizar a Natureza de Operação alternativa!'), 'CRMi', MB_ICONWARNING);
          Abort;
        end;

        if DM.qAux3.IsEmpty then
        begin
          if NOT DM.QAux.IsEmpty THEN
          BEGIN
            InsereMovimento( SERIECLASSE, CODTMVCLASSE, 2 );

            idmovdestino := idmov;

          end;
        END;

        if (dm.qMovimentoIDTIPONF.AsInteger = 2) and (DM.IntegraDelphi) then
        begin
          { Verifico se é Produto que vai para a Embracal (Calcário) }
          DM.QAux.Close;
          DM.QAux.SQL.Clear;
          DM.QAux.SQL.Add( '  SELECT B.CODIGOPRD ' +
                           '  FROM CRMITMMOVIMENTO A, TPRODUTO B ' +
                           ' WHERE A.CODCOLIGADA = B.CODCOLPRD ' +
                           '  AND A.IDPRD = B.IDPRD ' +
                           '   AND B.CODIGOPRD IN (''01.00001'') ' +
                           '   AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                           '   AND A.IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
          DM.QAux.Open;

          if not DM.QAux.IsEmpty then
          begin
            DM.QAux.close;
            DM.QAux.SQL.Clear;
            DM.QAux.SQL.Add( ' SELECT NUMPROCESSO FROM CRMMOVIMENTO ');
            DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
            DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
            DM.QAux.Open;


            if dmEmbracal <> Nil then
            begin
              qryUpdateIb := TQuery.Create(nil);
              qryUpdateIb.DatabaseName := dmEmbracal.dbIB.DatabaseName;

              qryUpdateIb.Close;
              qryUpdateIb.SQL.Clear;

              if qVisaoMovimentoFLAGOPERACAOTERCEIRO.AsString = 'S' then
                qryUpdateIb.SQL.Add(' UPDATE PEDIDO SET PEDCENTSTATUS = 2 WHERE PEDNUMFORM = ' + DM.QAux.FieldByName('NUMPROCESSO').AsString)
              else
                qryUpdateIb.SQL.Add(' UPDATE PEDIDO SET PEDCENTSTATUS = 2 WHERE PEDNUMFORM = ' + DM.QAux.FieldByName('NUMPROCESSO').AsString);

              qryUpdateIb.ExecSQL;

              qryUpdateIb.Free;
            end;
          end;
        end;

        DM.QAux.close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET IDMOVGERADO = ' + IntToStr(idmovorigem));
        DM.QAux.SQL.Add( ' , STATUS = ''O'''   );
        DM.QAux.SQL.Add( ' , BLOQUEIO = ''N'''   );
        DM.QAux.SQL.Add( ' , CODUSUARIOAPROVACAO = ' + QuotedStr(fMain.Usuario) );
        DM.QAux.SQL.Add( ' , DATAAPROVACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:MM:SS', now)) );
        DM.QAux.SQL.Add( ' , IDTIPONF = 3 '  );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
        DM.QAux.ExecSQL;

        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET IDNAT = ' + IntToStr( IDNAT ) );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );
        DM.QAux.ExecSQL;

        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' UPDATE CRMITMMOVIMENTO SET IDNAT = ' + IntToStr( IDNAT ) );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );
        DM.QAux.ExecSQL;
      end;
    END;

    Application.MessageBox('Aviso: Gerado com Sucesso !', 'CRMi', MB_ICONASTERISK or MB_OK);

    sbAtualizarClick( sender );
  end    //Integra Compras
  else
  begin
    InsereMovimento( SERIECOMPRAS, CODTMVCOMPRAS, 3 );

    Application.MessageBox('Aviso: Aprovação Gerada com Sucesso !', 'CRMi', MB_ICONASTERISK or MB_OK);

    sbAtualizarClick( sender );
  end;
end;

function TfVisaoMovimento.verificaTransportadora : String;
begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' SELECT ISNULL( CODTRA , ''0'' ) CODTRA FROM CRMTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODTRANSPORTADORA = '  + QuotedStr(qVisaoMovimentoCODTRA.Value) );
    DM.QAux.Open;



    if CODTRA = '0' then
    begin
      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' SELECT ISNULL( MAX( CODTRA ), 0 ) + 1 ULTIMO FROM TTRA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      DM.QAux.Open;

      DM.QAux2.Close;
      DM.QAux2.SQL.Clear;
      DM.QAux2.SQL.Add( ' SELECT * FROM CRMTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      DM.QAux2.SQL.Add( ' AND CODTRANSPORTADORA = '  + QuotedStr(qVisaoMovimentoCODTRA.Value) );
      DM.QAux2.Open;

      InsertMov( 'TTRA', 'CODCOLIGADA;CODTRA;NOME;RUA;NUMERO;BAIRRO;CIDADE;CODETD;CEP;CGC;INSCRESTADUAL;NOMEFANTASIA;PAIS;INATIVO' ,
                         VarArrayOf( [ fMain.Empresa, ZerosEsq( IntToStr( DM.QAux.FieldByName( 'ULTIMO' ).AsInteger ),5 ),
                         DM.QAux2.FieldByName( 'NOME' ).AsString, DM.QAux2.FieldByName( 'RUA' ).AsString, DM.QAux2.FieldByName( 'NUMERO' ).AsString,
                         DM.QAux2.FieldByName( 'BAIRRO' ).AsString, DM.QAux2.FieldByName( 'CIDADE' ).AsString, DM.QAux2.FieldByName( 'CODETD' ).AsString,
                         DM.QAux2.FieldByName( 'CEP' ).AsString, DM.QAux2.FieldByName( 'CNPJ' ).AsString, DM.QAux2.FieldByName( 'INSCRESTADUAL' ).AsString,
                         DM.QAux2.FieldByName( 'NOME' ).AsString, 'BRASIL', 0
                         ] ) );


      DM.QAux2.Close;
      DM.QAux2.SQL.Clear;
      DM.QAux2.SQL.Add( ' UPDATE CRMTRANSPORTADORA SET CODTRA = ' + QuotedStr( ZerosEsq( IntToStr( DM.QAux.FieldByName( 'ULTIMO' ).AsInteger ),5 ) ) );
      DM.QAux2.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      DM.QAux2.SQL.Add( ' AND CODTRANSPORTADORA = '  + QuotedStr(qVisaoMovimentoCODTRA.Value) );
      DM.QAux2.ExecSQL;
    END;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' SELECT CODTRA FROM CRMTRANSPORTADORA WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODTRANSPORTADORA = '  + QuotedStr(qVisaoMovimentoCODTRA.Value) );
    DM.QAux.Open;

    Result:=  DM.QAux.FieldByName( 'CODTRA' ).AsString;
end;


procedure TfVisaoMovimento.InsereMovimento( serie, tipoMovimento: string; tipoIntegracao: Integer; Query: TQuery = Nil );
var qUpdate, qSelItem, qSelItem2, qSelTTMV: TQuery;
    contador, idprd, indiceAuxVO : integer;
    nummov, nummovVO, CODTMVPRINCIPAL, CODTMVCLASSE, SERIECLASSE, SERIEPRINCIPAL, sqlPlaca, SERIECONSIDERADA,
    CODTMVREMESSA, SERIEREMESSA, especie, ESTADO, codtmvvendaOrdem, serieVendaOrdem, codtmvremessavo, serieremessavo, varCODTB1FLX, HistoricoLongo, NovoHistoricoLongo : string;
    valorUn, valorcl, vlTotalItem, valorttrb, PESO, pesobruto, pesoloquido, pesoAux, pesoIntegrado, QuantidadeTotal : Real;
    VALORTOTAL : BOOLEAN;
    flagValor : boolean;
    IdVeiculo, Placa, statusmov, varCST, varCODTMVESTOQUE, varCODTMVCLASSE, varCODUND, CODCFOVO : String;
    Aux : String;
    DataEmissao, DataEmissaoVO : TDate;

    function VerificaObservacaoConversao(Quantidade: Real; Unidade: String; IdProduto: Integer; Observacao: String): String;
    var QueryAuxiliar: TQuery;
    begin
      if UpperCase(Unidade) = 'M3' then
      begin
        QueryAuxiliar := TQuery.Create( nil );
        QueryAuxiliar.DataBaseName := DM.CRM.DatabaseName;

        QueryAuxiliar.Close;
        QueryAuxiliar.SQL.Add('SELECT FATORM3 FROM TPRDCOMPL WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDPRD = ' + IntToStr(IdProduto));
        QueryAuxiliar.Open;

        Result := Observacao + #13 +
        '* TAXA DE CONVERSÃO TOTAL DA NF-e DE ' + FormatFloat('###,###,##0.00', Quantidade) + ' TONELADAS = ' + FormatFloat('###,###,##0.00', Quantidade / QueryAuxiliar.FieldByName('FATORM3').AsFloat) + ' M³';

        QueryAuxiliar.Free;
      end
      else
        Result := Observacao;
    end;
begin
  if Query = Nil then
    Query := qVisaoMovimento;

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  fMain.NFouPed := 1;

  IF tipoIntegracao <> 90 THEN
  BEGIN
    sqlPlaca := ' SELECT DISTINCT REPLACE( B.PLACA, ''-'', '''' ) PLACA, B.CODETD, B.IDVEICULO, D.CODTRA ';
    sqlPlaca := sqlPlaca + ' FROM CRMPESAGEM A, CRMVEICULO B, CRMITMMOVIMENTO C, CRMTRANSPORTADORA D, CRMVEICULOTRANSPORTADORA E ';
    sqlPlaca := sqlPlaca + ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ';
    sqlPlaca := sqlPlaca + ' AND D.CODTRANSPORTADORA = E.CODTRANSPORTADORA AND E.IDVEICULO = B.IDVEICULO ';
    sqlPlaca := sqlPlaca + ' AND D.CODCOLIGADA = E.CODCOLIGADA AND E.CODCOLIGADA = B.CODCOLIGADA ';
//    sqlPlaca := sqlPlaca + ' AND D.IDVEICULO = E.IDVEICULO AND E.IDVEICULO = B.IDVEICULO '
    sqlPlaca := sqlPlaca + ' AND A.IDVEICULO = B.IDVEICULO ';
    sqlPlaca := sqlPlaca + ' AND A.IDPESAGEM = C.IDPESAGEM ';
    sqlPlaca := sqlPlaca + ' AND A.CODCOLIGADA = C.CODCOLIGADA ' ;
//    sqlPlaca := sqlPlaca + ' AND C.IDMOV = ' + IntToStr( Query.FieldByName('IDMOV').Value ) ;
    sqlPlaca := sqlPlaca + ' AND C.IDMOV = ' + IntToStr( qVisaoMovimento.FieldByName('IDMOV').AsInteger ) ;
  END
  ELSE
  BEGIN
    sqlPlaca := ' SELECT DISTINCT REPLACE( B.PLACA, ''-'', '''' ) PLACA, B.IDVEICULO, B.CODETD, D.CODTRA ';
    sqlPlaca := sqlPlaca + ' FROM CRMVEICULO B, CRMTRANSPORTADORA D, CRMVEICULOTRANSPORTADORA E ';
    sqlPlaca := sqlPlaca + ' WHERE B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) ;
    sqlPlaca := sqlPlaca + ' AND B.PLACA = ' + QuotedStr( PlacaInformada ) ;
    sqlPlaca := sqlPlaca + ' AND D.CODTRANSPORTADORA = E.CODTRANSPORTADORA AND E.IDVEICULO = B.IDVEICULO ';
    sqlPlaca := sqlPlaca + ' AND D.CODCOLIGADA = E.CODCOLIGADA AND E.CODCOLIGADA = B.CODCOLIGADA ';
  END;

  varCODTMVESTOQUE := '';
  varCODTMVCLASSE := '';

  dm.QAux.close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add( ' SELECT CODTMVESTOQUE, CODTMVCLASSE FROM CRMPARAMETROS WHERE CODCOLIGADA =  ' + IntToStr( fMain.Empresa ) );
  DM.QAux.Open;

  varCODTMVESTOQUE := DM.QAux.FieldByName('CODTMVESTOQUE').AsString;
  varCODTMVCLASSE := DM.QAux.FieldByName('CODTMVCLASSE').AsString;

  statusmov := 'N';

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( sqlPlaca );
  DM.QAux.Open;

  if not ( DM.QAux.IsEmpty ) then
  begin
    Placa := DM.QAux.FieldByName( 'PLACA' ).AsString;
    IdVeiculo := DM.QAux.FieldByName( 'IDVEICULO' ).AsString;
    ESTADO := DM.QAux.FieldByName( 'CODETD' ).AsString;
    CODTRA := DM.QAux.FieldByName( 'CODTRA' ).AsString;
  end
  else if not ( Query.FieldByName('IDTIPONF').Value = 2 ) then
  begin
    Application.MessageBox( 'Aviso: Placa não Cadastrada!', 'CRMi', MB_OK or MB_ICONHAND );
    Abort;
  end;

  flagValor := false;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLPRINCIPAL );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Principal não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVPRINCIPAL := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIEPRINCIPAL  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLCLASSE );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Principal não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVCLASSE := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIECLASSE  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( sqlVendaOrdem );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Principal não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  codtmvvendaOrdem := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  serieVendaOrdem  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLREMESSA );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Principal não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  CODTMVREMESSA := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  SERIEREMESSA  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( sqlRemessaVO );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Principal não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  codtmvremessavo := DM.QAux.FieldByName( 'CODTMV' ).AsString;
  serieremessavo  := DM.QAux.FieldByName( 'SERIE' ).AsString;

  pesoAux := 0;
  pesoIntegrado := 0;

  VALORTOTAL := FALSE;

  qUpdate := TQuery.Create( nil );
  qUpdate.DataBaseName := DM.CRM.DatabaseName;

  qSelItem := TQuery.Create( nil );
  qSelItem.DatabaseName := DM.CRM.DatabaseName;

  qSelItem2 := TQuery.Create( nil );
  qSelItem2.DatabaseName := DM.CRM.DatabaseName;

  qSelTTMV := TQuery.Create( nil );
  qSelTTMV.DatabaseName := DM.CRM.DatabaseName;

  contador := 0;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' UPDATE CRMITMMOVIMENTO SET INTEGRADO =  0 ' );
  DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( idmov ) );
//  DM.QAux.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qSelItem.FieldByName('NSEQITMMOV').AsInteger ) );
  DM.QAux.ExecSQL;

  WHILE NOT VALORTOTAL DO
  BEGIN
    qSelItem.Close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' SELECT TOP 1 * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimento.FieldByName('IDMOV').AsInteger) );
    qSelItem.Open;

    if (qSelItem.FieldByName('CODUND').AsString <> Query.FieldByName('CODUND').AsString) and (Trim(Query.FieldByName('CODUND').AsString) <> '') then
      varCODUND := Query.FieldByName('CODUND').AsString
    else
      varCODUND := qSelItem.FieldByName('CODUND').AsString;

    qSelItem2.Close;
    qSelItem2.SQL.Clear;
    qSelItem2.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem2.SQL.Add( ' AND IDMOV = ' + IntToStr(Query.FieldByName('IDMOV').AsInteger) );
    qSelItem2.Open;

    DM.QAux1.Close;
    DM.QAux1.SQL.Clear;
    DM.QAux1.SQL.Add( ' SELECT B.CODINDICE, ISNULL( B.COEFICIENTE, 0 ) COEFICIENTE, CAST( B.UNITARIO AS VARCHAR ) UNITARIO FROM CRMINDEX A, CRMITMINDEX B  ' );
    DM.QAux1.SQL.Add( ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' );
    DM.QAux1.SQL.Add( ' AND A.IDINDEX = B.IDINDEX ' );
    DM.QAux1.SQL.Add( ' and B.IDPRD2 + ''-'' + cast( B.UNITARIO as varchar ) = ' + QuotedStr( qSelItem.FieldByName('IDPRD2').AsString ) );
    DM.QAux1.SQL.Add( ' AND B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux1.SQL.Add( ' AND A.CODCFO = ' + QuotedStr( Query.FieldByName('CODCFO').AsString ) );
    DM.QAux1.SQL.Add( ' AND A.CODCOLCFO = ' + IntToStr( Query.FieldByName('CODCOLCFO').AsInteger ) );
    DM.QAux1.Open;

    IF ( qSelItem.FieldByName('VROP1').AsFloat = 0 ) AND ( fMain.TipoMov = '1' ) AND ( tipoIntegracao = 1 ) THEN
      Exit;

    IF ( qSelItem.FieldByName( 'SERIE' ).AsString <> '' )
    and ( ( CODTMVPRINCIPAL = tipoMovimento) or ( codtmvvendaOrdem = tipoMovimento )
    or ( CODTMVREMESSA = tipoMovimento ) or ( codtmvremessavo = tipoMovimento ) or (DM.qParTotal.FieldByName('CODTMVSIMPLESREMESSAVOTERC').AsString = tipoMovimento)) THEN
       SERIECONSIDERADA := qSelItem.FieldByName( 'SERIE' ).AsString
    ELSE
       SERIECONSIDERADA := serie;

    qSelTTMV.Close;
    qSelTTMV.SQL.Clear;
    qSelTTMV.SQL.Add( ' SELECT * FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelTTMV.SQL.Add( ' AND CODTMV = ' + QuotedStr( tipoMovimento) );
    qSelTTMV.Open;

    idmov := RetornaIdMovGerado(Query.FieldByName('IDMOV').AsInteger, tipoMovimento);

    if (idmov = 0) or (statusmov <> 'N') then
      idmov := valorAutomatico('IDMOV', 'T');

    CorrigeNotaPulada(EspacosDir( SERIECONSIDERADA, 3) + '00000' + Query.FieldByName('CODFILIAL').AsString, 'T', RetornaMascaraMovimento(tipoMovimento), SERIECONSIDERADA);

    nummov := RetornaNumMov(Query.FieldByName('IDMOV').AsInteger, tipoMovimento);

    if (nummov = '') or (statusmov <> 'N') then
      nummov := FormatFloat(RetornaMascaraMovimento(tipoMovimento), ValorAutomatico(EspacosDir( SERIECONSIDERADA, 3) + '00000' + Query.FieldByName('CODFILIAL').AsString, 'T'));

    if DM.qMovimentoCARREGATTRA.AsInteger = 0 THEN
      CODTRA := '';

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add(' SELECT A.CODTB1FL FROM CRMRELACFATURAMENTO A ' +
                    '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                    '    AND A.CODFILIAL = ' +IntToStr(Query.FieldByName('CODFILIAL').AsInteger) +
                    '    AND A.IDPRD = ' + IntToStr(qSelItem.FieldByName('IDPRD').AsInteger));
    DM.QAux.Open;

    varCODTB1FLX := DM.QAux.FieldByName('CODTB1FL').AsString;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' SELECT * FROM TITMTMV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODTMV = ' + QuotedStr( tipoMovimento ) );
    DM.QAux.Open;

    DataEmissao := Now;

    InsertMov('TMOV', 'CODCOLIGADA;IDMOV;CODFILIAL;CODLOC;CODCFO;CODCFONATUREZA;NUMEROMOV;SERIE;CODTMV;TIPO;STATUS;DATAEMISSAO;' +
                      'DATASAIDA;NORDEM;CODCPG;VALORBRUTO;VALORLIQUIDO;VALOROUTROS;CODMOEVALORLIQUIDO;DATAMOVIMENTO;' +
                      'FRETECIFOUFOB;CODCFOAUX;CODUSUARIO;DATAENTREGA;USUARIOCRIACAO;DATACRIACAO;VALORBRUTOINTERNO;' +
                      'CODCOLCFO;INTEGRAAPLICACAO;IDNAT;CODTDO;PLACA;CODETDPLACA;CODCXA;CODCOLCXA;CODLOTE;DATALANCAMENTO;CODTRA;DATAEXTRA1;ESPECIE;CODTB1FLX;STATUSEXPORTCONT;VALORFRETE;USARATEIOVALORFIN;' +
                      'VALORLIQUIDOORIG;VALORBRUTOORIG;PERCENTUALFRETE;HORASAIDA;DATACONTABILIZACAO;COMISSAOREPRES;INDUSOOBJ;ABATIMENTOICMS;VALORDESCCONDICIONAL;VALORDESPCONDICIONAL;VALORMERCADORIAS',
                      VarArrayOf( [ fMain.Empresa, idmov, Query.FieldByName('CODFILIAL').AsString, '01', CODCFO,
                                    CODCFO, nummov, SERIECONSIDERADA , tipoMovimento , 'A', 'A',
                                    FormatDateTime('YYYY-MM-DD', DataEmissao), FormatDateTime('YYYY-MM-DD', Now),
                                    Query.FieldByName('NORDEM').AsString, Query.FieldByName('CODCPG').AsString,
                                    StringReplace(StringReplace(FloatToStr(Query.FieldByName('VALORBRUTO').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    StringReplace(StringReplace(FloatToStr(Query.FieldByName('VALORLIQUIDO').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    StringReplace(StringReplace(FloatToStr(Query.FieldByName('VALORBRUTO').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    'R$', FormatDateTime('MM/DD/YYYY', trunc(DataEmissao)), Query.FieldByName('FRETECIFOUFOB').AsInteger, 'CXXXXXXXXXX',
                                    fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(Query.FieldByName('DATAENTREGA').AsDateTime)),
                                    fMain.Usuario, FormatDateTime('MM/DD/YYYY HH:NN:SS', DataEmissao),
                                    StringReplace(StringReplace(FloatToStr(Query.FieldByName('VALORBRUTO').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    CODCOLCFO, 'T', Query.FieldByName('IDNAT').AsInteger, '55', Placa , ESTADO ,
                                    qSelTTMV.FieldByName('CODCXALAN').AsString, qSelTTMV.FieldByName('CODCOLCXA').AsString, DM.QAux.FieldByName('CODLOTESALDUS').AsString, FormatDateTime('MM/DD/YYYY', trunc(DataEmissao) ),
                                    CODTRA, FormatDateTime('MM/DD/YYYY', trunc( Query.FieldByName('DATAVENCIMENTO').AsDateTime ) ), 'GRANEL', varCODTB1FLX, 0, Query.FieldByName('VALORFRETEFOB').AsFloat, 1,
                                    StringReplace(StringReplace(FloatToStr(Query.FieldByName('VALORLIQUIDO').AsFloat),  '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]), StringReplace(StringReplace(FloatToStr(Query.FieldByName('VALORBRUTO').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    StringReplace(StringReplace(FloatToStr((Query.FieldByName('VALORFRETEFOB').AsFloat/ Query.FieldByName('VALORLIQUIDO').AsFloat) * 100), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    FormatDateTime('MM/DD/YYYY HH:NN:SS', Now), FormatDateTime('MM/DD/YYYY', Now), 0, 0, 0, 0, 0, 0
                                     ] ), False);

    if (RetornaTipoContribuinteCliente(CODCFO, fMain.Empresa) = 0) and
       (Pos('ARGILA', RetornaNomeProduto(qSelItem2.FieldByName('IDPRD').AsInteger, fMain.Empresa)) = 0) then
      InsertMov('TMOVFISCAL', 'CODCOLIGADA;IDMOV;OPERACAOCONSUMIDORFINAL;OPERACAOPRESENCIAL;DATAINICIOCREDITO;CONTRIBUINTECREDENCIADO',
                 VarArrayOf( [fMain.Empresa, idmov, 1, 1, FormatDateTime('MM/DD/YYYY', Now), 0] ), False)
    else
      InsertMov('TMOVFISCAL', 'CODCOLIGADA;IDMOV;OPERACAOCONSUMIDORFINAL;OPERACAOPRESENCIAL;DATAINICIOCREDITO;CONTRIBUINTECREDENCIADO',
                 VarArrayOf( [fMain.Empresa, idmov, 0, 1, FormatDateTime('MM/DD/YYYY', Now), 0] ), False);

    InsertMov('TMOVCOMPL', 'CODCOLIGADA;IDMOV;STATUSMOV;NFENVIADA', VarArrayOf( [ fMain.Empresa, idmov, statusmov, 0] ), False);

    if InsereTMOVRELAC then
      InsertMov('TMOVRELAC', 'IDMOVORIGEM;CODCOLORIGEM;IDMOVDESTINO;CODCOLDESTINO;TIPORELAC',
                 VarArrayOf( [idmov, fMain.Empresa, RetornaIdMovRM(Query.FieldByName('IDMOVVINCULADO').AsInteger, Query.FieldByName('CODCOLIGADA').AsInteger), Query.FieldByName('CODCOLIGADA').AsInteger, 'V'] ), False);

    DM.QAux4.close;
    DM.QAux4.SQL.Clear;
    DM.QAux4.SQL.Add( ' UPDATE CRMMOVIMENTO SET IDMOVGERADO = ' + IntToStr(idMov));
    DM.QAux4.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
    DM.QAux4.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
    DM.QAux4.ExecSQL;

    nseq := 1;
    qSelItem.First;
    contador := contador + 1;
    QuantidadeTotal := 0;

    while not qSelItem.Eof do
    begin
      DM.QAux1.Close;
      DM.QAux1.SQL.Clear;
      DM.QAux1.SQL.Add( ' SELECT B.CODINDICE, ISNULL( B.COEFICIENTE, 0 ) COEFICIENTE, CAST( B.UNITARIO AS VARCHAR ) UNITARIO FROM CRMINDEX A, CRMITMINDEX B  ' );
      DM.QAux1.SQL.Add( ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' );
      DM.QAux1.SQL.Add( ' AND A.IDINDEX = B.IDINDEX ' );
      DM.QAux1.SQL.Add( ' and B.IDPRD2 + ''-'' + cast( B.UNITARIO as varchar ) = ' + QuotedStr( qSelItem.FieldByName('IDPRD2').AsString ) );
      DM.QAux1.SQL.Add( ' AND B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      DM.QAux1.SQL.Add( ' AND A.CODCFO = ' + QuotedStr( Query.FieldByName('CODCFO').AsString ) );
      DM.QAux1.SQL.Add( ' AND A.CODCOLCFO = ' + IntToStr( Query.FieldByName('CODCOLCFO').AsInteger ) );
      DM.QAux1.Open;

      IF tipoIntegracao = 1 then
      BEGIN
         IF DM.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat = 0 THEN
         BEGIN
           valorUn := qSelItem2.FieldByName('VROP1').AsFloat;

           PESO := 0;

           if ( ( ( qSelItem.FieldByName('PESOLIQUIDOTOTAL').AsFloat / 1000 ) - pesoIntegrado ) * 1000 ) > qSelItem.FieldByName('PESOCALIBRACAO').AsFloat THEN
              PESO :=  qSelItem.FieldByName('PESOCALIBRACAO').AsFloat / 1000
           ELSE IF ( ( qSelItem.FieldByName('PESOLIQUIDOTOTAL').AsFloat / 1000 ) - pesoIntegrado ) > 0 THEN
              PESO := ( ( qSelItem.FieldByName('PESOLIQUIDOTOTAL').AsFloat / 1000 ) -  pesoIntegrado );

           pesoIntegrado := pesoIntegrado + PESO;
         END
         ELSE
         BEGIN
           valorUn := DM.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat;

           PESO := 0;

           pesoAux := ( ( ( qSelItem.FieldByName('PESOLIQUIDOTOTAL').AsFloat / 1000 ) * qSelItem2.FieldByName('VROP1').AsFloat ) / DM.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat );

           if ( ( pesoAux - pesoIntegrado ) * 1000 ) > qSelItem.FieldByName('PESOCALIBRACAO').AsFloat THEN
              PESO := ( qSelItem.FieldByName('PESOCALIBRACAO').AsFloat / 1000 )
           ELSE IF ( pesoAux - pesoIntegrado ) > 0 THEN
              PESO := pesoAux - pesoIntegrado ;

           pesoIntegrado := pesoIntegrado + PESO;
         END;

         DM.QAux.Close;
         DM.QAux.SQL.Clear;
         DM.QAux.SQL.Add( ' UPDATE CRMITMMOVIMENTO SET INTEGRADO = ' + Decimal( pesoIntegrado ) );
         DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
         DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qSelItem.FieldByName('IDMOV').AsInteger ) );
         DM.QAux.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qSelItem.FieldByName('NSEQITMMOV').AsInteger ) );
         DM.QAux.ExecSQL;

         try
           idprd := StrToInt( StringReplace( StringReplace( qSelItem.FieldByName('IDPRD2').AsString , qSelItem.FieldByName('IDPRD').AsString + '-', '', [rfReplaceAll, rfIgnoreCase] ), '-' + DM.qAux1.FieldByName('UNITARIO').AsString, '', [rfReplaceAll, rfIgnoreCase] ) ) ;
         except
           idprd := qSelItem.FieldByName('IDPRD').AsInteger;
         end;

         if EntregaTerceiro then
         begin
           try
             DM.QAux.Close;
             DM.QAux.SQL.Clear;
             DM.QAux.SQL.Add( ' UPDATE CRMITMMOVIMENTO SET QUANTIDADE = QUANTIDADE - ' + Decimal( PESO ) );
             DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
             DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qSelItem2.FieldByName('IDMOV').AsInteger ) );
             DM.QAux.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qSelItem2.FieldByName('NSEQITMMOV').AsInteger ) );
             DM.QAux.ExecSQL;
           except
           end;

           try
             DM.QAux.Close;
             DM.QAux.SQL.Clear;
             DM.QAux.SQL.Add( ' UPDATE CRMITMMOVIMENTO SET VALORTOTALITEM = QUANTIDADE * VROP1 ' );
             DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
             DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qSelItem2.FieldByName('IDMOV').AsInteger ) );
             DM.QAux.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qSelItem2.FieldByName('NSEQITMMOV').AsInteger ) );
             DM.QAux.ExecSQL;
           except
           end;
         end;
      END
      ELSE IF tipoIntegracao = 2 then
      BEGIN
         valorUn := qSelItem2.FieldByName('VROP2').AsFloat;
         PESO := qSelItem.FieldByName('PESOLIQUIDOTOTAL').AsFloat / 1000;

         VALORTOTAL := TRUE;

         try
           idprd := StrToInt( StringReplace( StringReplace( qSelItem.FieldByName('IDPRD2').AsString , qSelItem.FieldByName('IDPRD').AsString + '-', '', [rfReplaceAll, rfIgnoreCase] ), '-' + DM.qAux1.FieldByName('UNITARIO').AsString, '', [rfReplaceAll, rfIgnoreCase] ) ) ;
         except
           idprd := qSelItem.FieldByName('IDPRD').AsInteger;
         end;
      END
      ELSE IF tipoIntegracao = 3 then
      BEGIN
         valorUn := qSelItem2.FieldByName('VROP2').AsFloat + qSelItem2.FieldByName('VROP1').AsFloat ;
         PESO := qSelItem.FieldByName('PESOLIQUIDOTOTAL').AsFloat / 1000;
         VALORTOTAL := TRUE;

        idprd := qSelItem.FieldByName('IDPRD').AsInteger;
      END
      ELSE IF tipoIntegracao = 4 then
      BEGIN
        valorUn := qSelItem2.FieldByName('VROP2').AsFloat + qSelItem2.FieldByName('VROP1').AsFloat;
        PESO := qSelItem.FieldByName('PESOLIQUIDOTOTAL').AsFloat / 1000;

        VALORTOTAL := TRUE;

         try
           idprd := StrToInt( StringReplace( StringReplace( qSelItem.FieldByName('IDPRD2').AsString , qSelItem.FieldByName('IDPRD').AsString + '-', '', [rfReplaceAll, rfIgnoreCase] ), '-' + DM.qAux1.FieldByName('UNITARIO').AsString, '', [rfReplaceAll, rfIgnoreCase] ) ) ;
         except
           idprd := qSelItem.FieldByName('IDPRD').AsInteger;
         end;
      END
      ELSE IF tipoIntegracao = 5 then
      BEGIN
        valorUn := qSelItem2.FieldByName('VROP1').AsFloat;

        PESO := 0;
        PESO :=  qSelItem.FieldByName('QUANTIDADE').AsFloat;

        try
           idprd := StrToInt( StringReplace( StringReplace( qSelItem.FieldByName('IDPRD2').AsString , qSelItem.FieldByName('IDPRD').AsString + '-', '', [rfReplaceAll, rfIgnoreCase] ), '-' + DM.qAux1.FieldByName('UNITARIO').AsString, '', [rfReplaceAll, rfIgnoreCase] ) ) ;
        except
           idprd := qSelItem.FieldByName('IDPRD').AsInteger;
        end;
      END
      ELSE IF tipoIntegracao = 90 then
      BEGIN
         IF DM.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat = 0 THEN
         BEGIN
           valorUn := qSelItem2.FieldByName('VROP1').AsFloat;

           PESO := ValorInformado ;

         END
         ELSE
         BEGIN
           valorUn := DM.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat;

           PESO := ValorInformado  ;
         END;

         DM.QAux.Close;
         DM.QAux.SQL.Clear;
         DM.QAux.SQL.Add( ' UPDATE CRMITMMOVIMENTO SET INTEGRADO = ISNULL( INTEGRADO, 0 ) + ' + Decimal( PESO ) );
         DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
         DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qSelItem.FieldByName('IDMOV').AsInteger ) );
         DM.QAux.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qSelItem.FieldByName('NSEQITMMOV').AsInteger ) );
         DM.QAux.ExecSQL;

         try
           idprd := StrToInt( StringReplace( StringReplace( qSelItem.FieldByName('IDPRD2').AsString , qSelItem.FieldByName('IDPRD').AsString + '-', '', [rfReplaceAll, rfIgnoreCase] ), '-' + DM.qAux1.FieldByName('UNITARIO').AsString, '', [rfReplaceAll, rfIgnoreCase] ) ) ;
         except
           idprd := qSelItem.FieldByName('IDPRD').AsInteger;
         end;

      END;

      { CST }
      try
        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add(' SELECT ''0'' + ISNULL(B.SITTRIBUTARIA, ''00'') CODCST ' +
                        '   FROM DNATUREZA A, DREGRAICMS B ' +
                        '  WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                        '    AND A.IDREGRAICMS = B.IDREGRAICMS ' +
                        '    AND A.IDNAT = ' + qSelItem.FieldByName('IDNAT').AsString);
        DM.QAux.Open;

        varCST := DM.QAux.FieldByName('CODCST').AsString;
      except
        varCST := '000';
      end;

      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' SELECT INDICE FROM CRMINDICE WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      DM.QAux.SQL.Add( ' AND CODINDICE = ' + QuotedStr( qSelItem.FieldByName('CODINDICE').AsString ) );
      DM.QAux.Open;

      valorcl := DM.QAux.FIELDBYNAME('INDICE').AsFloat;

     IF PESO > 0 THEN
     BEGIN
       PESO := RoundTo( PESO , -2 );

       QuantidadeTotal := QuantidadeTotal + PESO;

       InsertMov('TITMMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;NUMEROSEQUENCIAL;IDPRD;QUANTIDADE;PRECOUNITARIO;DATAEMISSAO;' +
                            'CODUND;QUANTIDADEARECEBER;DATAENTREGA;QUANTIDADEORIGINAL;VALORTOTALITEM;IDNAT;CST;CODFILIAL;CODLOC;RATEIOFRETE',
                            VarArrayOf( [ fMain.Empresa, idmov, nseq, nseq, idprd,
                                          StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          StringReplace(StringReplace(FloatToStr(valorUn), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          FormatDateTime('MM/DD/YYYY', trunc(DataEmissao)),
                                          qSelItem.FieldByName('CODUND').AsString,
                                          StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          FormatDateTime('MM/DD/YYYY', trunc(Query.FieldByName('DATAENTREGA').AsDateTime)),
                                          StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          StringReplace(StringReplace(FloatToStr(PESO * valorUn), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          Query.FieldByName('IDNAT').AsInteger, varCST, Query.FieldByName('CODFILIAL').AsString, qSelItem.FieldByName( 'CODLOC' ).AsString, Query.FieldByName('VALORFRETEFOB').AsFloat ] ), False);

        qUpdate.Close;
        qUpdate.SQL.Clear;
        qUpdate.SQL.Add( ' UPDATE TITMMOV SET PRECOUNITARIO = ROUND ( PRECOUNITARIO, 2)'  );
        qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov));
        qUpdate.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr(nseq));
        qUpdate.ExecSQL;

        { FORMULA = TITMMOVFISCAL.VLRTOTTRIB = ((TITMMOV.QUANTIDADE*TITMMOV.PRECOUNITARIO) * (TPRDFISCAL.ALIQTOTTRIB/100)) }
        if TipoMovimentoCategoriaVendas(fMain.Empresa, tipoMovimento) then
          InsertMov( 'TITMMOVFISCAL', 'CODCOLIGADA;IDMOV;NSEQITMMOV;VALORIBPTFEDERAL;VALORIBPTESTADUAL;VALORIBPTMUNICIPAL;CHAVEIBPT;VLRTOTTRIB ',
                     VarArrayOf( [fMain.Empresa, idmov, nseq,
                     ((PESO * valorUn) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTFEDERAL') / 100)),
                     ((PESO * valorUn) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTESTADUAL') / 100)),
                     ((PESO * valorUn) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTMUNICIPAL') / 100)),
                     RetornaCampoAliquotaProduto(fMain.Empresa, idprd, 'CHAVEIBPT'),
                     ((PESO * valorUn) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTFEDERAL') / 100)) +
                     ((PESO * valorUn) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTESTADUAL') / 100)) +
                     ((PESO * valorUn) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTMUNICIPAL') / 100))
                     ] ), False);

        InsertMov( 'TITMMOVCOMPL', 'CODCOLIGADA;IDMOV;NSEQITMMOV;XPED',
                   VarArrayOf( [fMain.Empresa, idmov, nseq, Query.FieldByName('NUMPROCESSO').AsString] ), False);

        if InsereTMOVRELAC then
          InsertMov('TITMMOVRELAC', 'IDMOVORIGEM;NSEQITMMOVORIGEM;CODCOLORIGEM;IDMOVDESTINO;NSEQITMMOVDESTINO;CODCOLDESTINO;QUANTIDADE',
                     VarArrayOf( [idmov, 1, fMain.Empresa, RetornaIdMovRM(Query.FieldByName('IDMOVVINCULADO').AsInteger, Query.FieldByName('CODCOLIGADA').AsInteger) , 1, Query.FieldByName('CODCOLIGADA').AsInteger,
                     StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase])] ), False);

       try
         if (varCODTMVESTOQUE <> tipoMovimento) and (varCODTMVCLASSE <> tipoMovimento) then
           InsertMov('CRM_PESAGEM',
                     'CODCOLIGADA;' +
                     'IDPESAGEM;' +
                     'CODMOTORISTA;' +
                     'IDVEICULO;' +
                     'PESOBRUTO;' +
                     'PESOCALIBRACAO;' +
                     'PESO1;' +
                     'TARACAMINHAO;' +
                     'DATACRIACAO;' +
                     'USUARIOCRIACAO;' +
                     'DATAALTERACAO;' +
                     'USUARIOALTERACAO;' +
                     'PESOLIQUIDO;' +
                     'PESOLIQUIDOTOTAL;' +
                     'IDPRD;' +
                     'CODLOC;' +
                     'DATAHORACRIACAO;' +
                     'STATUS;' +
                     'TIPOPESAGEM;' +
                     'IDMOV;' +
                     'CODFILIAL',
                     VarArrayOf([
                     fMain.Empresa, {CODCOLIGADA}
                     valorAutomatico( 'ID_PESAGEM', 'C' ), {IDPESAGEM}
                     DM.qControleBalancaCODMOTORISTA.AsString, {CODMOTORISTA}
                     IdVeiculo, {IDVEICULO}
                     StringReplace(StringReplace(FloatToStr((PESO * 1000) + DM.qControleBalancaTARACAMINHAO.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]), {PESOBRUTO}
                     StringReplace(StringReplace(FloatToStr(DM.qControleBalancaPESOCALIBRACAO.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]), {PESOCALIBRACAO}
                     StringReplace(StringReplace(FloatToStr((PESO * 1000) + DM.qControleBalancaTARACAMINHAO.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]), {PESO1}
                     StringReplace(StringReplace(FloatToStr(DM.qControleBalancaTARACAMINHAO.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]), {TARACAMINHAO}
                     FormatDateTime('YYYY-MM-DD HH:NN:SS', Now), {DATACRIACAO}
                     fMain.Usuario, {USUARIOCRIACAO}
                     FormatDateTime('YYYY-MM-DD HH:NN:SS', Now), {DATAALTERACAO}
                     fMain.Usuario, {USUARIOALTERACAO}
                     StringReplace(StringReplace(FloatToStr((PESO * 1000)), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]), {PESOLIQUIDO}
                     StringReplace(StringReplace(FloatToStr((PESO * 1000)), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]), {PESOLIQUIDOTOTAL}
                     IntToStr(idprd), {IDPRD}
                     qSelItem.FieldByName( 'CODLOC' ).AsString, {CODLOC}
                     FormatDateTime('YYYY-MM-DD HH:NN:SS', Now), {DATAHORACRIACAO}
                     '0', {STATUS}
                     '0', {TIPOPESAGEM}
                     idmov,  {IDMOV}
                     DM.qControleBalancaCODFILIAL.AsString {CODFILIAL}
                     ]), False);
       except on e: exception do
//         ShowMessage(e.Message);
       end;

        nseq := nseq + 1;
      end;

      qSelItem.Next;
    end;

    nummovVO := nummov;
    dataemissaoVO := dataemissao;
    codcfoVO := CODCFO;
    
    { ROTINA PARA VERIFICAÇÃO DE HISTÓRICO DE NF DE ENTREGA PARA TERCEIROS }
    if ((DM.qMovimentoIDTIPONF.AsInteger = 2) or (DM.qMovimentoIDTIPONF.AsInteger = 7)) and (tipoMovimento <> dm.qParTotal.FieldByName('CODTMVCLASSE').AsString) then
    begin
      if (DM.qMovimentoIDTIPONF.AsInteger = 7) then
      begin
        qAuxMov.close;
        qAuxMov.SQL.Clear;
        qAuxMov.SQL.Add( ' SELECT  B.NUMEROMOV, B.DATAEMISSAO ' +
                         ' FROM CRMRELAC A, TMOV B ' +
                         ' WHERE A.CODCOLDESTINO = B.CODCOLIGADA ' +
                         '   AND A.IDMOVDESTINO = B.IDMOV ' +
                         '   AND A.IDMOVORIGEM = ' + qVisaoMovimentoIDMOVVINCULADO.AsString +
                         '   AND B.CODTMV = ''2.2.20'' ' );
        qAuxMov.Open;

        NumMov := qAuxMov.FieldByName('NUMEROMOV').AsString;
        DataEmissao := qAuxMov.FieldByName('DATAEMISSAO').AsDateTime;
      end;

      qAuxMov.close;
      qAuxMov.SQL.Clear;
      qAuxMov.SQL.Add( ' UPDATE CRMMOVIMENTO SET NFNFREF = ' + QuotedStr(NumMov) + ' , NFNFREFDATA = ' + QuotedStr(FormatDateTime('YYYY-MM-DD', DataEmissao)) );
      qAuxMov.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
      qAuxMov.SQL.Add( ' AND IDMOV = ' + IntToStr(Query.FieldByName('IDMOV').AsInteger) );
      qAuxMov.ExecSQL;
    end;

    HistoricoLongo := RetornaHistoricoLongo(qVisaoMovimentoIDMOV.AsInteger);
    NovoHistoricoLongo := '';

    { NOVA ROTINA DE COMPOSIÇÃO DE HISTÓRICO DE VENDA ORDEM }
    if (DM.qMovimentoIDTIPONF.AsInteger = 2) then
    begin
      {VENDA ORDEM}
      if Trim(HistoricoLongo) <> '' then
        NovoHistoricoLongo := HistoricoLongo + #13 + #13 + 'PEDIDO ' + Query.FieldByName('NUMPROCESSO').AsString
      else
        NovoHistoricoLongo := 'PEDIDO ' + Query.FieldByName('NUMPROCESSO').AsString;

      if Query.FieldByName('FLAGOPERACAOTERCEIRO').AsString = 'S' then
        NovoHistoricoLongo := NovoHistoricoLongo + #13 + #13 + 'REF. NF-E VENDA A ORDEM Nº ' + nummovVO + ' DE ' + FormatDateTime('DD/MM/YYYY', dataemissaoVO)
      else
        NovoHistoricoLongo := NovoHistoricoLongo + #13 + #13 + 'REF. NF-E VENDA PARA ENTREGA FUTURA Nº ' + nummovVO + ' DE ' + FormatDateTime('DD/MM/YYYY', dataemissaoVO);

      qAuxMov.close;
      qAuxMov.SQL.Clear;
      qAuxMov.SQL.Add( ' UPDATE CRMMOVIMENTO SET HISTORICOLONGO = ' + QuotedStr(NovoHistoricoLongo) );
      qAuxMov.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
      qAuxMov.SQL.Add( ' AND IDMOV = ' + IntToStr(Query.FieldByName('IDMOV').AsInteger) );
      qAuxMov.ExecSQL;
    end
    else if (DM.qMovimentoIDTIPONF.AsInteger = 7) and (Query.FieldByName('IDMOV').AsInteger = Query.FieldByName('IDMOVORIGEM').AsInteger) and (tipoMovimento = dm.qParTotal.FieldByName('CODTMVSIMPLESREMESSAVOTERC').AsString) then
    begin
      { SIMPLES REMESSA COM ENTREGA PARA TERCEIRO }
      if Query.FieldByName('FLAGOPERACAOTERCEIRO').AsString = 'S' then
        NovoHistoricoLongo := HistoricoLongo + #13 + #13 + 'REF. NF-E VENDA A ORDEM Nº ' + NumMov + ' DE ' + FormatDateTime('DD/MM/YYYY', DataEmissao)
      else
        NovoHistoricoLongo := HistoricoLongo + #13 + #13 + 'REF. NF-E VENDA PARA ENTREGA FUTURA Nº ' + NumMov + ' DE ' + FormatDateTime('DD/MM/YYYY', DataEmissao);

      qAuxMov.close;
      qAuxMov.SQL.Clear;
      qAuxMov.SQL.Add( ' UPDATE CRMMOVIMENTO SET HISTORICOLONGO = ' + QuotedStr(NovoHistoricoLongo) );
      qAuxMov.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
      qAuxMov.SQL.Add( ' AND IDMOV = ' + IntToStr(Query.FieldByName('IDMOV').AsInteger) );
      qAuxMov.ExecSQL;
    end;

    HistoricoLongo := RetornaHistoricoLongo(qVisaoMovimentoIDMOV.AsInteger);

    if Trim(HistoricoLongo) <> '' then
    begin
      InsertMov('TMOVHISTORICO', 'CODCOLIGADA;IDMOV;HISTORICOLONGO',
                VarArrayOf( [ fMain.Empresa, idmov,  VerificaObservacaoConversao(PESO, varCODUND, idprd, HistoricoLongo)] ), False);
    end;

(*    if Query.FieldByName('HISTORICOLONGO').AsString <> '' then
    begin
      if (tipoMovimento = dm.qParTotal.FieldByName('CODTMVSIMPLESREMESSAVO').AsString) and (Query.FieldByName('FLAGOPERACAOTERCEIRO').AsString = 'S') then
      begin
        for indiceAuxVO := 0 To 10 do
        begin
          if Trim(VetorInformacoesVO[indiceAuxVO, 0]) <> '' then
          begin
            DM.QAux4.Close;
            DM.QAux4.SQL.Clear;
            DM.QAux4.SQL.Add( ' SELECT * FROM FCFO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
            DM.QAux4.SQL.Add( ' AND CODCFO = ' + QuotedStr( VetorInformacoesVO[indiceAuxVO, 2] ) );
            DM.QAux4.Open;

            InsertMov('TMOVHISTORICO', 'CODCOLIGADA;IDMOV;HISTORICOLONGO',
                                       VarArrayOf( [ fMain.Empresa, idmov, VerificaObservacaoConversao(PESO, varCODUND, idprd, Query.FieldByName('HISTORICOLONGO').AsString + #13 + #13 +
                                                                                                                               'REF. VENDA P/ ENTREGA FUTURA' + #13 +
                                                                                                                               'NF Nº ' + NumMov + ' de ' + FormatDateTime('DD/MM/YYYY', DataEmissao) + #13 +
                                                                                                                               'CONF. VENDA NF ' + VetorInformacoesVO[indiceAuxVO, 0] + ' DE ' + VetorInformacoesVO[indiceAuxVO, 1] + #13 +
                                                                                                                               'COOP. ' + DM.QAux4.FieldByName('NOME').AsString
                                                                                                                               )]), False);

            VetorInformacoesVO[indiceAuxVO, 0] := '';
            VetorInformacoesVO[indiceAuxVO, 1] := '';
            VetorInformacoesVO[indiceAuxVO, 2] := '';

            Break;
          end;
        end;
      end
      else
      begin
        if (tipoMovimento = dm.qParTotal.FieldByName('CODTMVSIMPLESREMESSAVOTERC').AsString) and (Query.FieldByName('FLAGOPERACAOTERCEIRO').AsString = 'S') then
        begin
          VetorInformacoesVO[IndiceEmissaoVO, 0] := nummovVO;
          VetorInformacoesVO[IndiceEmissaoVO, 1] := FormatDateTime('DD/MM/YYYY', dataemissaoVO);
          VetorInformacoesVO[IndiceEmissaoVO, 2] := codcfoVO;

          inc(IndiceEmissaoVO);

          InsertMov('TMOVHISTORICO', 'CODCOLIGADA;IDMOV;HISTORICOLONGO',
                                     VarArrayOf( [ fMain.Empresa, idmov,  VerificaObservacaoConversao(PESO, varCODUND, idprd, Query.FieldByName('HISTORICOLONGO').AsString + #13 +
                                                                                                                              'REF. VENDA P/ ENTREGA FUTURA' + #13 +
                                                                                                                              'NF Nº ' + NumMov + ' de ' + FormatDateTime('DD/MM/YYYY', DataEmissao))] ), False);
        end
        else
          InsertMov('TMOVHISTORICO', 'CODCOLIGADA;IDMOV;HISTORICOLONGO',
                                     VarArrayOf( [ fMain.Empresa, idmov,  VerificaObservacaoConversao(PESO, varCODUND, idprd, Query.FieldByName('HISTORICOLONGO').AsString)] ), False);
      end;
    end; *)

    IF tipoIntegracao = 3 then
       MovimentaEstoque( idmov );

    DM.QAux.Close;
    DM.QAux.SQL.Clear;

    if DM.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat = 0 then
      DM.QAux.SQL.Add( ' SELECT SUM( ISNULL( ( PESOLIQUIDOTOTAL / 1000  ), 0 ) - ISNULL( INTEGRADO, 0 ) )SALDO FROM CRMITMMOVIMENTO ' )
    else
    begin
      DM.QAux.SQL.Add( ' SELECT SUM( ISNULL( ( ( ( PESOLIQUIDOTOTAL / 1000 )  *  ' + Decimal( qSelItem2.FieldByName('VROP1').AsFloat ) );
      DM.QAux.SQL.Add( ' ) / ' + Decimal( dm.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat ) + ' ) ' );
      DM.QAux.SQL.Add( ' , 0 ) - ISNULL( INTEGRADO, 0 ) )SALDO FROM CRMITMMOVIMENTO ' );
    end;

    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qSelItem.FieldByName('IDMOV').AsInteger ) );
//    DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( Query.FieldByName('IDMOV').AsInteger ) );

    DM.QAux.Open;

    if (Query.FieldByName('FLAGOPERACAOTERCEIRO').AsString = 'S') and (DM.qParTotal.FieldByName('CODTMVSIMPLESREMESSAVO').AsString = tipoMovimento) then
      InsertMov( 'CRMRELAC' , 'CODCOLORIGEM;IDMOVORIGEM;CODCOLDESTINO;IDMOVDESTINO',  VarArrayOf( [ fMain.Empresa, Query.FieldByName('IDMOV').AsInteger, fMain.Empresa, idmov ] ), False )
    else
      InsertMov( 'CRMRELAC' , 'CODCOLORIGEM;IDMOVORIGEM;CODCOLDESTINO;IDMOVDESTINO',  VarArrayOf( [ fMain.Empresa, qVisaoMovimentoIDMOV.AsInteger, fMain.Empresa, idmov ] ), False );

    IF ( ( RoundTo( DM.QAux.FieldByName( 'SALDO' ).AsFloat , -2 ) = 0 ) or ( tipoMovimento = CODTMVCLASSE ) ) THEN
       VALORTOTAL := TRUE;

    qSelItem.close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' UPDATE TITMMOV SET VALORTOTALITEM = PRECOUNITARIO * QUANTIDADE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
    qSelItem.ExecSQL;

    geraTRbNucleus( idmov );

    qSelItem.close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' SELECT SUM(VALORTOTALITEM) TOT FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
    qSelItem.Open;

    vlTotalItem := qSelItem.FieldByName('TOT').AsFloat;

    qSelItem.close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' SELECT SUM(QUANTIDADE) TOT FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
    qSelItem.Open;

    pesoloquido := qSelItem.FieldByName('TOT').AsFloat;

    try
      qSelItem.close;
      qSelItem.SQL.Clear;
      qSelItem.SQL.Add( ' SELECT (TARA / 1000) TOT FROM CRMVEICULO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
      qSelItem.SQL.Add( ' AND IDVEICULO = ' + IdVeiculo );
      qSelItem.Open;

      pesobruto := pesoloquido + qSelItem.FieldByName('TOT').AsFloat;
    except
      pesobruto := pesoloquido ;
    end;

    especie := 'GRANEL';

    qSelItem.close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' SELECT round( SUM(VALOR), 2 ) TOT FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
    qSelItem.Open;

    valorttrb := qSelItem.FieldByName('TOT').AsFloat;

    qSelItem.close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' UPDATE TMOV SET VALORBRUTO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
    qSelItem.SQL.Add( ' , VALORBRUTOORIG = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
    qSelItem.SQL.Add( ' , VALORBRUTOINTERNO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
    qSelItem.SQL.Add( ' , VALOROUTROS = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
    qSelItem.SQL.Add( ' , VALORLIQUIDO = (VALORFRETE * ' + StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) + ') + ' + StringReplace(StringReplace(FloatToStr(vlTotalItem ), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
    qSelItem.SQL.Add( ' , VALORLIQUIDOORIG = (VALORFRETE * ' + StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) + ') + ' + StringReplace(StringReplace(FloatToStr(vlTotalItem ), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
    qSelItem.SQL.Add( ' , PESOLIQUIDO = ' + Decimal( pesoloquido ) );
    qSelItem.SQL.Add( ' , PESOBRUTO = ' + Decimal( pesobruto ) );
    qSelItem.SQL.Add( ' , ESPECIE = ' + QuotedStr( especie ) );
    qSelItem.SQL.Add( ' , VALORFRETE = VALORFRETE * ' + StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) );
    qSelItem.SQL.Add( ' , QUANTIDADE = 1 ' );
    qSelItem.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
    qSelItem.ExecSQL;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE TMOV SET VALORBRUTO = ROUND ( VALORBRUTO, 2)'  );
    qUpdate.SQL.Add( ' , VALORBRUTOORIG = ROUND ( VALORBRUTOORIG, 2)'  );
    qUpdate.SQL.Add( ' , VALORBRUTOINTERNO = ROUND ( VALORBRUTOINTERNO, 2)'  );
    qUpdate.SQL.Add( ' , VALOROUTROS = ROUND ( VALORBRUTO, 2)'  );
    qUpdate.SQL.Add( ' , VALORLIQUIDO = ROUND ( VALORLIQUIDO, 2)'  );
    qUpdate.SQL.Add( ' , VALORLIQUIDOORIG = ROUND ( VALORLIQUIDOORIG, 2)'  );
    qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov));
    qUpdate.ExecSQL;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE TTRBMOV SET BASEDECALCULO = ROUND ( BASEDECALCULO, 2)'  );
    qUpdate.SQL.Add( ' , VALOR = ROUND ( VALOR, 2)'  );
    qUpdate.SQL.Add( ' , BASEDECALCULOCALCULADA = ROUND ( BASEDECALCULOCALCULADA, 2)'  );
    qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov));
    qUpdate.ExecSQL;

    { ROTINA QUE GERA LANÇAMENTOS NA FLAN }
    if TipoMovimentoCategoriaVendas(fMain.Empresa, tipoMovimento) then
      geraFinanceiro( idmov, tipoMovimento, True );

    IF tipoIntegracao = 90 THEN
       VALORTOTAL := TRUE;

    IF NOT VALORTOTAL THEN
    BEGIN
      IF ( Application.MessageBox( 'Aviso: Deseja Emitir nota Complementar?' , 'CRMi' , MB_YESNO ) = mrYes ) then
      BEGIN
         statusmov := 'C';
      END
      ELSE
      BEGIN
         tipoMovimento := CODTMVCLASSE;
         serie := SERIECLASSE;
         statusmov := 'C';
         VALORTOTAL := TRUE;         
      END;

    END;

    if qSelTTMV.FieldByName( 'FATURA' ).AsInteger = 1 then
    begin
       geraFinanceiro( idmov, tipoMovimento );
       acertaParcela( idmov, fMain.Empresa );
    end;
  end;

  DM.AlinhaValoresNotaFiscal(idmov);

  qSelItem.Close;
  qSelItem.Free;

  qSelItem2.Close;
  qSelItem2.Free;

  qUpdate.Close;
  qUpdate.Free;
end;

procedure TfVisaoMovimento.rbAbertoClick(Sender: TObject);
begin
  SqlBotao := '';
  sbAtualizarClick( sender );
  dbgGrid.SetFocus;
end;

procedure TfVisaoMovimento.sbFiltraClick(Sender: TObject);
VAR I : integer;
begin
   SqlWhere := '';

   if SqlWhere = '' then
   begin
      If (cbPesquisa.Text <> '') and
         (ePesquisa.Text <> '') then
      begin
          //acha o campo selecionado nos campos disponíveis da Query
          For I:= 0 to qVisaoMovimento.FieldCount -1 do
          begin
            If qVisaoMovimento.Fields[I].DisplayLabel = cbPesquisa.Text then
            begin
              //testa qual é o tipo exigido pelo campo selecionado
              If (qVisaoMovimento.Fields[I].DataType = ftinteger)  or
                 (qVisaoMovimento.Fields[I].DataType = ftsmallint) or
                 (qVisaoMovimento.Fields[I].DataType = ftfloat) then
              begin
                //testa se o mesmo é inteiro conforme exigido para
                //não ter problema de erro no tipo do dado informado
                If IsInteger(ePesquisa.Text) then
                   SqlWhere := qVisaoMovimento.Fields[I].FieldName + ' = ' + ePesquisa.Text;
              end
              Else
                SqlWhere := qVisaoMovimento.Fields[I].FieldName + ' LIKE ''%' + ePesquisa.Text + '%''';
            end;
          end;
      end;

      sbAtualizarClick( sender );
   end;
end;

procedure TfVisaoMovimento.AprovarOramento1Click(Sender: TObject);
begin
//
end;

procedure TfVisaoMovimento.lcbCodRprEnter(Sender: TObject);
begin
  qRpr.Close;
  qRpr.Params[0].Value :=  fMain.Empresa;
  qRpr.SQL[10] := 'ORDER BY CODRPR';
  qRpr.Open;
end;

procedure TfVisaoMovimento.lcbNomeRprEnter(Sender: TObject);
begin
  qRpr.Close;
  qRpr.Params[0].Value :=  fMain.Empresa;
  qRpr.SQL[10] := 'ORDER BY NOME';
  qRpr.Open;
end;

procedure TfVisaoMovimento.sbFiltraRPRClick(Sender: TObject);
begin
  pnlLateral.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;


  SqlWhere := '';

  SqlWhere := ' CODRPR =  ' + QuotedStr(qRprCODRPR.Value) ;

  sbAtualizarClick( SENDER );
  dbgGrid.SetFocus;

  //pRepresentante.Visible := false;
end;

procedure TfVisaoMovimento.qVisaoMovimentoAfterScroll(DataSet: TDataSet);
begin
  if qVisaoMovimento.ControlsDisabled then
    Exit;

  SQLPRINCIPAL := ' SELECT * FROM TTMVSERIE A, TTMV B ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' WHERE A.CODTMV = B.CODTMV ';

  if (qVisaoMovimentoSTATUS.Value = 'O') and (qVisaoMovimentoIDTIPONF.Value = 3) then
    { Venda Ordem com Simples Remessa }
    SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVSIMPLESREMESSAVO FROM CRMPARAMETROS '
  else
    SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVMAE FROM CRMPARAMETROS ';

  SQLPRINCIPAL := SQLPRINCIPAL + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa );
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODCOLIGADA = B.CODCOLIGADA ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.PRINCIPAL = 1 ';

   //qVisaoItens.Close;
   //qVisaoItens.Open;

   dm.qMovimento.Close;
   DM.qMovimento.Params[0].Value := qVisaoMovimentoCODCOLIGADA.Value;
   DM.qMovimento.Params[1].Value := qVisaoMovimentoIDMOV.Value;   
   dm.qMovimento.Open;

   qVisaoItens.Close;
   qVisaoItens.Params[0].Value := qVisaoMovimentoIDMOVORIGEM.Value;
   qVisaoItens.Params[1].Value := qVisaoMovimentoCODCOLIGADA.Value;
   qVisaoItens.Params[2].Value := qVisaoMovimentoIDMOV.Value;
   qVisaoItens.Open;

   with DM do
   begin
     qAlteracoesPedido.Close;
     qAlteracoesPedido.Params[0].Value := qVisaoMovimentoCODCOLIGADA.Value;
     qAlteracoesPedido.Params[1].Value := qVisaoMovimentoIDMOV.Value;
     qAlteracoesPedido.Open;
   end;

   if FormAtivo( fCadastroMovimento ) then
      fCadastroMovimento.lcbCondPagtoChange(Self);
end;

procedure TfVisaoMovimento.ePesquisaExit(Sender: TObject);
begin
  sbFiltraClick( SENDER );
  dbgGrid.SetFocus;
end;

procedure TfVisaoMovimento.cbSomarClick(Sender: TObject);
begin
  sbAtualizarClick( sender );
  dbgGrid.SetFocus;
end;

procedure TfVisaoMovimento.JvSpeedButton1Click(Sender: TObject);
begin
  pnlLateral.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;

  InformacoesForm;

  ePesquisaExit( sender );
  dbgGrid.SetFocus;
end;

procedure TfVisaoMovimento.JvSpeedButton2Click(Sender: TObject);
begin
  if PedidoVencido(qVisaoItensIDMOV.AsInteger) then
  begin
    Application.MessageBox('Atenção, Movimento já vencido!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  Estorno1Click( Sender );
end;

procedure TfVisaoMovimento.dbgGridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
VAR BitMap, BitMap1 :TBitmap;
begin
  if (Column.FieldName = 'STATUS') then
  begin

    BitMap := TBitMap.Create;
    if (qVisaoMovimentoSTATUS.Value = 'A') then
      ImageList1.GetBitmap(2,Bitmap)
    else
    if (qVisaoMovimentoSTATUS.Value = 'C') then
      ImageList1.GetBitmap(8, Bitmap)
    else
    if (qVisaoMovimentoSTATUS.Value = 'R') then
      ImageList1.GetBitmap(3, Bitmap)
    else
    if (qVisaoMovimentoSTATUS.Value = 'M') then
      ImageList1.GetBitmap(4, Bitmap)
    else
    if (qVisaoMovimentoSTATUS.Value = 'P') then
      ImageList1.GetBitmap(1, Bitmap)
    else
    if (qVisaoMovimentoSTATUS.Value = 'F') then
      ImageList1.GetBitmap(0, Bitmap)
    else
    if (qVisaoMovimentoSTATUS.Value = 'O') then
      ImageList1.GetBitmap(9, Bitmap);

    if (qVisaoMovimentoFRETEEMITIDO.Value = 1)  then
      ImageList1.GetBitmap(7, Bitmap);

    with TDBGrid(Sender).Canvas do
      Draw(Rect.TopLeft.x, Rect.TopLeft.y, Bitmap);
    BitMap.Free;
  end;

end;

procedure TfVisaoMovimento.dbgGridTitleClick(Column: TColumn);
var I,IdColuna : integer;
begin

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMUSUARIO ' );
  DM.QAux.SQL.Add( ' WHERE CODUSUARIO = ' + QuotedStr(fMain.Usuario));
  DM.QAux.Open;

   //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;
   cbPesquisa.Text := Column.Title.Caption;

   //heranca
//   colUltColuna := Column;
   cOrdem := Column.FieldName;

   qVisaoMovimento.Close;
   qVisaoMovimento.SQL.Clear;
   qVisaoMovimento.SQL.Add( ' SELECT * FROM ( ' + DM.sqlMovimento + ' ) X WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
   qVisaoMovimento.SQL.Add( ' AND TIPOMOVIMENTO = ' + QuotedStr( fMain.TipoMov ) );

   if SqlBotao <> '' then
      qVisaoMovimento.sql.Add( ' AND ' + SqlBotao );

   if (deDataInicial.Date > 0) and (deDataFinal.Date > 0) then
   begin
     qVisaoMovimento.SQL.Add( ' AND DATAEMISSAO >= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataInicial.Date))) );
     qVisaoMovimento.SQL.Add( ' AND DATAEMISSAO <= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataFinal.Date))) );
   end;

   if not cbDesdobramentos.Checked then
     qVisaoMovimento.SQL.Add( ' AND X.IDMOV = X.IDMOVORIGEM ')
   else
      qVisaoMovimento.SQL.Add( ' AND X.IDMOV IN (SELECT MAX(IDMOV) FROM CRMMOVIMENTO WHERE CODCOLIGADA = X.CODCOLIGADA AND IDMOVORIGEM = X.IDMOVORIGEM) ');

   if SqlWhere <> '' then
      qVisaoMovimento.SQL.Add( ' AND ' + SqlWhere );

   if flag = 1 then
   begin
      qVisaoMovimento.SQL.Add( ' ORDER BY ' + cOrdem );
      flag := 0;
   end
   else
   if flag = 0 then
   begin
     qVisaoMovimento.SQL.Add( ' ORDER BY ' + cOrdem + ' DESC');
     flag := 1;
   end;

   qVisaoMovimento.Open;

   For i := 0 to dbgGrid.Columns.Count -1 do
     dbgGrid.Columns[i].Title.Font.Color := clNavy;

   dbgGrid.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj ( dbgGrid, True, flag );
end;


procedure TfVisaoMovimento.SpeedButton1Click(Sender: TObject);
begin

  SqlBotao := ' ( STATUS = ''A'' ) ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimento.SpeedButton2Click(Sender: TObject);
begin

  SqlBotao := ' STATUS = ''P'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimento.SpeedButton3Click(Sender: TObject);
begin

  SqlBotao := ' STATUS = ''F'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimento.SpeedButton4Click(Sender: TObject);
begin
  SqlBotao := ' STATUS = ''C''  ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimento.SpeedButton5Click(Sender: TObject);
begin
  SqlBotao := ' STATUS IN ( ''F'', ''A'', ''C'', ''M'', ''N'',''I'',''P'',''R'',''O'' ) AND FRETEEMITIDO = 1 ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimento.qVisaoItensAfterScroll(DataSet: TDataSet);
begin
    DM.qItens.Close;
    DM.qItens.Params[0].Value := fMain.Empresa;
    DM.qItens.Params[1].Value := qVisaoMovimentoIDMOV.Value;
    DM.qItens.Params[2].Value := qVisaoItensNSEQITMMOV.Value;
    DM.qItens.Open;
end;

procedure TfVisaoMovimento.Estorno1Click(Sender: TObject);
begin
   dm.QAux2.Close;
   dm.qaux2.sql.Clear;
   dm.qaux2.sql.Add( ' SELECT STATUS, CODTMV FROM TMOV WHERE IDMOV = ' + INTTOSTR( qVisaoMovimentoIDMOVGERADO.AsInteger ) );
   dm.qaux2.SQL.Add( ' AND CODCOLIGADA = ' + INTTOSTR( fMain.Empresa ) );
   dm.QAux2.Open;

   if ( qVisaoMovimentoSTATUS.Value <> 'F' ) and ( qVisaoMovimentoSTATUS.Value <> 'O' ) then
   begin
     Application.MessageBox('[00502] - Aviso: Movimento não Integrado !', 'CRMi', MB_OK+MB_ICONINFORMATION);
     exit;
   end;

   DM.QAux.Close;
   DM.QAux.SQL.Clear;
   DM.QAux.SQL.Add( ' SELECT * FROM TMOVRELAC WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
   DM.QAux.SQL.Add( ' AND IDMOVORIGEM = ' + IntToStr(qVisaoMovimentoIDMOVGERADO.AsInteger) );
   DM.QAux.Open;

   IF NOT ( DM.QAux.IsEmpty ) THEN
   BEGIN
     Application.MessageBox('Aviso: Movimento não pode ser estornado pois existem movimentos'+#13+
                            ' desdobrados no RM Nucleus !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
     exit;
   END;

   if ( dm.qaux2.FieldByName('STATUS').VALUE = 'A' ) or ( dm.qaux.IsEmpty ) THEN
   BEGIN
     if ( Application.MessageBox( '[00502] - Aviso: Deseja estornar o Movimento Selecionado ?', 'CRMi', MB_YESNO+MB_ICONINFORMATION )= mrYes ) then
     begin
       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete titmmovhistorico where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete titmmovrelac where codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmovorigem in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete titmmovcompl where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete TITMLOTEPRD where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete titmmov where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete ttrbmov where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete tmovhistorico where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete tmovcompl where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete tmovrelac where codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmovdestino in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete tmov where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete crmttrbmov where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete CRMLANCAMENTO where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete crmitmmovimento where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete CRMRELAC where CODCOLORIGEM = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and IDMOVORIGEM = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete crmmovimento where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmovdesdobra = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' update crmmovimento set status = ''P'' , idmovgerado = null ');
       dm.qaux.sql.Add( ' WHERE idmov = ' + INTTOSTR( qVisaoMovimentoIDMOV.AsInteger ) );
       dm.qaux.sql.Add( '   AND codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       DM.QAux.ExecSQL;
     end;
   END
   ELSE
     SHOWMESSAGE( '[000299] - Aviso: Movimento não pode ser estornado, pois o movimento '+ INTTOSTR( qVisaoMovimentoIDMOVGERADO.AsInteger ) +' no Tipo Mov ' + DM.QAux2.FIELDBYNAME( 'CODTMV' ).AsString + ' já está faturado !' );

  sbAtualizarClick( Sender );

end;

procedure TfVisaoMovimento.sbCancelarClick(Sender: TObject);
begin
//   if dbgGrid.SelectedRows.Count = 0 then
//   begin
//    Application.MessageBox('Aviso: Nenhum movimento a selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
  if qVisaoMovimento.IsEmpty then
    Exit;
//   end;

   DM.QAux.Close;
   DM.QAux.SQL.Clear;
   DM.QAux.SQL.Add( ' SELECT * FROM TMOVRELAC WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
   DM.QAux.SQL.Add( ' AND IDMOVORIGEM = ' + IntToStr(qVisaoMovimentoIDMOVGERADO.AsInteger) );
   DM.QAux.Open;

   IF NOT ( DM.QAux.IsEmpty ) THEN
   BEGIN
     Application.MessageBox('Aviso: Movimento não pode ser estornado pois existem movimentos'+#13+
                            ' desdobrados no RM Nucleus !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
     exit;
   END;

   if qVisaoMovimentoIDMOVGERADO.AsInteger > 0 then
   begin
     Application.MessageBox('Aviso: Movimento Aprovado não pode ser Cancelado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
     exit;
   end;

   if (Application.MessageBox('Aviso: Cancelar o registro selecionado?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
   begin

     DM.QAux.Close;
     DM.QAux.SQL.Clear;
     DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET STATUS = ''C'', IDMOVGERADO = NULL WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
     DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
     DM.QAux.ExecSQL;

     sbAtualizarClick(Sender);
   END;

end;

procedure TfVisaoMovimento.mnuOrcAprovarClick(Sender: TObject);
begin
  sbFaturarClick( Sender );
end;

procedure TfVisaoMovimento.FormCreate(Sender: TObject);
begin
  EmitindoNota := False;
  EntregaTerceiro := False;
  InsereTMOVRELAC := False;
  DesbloquearMovimento1.Enabled := fMain.A060218.Enabled;

// CONSULTA ESTOQUE
  SQLESTOQUE := ' SELECT * FROM TTMVSERIE A, TTMV B ';
  SQLESTOQUE := SQLESTOQUE + ' WHERE A.CODTMV = B.CODTMV ';
  SQLESTOQUE := SQLESTOQUE + ' AND A.CODCOLIGADA = B.CODCOLIGADA ';
  SQLESTOQUE := SQLESTOQUE + ' AND A.PRINCIPAL = 1 ';
  SQLESTOQUE := SQLESTOQUE + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVESTOQUE FROM CRMPARAMETROS ';
  SQLESTOQUE := SQLESTOQUE + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa )+' ) ';
  SQLESTOQUE := SQLESTOQUE + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) ;

// CONSULTA COMPRAS
  SQLCOMPRAS := ' SELECT * FROM TTMVSERIE A, TTMV B ';
  SQLCOMPRAS := SQLCOMPRAS + ' WHERE A.CODTMV = B.CODTMV ';
  SQLCOMPRAS := SQLCOMPRAS + ' AND A.CODCOLIGADA = B.CODCOLIGADA ';
  SQLCOMPRAS := SQLCOMPRAS + ' AND A.PRINCIPAL = 1 ';
  SQLCOMPRAS := SQLCOMPRAS + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVCOMPRA FROM CRMPARAMETROS ';
  SQLCOMPRAS := SQLCOMPRAS + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa )+' ) ';
  SQLCOMPRAS := SQLCOMPRAS + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa );

// CONSULTA NF PRINCIPAL
  SQLPRINCIPAL := ' SELECT * FROM TTMVSERIE A, TTMV B ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' WHERE A.CODTMV = B.CODTMV ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVMAE FROM CRMPARAMETROS ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa );
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODCOLIGADA = B.CODCOLIGADA ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.PRINCIPAL = 1 ';

// CONSULTA NF FRETE
  SQLFRETE := ' SELECT * FROM TTMVSERIE A, TTMV B ';
  SQLFRETE := SQLFRETE + ' WHERE A.CODTMV = B.CODTMV ';
  SQLFRETE := SQLFRETE + ' AND A.CODCOLIGADA = B.CODCOLIGADA ';
  SQLFRETE := SQLFRETE + ' AND A.PRINCIPAL = 1 ';
  SQLFRETE := SQLFRETE + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVFRETE FROM CRMPARAMETROS ';
  SQLFRETE := SQLFRETE + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ';
  SQLFRETE := SQLFRETE + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa );

// CONSULTA NF CLASSE CLIENTE
  SQLCLASSE := ' SELECT * FROM TTMVSERIE A, TTMV B ';
  SQLCLASSE := SQLCLASSE + ' WHERE A.CODTMV = B.CODTMV ';
  SQLCLASSE := SQLCLASSE + ' AND A.CODCOLIGADA = B.CODCOLIGADA ';
  SQLCLASSE := SQLCLASSE + ' AND A.PRINCIPAL = 1 ';
  SQLCLASSE := SQLCLASSE + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVCLASSE FROM CRMPARAMETROS ';
  SQLCLASSE := SQLCLASSE + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ';
  SQLCLASSE := SQLCLASSE + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa );

// CONSULTA NF REMESSA
  SQLREMESSA := ' SELECT * FROM TTMVSERIE A, TTMV B ';
  SQLREMESSA := SQLREMESSA + ' WHERE A.CODTMV = B.CODTMV  ';
  SQLREMESSA := SQLREMESSA + ' AND A.CODCOLIGADA = B.CODCOLIGADA  ';
  SQLREMESSA := SQLREMESSA + ' AND A.PRINCIPAL = 1  ';
  SQLREMESSA := SQLREMESSA + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVREMESSA FROM CRMPARAMETROS  ';
  SQLREMESSA := SQLREMESSA + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ';
  SQLREMESSA := SQLREMESSA + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa );

// CONSULTA NF Venda Ordem
  sqlVendaOrdem := ' SELECT * FROM TTMVSERIE A, TTMV B ';
  sqlVendaOrdem := sqlVendaOrdem + ' WHERE A.CODTMV = B.CODTMV ';
  sqlVendaOrdem := sqlVendaOrdem + ' AND A.CODCOLIGADA = B.CODCOLIGADA ';
  sqlVendaOrdem := sqlVendaOrdem + ' AND A.PRINCIPAL = 1 ';
  sqlVendaOrdem := sqlVendaOrdem + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVVENDAORDEM FROM CRMPARAMETROS ';
  sqlVendaOrdem := sqlVendaOrdem + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ';
  sqlVendaOrdem := sqlVendaOrdem + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa );

  // CONSULTA NF Venda Ordem
  sqlRemessaVO := ' SELECT * FROM TTMVSERIE A, TTMV B ';
  sqlRemessaVO := sqlRemessaVO + ' WHERE A.CODTMV = B.CODTMV ';
  sqlRemessaVO := sqlRemessaVO + ' AND A.CODCOLIGADA = B.CODCOLIGADA ';
  sqlRemessaVO := sqlRemessaVO + ' AND A.PRINCIPAL = 1 ';
  sqlRemessaVO := sqlRemessaVO + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVSIMPLESREMESSAVO FROM CRMPARAMETROS ';
  sqlRemessaVO := sqlRemessaVO + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ';
  sqlRemessaVO := sqlRemessaVO + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa );

  DM.qTUND.Close;
  DM.qTUND.Open;
end;

procedure TfVisaoMovimento.sbAprovarClick(Sender: TObject);
var i:integer;
    cId, NumeroPedidoEmbracal, Historico: String;
    qryItmPedido : TQuery;
begin
  if qVisaoMovimento.IsEmpty then
    Exit;

  if PedidoVencido(qVisaoItensIDMOV.AsInteger) then
  begin
    Application.MessageBox('Atenção, movimento já vencido!', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if Trim(qVisaoMovimentoNUMEROCONSULTASERASA.AsString) = '' then
  begin
    Application.MessageBox('Atenção, favor informar o Nº de Consulta Serasa!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;


  cId := inttostr( qVisaoMovimentoIDMOV.AsInteger ) ;

  if Trim(cId) = '' then
    Exit;

  IdPedidoVinculo := 0;
  
  if ( Application.MessageBox( 'Aviso: Deseja Aprovar o Pedido?','CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
  begin
    if (qVisaoMovimentoIDTIPONF.AsInteger = DM.qParTotal.FieldByName('CODTMVSIMPLESREMESSAENTERC').AsInteger) and (qVisaoMovimentoIDMOVVINCULADO.AsInteger = 0) then
    begin
      IdPedidoVinculo := 0;

      Application.CreateForm(TfPesquisaMovimentoVinculo, fPesquisaMovimentoVinculo);
      fPesquisaMovimentoVinculo.ShowModal;

      if IdPedidoVinculo = 0 then
      begin
        Application.MessageBox('Pedido não aprovado por falta de vínculo!', 'CRMi', MB_ICONWARNING);
        Abort;
      end;
    end;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;

    if idPedidoVinculo <> 0 then
    begin
      DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET STATUS = ''O'', IDMOVVINCULADO = ' + IntToStr(IdPedidoVinculo));

      DM.AlimentaSaldoVenda(qVisaoMovimentoIDMOV.AsInteger, IdPedidoVinculo, 'V', qVisaoMovimentoQUANTIDADETOTAL.AsFloat);
    end
    else
      DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET STATUS = ''P'' ' );

//    DM.QAux.SQL.Add( ' , CODUSUARIOAPROVACAO = ' + QuotedStr(fMain.Usuario) );
//    DM.QAux.SQL.Add( ' , DATAAPROVACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:MM:SS', now)) );

    if idPedidoVinculo <> 0 then
    begin
      Historico := qVisaoMovimentoHISTORICOLONGO.AsString;
      NumeroPedidoEmbracal := RetornaNumeroPedidoEmbracal(IdPedidoVinculo);

      if Trim(NumeroPedidoEmbracal) <> '' then
      begin
        Historico := Historico + #13 + #13 + 'PEDIDO ' + NumeroPedidoEmbracal;
        DM.QAux.SQL.Add( ' , HISTORICOLONGO = ' + QuotedStr(Historico));
      end;
    end;

    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDMOV IN( ' + cId + ' ) ' );

    try
      DM.QAux.ExecSQL;

    qryItmPedido := TQuery.Create(nil);
    qryItmPedido.DatabaseName := DM.CRM.DatabaseName;

    qryItmPedido.Close;
    qryItmPedido.SQL.Clear;
    qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD FROM CRMITMMOVIMENTO A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + DM.qMovimentoIDMOV.AsString );
    qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
    qryItmPedido.Open;
                                                                                                                                                                               { ALTERAÇÃO NOVA ROTINA COOPERCITRUS }
    IF ((fMain.TipoMov = '2') and (qryItmPedido.FieldByName('CODIGOPRD').AsString = '01.00001')) and (DM.qMovimentoIDTIPONF.Value <> 4) and (DM.qMovimentoIDTIPONF.Value <> 3) {and (DM.qMovimentoIDTIPONF.Value <> 7)} THEN
    BEGIN
      try
//        verificaPedido( DM.qMovimentoIDMOV.AsInteger, DM.qMovimentoIDMOVGERADO.AsInteger );
        dmEmail.MandaEmailPedidoEmbracal(ExtractFilePath(Application.ExeName) + 'Anexos\Pedido.PDF', DM.EmailEnvioPedidos, DM.qMovimentoIDMOV.AsInteger);
//        DM.AtualizaEmailEnvioNFe(DM.qMovimentoCODCFO.AsString);
      except
//        if DM.IntegraDelphi then
//          Application.MessageBox( ' Erro: Pedido não gerado no SGA! ', 'Erro', MB_OK or MB_ICONHAND );
      end;
    END;

    qryItmPedido.Close;
    qryItmPedido.Free;

      if (qVisaoMovimentoFLAGOPERACAOTERCEIRO.AsString = 'S') and (IdPedidoVinculo = 0) then
        DM.AlimentaSaldoVenda(qVisaoMovimentoIDMOV.AsInteger, qVisaoMovimentoIDMOV.AsInteger, 'O', qVisaoMovimentoQUANTIDADETOTAL.AsFloat);

      Application.MessageBox( 'Aviso: Aprovado com Sucesso!', 'CRMi', MB_OK or MB_ICONINFORMATION );
    except
      Application.MessageBox( 'Aviso: Erro na aprovação! Contate o Administrador', 'CRMi', MB_OK or MB_ICONWARNING );
    end;

  end;
  sbAtualizarClick(Sender);
end;

procedure TfVisaoMovimento.AdvGlowButton2Click(Sender: TObject);
var i:integer;
    cId: String;
begin
//  if dbgGrid.SelectedRows.Count = 0 then
//  begin
//    Application.MessageBox( 'Aviso: Selecione pelo menos um pedido para Reprovar!','CRMi', MB_OK or MB_ICONEXCLAMATION );
  if qVisaoMovimento.IsEmpty then
    Exit;
//  end;

//  if dbgGrid.SelectedRows.Count > 0 then
//  begin
//    for i := 0 to dbgGrid.SelectedRows.Count - 1 do
//    begin
//      qVisaoMovimento.GotoBookmark(pointer(dbgGrid.SelectedRows.Items[i]));

//      if cId <> '' then cId := cId + ' , ';
         cId := cId + inttostr( qVisaoMovimentoIDMOV.AsInteger ) ;
//    end;
//  end;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMMOVIMENTO ' );
  DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND IDMOV IN( ' + cId + ' ) ' );
  DM.QAux.SQL.Add( ' AND STATUS IN ( ''F'', ''I'' ) ' );
  DM.QAux.Open;

  IF not DM.QAux.IsEmpty THEN
  BEGIN
    Application.MessageBox( 'Aviso: Existem pedidos finalizados na seleção, Verifique !','CRMi', MB_OK or MB_ICONEXCLAMATION );
    Exit;
  END;  

  if ( Application.MessageBox( 'Aviso: Deseja Reprovar o Pedido?','CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
  begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET STATUS = ''R'' ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDMOV IN( ' + cId + ' ) ' );
    try
      DM.QAux.ExecSQL;

      Application.MessageBox( 'Aviso: Reprovado com Sucesso!', 'CRMi', MB_OK or MB_ICONINFORMATION );
    except
      Application.MessageBox( 'Aviso: Erro na Reprovação! Contate o Administrador', 'CRMi', MB_OK or MB_ICONWARNING );
    end;

  end;
  sbAtualizarClick( Sender );
end;

procedure TfVisaoMovimento.AdvGlowButton1Click(Sender: TObject);
var EmailNFe : String;
begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  if PedidoVencido(qVisaoItensIDMOV.AsInteger) then
  begin
    Application.MessageBox('Atenção, Movimento já vencido!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  if qVisaoMovimentoIDNAT.AsString = '' then
  begin
    Application.MessageBox('Atenção movimento sem Natureza da Operação!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  fMain.statusMov := qVisaoMovimentoSTATUS.AsString;

  with DM do
  begin
    QAux2.Close;
    QAux2.SQL.Clear;
    QAux2.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    QAux2.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );
    QAux2.Open;

    if (QAux2.FieldByName('IDTIPONF').AsString <> qParTotal.FieldByName('CODTMVSIMPLESREMESSAENTERC').AsString) and
       ((QAux2.FieldByName('STATUS').AsString = 'O') and (QAux2.FieldByName('FLAGOPERACAOTERCEIRO').AsString = 'S')) then
    begin
      Application.MessageBox('Atenção, este Movimento não pode ser' + #13 +
                             'pesado por ser Venda Ordem para terceiro!', 'CRMi', MB_ICONWARNING);
      Abort;
    end
    else if QAux2.FieldByName('BLOQUEIO').AsString = 'S' then
    begin
      Application.MessageBox('Atenção, este Movimento não pode ser' + #13 +
                             'pesado pois encontra-se em faturamento!', 'CRMi', MB_ICONWARNING);
      Abort;
    end;
  end;

  with DM do
  begin
    QAux2.Close;
    QAux2.SQL.Clear;
    QAux2.SQL.Add( ' SELECT * FROM FCFO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    QAux2.SQL.Add( ' AND CODCFO = ' + QuotedStr( qVisaoMovimentoCODCFO.AsString) );
    QAux2.Open;

    EmailNFe := QAux2.FieldByName('EMAIL').AsString;

    if QAux2.FieldByName('CFOIMOB').AsInteger = 1 then
    begin
      Application.MessageBox('Atenção, cliente deste movimento encontra-se bloqueado!' + #13 +
                             'Favor entrar em contato com o administrativo.', 'CRMi', MB_ICONWARNING);
      Abort;
    end;
  end;

  if qVisaoMovimentoIDTIPONF.Value = 2 then
  begin
    Application.MessageBox('Atenção, pedido de Venda Ordem não pode ser pesado!', 'CRMi', mb_ICONWARNING);
    Abort;
  end
  else if Trim(qVisaoMovimentoIDNAT.AsString) = '' then
  begin
    Application.MessageBox(' Aviso: Natureza da Operação em Branco !', 'CRMi', MB_ICONWARNING or MB_OK);
    Abort;
  end;

  dm.QAux2.Close;
  dm.QAux2.SQL.Clear;
  dm.QAux2.SQL.Add( ' SELECT MENSAGEMPESAGEM MSGBLOQUEIO FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  dm.QAux2.SQL.Add( ' AND IDMOV = ' + IntToStr( DM.qItensIDMOV.AsInteger ) );
  DM.QAux2.Open;

  IF ( AllTrim( DM.QAux2.FieldByName( 'MSGBLOQUEIO' ).AsString ) <> '' ) THEN
  begin
    if ( Application.MessageBox( PChar( ' Aviso: ' + DM.QAux2.FieldByName( 'MSGBLOQUEIO' ).AsString + '. Deseja Continuar?' ), 'CRMi', MB_YESNO or MB_ICONQUESTION  ) = mrNo ) then
       Exit;
  end;

  if Trim(EmailNFe) = '' then
    Application.MessageBox('Atenção, cliente sem e-mail cadastrado para envio de NF-e!', 'CRMi', MB_ICONWARNING);

  fMain.tipopesagem := '2';

  dm.qControleBalanca.Close;
  dm.qControleBalanca.Params[0].Value := fMain.Empresa;
  dm.qControleBalanca.Params[1].Value := qVisaoItensIDPESAGEM.AsInteger;
  dm.qControleBalanca.Open;

  DM.qControleBalanca.RequestLive := true;

  if fMain.TipoMov = '3' then
     fMain.Movimento := 'ENTRADA'
  else
     fMain.Movimento := 'SAÍDA';

  fMain.codloc := DM.qVisaoItens1CODLOC.AsString;

  if qVisaoItens.IsEmpty then
  begin
    Application.MessageBox( 'Aviso: Selecione pelo menos um item para pesagem!', 'CRMi', MB_OK or MB_ICONINFORMATION );
    Exit;
  end;

  with DM do
  begin
    QAux2.Close;
    QAux2.SQL.Clear;
    QAux2.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE STATUS IN (''P'', ''O'') AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    QAux2.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );
    QAux2.Open;

    if QAux2.IsEmpty then
    begin
      Application.MessageBox( 'Atenção, favor atualizar a pesquisa antes de prosseguir!', 'CRMi', MB_OK + MB_ICONWARNING);
      Exit;
    end;
  end;

  with DM do
  begin
    QAux2.Close;
    QAux2.SQL.Clear;
    QAux2.SQL.Add( ' UPDATE CRMMOVIMENTO SET BLOQUEIO = ''S'' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    QAux2.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );
    QAux2.ExecSQL;
  end;

  if dm.qItensIDPESAGEM.AsInteger = 0 then
      DM.qControleBalanca.Append;

  if fCadastroControleBalanca = nil then
  begin
    Application.CreateForm( TfCadastroControleBalanca, fCadastroControleBalanca );
    fMain.AdicionaMenu( fCadastroControleBalanca );
    fCadastroControleBalanca.ShowModal;
  end
  else
    fCadastroControleBalanca.ShowModal;
end;

procedure TfVisaoMovimento.EnviaFrete1Click(Sender: TObject);
var serie, codtmv, nummov, codcfo, varCST : string;
    qSelItem, qUpdate: TQuery ;
    VRFRETE,PESO, vlTotalItem, valorttrb: REAL;
    nSeq, idprd, codcolcfo: integer;
begin
  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLFRETE );
  DM.QAux.Open;

  qSelItem := TQuery.Create(nil);
  qSelItem.DatabaseName := DM.CRM.DatabaseName;

  qUpdate := TQuery.Create(nil);
  qUpdate.DatabaseName := DM.CRM.DatabaseName;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Frete não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  serie:=  DM.QAux.FieldByName( 'SERIE' ).AsString;
  codtmv :=  DM.QAux.FieldByName( 'CODTMV' ).AsString;

  if ( Application.MessageBox( 'Aviso: Deseja Realmente Gerar o Frete?', 'CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
  begin
    dm.QAux.close;
    dm.QAux.SQL.Clear;
    dm.QAux.SQL.Add( ' SELECT CODCFO, CODCOLCFO FROM CRMTRANSPORTADORA WHERE CODTRANSPORTADORA = ' + QuotedStr( qVisaoMovimentoCODTRA.AsString ) );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA =  ' + IntToStr( fMain.Empresa ) );
    DM.QAux.Open;

    codcfo := DM.QAux.FIELDBYNAME( 'CODCFO' ).AsString;

    codcolcfo := DM.QAux.FIELDBYNAME('CODCOLCFO' ).AsInteger;

    idmov := valorAutomatico('IDMOV', 'T');

    CorrigeNotaPulada(EspacosDir( serie, 3) + '00000', 'T', RetornaMascaraMovimento(codtmv), serie);

    nummov := FormatFloat(RetornaMascaraMovimento(codtmv), ValorAutomatico(EspacosDir( serie, 3) + '00000', 'T'));
//    nummov := ZerosEsq(IntToStr(ValorAutomatico(EspacosDir( serie, 3) + RetornaMascaraMovimento(codtmv), 'T')),6);
//    nummov := ZerosEsq(IntToStr(ValorAutomatico(EspacosDir( serie, 3) + '00000', 'T')),6);

    qSelItem.Close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' SELECT SUM( ( A.PESOLIQUIDOTOTAL /1000 ) * C.VRUNITFRETE ) VRFRETE, SUM( A.PESOLIQUIDOTOTAL ) PESO FROM CRMITMMOVIMENTO A, CRMINDEX B, CRMITMINDEX C WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND A.CODCOLIGADA = B.CODCOLIGADA AND A.CODCOLIGADA = C.CODCOLIGADA AND A.IDPRD = C.IDPRD AND B.IDINDEX = C.IDINDEX ' );
    qSelItem.SQL.Add( ' AND B.CODCFO = ' + QuotedStr( qVisaoMovimentoCODCFO.AsString ) );
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
    qSelItem.Open;

    { CST }
    try
      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add(' SELECT ''0'' + ISNULL(B.SITTRIBUTARIA, ''00'') CODCST ' +
                      '   FROM DNATUREZA A, DREGRAICMS B ' +
                      '  WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                      '    AND A.IDREGRAICMS = B.IDREGRAICMS ' +
                      '    AND A.IDNAT = ' + qSelItem.FieldByName('IDNAT').AsString);
      DM.QAux.Open;

      varCST := DM.QAux.FieldByName('CODCST').AsString;
    except
      varCST := '000';
    end;

    VRFRETE := qSelItem.FieldByName( 'VRFRETE' ).AsFloat;

    PESO := qSelItem.FieldByName( 'PESO' ).AsFloat;

    InsertMov('TMOV', 'CODCOLIGADA;IDMOV;CODFILIAL;CODLOC;CODCFO;CODCFONATUREZA;NUMEROMOV;SERIE;CODTMV;TIPO;STATUS;DATAEMISSAO;' +
                      'DATASAIDA;NORDEM;CODCPG;VALORBRUTO;VALORLIQUIDO;VALOROUTROS;CODMOEVALORLIQUIDO;DATAMOVIMENTO;' +
                      'FRETECIFOUFOB;CODTRA;CODCFOAUX;CODUSUARIO;DATAENTREGA;USUARIOCRIACAO;DATACRIACAO;VALORBRUTOINTERNO;' +
                      'CODCOLCFO;INTEGRAAPLICACAO;CODTDO;STATUSEXPORTCONT;VALORFRETE;HORASAIDA;DATACONTABILIZACAO;COMISSAOREPRES;INDUSOOBJ;ABATIMENTOICMS;VALORDESCCONDICIONAL;VALORDESPCONDICIONAL;VALORMERCADORIAS',
                      VarArrayOf( [ fMain.Empresa, idmov, qVisaoMovimentoCODFILIAL.Value, '01', codcfo,
                                    codcfo, nummov, serie , codtmv , 'A', 'A',
                                    FormatDateTime('YYYY-MM-DD', Now), FormatDateTime('YYYY-MM-DD', Now),
                                    qVisaoMovimentoNORDEM.Value, qVisaoMovimentoCODCPG.Value,
                                    StringReplace(StringReplace(FloatToStr(VRFRETE), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    StringReplace(StringReplace(FloatToStr(VRFRETE), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    StringReplace(StringReplace(FloatToStr(VRFRETE), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    'R$', FormatDateTime('MM/DD/YYYY', trunc(now)), 0, CODTRA, 'CXXXXXXXXXX',
                                    fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(qVisaoMovimentoDATAENTREGA.Value)),
                                    fMain.Usuario, FormatDateTime('MM/DD/YYYY HH:NN:SS', now),
                                    StringReplace(StringReplace(FloatToStr(VRFRETE), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    codcolcfo, 'T', 'NF', 0, qVisaoMovimentoVALORFRETEFOB.AsFloat, FormatDateTime('MM/DD/YYYY HH:NN:SS', Now),
                                    FormatDateTime('MM/DD/YYYY', Now), 0, 0, 0, 0, 0, 0
                                    ] ));

    InsertMov('TMOVCOMPL', 'CODCOLIGADA;IDMOV;NFENVIADA',
               VarArrayOf( [fMain.Empresa, idmov, 0] ), False);

    if (RetornaTipoContribuinteCliente(CODCFO, fMain.Empresa) = 0) and
       (Pos('ARGILA', RetornaNomeProduto(DM.qParTotal.FieldByName('IDPRD').AsInteger, fMain.Empresa)) = 0) then
      InsertMov('TMOVFISCAL', 'CODCOLIGADA;IDMOV;OPERACAOCONSUMIDORFINAL;OPERACAOPRESENCIAL;DATAINICIOCREDITO;CONTRIBUINTECREDENCIADO',
                 VarArrayOf( [fMain.Empresa, idmov, 1, 1, FormatDateTime('MM/DD/YYYY', Now), 0] ), False)
    else
      InsertMov('TMOVFISCAL', 'CODCOLIGADA;IDMOV;OPERACAOCONSUMIDORFINAL;OPERACAOPRESENCIAL;DATAINICIOCREDITO;CONTRIBUINTECREDENCIADO',
                 VarArrayOf( [fMain.Empresa, idmov, 0, 1, FormatDateTime('MM/DD/YYYY', Now), 0] ), False);

    if qVisaoMovimentoHISTORICOLONGO.Value <> '' then
    begin
      InsertMov('TMOVHISTORICO', 'CODCOLIGADA;IDMOV;HISTORICOLONGO',
                                 VarArrayOf( [ fMain.Empresa, idmov, qVisaoMovimentoHISTORICOLONGO.Value] ));
    end;

    nseq := 1;

    idprd := DM.qParTotal.FieldByName('IDPRD').AsInteger;

    InsertMov('TITMMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;NUMEROSEQUENCIAL;IDPRD;QUANTIDADE;PRECOUNITARIO;DATAEMISSAO;' +
                         'CODUND;QUANTIDADEARECEBER;DATAENTREGA;QUANTIDADEORIGINAL;VALORTOTALITEM;IDNAT;CST',
                         VarArrayOf( [ fMain.Empresa, idmov, nseq, nseq, idprd,
                                       StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                       StringReplace(StringReplace(FloatToStr(VRFRETE), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                       FormatDateTime('MM/DD/YYYY', trunc(now)),
                                       qSelItem.FieldByName('CODUND').AsString,
                                       StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                       FormatDateTime('MM/DD/YYYY', trunc(qVisaoMovimentoDATAENTREGA.Value)),
                                       StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                       StringReplace(StringReplace(FloatToStr(PESO * VRFRETE), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                       qSelItem.FieldByName('IDNAT').AsInteger, varCST ] )
                                       );

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE TITMMOV SET PRECOUNITARIO = ROUND ( PRECOUNITARIO, 2)'  );
    qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov));
    qUpdate.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr(nseq));
    qUpdate.ExecSQL;

    { FORMULA = TITMMOVFISCAL.VLRTOTTRIB = ((TITMMOV.QUANTIDADE*TITMMOV.PRECOUNITARIO) * (TPRDFISCAL.ALIQTOTTRIB/100)) }
    if TipoMovimentoCategoriaVendas(fMain.Empresa, codtmv) then
      InsertMov( 'TITMMOVFISCAL', 'CODCOLIGADA;IDMOV;NSEQITMMOV;VALORIBPTFEDERAL;VALORIBPTESTADUAL;VALORIBPTMUNICIPAL;CHAVEIBPT;VLRTOTTRIB ',
                 VarArrayOf( [fMain.Empresa, idmov, nseq,
                 ((PESO * RoundTo(VRFRETE, -2)) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTFEDERAL') / 100)),
                 ((PESO * RoundTo(VRFRETE, -2)) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTESTADUAL') / 100)),
                 ((PESO * RoundTo(VRFRETE, -2)) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTMUNICIPAL') / 100)),
                 RetornaCampoAliquotaProduto(fMain.Empresa, idprd, 'CHAVEIBPT'),
                 ((PESO * RoundTo(VRFRETE, -2)) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTFEDERAL') / 100)) +
                 ((PESO * RoundTo(VRFRETE, -2)) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTESTADUAL') / 100)) +
                 ((PESO * RoundTo(VRFRETE, -2)) * (RetornaAliquotaProduto(fMain.Empresa, idprd, 'ALIQIBPTMUNICIPAL') / 100))
                 ] ), False);

    InsertMov( 'TITMMOVCOMPL', 'CODCOLIGADA;IDMOV;NSEQITMMOV;XPED',
               VarArrayOf( [fMain.Empresa, idmov, nseq, qVisaoMovimentoNUMPROCESSO.AsString] ), False);

    qSelItem.close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' SELECT SUM(VALORTOTALITEM) TOT FROM TITMMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
    qSelItem.Open;

    vlTotalItem := qSelItem.FieldByName('TOT').AsFloat;

    qSelItem.close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' SELECT SUM(VALOR) TOT FROM TTRBMOV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
    qSelItem.Open;

    valorttrb := qSelItem.FieldByName('TOT').AsFloat;

    qSelItem.close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' UPDATE TMOV SET VALORBRUTO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
    qSelItem.SQL.Add( ' , VALOROUTROS = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
    qSelItem.SQL.Add( ' , VALORLIQUIDO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem + valorttrb), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
    qSelItem.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
    qSelItem.ExecSQL;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE TMOV SET VALORBRUTO = ROUND ( VALORBRUTO, 2)'  );
    qUpdate.SQL.Add( ' , VALOROUTROS = ROUND ( VALORBRUTO, 2)'  );
    qUpdate.SQL.Add( ' , VALORLIQUIDO = ROUND ( VALORLIQUIDO, 2)'  );
    qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov));
    qUpdate.ExecSQL;

    if TipoMovimentoCategoriaVendas(fMain.Empresa, codtmv) then
      geraFinanceiro( idmov, codtmv, True ); {***NOVA ROTINA CONFIRMAR SE É NECESSÁRIA AQUI!***}

    qSelItem.Close;
    qSelItem.Free;

    qUpdate.Close;
    qUpdate.Free;

  end;

  DM.AlinhaValoresNotaFiscal(idmov);
end;

procedure TfVisaoMovimento.SpeedButton6Click(Sender: TObject);
begin
  SqlBotao := ' STATUS = ''I'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimento.sbCancelClick(Sender: TObject);
var i: integer;
    cId, cIdDelphi: String;
    qUpdateIB : TQuery;

    function RetornaIdDelphi(IdMov: Integer): Integer;
    var QueryDelphi : TQuery;
    begin
      QueryDelphi := TQuery.Create(Self);
      QueryDelphi.DatabaseName := DM.CRM.DatabaseName;

      with QueryDelphi do
      begin
        Close;
        SQL.Clear;
        SQL.Add(' SELECT NPEDIDO FROM CRMRELMOVIMENTODELPHI WHERE IDMOV = ' + IntToStr(IdMov));
        Open;

        Result := FieldByName('NPEDIDO').AsInteger;
      end;

      QueryDelphi.Free;
    end;
begin
  if qVisaoMovimento.IsEmpty then
    Exit;

  cId := '';
  cIdDelphi := '';

//  if dbgGrid.SelectedRows.Count = 0 then
//  begin
//    Application.MessageBox( 'Aviso: Selecione pelo menos um pedido para o Cancelamento !','CRMi', MB_OK or MB_ICONEXCLAMATION );
//    Exit;
//  end;

//  if dbgGrid.SelectedRows.Count > 0 then
//  begin
//    for i := 0 to dbgGrid.SelectedRows.Count - 1 do
//    begin
//      qVisaoMovimento.GotoBookmark(pointer(dbgGrid.SelectedRows.Items[i]));

//      if cId <> '' then
//        cId := cId + ' , ';

      cId := cId + inttostr( qVisaoMovimentoIDMOV.AsInteger ) ;


//      if cIdDelphi <> '' then
//        cIdDelphi := cIdDelphi + ' , ';

      cIdDelphi := cIdDelphi + inttostr( RetornaIdDelphi(qVisaoMovimentoIDMOV.AsInteger) ) ;
//    end;
//  end;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMPESAGEM ' );
  DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND IDMOV IN( ' + cId + ' ) ' );
  DM.QAux.Open;

  IF not DM.QAux.IsEmpty THEN
  BEGIN
    Application.MessageBox( 'Aviso: Pedido não pode ser cancelado, existem pesagens não transmitidas!','CRMi', MB_OK or MB_ICONEXCLAMATION );
    Exit;
  END;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMMOVIMENTO ' );
  DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND IDMOV IN( ' + cId + ' ) ' );
  DM.QAux.SQL.Add( ' AND STATUS IN ( ''F'', ''I'' ) ' );
  DM.QAux.Open;

  IF not DM.QAux.IsEmpty THEN
  BEGIN
    Application.MessageBox( 'Aviso: Existem pedidos finalizados na seleção, Verifique !','CRMi', MB_OK or MB_ICONEXCLAMATION );
    Exit;
  END;

  if ( Application.MessageBox( 'Aviso: Deseja Cancelar o Pedido?','CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
  begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET STATUS = ''C'' ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDMOV IN( ' + cId + ' ) ' );

    DM.qParTotal.Close;
    DM.qParTotal.Params[0].Value := fMain.Empresa;
    DM.qParTotal.Open;

    if DM.qParTotal.FieldByName('INTEGRADELPHI').AsString = 'S' then
      CancelaPedidoDelphi(cIdDelphi);

    try
      DM.QAux.ExecSQL;

      if qVisaoMovimentoFLAGOPERACAOTERCEIRO.AsString = 'S' then
        DM.AlimentaSaldoVenda(qVisaoMovimentoIDMOV.AsInteger, qVisaoMovimentoIDMOVVINCULADO.AsInteger, 'E', qVisaoMovimentoQUANTIDADETOTAL.AsFloat);

      Application.MessageBox( 'Aviso: Cancelado com Sucesso!', 'CRMi', MB_OK or MB_ICONINFORMATION );
    except
      Application.MessageBox( 'Aviso: Erro no Cancelamento! Contate o Administrador', 'CRMi', MB_OK or MB_ICONWARNING );
    end;

  end;
  sbAtualizarClick( Sender );
end;

procedure TfVisaoMovimento.SpeedButton8Click(Sender: TObject);
begin
  SqlBotao := ' STATUS = ''C'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimento.SpeedButton7Click(Sender: TObject);
begin
  SqlBotao := ' STATUS = ''R'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimento.InformacoesForm;
begin
  dm.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMDEFAULTUSUARIO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CODUSUARIO = ' + QuotedStr( fMain.Usuario ) );
  DM.QAux.SQL.Add( ' AND TAGGRID = ' + IntToStr( dbgGrid.Tag ) );
  DM.QAux.Open;

  IF DM.QAux.IsEmpty THEN
  BEGIN
    InsertMov( 'CRMDEFAULTUSUARIO', 'CODCOLIGADA;CODUSUARIO;TAGGRID;DATAINICIAL;DATAFINAL',
               VarArrayOf( [ fMain.Empresa, fMain.Usuario, dbgGrid.Tag,
                             FormatDateTime( 'MM/DD/YYYY', Trunc( deDataInicial.Date ) ),
                             FormatDateTime( 'MM/DD/YYYY', Trunc( deDataFinal.Date ) )
                              ] ) );
  END
  ELSE
  BEGIN
    dm.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE CRMDEFAULTUSUARIO SET DATAINICIAL = ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', Trunc( deDataInicial.Date ) ) ) );
    DM.QAux.SQL.Add( ' , DATAFINAL = ' + QuotedStr( FormatDateTime( 'MM/DD/YYYY', Trunc( deDataFinal.Date ) ) ) );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODUSUARIO = ' + QuotedStr( fMain.Usuario ) );
    DM.QAux.SQL.Add( ' AND TAGGRID = ' + IntToStr( dbgGrid.Tag ) );
    DM.QAux.ExecSQL;
  END;
end;
procedure TfVisaoMovimento.sbReimprimirClick(Sender: TObject);
var idPesagem: integer;
    ExisteTabela : Boolean;
begin
  ExisteTabela := False;

  try
    with DM do
    begin
      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' SELECT ISNULL(TABELAPESAGEM, 1) TABELAPESAGEM FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      QAux.Open;

      if qAux.FieldByName('TABELAPESAGEM').AsInteger = 1 then
        ExisteTabela := False
      else
        ExisteTabela := True;
    end;
  except
  end;

  if ExisteTabela then
  begin
    Application.CreateForm(TfImpressaoPesagem, fImpressaoPesagem);
    fImpressaoPesagem.ShowModal;
  end
  else
  begin
    try
      idPesagem := StrToInt( InputBox( 'Informe o Número da Pesagem:','CRMi','0' ) );
    except
      ShowMessage( 'Aviso: Número Inválido!' );
    end;

    if fMain.TipoMov = '1' then
       dm.qControleBalanca.RequestLive := fMain.A060013.Enabled
    else
       dm.qControleBalanca.RequestLive := fMain.A060113.Enabled;

    fMain.tipopesagem := '1';

    DM.qControleBalanca.Close;
    DM.qControleBalanca.Params[0].Value := fMain.Empresa;
    DM.qControleBalanca.Params[1].Value := idPesagem;
    DM.qControleBalanca.Open;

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
  end;
end;

procedure TfVisaoMovimento.sbCnsultaClick(Sender: TObject);
begin
  Application.CreateForm( TfrmTelas, frmTelas );
  frmTelas.View := 2;
  frmTelas.ShowModal;
end;

procedure TfVisaoMovimento.SpeedButton9Click(Sender: TObject);
begin
  SqlBotao := ' STATUS = ''O'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimento.AdvGlowButton3Click(Sender: TObject);
var verdade: boolean;
    qPeso, qSelItem, qUpdate, qConsulta, qryCliente: TQuery;
    campo: String;
    procedure verificadesdobra( ident: integer );
    var nseq, idmovdes: integer;
        vlTotalItem : Real;
    begin
      qConsulta := TQuery.Create(nil);
      qConsulta.DatabaseName := DM.CRM.DatabaseName;

      qSelItem := TQuery.Create(nil);
      qSelItem.DatabaseName := DM.CRM.DatabaseName;

      qUpdate := TQuery.Create(nil);
      qUpdate.DatabaseName := DM.CRM.DatabaseName;

      qConsulta.CLose;
      qConsulta.SQL.Clear;
      qConsulta.SQL.Add(DM.RetornaSQLAtualizacaoSaldo(fmain.Empresa, ident));
      qConsulta.Open;

      if DM.qMovimentoCARREGATTRA.AsInteger = 1 then
        CodTra := qVisaoMovimentoCODTRA.AsString
      else
        CodTra := 'NULL';

      if not qConsulta.IsEmpty then
      begin
        Application.MessageBox( PChar( 'Aviso: O Pedido n.º ' + qVisaoMovimentoIDMOV.AsString + ' não foi totalmente atendido e será desdobrado. ' ), 'CRMi', MB_OK or MB_ICONINFORMATION );

        idmovdes := valorAutomatico( 'IDMOVVENDA', 'C' );

        InsertMov( 'CRMMOVIMENTO','CODCOLIGADA;IDMOV;CODFILIAL;CODCFO;STATUS;DATAEMISSAO;DATASAIDA;NORDEM;CODCPG;VALORBRUTO;VALORTOTALIPI;QUANTIDADETOTAL;' +
                                  'VALORLIQUIDO;OBSERVACAO;VALORDESC;PESOLIQUIDO;PESOBRUTO;DATAMOVIMENTO;FRETECIFOUFOB;VALORFRETE;CODTRA;CODCOLCFO;CODUSUARIO;' +
                                  'DATAENTREGA;USUARIOCRIACAO;DATACRIACAO;USUARIOALTERACAO;DATAALTERACAO;HISTORICOLONGO;VALOREXTRA2;' +
                                  'TIPOMOVIMENTO;IDMOVDESDOBRA;IDNAT;IDTIPONF;VALORFRETE2;NUMPROCESSO;CULTURA;IDMOVORIGEM;CARREGATTRA;DATAVENCIMENTO;IDPEDIDO;NOTAMAE;' +
                                  'DATAVALIDADE;FLAGOPERACAOTERCEIRO;IDMOVVINCULADO;OBSERVACAOPRODUTO;MENSAGEMPESAGEM;MENSAGEMNOTA;DATAAPROVACAO;CODUND;NUMEROCONSULTASERASA',
                                  VarArrayOf( [ fMain.Empresa, idmovdes, qVisaoMovimentoCODFILIAL.AsInteger, qVisaoMovimentoCODCFO.AsString,
                                                fMain.statusMov, FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATAEMISSAO.AsDateTime ), FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATASAIDA.AsDateTime ),
                                                qVisaoMovimentoNORDEM.AsString, qVisaoMovimentoCODCPG.AsString, DECIMAL( qConsulta.FieldByName( 'TOTALBRUTO' ).AsFloat ),
                                                DECIMAL( 0 ),  DECIMAL( qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ), DECIMAL( qConsulta.FieldByName( 'TOTALBRUTO' ).AsFloat ),
                                                qVisaoMovimentoOBSERVACAO.AsString, DECIMAL( 0 ), DECIMAL( qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ),
                                                DECIMAL( qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ), FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATAMOVIMENTO.AsDateTime ),
                                                qVisaoMovimentoFRETECIFOUFOB.AsInteger, DECIMAL( qVisaoMovimentoVALORFRETE.AsFloat ),
                                                CodTra, qVisaoMovimentoCODCOLCFO.AsInteger, qVisaoMovimentoCODUSUARIO.AsString,
                                                FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATAENTREGA.AsDateTime ), qVisaoMovimentoUSUARIOCRIACAO.AsString,
                                                FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATACRIACAO.AsDateTime ), fMain.Usuario, FormatDateTime( 'MM/DD/YYYY HH:NN:SS' , Now ),
                                                qVisaoMovimentoHISTORICOLONGO.AsString, DECIMAL( qVisaoMovimentoVALOREXTRA2.AsFloat ), qVisaoMovimentoTIPOMOVIMENTO.AsInteger,
                                                ident, qVisaoMovimentoIDNAT.AsInteger, qVisaoMovimentoIDTIPONF.AsInteger, DECIMAL( qVisaoMovimentoVALORFRETE2.AsFloat ),
                                                qVisaoMovimentoNUMPROCESSO.AsString, qVisaoMovimentoCULTURA.AsString, qVisaoMovimentoIDMOVORIGEM.AsInteger, qVisaoMovimentoCARREGATTRA.AsInteger,
                                                FormatDateTime( 'MM/DD/YYYY' , TRUNC( qVisaoMovimentoDATAVENCIMENTO.AsDateTime ) ), qVisaoMovimentoIDPEDIDO.AsInteger, qVisaoMovimentoNOTAMAE.AsInteger,
                                                FormatDateTime( 'MM/DD/YYYY' , TRUNC( qVisaoMovimentoDATAVALIDADE.AsDateTime ) ), qVisaoMovimentoFLAGOPERACAOTERCEIRO.AsString, qVisaoMovimentoIDMOVVINCULADO.AsString,
                                                qVisaoMovimentoOBSERVACAOPRODUTO.AsString, qVisaoMovimentoMENSAGEMPESAGEM.AsString, qVisaoMovimentoMENSAGEMNOTA.AsString,
                                                FormatDateTime( 'MM/DD/YYYY' , Now), qVisaoMovimentoCODUND.AsString, qVisaoMovimentoNUMEROCONSULTASERASA.AsString
                                  ] ) );


        qConsulta.First;

        nseq := 0;

        while not qConsulta.Eof do
        begin
          nseq := nseq + 1;

          DM.qAux3.Close;
          DM.qAux3.SQL.Clear;
          DM.qAux3.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          DM.qAux3.SQL.Add( ' AND IDMOV = ' + IntToStr( ident ) );
          IF qConsulta.FieldByName( 'IDPRD2' ).AsString = '' THEN
            DM.QAux3.SQL.Add( ' AND IDPRD = ' +  qConsulta.FieldByName( 'IDPRD' ).AsString )
          ELSE
            DM.QAux3.SQL.Add( ' AND IDPRD2 = ' + QuotedStr( qConsulta.FieldByName( 'IDPRD2' ).AsString ) );
          DM.qAux3.Open;

          InsertMov( 'CRMITMMOVIMENTO', 'CODCOLIGADA;IDMOV;NSEQITMMOV;IDPRD;QUANTIDADE;PRECOUNITARIO;VALORTOTALUNITARIO;VALORDESC;CODTB3FAT;'+
                                        'CODUND;QUANTIDADEARECEBER;VALORTOTALITEM;MOEDA;BASECALCULOIPI;ALIQUOTA;VALORIPI;HISTORICO;'+
                                        'CLASSEPRODUTO;CODINDICE;VROP1;VROP2;VROP3;IDPRD2;IDNAT;SERIE;CODFILIAL;VLTABELA;VLFRETE',
                                        VarArrayOf( [ DM.qAux3.FieldByName( 'CODCOLIGADA' ).AsInteger, idmovdes, nseq, DM.qAux3.FieldByName( 'IDPRD' ).AsInteger,
                                                      DECIMAL( ( qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ) ), DECIMAL( DM.qAux3.FieldByName( 'PRECOUNITARIO' ).AsFloat ),
                                                      DECIMAL( DM.qAux3.FieldByName( 'VALORTOTALUNITARIO' ).AsFloat ), DECIMAL( DM.qAux3.FieldByName( 'VALORDESC' ).AsFloat ),
                                                      DM.qAux3.FieldByName( 'CODTB3FAT' ).AsString, DM.qAux3.FieldByName( 'CODUND' ).AsString, 0,
                                                      DECIMAL( DM.qAux3.FieldByName( 'PRECOUNITARIO' ).AsFloat*qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ),
                                                      DM.qAux3.FieldByName( 'MOEDA' ).AsString, DECIMAL( DM.qAux3.FieldByName( 'PRECOUNITARIO' ).AsFloat*qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ),
                                                      DECIMAL( DM.qAux3.FieldByName( 'ALIQUOTA' ).AsFloat ),
                                                      DECIMAL( ( DM.qAux3.FieldByName( 'PRECOUNITARIO' ).AsFloat*qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ) * ( DM.qAux3.FieldByName( 'ALIQUOTA' ).AsFloat /100 ) ),
                                                      DM.qAux3.FieldByName( 'HISTORICO' ).AsString, DM.qAux3.FieldByName( 'CLASSEPRODUTO' ).AsString, DM.qAux3.FieldByName( 'CODINDICE' ).AsString,
                                                      DECIMAL( DM.qAux3.FieldByName( 'VROP1' ).AsFloat ), DECIMAL( DM.qAux3.FieldByName( 'VROP2' ).AsFloat ), DECIMAL( DM.qAux3.FieldByName( 'VROP3' ).AsFloat ),
                                                      DM.qAux3.FieldByName( 'IDPRD2' ).AsString, DM.qAux3.FieldByName( 'IDNAT' ).AsInteger, DM.qAux3.FieldByName( 'SERIE' ).AsString,
                                                      DM.qAux3.FieldByName( 'CODFILIAL' ).AsString, DECIMAL( DM.qAux3.FieldByName( 'VLTABELA' ).AsFloat ), DECIMAL( DM.qAux3.FieldByName( 'VLFRETE' ).AsFloat )
                                        ] ) );

          qConsulta.Next;
        end;
      end;
      qSelItem.close;
      qSelItem.SQL.Clear;
      qSelItem.SQL.Add( ' SELECT SUM(PRECOUNITARIO*QUANTIDADE) TOT FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
      qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmovdes) );
      qSelItem.Open;

      vlTotalItem := qSelItem.FieldByName('TOT').AsFloat;

      qSelItem.close;
      qSelItem.SQL.Clear;
      qSelItem.SQL.Add( ' UPDATE CRMMOVIMENTO SET VALORBRUTO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
      qSelItem.SQL.Add( ' , VALORLIQUIDO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
      qSelItem.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
      qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(idmovdes) );
      qSelItem.ExecSQL;

      qUpdate.Close;
      qUpdate.SQL.Clear;
      qUpdate.SQL.Add( ' UPDATE CRMMOVIMENTO SET VALORBRUTO = ROUND ( VALORBRUTO, 2)'  );
      qUpdate.SQL.Add( ' , VALORLIQUIDO = ROUND ( VALORLIQUIDO, 2)'  );
      qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmovdes));
      qUpdate.ExecSQL;

      geraImposto( idmovdes );

      qSelItem.Close;
      qSelItem.Free;

      qUpdate.Close;
      qUpdate.Free;
    end;
begin
  if PedidoVencido(qVisaoItensIDMOV.AsInteger) then
  begin
    Application.MessageBox('Atenção, Movimento já vencido!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  with DM do
  begin
    QAux2.Close;
    QAux2.SQL.Clear;
    QAux2.SQL.Add( ' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    QAux2.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );
    QAux2.Open;

    if QAux2.FieldByName('BLOQUEIO').AsString = 'S' then
    begin
      Application.MessageBox('Atenção, este Movimento não pode ser' + #13 +
                             'pesado pois encontra-se em faturamento!', 'CRMi', MB_ICONWARNING);
      Abort;
    end;
  end;

  with DM do
  begin
    QAux2.Close;
    QAux2.SQL.Clear;
    QAux2.SQL.Add( ' SELECT * FROM FCFO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    QAux2.SQL.Add( ' AND CODCFO = ' + QuotedStr( qVisaoMovimentoCODCFO.AsString) );
    QAux2.Open;

    if QAux2.FieldByName('CFOIMOB').AsInteger = 1 then
    begin
      Application.MessageBox('Atenção, cliente deste movimento encontra-se bloqueado!' + #13 +
                             'Favor entrar em contato com o administrativo.', 'CRMi', MB_ICONWARNING);
      Abort;
    end;
  end;
               
  fMain.statusMov := qVisaoMovimentoSTATUS.AsString;

  qPeso := TQuery.Create(nil);
  qPeso.DatabaseName := DM.CRM.DatabaseName;

  verdade := False;

  while not verdade do
  begin

    try
      valorInformado:= StrToFloat( InputBox( 'Informe o Peso em Toneladas:', 'CRMi', '0,00' ) );
    except

    end;

    if valorInformado > 0 then
    begin
       verdade := true;
    end
    else
    begin
       if ( Application.MessageBox( 'Aviso: Deseja Cancelar?', 'CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
           Exit;

    end;
  end;

  verdade := False;

  while not verdade do
  begin

    try
      PlacaInformada := InputBox( 'Informe a Placa:', 'CRMi', '' );
    except

    end;

    if PlacaInformada <> '' then
       verdade := true
    else
    begin
       if ( Application.MessageBox( 'Aviso: Deseja Cancelar?', 'CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
           Exit;
    end;
  end;

  DM.qAux3.Close;
  DM.qAux3.SQL.Clear;
  DM.QAux3.SQL.Add( ' SELECT * FROM CRMCLIENTEDEPARA WHERE CODCFODE = ' + QuotedStr( qVisaoMovimentoCODCFO.AsString  ) );
  DM.QAux3.SQL.Add( ' AND CODCOLCFODE = ' + IntToStr( qVisaoMovimentoCODCOLCFO.AsInteger ) );
  DM.qAux3.Open;

  IF NOT DM.QAux3.IsEmpty THEN
  BEGIN
    CODCFO := DM.qAux3.FIELDBYNAME( 'CODCFOPARA' ).AsString;
    CODCOLCFO := DM.qAux3.FIELDBYNAME( 'CODCOLCFOPARA' ).AsInteger;
  END
  ELSE
  BEGIN
   CODCFO := qVisaoMovimentoCODCFO.AsString;
   CODCOLCFO := qVisaoMovimentoCODCOLCFO.AsInteger;
  END;

  qPeso.SQL.Clear;
  qPeso.SQL.Add( ' UPDATE CRMITMMOVIMENTO SET PESOLIQUIDOTOTAL = ' + Decimal( valorInformado * 1000 ) );
  qPeso.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qPeso.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );
  qPeso.ExecSQL;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( SQLPRINCIPAL );
  DM.QAux.Open;

  if DM.QAux.IsEmpty then
  begin
     Application.MessageBox(' Aviso: Tipo de Movimento Principal não parametrizado!', 'CRMi', MB_ICONWARNING or MB_OK);
     exit;
  end;

  InsereMovimento( DM.QAux.FieldByName( 'SERIE' ).AsString, DM.QAux.FieldByName( 'CODTMV' ).AsString, 90 );

  DM.QAux.close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET IDMOVGERADO = ' + IntToStr(idmov));
  DM.QAux.SQL.Add( ' , STATUS = ''F'''   );
  DM.QAux.SQL.Add( ' , CODUSUARIOAPROVACAO = ' + QuotedStr(fMain.Usuario) );
  DM.QAux.SQL.Add( ' , DATAAPROVACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:MM:SS', now)) );
  DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
  DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.AsInteger) );
  DM.QAux.ExecSQL;

  verificadesdobra( qVisaoMovimentoIDMOV.AsInteger );

  campo := IntToStr( idmov );

  sbAtualizarClick(Sender);

  qVisaoMovimento.Locate( 'IDMOV', campo, [ loCaseInsensitive, loPartialKey ] );
end;

procedure TfVisaoMovimento.cbDesdobramentosClick(Sender: TObject);
begin
  sbAtualizarClick(Nil);
end;

procedure TfVisaoMovimento.qVisaoMovimentoAfterOpen(DataSet: TDataSet);
var QtdeTotal : Real;
begin
  qVisaoMovimento.DisableControls;

  qVisaoMovimento.First;

  QtdeTotal := 0;

  while not qVisaoMovimento.Eof do
  begin
    QtdeTotal := QtdeTotal + qVisaoMovimentoQUANTIDADETOTAL.Value;

    qVisaoMovimento.Next;
  end;

  qVisaoMovimento.First;

  qVisaoMovimento.EnableControls;

  lbTotal.Caption := IntToStr(qVisaoMovimento.RecordCount) + ' pedido(s) listado(s) totalizando a quantidade de ' + FormatFloat('##,###,###0.00', QtdeTotal);
end;

procedure TfVisaoMovimento.DesbloquearMovimento1Click(Sender: TObject);
begin
  with DM do
  begin
    try
      QAux2.Close;
      QAux2.SQL.Clear;
      QAux2.SQL.Add( ' SELECT A.IDPESAGEM, B.STATUS, B.BLOQUEIO FROM CRMITMMOVIMENTO A, CRMMOVIMENTO B WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.IDMOV = B.IDMOV AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      QAux2.SQL.Add( ' AND A.IDMOV = ' + IntToStr( fVisaoMovimento.qVisaoMovimentoIDMOV.AsInteger ) );
      QAux2.Open;

      if (QAux2.FieldByName('IDPESAGEM').AsString <> '') and (QAux2.FieldByName('BLOQUEIO').AsString = 'S') and (QAux2.FieldByName('STATUS').AsString = 'F') then
        Application.MessageBox('Favor atualizar a Visão!', 'CRMi', MB_ICONINFORMATION)
      else if QAux2.FieldByName('IDPESAGEM').AsString = '' then
      begin
        QAux2.Close;
        QAux2.SQL.Clear;
        QAux2.SQL.Add( ' UPDATE CRMMOVIMENTO SET BLOQUEIO = ''N'' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        QAux2.SQL.Add( ' AND IDMOV = ' + IntToStr( fVisaoMovimento.qVisaoMovimentoIDMOV.AsInteger ) );
        QAux2.ExecSQL;

        Application.MessageBox('Movimento desbloqueado com sucesso!', 'CRMi', MB_ICONINFORMATION);
      end
      else
        Application.MessageBox('Movimento não pode ser desbloqueado pois há' + #13 +
                               'pesagem vinculada! Favor realizar integração.', 'CRMi', MB_ICONINFORMATION);
    except on e : exception do
      Application.MessageBox(PChar('Erro ao desbloquear movimento!' + #13 + e.Message), 'CRMi', MB_ICONERROR);
    end;
  end;
end;

function TfVisaoMovimento.RetornaIdMovGerado(IdMovCRM: Integer; TipoMovimento: String): Integer;
var qConsultaIdMov : TQuery;
begin
  qConsultaIdMov := TQuery.Create(nil);
  qConsultaIdMov.DatabaseName := DM.CRM.DatabaseName;
  qConsultaIdMov.Close;
  qConsultaIdMov.SQL.Clear;
  qConsultaIdMov.SQL.Add(' SELECT IDMOV FROM TMOV WHERE CODTMV = ' + QuotedStr(TipoMovimento) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = (SELECT IDMOVGERADO FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = ' + IntToStr(IdMovCRM) + ')');
  qConsultaIdMov.Open;

  Result := qConsultaIdMov.FieldByName('IDMOV').AsInteger;

  qConsultaIdMov.Free;
end;

function TfVisaoMovimento.RetornaNumMov(IdMovCRM: Integer; TipoMovimento: String): String;
var qConsultaIdMov : TQuery;
begin
  qConsultaIdMov := TQuery.Create(nil);
  qConsultaIdMov.DatabaseName := DM.CRM.DatabaseName;
  qConsultaIdMov.Close;
  qConsultaIdMov.SQL.Clear;
  qConsultaIdMov.SQL.Add(' SELECT NUMEROMOV FROM TMOV WHERE CODTMV = ' + QuotedStr(TipoMovimento) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = (SELECT IDMOVGERADO FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = ' + IntToStr(IdMovCRM) + ')');
  qConsultaIdMov.Open;

  if not qConsultaIdMov.IsEmpty then
    Result := qConsultaIdMov.FieldByName('NUMEROMOV').AsString
  else
    Result := '';

  qConsultaIdMov.Free;
end;

function TfVisaoMovimento.RetornaHistoricoLongo(IdMovCRM: Integer): String;
var qConsultaIdMov : TQuery;
begin
  qConsultaIdMov := TQuery.Create(nil);
  qConsultaIdMov.DatabaseName := DM.CRM.DatabaseName;
  qConsultaIdMov.Close;
  qConsultaIdMov.SQL.Clear;
  qConsultaIdMov.SQL.Add(' SELECT HISTORICOLONGO FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = ' + IntToStr(IdMovCRM));
  qConsultaIdMov.Open;

  if not qConsultaIdMov.IsEmpty then
    Result := qConsultaIdMov.FieldByName('HISTORICOLONGO').AsString
  else
    Result := '';

  qConsultaIdMov.Free;
end;

function TfVisaoMovimento.RetornaNumeroPedidoEmbracal(
  IdMovCRM: Integer): String;
var qConsultaIdMov : TQuery;
begin
  qConsultaIdMov := TQuery.Create(nil);
  qConsultaIdMov.DatabaseName := DM.CRM.DatabaseName;
  qConsultaIdMov.Close;
  qConsultaIdMov.SQL.Clear;
  qConsultaIdMov.SQL.Add(' SELECT NUMPROCESSO FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = ' + IntToStr(IdMovCRM));
  qConsultaIdMov.Open;

  if not qConsultaIdMov.IsEmpty then
    Result := qConsultaIdMov.FieldByName('NUMPROCESSO').AsString
  else
    Result := '';

  qConsultaIdMov.Free;
end;

procedure TfVisaoMovimento.EnviarEmailEmbracal1Click(Sender: TObject);
begin
  if ((qVisaoMovimentoSTATUS.AsString <> 'F') and (qVisaoMovimentoSTATUS.AsString <> 'P') and (qVisaoMovimentoSTATUS.AsString <> 'O')) or
     (qVisaoMovimentoIDMOV.AsString <> qVisaoMovimentoIDMOVORIGEM.AsString) or
     ((qVisaoMovimentoIDTIPONF.AsInteger <> 1) and (qVisaoMovimentoIDTIPONF.AsInteger <> 2) and (qVisaoMovimentoIDTIPONF.AsInteger <> 3) and (qVisaoMovimentoIDTIPONF.AsInteger <> 7)) or
     (qVisaoItensIDPRD.AsInteger <> 323) then
  begin
    Application.MessageBox('Este pedido não é destinado para integração Embracal', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  dmEmail.MandaEmailPedidoEmbracal(ExtractFilePath(Application.ExeName) + 'Anexos\Pedido.PDF', DM.EmailEnvioPedidos, qVisaoMovimentoIDMOV.AsInteger);

  Application.MessageBox('Processo de envio finalizado!', 'CRMi', MB_ICONINFORMATION);
end;

procedure TfVisaoMovimento.SincronizarMovimentoVnculo1Click(
  Sender: TObject);
begin
  with DM do
  begin
    if (qVisaoMovimentoIDTIPONF.AsInteger = 3) and (qVisaoMovimentoSTATUS.AsString = 'O') and (qVisaoMovimentoFLAGOPERACAOTERCEIRO.AsString = 'S') then
    begin
      if not ExisteSaldoVendaMovimento(qVisaoMovimentoCODCOLIGADA.AsInteger, qVisaoMovimentoIDMOV.AsInteger) then
        AlimentaSaldoVenda(qVisaoMovimentoIDMOV.AsInteger, qVisaoMovimentoIDMOV.AsInteger, 'O', qVisaoMovimentoQUANTIDADETOTAL.AsFloat)
      else
        Application.MessageBox('Saldo de movimento já sincronizado!', 'CRMi', MB_ICONINFORMATION);
    end;
  end;
end;

function TfVisaoMovimento.ExisteSaldoVendaMovimento(Coligada,
  IdMovimento: Integer): Boolean;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT * FROM CRMSALDOVENDA WHERE CODCOLIGADA = ' + IntToStr(Coligada) + ' AND IDMOV = ' + IntToStr(IdMovimento) +
                 ' AND TIPO = ''O'' ');
    QAux.Open;

    Result := not QAux.IsEmpty;
  end;
end;

end.
