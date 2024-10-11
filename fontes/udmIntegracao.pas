unit udmIntegracao;

interface

uses
  SysUtils, Classes, DBTables, Provider, DB, DBClient, Messages, Forms,
  FMTBcd, SqlExpr, DBXpress, IdComponent, IdTCPConnection, IdTCPClient,
  IdFTP, IdBaseComponent, IdAntiFreezeBase, IdAntiFreeze, LbClass, Variants,
  Dialogs;

type
  TdmIntegracao = class(TDataModule)
    cdsTMOV: TClientDataSet;
    dspTMOV: TDataSetProvider;
    qTMOV: TQuery;
    cdsTMOVCOMPL: TClientDataSet;
    dspTMOVCOMPL: TDataSetProvider;
    qTMOVCOMPL: TQuery;
    cdsTMOVFISCAL: TClientDataSet;
    dspTMOVFISCAL: TDataSetProvider;
    qTMOVFISCAL: TQuery;
    cdsTTRBMOV: TClientDataSet;
    dspTTRBMOV: TDataSetProvider;
    qTTRBMOV: TQuery;
    cdsTITMMOV: TClientDataSet;
    dspTITMMOV: TDataSetProvider;
    qTITMMOV: TQuery;
    cdsTITMMOVCOMPL: TClientDataSet;
    dspTITMMOVCOMPL: TDataSetProvider;
    qTITMMOVCOMPL: TQuery;
    cdsTITMMOVHISTORICO: TClientDataSet;
    dspTITMMOVHISTORICO: TDataSetProvider;
    qTITMMOVHISTORICO: TQuery;
    cdsTITMMOVFISCAL: TClientDataSet;
    dspTITMMOVFISCAL: TDataSetProvider;
    qTITMMOVFISCAL: TQuery;
    cdsTITMMOVRATCCU: TClientDataSet;
    dspTITMMOVRATCCU: TDataSetProvider;
    qTITMMOVRATCCU: TQuery;
    cdsTNFEESTADUAL: TClientDataSet;
    dspTNFEESTADUAL: TDataSetProvider;
    qTNFEESTADUAL: TQuery;
    cdsTNFEESTADUALEVENT: TClientDataSet;
    dspTNFEESTADUALEVENT: TDataSetProvider;
    qTNFEESTADUALEVENT: TQuery;
    cdsTNFEESTADUALHIST: TClientDataSet;
    dspTNFEESTADUALHIST: TDataSetProvider;
    qTNFEESTADUALHIST: TQuery;
    idafIntegracao: TIdAntiFreeze;
    ftpIntegracao: TIdFTP;
    cdsTMOV2: TClientDataSet;
    dspTMOV2: TDataSetProvider;
    qTMOV2: TQuery;
    cdsTMOVCOMPL2: TClientDataSet;
    dspTMOVCOMPL2: TDataSetProvider;
    qTMOVCOMPL2: TQuery;
    cdsTMOVFISCAL2: TClientDataSet;
    dspTMOVFISCAL2: TDataSetProvider;
    qTMOVFISCAL2: TQuery;
    cdsTTRBMOV2: TClientDataSet;
    dspTTRBMOV2: TDataSetProvider;
    qTTRBMOV2: TQuery;
    cdsTITMMOV2: TClientDataSet;
    dspTITMMOV2: TDataSetProvider;
    qTITMMOV2: TQuery;
    cdsTITMMOVCOMPL2: TClientDataSet;
    dspTITMMOVCOMPL2: TDataSetProvider;
    qTITMMOVCOMPL2: TQuery;
    cdsTITMMOVHISTORICO2: TClientDataSet;
    dspTITMMOVHISTORICO2: TDataSetProvider;
    qTITMMOVHISTORICO2: TQuery;
    cdsTITMMOVFISCAL2: TClientDataSet;
    dspTITMMOVFISCAL2: TDataSetProvider;
    qTITMMOVFISCAL2: TQuery;
    cdsTITMMOVRATCCU2: TClientDataSet;
    dspTITMMOVRATCCU2: TDataSetProvider;
    qTITMMOVRATCCU2: TQuery;
    cdsTNFEESTADUAL2: TClientDataSet;
    dspTNFEESTADUAL2: TDataSetProvider;
    qTNFEESTADUAL2: TQuery;
    cdsTNFEESTADUALEVENT2: TClientDataSet;
    dspTNFEESTADUALEVENT2: TDataSetProvider;
    qTNFEESTADUALEVENT2: TQuery;
    cdsTNFEESTADUALHIST2: TClientDataSet;
    dspTNFEESTADUALHIST2: TDataSetProvider;
    qTNFEESTADUALHIST2: TQuery;
    cdsIntegracao: TClientDataSet;
    dspIntegracao: TDataSetProvider;
    qIntegracao: TQuery;
    cdsIntegracao2: TClientDataSet;
    dspIntegracao2: TDataSetProvider;
    qIntegracao2: TQuery;
    qAux: TQuery;
    qParametrosIntegracao: TQuery;
    cdsFCFO: TClientDataSet;
    dspFCFO: TDataSetProvider;
    qFCFO: TQuery;
    cdsFCFOCOMPL: TClientDataSet;
    dspFCFOCOMPL: TDataSetProvider;
    qFCFOCOMPL: TQuery;
    cdsFCFOCONT: TClientDataSet;
    dspFCFOCONT: TDataSetProvider;
    qFCFOCONT: TQuery;
    cdsFCFOCONTATO: TClientDataSet;
    dspFCFOCONTATO: TDataSetProvider;
    qFCFOCONTATO: TQuery;
    cdsFCFOCONTATOCOMPL: TClientDataSet;
    dspFCFOCONTATOCOMPL: TDataSetProvider;
    qFCFOCONTATOCOMPL: TQuery;
    cdsFCFODEF: TClientDataSet;
    dspFCFODEF: TDataSetProvider;
    qFCFODEF: TQuery;
    cdsFCFOHISTORICO: TClientDataSet;
    dspFCFOHISTORICO: TDataSetProvider;
    qFCFOHISTORICO: TQuery;
    cdsFCFO2: TClientDataSet;
    dspFCFO2: TDataSetProvider;
    qFCFO2: TQuery;
    cdsFCFOCOMPL2: TClientDataSet;
    dspFCFOCOMPL2: TDataSetProvider;
    qFCFOCOMPL2: TQuery;
    cdsFCFOCONT2: TClientDataSet;
    dspFCFOCONT2: TDataSetProvider;
    qFCFOCONT2: TQuery;
    cdsFCFOCONTATO2: TClientDataSet;
    dspFCFOCONTATO2: TDataSetProvider;
    qFCFOCONTATO2: TQuery;
    cdsFCFOCONTATOCOMPL2: TClientDataSet;
    dspFCFOCONTATOCOMPL2: TDataSetProvider;
    qFCFOCONTATOCOMPL2: TQuery;
    cdsFCFODEF2: TClientDataSet;
    dspFCFODEF2: TDataSetProvider;
    qFCFODEF2: TQuery;
    cdsFCFOHISTORICO2: TClientDataSet;
    dspFCFOHISTORICO2: TDataSetProvider;
    qFCFOHISTORICO2: TQuery;
    cdsTMOVHISTORICO: TClientDataSet;
    dspTMOVHISTORICO: TDataSetProvider;
    qTMOVHISTORICO: TQuery;
    cdsTMOVHISTORICO2: TClientDataSet;
    dspTMOVHISTORICO2: TDataSetProvider;
    qTMOVHISTORICO2: TQuery;
    cdsTTRA: TClientDataSet;
    dspTTRA: TDataSetProvider;
    qTTRA: TQuery;
    cdsTTRA2: TClientDataSet;
    dspTTRA2: TDataSetProvider;
    qTTRA2: TQuery;
    cdsTNFEESTADUALEVENTHIST: TClientDataSet;
    dspTNFEESTADUALEVENTHIST: TDataSetProvider;
    qTNFEESTADUALEVENTHIST: TQuery;
    cdsTNFEESTADUALEVENTHIST2: TClientDataSet;
    dspTNFEESTADUALEVENTHIST2: TDataSetProvider;
    qTNFEESTADUALEVENTHIST2: TQuery;
    cdsTPRODUTO: TClientDataSet;
    dspTPRODUTO: TDataSetProvider;
    qTPRODUTO: TQuery;
    cdsTPRODUTO2: TClientDataSet;
    dspTPRODUTO2: TDataSetProvider;
    qTPRODUTO2: TQuery;
    cdsTPRDCOMPL: TClientDataSet;
    dspTPRDCOMPL: TDataSetProvider;
    qTPRDCOMPL: TQuery;
    cdsTPRDCOMPL2: TClientDataSet;
    dspTPRDCOMPL2: TDataSetProvider;
    qTPRDCOMPL2: TQuery;
    cdsDCFOP: TClientDataSet;
    dspDCFOP: TDataSetProvider;
    qDCFOP: TQuery;
    cdsDCFOP2: TClientDataSet;
    dspDCFOP2: TDataSetProvider;
    qDCFOP2: TQuery;
    qAux2: TQuery;
    cdsFLAN: TClientDataSet;
    dspFLAN: TDataSetProvider;
    qFLAN: TQuery;
    cdsFLAN2: TClientDataSet;
    dspFLAN2: TDataSetProvider;
    qFLAN2: TQuery;
    cdsFLANCOMPL: TClientDataSet;
    dspFLANCOMPL: TDataSetProvider;
    qFLANCOMPL: TQuery;
    cdsFLANCOMPL2: TClientDataSet;
    dspFLANCOMPL2: TDataSetProvider;
    qFLANCOMPL2: TQuery;
    cdsTMOVLAN: TClientDataSet;
    dspTMOVLAN: TDataSetProvider;
    qTMOVLAN: TQuery;
    cdsTMOVLAN2: TClientDataSet;
    dspTMOVLAN2: TDataSetProvider;
    qTMOVLAN2: TQuery;
    cdsRetornoDLAF: TClientDataSet;
    dspRetornoDLAF: TDataSetProvider;
    qRetornoDLAF: TQuery;
    cdsRetornoDLAF2: TClientDataSet;
    dspRetornoDLAF2: TDataSetProvider;
    qRetornoDLAF2: TQuery;
    procedure VerificaDiretorios;
    procedure geraArquivoTMOV;
    procedure geraArquivoFLAN;
    procedure geraArquivoFLANCOMPL;
    procedure geraArquivoTMOVCOMPL;
    procedure geraArquivoTMOVHISTORICO;
    procedure geraArquivoTMOVFISCAL;
    procedure geraArquivoTMOVLAN;
    procedure geraArquivoTTRBMOV;
    procedure geraArquivoTITMMOV;
    procedure geraArquivoTITMMOVCOMPL;
    procedure geraArquivoTITMMOVHISTORICO;
    procedure geraArquivoTITMMOVFISCAL;
    procedure geraArquivoTITMMOVRATCCU;
    procedure geraArquivoTNFEESTADUAL;
    procedure geraArquivoTNFEESTADUALEVENT;
    procedure geraArquivoTNFEESTADUALEVENTHIST;
    procedure geraArquivoTNFEESTADUALHIST;
    procedure geraArquivoFCFO;
    procedure geraArquivoFCFOCOMPL;
    procedure geraArquivoFCFOCONT;
    procedure geraArquivoFCFOCONTATO;
    procedure geraArquivoFCFOCONTATOCOMPL;
    procedure geraArquivoFCFODEF;
    procedure geraArquivoFCFOHISTORICO;
    procedure geraArquivoTTRA;
    procedure geraArquivoTPRODUTO;
    procedure geraArquivoTPRDCOMPL;
    procedure geraArquivoDCFOP;
    procedure geraArquivoRetornoDLAF(Filial: Integer);
    procedure ConectaFTPIntegracao;
    procedure RecebeArquivosIntegracao;
    procedure geraArquivosIntegracao;
    procedure EnviaArquivosIntegracao(AtualizaData: Boolean = False);
    procedure ProcessaArquivosFiliais;
    procedure VeriricaDiretoriosFTP;
    procedure DesconectaFTPIntegracao;
    procedure geraArquivoRetornoIntegracao(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; IdMovs: String);
    procedure geraArquivoRetornoIntegracaoLancamentoTMOVLAN(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; IdMovs: String);
    procedure geraArquivoRetornoIntegracaoCliente(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; CodCFOs: String);
    procedure geraArquivoRetornoIntegracaoClienteHistorico(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; IdHistoricos: String);
    procedure geraArquivoRetornoIntegracaoTTRA(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; CodTRAs: String);
    procedure geraArquivoRetornoIntegracaoTPRODUTO(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; CodProdutos: String);
    procedure geraArquivoRetornoIntegracaoDCFOP(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; CodNats: String);
    procedure geraArquivoRetornoIntegracaoVeiculo(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; IdVeiculos: String);
    procedure geraArquivoRetornoIntegracaoTransportadora(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; CodTransportadoras: String);
    procedure geraArquivoRetornoIntegracaoMotorista(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; CodMotoristas: String);
    procedure geraArquivoRetornoIntegracaoVeiculoTransportadora(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; IdVeiculos: String);
    procedure geraArquivoRetornoIntegracaoLancamento(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; CodLancamentos: String);
    procedure geraArquivoRetornoIntegracaoLancamentoFlan(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; CodLancamentos: String);
    procedure geraArquivoRetornoIntegracaoMovimento(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; CodLancamentos: String);
    procedure geraArquivoRetornoIntegracaoPesagem(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; IdPesagens: String);
    procedure geraArquivoRetornoIntegracaoEvento(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; IdEventos: String);
    procedure ProcessaArquivosIntegradosnaMatriz;
    function MovimentoJaIntegrado(IdMov: String; CodFilial: String; Coligada: String): Boolean;
    function StatusDiferente(Status: String; IdMov: String; CodFilial: String; Coligada: String): Boolean;
    function StatusDiferente2(Status: String; IdMov: String; CodFilial: String; Coligada: String): Boolean;
    function EventoJaIntegrado(IdEvento: String; CodFilial: String; Coligada: String): Boolean;
    function PesagemJaIntegrada(IdPesagem: String; Coligada: String; CodFilial: String): Boolean;
    function MovimentoCRMJaIntegrado(IdMov: String; CodFilial: String; Coligada: String): Boolean;
    function LancamentoJaIntegrado(IdLan: String; Coligada: String): Boolean;
    function LancamentoFLANJaIntegrado(IdLan: String; Coligada: String; CodFilial: String): Boolean;
    function LancamentoTMOVLANJaIntegrado(IdMov: String; IdLan: String; Coligada: String): Boolean;
    function ClienteJaIntegrado(CodigoCFO: String; CodigoColigada: String): Boolean;
    function HistoricoClienteJaIntegrado(CodigoCFO: String; IdHistorico: String; CodigoColigada: String): Boolean;
    function TransportadoraTTRAJaIntegrada(CodigoTRA: String; CodigoColigada: String): Boolean;
    function ProdutoJaIntegrado(CodigoPRD: String; CodigoColigada: String): Boolean;
    function NaturezaJaIntegrada(CodNat: String; CodigoColigada: String): Boolean;
    function ExisteMovimento(IdMovimento: String; CodigoColigada: String): Boolean;
    function ExisteLancamento(IdLancamento: String; CodigoColigada: String): Boolean;
    function ExisteRegistroTMOVLAN(IdMov: String; IdLan: String; CodigoColigada: String): Boolean;
    function ExisteMovimentoCRM(IdMovimento: String; CodigoColigada: String): Boolean;
    function ExistePesagem(IdPesagem: String; CodigoColigada: String; CodigoFilial: String): Boolean;
    function ExisteMotorista(CodigoMotorista: String; CodigoColigada: String): Boolean;
    function ExisteTransportadora(CodigoTra: String; CodigoColigada: String): Boolean;
    function ExisteProduto(CodigoPrd: String; CodigoColigada: String): Boolean;
    function ExisteNatureza(CodigoNat: String; CodigoColigada: String): Boolean;
    function ExisteTransportadoraCRM(CodigoTra: String; CodigoColigada: String): Boolean;
    function ExisteCliente(CodigoCFO: String; CodigoColigada: String): Boolean;
    function ExisteEvento(IdEvento: String; CodigoColigada: String; CodFilial: String): Boolean;
    procedure geraArquivoCRMVEICULO;
    procedure geraArquivoCRMTRANSPORTADORA;
    procedure geraArquivoCRMMOTORISTA;
    procedure geraArquivoCRMVEICULOTRANSPORTADORA;
    procedure geraArquivoCRMMOVIMENTO;
    procedure geraArquivoCRMITMMOVIMENTO;
    procedure geraArquivoCRMPESAGEM;
    procedure geraArquivoCRMRELAC;
    procedure geraArquivoCRMLANCAMENTO;
    function VeiculoJaIntegrado(IdVeiculo: String; Coligada: String; CodFilial: String): Boolean;
    function TransportadoraJaIntegrada(CodTra: String; Coligada: String): Boolean;
    function MotoristaJaIntegrado(CodMot: String; Coligada: String): Boolean;
    function VeiculoTransportadoraJaIntegrado(IdVeiculo: String; CodTra: String; Coligada: String): Boolean;
    procedure dspTMOV2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTMOVCOMPL2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTMOVFISCAL2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTTRBMOV2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTITMMOV2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTITMMOVCOMPL2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTITMMOVHISTORICO2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTITMMOVFISCAL2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTITMMOVRATCCU2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTNFEESTADUAL2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTNFEESTADUALEVENT2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTNFEESTADUALHIST2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspFCFO2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspFCFOCOMPL2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspFCFOCONT2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspFCFOCONTATO2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspFCFOCONTATOCOMPL2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspFCFODEF2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspFCFOHISTORICO2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    function RetornaIdVeiculoPara(Coligada: Integer; CodFilial: Integer; IdVeiculo: Integer): Integer;
    function RetornaIdEvento(IdEvento: Integer; Coligada: Integer; CodFilial: Integer): Integer;
    function RetornaCodTransportadoraPara(Coligada: Integer; CodTra: String): String;
    function TrocadeArquivosFTP: Boolean;
    procedure dspTMOVHISTORICO2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTNFEESTADUALEVENTHIST2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTTRA2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspIntegracaoUpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspIntegracao2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTPRODUTO2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTPRDCOMPL2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspDCFOP2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspFLAN2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspFLANCOMPL2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspTMOVLAN2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
    procedure dspRetornoDLAF2UpdateError(Sender: TObject;
      DataSet: TCustomClientDataSet; E: EUpdateError;
      UpdateKind: TUpdateKind; var Response: TResolverResponse);
  private
    { Private declarations }
    IdMovIntegrado, IdLanIntegrado, IdMovLanIntegrado, CodFilialIntegrado, CodColigadaIntegrado : String;
  public
    { Public declarations }
    CodFilialIntegracao, ErroIntegracaoPesagem : String;
    FilialCentralizacao : Boolean;
  end;

var
  dmIntegracao: TdmIntegracao;

implementation

uses uMain, uFuncCustom, udmIntegracaoCRM, ComCtrls, uDM;

{$R *.dfm}

{ TdmIntegracao }

procedure TdmIntegracao.RecebeArquivosIntegracao;
var Filial, i, Tentativas : Integer;
    ErroRecebimento : Boolean;
label Inicio;
begin
  if not TrocadeArquivosFTP then
    Exit;

  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Recebendo arquivos integração';
    Application.ProcessMessages;
  end;

  Tentativas := 1;

  Inicio:

  if Tentativas >= 50 then
    Exit;

  ErroRecebimento := False;

  VerificaDiretorios;

  with dmIntegracao do
  begin
    if not ftpIntegracao.Connected then
      ConectaFTPIntegracao;

    if (not FilialCentralizacao) and (dmIntegracao.ftpIntegracao.Connected) then
    begin
      { FILIAIS }
      fMain.ListaFTPIntegracao.Items.Clear;

      ftpIntegracao.ChangeDir('/webroot/integration/' + CodFilialIntegracao);

      try
        ftpIntegracao.List(fMain.ListaFTPIntegracao.Items, '*CRMINTEGRACAO*.xml', False);

        if fMain.pnlIntegracao.Visible then
        begin
          fMain.pbProgresso.Position := 0;

          if fMain.ListaFTPIntegracao.Items.Count <> 0 then
            fMain.pbProgresso.Max := Pred(fMain.ListaFTPIntegracao.Items.Count);

          Application.ProcessMessages;
        end;

        if fMain.pbProgresso.Max = 0 then
        begin
          fMain.pbProgresso.Position := 1;
          fMain.pbProgresso.Max := 1;
          Application.ProcessMessages;

          if fMain.pnlIntegracao.Visible then
          begin
            fMain.lbStatusAtualIntegracao.Caption := 'Sem arquivos para recebimento';
            Application.ProcessMessages;
          end;

          Sleep(1000);
        end;

        for i := 0 to Pred(fMain.ListaFTPIntegracao.Items.Count) do
        begin
          if fMain.pnlIntegracao.Visible then
          begin
            fMain.lbStatusAtualIntegracao.Caption := 'Recebendo(' + IntToStr(Tentativas) + ') - ' + fMain.ListaFTPIntegracao.Items.Strings[i];
            Application.ProcessMessages;
          end;

          try
            if ftpIntegracao.Connected then
            begin
              if FileExists(ExtractFilePath( Application.ExeName ) + 'Integração\Recebimento\' + CodFilialIntegracao + '\' + fMain.ListaFTPIntegracao.Items.Strings[i]) then
                DeleteFile(ExtractFilePath( Application.ExeName ) + 'Integração\Recebimento\' + CodFilialIntegracao + '\' + fMain.ListaFTPIntegracao.Items.Strings[i]);

              ftpIntegracao.ChangeDir('/webroot/integration/' + CodFilialIntegracao);

              ftpIntegracao.Get(fMain.ListaFTPIntegracao.Items.Strings[i] , ExtractFilePath( Application.ExeName ) + 'Integração\Recebimento\' + CodFilialIntegracao + '\' + fMain.ListaFTPIntegracao.Items.Strings[i] , True, True );

              if ftpIntegracao.Connected then
                ftpIntegracao.Delete(fMain.ListaFTPIntegracao.Items.Strings[i]);
            end
            else
              ErroRecebimento := True;
          except on e: exception do
            begin
              ErroRecebimento := True;

              ConectaFTPIntegracao;

              if fMain.pnlIntegracao.Visible then
              begin
                fMain.lbStatusAtualIntegracao.Caption := 'Erro de Recebimento de Arquivo (' + fMain.ListaFTPIntegracao.Items.Strings[i] + ') - ' + e.Message;
                Sleep(1000);
                Application.ProcessMessages;
              end;
            end;
          end;

          if fMain.pnlIntegracao.Visible then
            fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;

          Application.ProcessMessages;

          if TamanhoArquivo(ExtractFilePath( Application.ExeName ) + 'Integração\Recebimento\' + CodFilialIntegracao + '\' + fMain.ListaFTPIntegracao.Items.Strings[i]) = 0 then
            DeleteFile(PChar(ExtractFilePath( Application.ExeName ) + 'Integração\Recebimento\' + CodFilialIntegracao + '\' + fMain.ListaFTPIntegracao.Items.Strings[i]));
        end;
      except on e: exception do
        begin
          ErroRecebimento := True;

          if fMain.pnlIntegracao.Visible then
          begin
            fMain.lbStatusAtualIntegracao.Caption := 'Erro Geral de Recebimento de Arquivo - ' + e.Message;
            Sleep(2000);
          end;
        end;
      end;

      if ErroRecebimento then
      begin
        DesconectaFTPIntegracao;
        Inc(Tentativas);
        GoTo Inicio;
      end;
    end
    else if (dmIntegracao.ftpIntegracao.Connected) then
    begin
      { Filial de Centralização }
      for Filial := 1 to 10 do
      begin
        fMain.ListaFTPIntegracao.Items.Clear;

        try
          if (dmIntegracao.ftpIntegracao.Connected) then
            ftpIntegracao.ChangeDir('/webroot/integration/' + IntToStr(Filial))
          else
          begin
            ConectaFTPIntegracao;
            ftpIntegracao.ChangeDir('/webroot/integration/' + IntToStr(Filial));
          end;

          ftpIntegracao.List(fMain.ListaFTPIntegracao.Items, '*.xml', False);

          if fMain.pnlIntegracao.Visible then
          begin
            fMain.pbProgresso.Position := 0;

            if fMain.ListaFTPIntegracao.Items.Count <> 0 then
              fMain.pbProgresso.Max := Pred(fMain.ListaFTPIntegracao.Items.Count);

            Application.ProcessMessages;
          end;

          if fMain.pbProgresso.Max = 0 then
          begin
            fMain.pbProgresso.Position := 1;
            fMain.pbProgresso.Max := 1;
            Application.ProcessMessages;
            Sleep(1000);
          end;

          for i := 0 to Pred(fMain.ListaFTPIntegracao.Items.Count) do
          begin
            if (Pos('CRMINTEGRACAO', UpperCase(fMain.ListaFTPIntegracao.Items.Strings[i])) = 0) then
            begin
              if fMain.pnlIntegracao.Visible then
              begin
                fMain.lbStatusAtualIntegracao.Caption := 'Recebendo(' + IntToStr(Tentativas) + ') - ' + fMain.ListaFTPIntegracao.Items.Strings[i];
                Application.ProcessMessages;
              end;

              try
                if ftpIntegracao.Connected then
                begin
                  if FileExists(ExtractFilePath( Application.ExeName ) + 'Integração\Recebimento\' + IntToStr(Filial) + '\' + fMain.ListaFTPIntegracao.Items.Strings[i]) then
                    DeleteFile(ExtractFilePath( Application.ExeName ) + 'Integração\Recebimento\' + IntToStr(Filial) + '\' + fMain.ListaFTPIntegracao.Items.Strings[i]);

                  ftpIntegracao.ChangeDir('/webroot/integration/' + IntToStr(Filial));

                  ftpIntegracao.Get(fMain.ListaFTPIntegracao.Items.Strings[i] , ExtractFilePath( Application.ExeName ) + 'Integração\Recebimento\' + IntToStr(Filial) + '\' + fMain.ListaFTPIntegracao.Items.Strings[i] , True, True );

                  if ftpIntegracao.Connected then
                    ftpIntegracao.Delete(fMain.ListaFTPIntegracao.Items.Strings[i]);
                end
                else
                  ErroRecebimento := True;
              except on e: exception do
                begin
                  ErroRecebimento := True;

                  ConectaFTPIntegracao;
                  
                  if fMain.pnlIntegracao.Visible then
                  begin
                    fMain.lbStatusAtualIntegracao.Caption := 'Erro de Recebimento de Arquivo (' + fMain.ListaFTPIntegracao.Items.Strings[i] + ') - ' + e.Message;
                    Sleep(1000);
                    Application.ProcessMessages;
                  end;
                end;
              end;

              if fMain.pnlIntegracao.Visible then
                fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;

              Application.ProcessMessages;

              if TamanhoArquivo(ExtractFilePath( Application.ExeName ) + 'Integração\Recebimento\' + IntToStr(Filial) + '\' + fMain.ListaFTPIntegracao.Items.Strings[i]) = 0 then
                DeleteFile(PChar(ExtractFilePath( Application.ExeName ) + 'Integração\Recebimento\' + IntToStr(Filial) + '\' + fMain.ListaFTPIntegracao.Items.Strings[i]));
            end;
          end;
        except on e: exception do
          begin
            ErroRecebimento := True;

            if fMain.pnlIntegracao.Visible then
            begin
              fMain.lbStatusAtualIntegracao.Caption := 'Erro Geral de Recebimento de Arquivo - ' + e.Message;
              Sleep(2000);
            end;
          end;
        end;

        if ErroRecebimento then
        begin
          DesconectaFTPIntegracao;
          Inc(Tentativas);
          GoTo Inicio;
        end;
      end;
    end;
  end;
end;

procedure TdmIntegracao.ProcessaArquivosIntegradosnaMatriz;
var i : Integer;
    SearchRec  : TSearchRec;

  procedure IntegraArquivoRetorno(CaminhoArquivo: String; NomeArquivo: String);
  var IndiceCampo, IdMov : Integer;
  begin
    if Pos('CRMINTEGRACAOFILIAL', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMINTEGRACAOFILIAL A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM CRMINTEGRACAOFILIAL ' +
                             '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                             '    AND IDMOVORIGEM = :IDMOVORIGEM ' +
                             '    AND CODFILIALORIGEM = :CODFILIALORIGEM ');

        qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
        qIntegracao2.ParamByName('CODFILIALORIGEM').Value := 0;
        qIntegracao2.ParamByName('IDMOVORIGEM').Value := 0;
        cdsIntegracao2.Open;

        if StatusDiferente2(cdsIntegracao.FieldByName('STATUSORIGEM').AsString,
                            cdsIntegracao.FieldByName('IDMOVORIGEM').AsString,
                            cdsIntegracao.FieldByName('CODFILIALORIGEM').AsString,
                            cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').AsString) then
        begin
          qAux.Close;
          qAux.SQL.Clear;
          qAux.SQL.Add(' DELETE CRMINTEGRACAOFILIAL ' +
                       '  WHERE IDMOVORIGEM = ' + IntToStr(cdsIntegracao.FieldByName('IDMOVORIGEM').AsInteger) +
                       '    AND CODFILIALORIGEM = ' + cdsIntegracao.FieldByName('CODFILIALORIGEM').AsString +
                       '    AND CODCOLIGADAORIGEM = ' + cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').AsString);
          qAux.ExecSQL;
        end;

        cdsIntegracao2.Insert;
        cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
        cdsIntegracao2.FieldByName('CODFILIALORIGEM').Value := cdsIntegracao.FieldByName('CODFILIALORIGEM').Value;
        cdsIntegracao2.FieldByName('IDMOVORIGEM').Value := cdsIntegracao.FieldByName('IDMOVORIGEM').Value;
        cdsIntegracao2.FieldByName('STATUSORIGEM').Value := cdsIntegracao.FieldByName('STATUSORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
        cdsIntegracao2.FieldByName('CODFILIALDESTINO').Value := cdsIntegracao.FieldByName('CODFILIALDESTINO').Value;
        cdsIntegracao2.FieldByName('IDMOVDESTINO').Value := cdsIntegracao.FieldByName('IDMOVDESTINO').Value;
        cdsIntegracao2.FieldByName('STATUSDESTINO').Value := cdsIntegracao.FieldByName('STATUSDESTINO').Value;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end;
    end
    else if Pos('CRMINTEGRACAOCLIENTE', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMINTEGRACAOCLIENTE A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM CRMINTEGRACAOCLIENTE ' +
                             '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                             '    AND CODCFOORIGEM = :CODCFOORIGEM ');

        qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
        qIntegracao2.ParamByName('CODCFOORIGEM').Value := '';
        cdsIntegracao2.Open;

        cdsIntegracao2.Insert;
        cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCFOORIGEM').Value := cdsIntegracao.FieldByName('CODCFOORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
        cdsIntegracao2.FieldByName('CODCFODESTINO').Value := cdsIntegracao.FieldByName('CODCFODESTINO').Value;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end;
    end
    else if Pos('CRMINTEGRACAO_CLIENTEHISTORICO', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMINTEGRACAOCLIENTEHISTORICO A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM CRMINTEGRACAOCLIENTEHISTORICO ' +
                             '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                             '    AND CODCFOORIGEM = :CODCFOORIGEM ' +
                             '    AND IDHISTORICOORIGEM = :IDHISTORICOORIGEM ');

        qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
        qIntegracao2.ParamByName('IDHISTORICOORIGEM').Value := 0;
        qIntegracao2.ParamByName('CODCFOORIGEM').Value := '';
        cdsIntegracao2.Open;

        cdsIntegracao2.Insert;
        cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
        cdsIntegracao2.FieldByName('IDHISTORICOORIGEM').Value := cdsIntegracao.FieldByName('IDHISTORICOORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCFOORIGEM').Value := cdsIntegracao.FieldByName('CODCFOORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
        cdsIntegracao2.FieldByName('IDHISTORICODESTINO').Value := cdsIntegracao.FieldByName('IDHISTORICODESTINO').Value;
        cdsIntegracao2.FieldByName('CODCFODESTINO').Value := cdsIntegracao.FieldByName('CODCFODESTINO').Value;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end;
    end
    else if Pos('CRMINTEGRACAOTTRA', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMINTEGRACAOTTRA A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM CRMINTEGRACAOTTRA ' +
                             '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                             '    AND CODTRAORIGEM = :CODTRAORIGEM ');

        qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
        qIntegracao2.ParamByName('CODTRAORIGEM').Value := '';
        cdsIntegracao2.Open;

        cdsIntegracao2.Insert;
        cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
        cdsIntegracao2.FieldByName('CODTRAORIGEM').Value := cdsIntegracao.FieldByName('CODTRAORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
        cdsIntegracao2.FieldByName('CODTRADESTINO').Value := cdsIntegracao.FieldByName('CODTRADESTINO').Value;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end;
    end
    else if Pos('CRMINTEGRACAOTPRODUTO', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMINTEGRACAOTPRODUTO A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM CRMINTEGRACAOTPRODUTO ' +
                             '  WHERE CODCOLPRDORIGEM = :CODCOLPRDORIGEM ' +
                             '    AND CODIGOPRD = :CODIGOPRD ');

        qIntegracao2.ParamByName('CODCOLPRDORIGEM').Value := 0;
        qIntegracao2.ParamByName('CODIGOPRD').Value := '';
        cdsIntegracao2.Open;

        cdsIntegracao2.Insert;
        cdsIntegracao2.FieldByName('CODIGOPRD').Value := cdsIntegracao.FieldByName('CODIGOPRD').Value;
        cdsIntegracao2.FieldByName('CODCOLPRDORIGEM').Value := cdsIntegracao.FieldByName('CODCOLPRDORIGEM').Value;
        cdsIntegracao2.FieldByName('IDPRDORIGEM').Value := cdsIntegracao.FieldByName('IDPRDORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCOLPRDDESTINO').Value := cdsIntegracao.FieldByName('CODCOLPRDDESTINO').Value;
        cdsIntegracao2.FieldByName('IDPRDDESTINO').Value := cdsIntegracao.FieldByName('IDPRDDESTINO').Value;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end;
    end
    else if Pos('CRMINTEGRACAODCFOP', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMINTEGRACAODCFOP A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM CRMINTEGRACAODCFOP ' +
                             '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                             '    AND CODNAT = :CODNAT ');

        qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
        qIntegracao2.ParamByName('CODNAT').Value := '';
        cdsIntegracao2.Open;

        cdsIntegracao2.Insert;
        cdsIntegracao2.FieldByName('CODNAT').Value := cdsIntegracao.FieldByName('CODNAT').Value;
        cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
        cdsIntegracao2.FieldByName('IDNATORIGEM').Value := cdsIntegracao.FieldByName('IDNATORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
        cdsIntegracao2.FieldByName('IDNATDESTINO').Value := cdsIntegracao.FieldByName('IDNATDESTINO').Value;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end;
    end
    else if Pos('CRMINTEGRACAOVEICULO', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsIntegracao.Close;
        qIntegracao.SQL.Clear;
        qIntegracao.SQL.Add(' SELECT A.* ' +
                            '   FROM CRMINTEGRACAOVEICULO A ' +
                            '  WHERE 1 = 2 ');
        cdsIntegracao.Open;

        cdsIntegracao.LoadFromFile(CaminhoArquivo);

        while not cdsIntegracao.Eof do
        begin
          cdsIntegracao2.Close;
          qIntegracao2.SQL.Clear;
          qIntegracao2.SQL.Add(' SELECT * ' +
                               '   FROM CRMINTEGRACAOVEICULO ' +
                               '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                               '    AND CODFILIALORIGEM = :CODFILIALORIGEM ' +
                               '    AND IDVEICULOORIGEM = :IDVEICULOORIGEM ');

          qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
          qIntegracao2.ParamByName('CODFILIALORIGEM').Value := 0;
          qIntegracao2.ParamByName('IDVEICULOORIGEM').Value := 0;
          cdsIntegracao2.Open;

          cdsIntegracao2.Insert;
          cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
          cdsIntegracao2.FieldByName('CODFILIALORIGEM').Value := cdsIntegracao.FieldByName('CODFILIALORIGEM').Value;
          cdsIntegracao2.FieldByName('IDVEICULOORIGEM').Value := cdsIntegracao.FieldByName('IDVEICULOORIGEM').Value;
          cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
          cdsIntegracao2.FieldByName('CODFILIALDESTINO').Value := cdsIntegracao.FieldByName('CODFILIALDESTINO').Value;
          cdsIntegracao2.FieldByName('IDVEICULODESTINO').Value := cdsIntegracao.FieldByName('IDVEICULODESTINO').Value;

          cdsIntegracao2.Post;
          cdsIntegracao2.ApplyUpdates(-1);

          cdsIntegracao.Next;
          Application.ProcessMessages;
        end;
      end;
    end
    else if Pos('CRMINTEGRACAOTRANSPORTADORA', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsIntegracao.Close;
        qIntegracao.SQL.Clear;
        qIntegracao.SQL.Add(' SELECT A.* ' +
                            '   FROM CRMINTEGRACAOTRANSPORTADORA A ' +
                            '  WHERE 1 = 2 ');
        cdsIntegracao.Open;

        cdsIntegracao.LoadFromFile(CaminhoArquivo);

        while not cdsIntegracao.Eof do
        begin
          cdsIntegracao2.Close;
          qIntegracao2.SQL.Clear;
          qIntegracao2.SQL.Add(' SELECT * ' +
                               '   FROM CRMINTEGRACAOTRANSPORTADORA ' +
                               '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                               '    AND CODTRANSPORTADORAORIGEM = :CODTRANSPORTADORAORIGEM ');

          qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
          qIntegracao2.ParamByName('CODTRANSPORTADORAORIGEM').Value := '0';
          cdsIntegracao2.Open;

          cdsIntegracao2.Insert;
          cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
          cdsIntegracao2.FieldByName('CODTRANSPORTADORAORIGEM').Value := cdsIntegracao.FieldByName('CODTRANSPORTADORAORIGEM').Value;
          cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
          cdsIntegracao2.FieldByName('CODTRANSPORTADORADESTINO').Value := cdsIntegracao.FieldByName('CODTRANSPORTADORADESTINO').Value;

          cdsIntegracao2.Post;
          cdsIntegracao2.ApplyUpdates(-1);

          cdsIntegracao.Next;
          Application.ProcessMessages;
        end;
      end;
    end
    else if Pos('CRMINTEGRACAOMOTORISTA', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsIntegracao.Close;
        qIntegracao.SQL.Clear;
        qIntegracao.SQL.Add(' SELECT A.* ' +
                            '   FROM CRMINTEGRACAOMOTORISTA A ' +
                            '  WHERE 1 = 2 ');
        cdsIntegracao.Open;

        cdsIntegracao.LoadFromFile(CaminhoArquivo);

        while not cdsIntegracao.Eof do
        begin
          cdsIntegracao2.Close;
          qIntegracao2.SQL.Clear;
          qIntegracao2.SQL.Add(' SELECT * ' +
                               '   FROM CRMINTEGRACAOMOTORISTA ' +
                               '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                               '    AND CODMOTORISTAORIGEM = :CODMOTORISTAORIGEM ');

          qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
          qIntegracao2.ParamByName('CODMOTORISTAORIGEM').Value := '0';
          cdsIntegracao2.Open;

          cdsIntegracao2.Insert;
          cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
          cdsIntegracao2.FieldByName('CODMOTORISTAORIGEM').Value := cdsIntegracao.FieldByName('CODMOTORISTAORIGEM').Value;
          cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
          cdsIntegracao2.FieldByName('CODMOTORISTADESTINO').Value := cdsIntegracao.FieldByName('CODMOTORISTADESTINO').Value;

          cdsIntegracao2.Post;
          cdsIntegracao2.ApplyUpdates(-1);

          cdsIntegracao.Next;
          Application.ProcessMessages;
        end;
      end;
    end
    else if Pos('CRMINTEGRACAOVEICULOTRANSPORTADORA', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsIntegracao.Close;
        qIntegracao.SQL.Clear;
        qIntegracao.SQL.Add(' SELECT A.* ' +
                            '   FROM CRMINTEGRACAOVEICULOTRANSPORTADORA A ' +
                            '  WHERE 1 = 2 ');
        cdsIntegracao.Open;

        cdsIntegracao.LoadFromFile(CaminhoArquivo);

        while not cdsIntegracao.Eof do
        begin
          cdsIntegracao2.Close;
          qIntegracao2.SQL.Clear;
          qIntegracao2.SQL.Add(' SELECT * ' +
                               '   FROM CRMINTEGRACAOVEICULOTRANSPORTADORA ' +
                               '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                               '    AND IDVEICULOORIGEM = :IDVEICULOORIGEM ' +
                               '    AND CODMOTORISTAORIGEM = :CODMOTORISTAORIGEM ');

          qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
          qIntegracao2.ParamByName('IDVEICULOORIGEM').Value := 0;
          qIntegracao2.ParamByName('CODMOTORISTAORIGEM').Value := '0';
          cdsIntegracao2.Open;

          cdsIntegracao2.Insert;
          cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
          cdsIntegracao2.FieldByName('IDVEICULOORIGEM').Value := cdsIntegracao.FieldByName('IDVEICULOORIGEM').Value;
          cdsIntegracao2.FieldByName('CODTRANSPORTADORAORIGEM').Value := cdsIntegracao.FieldByName('CODTRANSPORTADORAORIGEM').Value;
          cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
          cdsIntegracao2.FieldByName('IDVEICULODESTINO').Value := cdsIntegracao.FieldByName('IDVEICULODESTINO').Value;
          cdsIntegracao2.FieldByName('CODTRANSPORTADORADESTINO').Value := cdsIntegracao.FieldByName('CODTRANSPORTADORADESTINO').Value;

          cdsIntegracao2.Post;
          cdsIntegracao2.ApplyUpdates(-1);

          cdsIntegracao.Next;
          Application.ProcessMessages;
        end;
      end;
    end
    else if Pos('CRMINTEGRACAOLANCAMENTO', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsIntegracao.Close;
        qIntegracao.SQL.Clear;
        qIntegracao.SQL.Add(' SELECT A.* ' +
                            '   FROM CRMINTEGRACAOLANCAMENTO A ' +
                            '  WHERE 1 = 2 ');
        cdsIntegracao.Open;

        cdsIntegracao.LoadFromFile(CaminhoArquivo);

        while not cdsIntegracao.Eof do
        begin
          cdsIntegracao2.Close;
          qIntegracao2.SQL.Clear;
          qIntegracao2.SQL.Add(' SELECT * ' +
                               '   FROM CRMINTEGRACAOLANCAMENTO ' +
                               '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                               '    AND IDLANORIGEM = :IDLANORIGEM ');

          qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
          qIntegracao2.ParamByName('IDLANORIGEM').Value := 0;
          cdsIntegracao2.Open;

          cdsIntegracao2.Insert;
          cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
          cdsIntegracao2.FieldByName('IDLANORIGEM').Value := cdsIntegracao.FieldByName('IDLANORIGEM').Value;
          cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
          cdsIntegracao2.FieldByName('IDLANDESTINO').Value := cdsIntegracao.FieldByName('IDLANDESTINO').Value;

          cdsIntegracao2.Post;
          cdsIntegracao2.ApplyUpdates(-1);

          cdsIntegracao.Next;
          Application.ProcessMessages;
        end;
      end;
    end
    else if Pos('CRMINTEGRACAOMOVIMENTO', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMINTEGRACAOFILIAL2 A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM CRMINTEGRACAOFILIAL2 ' +
                             '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                             '    AND CODFILIALORIGEM = :CODFILIALORIGEM ' +
                             '    AND IDMOVORIGEM = :IDMOVORIGEM ');

        qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
        qIntegracao2.ParamByName('CODFILIALORIGEM').Value := 0;
        qIntegracao2.ParamByName('IDMOVORIGEM').Value := 0;
        cdsIntegracao2.Open;

        cdsIntegracao2.Insert;
        cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
        cdsIntegracao2.FieldByName('CODFILIALORIGEM').Value := cdsIntegracao.FieldByName('CODFILIALORIGEM').Value;
        cdsIntegracao2.FieldByName('IDMOVORIGEM').Value := cdsIntegracao.FieldByName('IDMOVORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
        cdsIntegracao2.FieldByName('CODFILIALDESTINO').Value := cdsIntegracao.FieldByName('CODFILIALDESTINO').Value;
        cdsIntegracao2.FieldByName('IDMOVDESTINO').Value := cdsIntegracao.FieldByName('IDMOVDESTINO').Value;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end;
    end
    else if Pos('CRMINTEGRACAOPESAGEM', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMINTEGRACAOPESAGEM A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM CRMINTEGRACAOPESAGEM ' +
                             '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                             '    AND IDPESAGEMORIGEM = :IDPESAGEMORIGEM '  +
                             '    AND CODFILIALORIGEM = :CODFILIALORIGEM ');
                             
        qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
        qIntegracao2.ParamByName('CODFILIALORIGEM').Value := 0;
        qIntegracao2.ParamByName('IDPESAGEMORIGEM').Value := 0;
        cdsIntegracao2.Open;

        cdsIntegracao2.Insert;
        cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
        cdsIntegracao2.FieldByName('CODFILIALORIGEM').Value := cdsIntegracao.FieldByName('CODFILIALORIGEM').Value;
        cdsIntegracao2.FieldByName('IDPESAGEMORIGEM').Value := cdsIntegracao.FieldByName('IDPESAGEMORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
        cdsIntegracao2.FieldByName('CODFILIALDESTINO').Value := cdsIntegracao.FieldByName('CODFILIALDESTINO').Value;
        cdsIntegracao2.FieldByName('IDPESAGEMDESTINO').Value := cdsIntegracao.FieldByName('IDPESAGEMDESTINO').Value;
        cdsIntegracao2.FieldByName('ERROINTEGRACAO').Value := cdsIntegracao.FieldByName('ERROINTEGRACAO').Value;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end;
    end
    else if Pos('CRMINTEGRACAOEVENTO', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMINTEGRACAOEVENTO A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM CRMINTEGRACAOEVENTO ' +
                             '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                             '    AND IDEVENTOORIGEM = :IDEVENTOORIGEM ' +
                             '    AND CODFILIALORIGEM = :CODFILIALORIGEM ');

        qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
        qIntegracao2.ParamByName('CODFILIALORIGEM').Value := 0;
        qIntegracao2.ParamByName('IDEVENTOORIGEM').Value := 0;
        cdsIntegracao2.Open;

        cdsIntegracao2.Insert;
        cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
        cdsIntegracao2.FieldByName('CODFILIALORIGEM').Value := cdsIntegracao.FieldByName('CODFILIALORIGEM').Value;
        cdsIntegracao2.FieldByName('IDEVENTOORIGEM').Value := cdsIntegracao.FieldByName('IDEVENTOORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
        cdsIntegracao2.FieldByName('CODFILIALDESTINO').Value := cdsIntegracao.FieldByName('CODFILIALDESTINO').Value;
        cdsIntegracao2.FieldByName('IDEVENTODESTINO').Value := cdsIntegracao.FieldByName('IDEVENTODESTINO').Value;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end
    end
    else if Pos('CRMINTEGRACAOFLAN', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMINTEGRACAOFLAN A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM CRMINTEGRACAOFLAN ' +
                             '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                             '    AND IDLANORIGEM = :IDLANORIGEM' +
                             '    AND CODFILIALORIGEM = :CODFILIALORIGEM ');

        qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
        qIntegracao2.ParamByName('CODFILIALORIGEM').Value := 0;
        qIntegracao2.ParamByName('IDLANORIGEM').Value := 0;
        cdsIntegracao2.Open;

        cdsIntegracao2.Insert;
        cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
        cdsIntegracao2.FieldByName('CODFILIALORIGEM').Value := cdsIntegracao.FieldByName('CODFILIALORIGEM').Value;
        cdsIntegracao2.FieldByName('IDLANORIGEM').Value := cdsIntegracao.FieldByName('IDLANORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
        cdsIntegracao2.FieldByName('CODFILIALDESTINO').Value := cdsIntegracao.FieldByName('CODFILIALDESTINO').Value;
        cdsIntegracao2.FieldByName('IDLANDESTINO').Value := cdsIntegracao.FieldByName('IDLANDESTINO').Value;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end;
    end
    else if Pos('DLAF', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM DLAF A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM DLAF ' +
                             '  WHERE CODCOLIGADA = :CODCOLIGADA ' +
                             '    AND IDMOV = :IDMOV ');

//        qIntegracao2.ParamByName('CODCOLIGADA').Value := cdsIntegracao.FieldByName('CODCOLIGADA').AsInteger;
        qIntegracao2.ParamByName('IDMOV').Value := cdsIntegracao.FieldByName('IDMOV').AsInteger;
        cdsIntegracao2.Open;

        for IndiceCampo := 0 to Pred(cdsIntegracao.Fields.Count) do
        begin
          cdsIntegracao2.FieldByName(cdsIntegracao.Fields[IndiceCampo].FieldName).ReadOnly := False;

          cdsIntegracao2.FieldByName(cdsIntegracao.Fields[IndiceCampo].FieldName).Value := cdsIntegracao.FieldByName(cdsIntegracao.Fields[IndiceCampo].FieldName).Value;
        end;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end;
    end
    else if Pos('CRMINTEGRACAOTMOVLAN', NomeArquivo) <> 0 then
    begin
      cdsIntegracao.Close;
      qIntegracao.SQL.Clear;
      qIntegracao.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMINTEGRACAOTMOVLAN A ' +
                          '  WHERE 1 = 2 ');
      cdsIntegracao.Open;

      cdsIntegracao.LoadFromFile(CaminhoArquivo);

      while not cdsIntegracao.Eof do
      begin
        cdsIntegracao2.Close;
        qIntegracao2.SQL.Clear;
        qIntegracao2.SQL.Add(' SELECT * ' +
                             '   FROM CRMINTEGRACAOTMOVLAN ' +
                             '  WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM ' +
                             '    AND IDLANORIGEM = :IDLANORIGEM' +
                             '    AND IDMOVORIGEM = :IDMOVORIGEM' +
                             '    AND CODFILIALORIGEM = :CODFILIALORIGEM ');

        qIntegracao2.ParamByName('CODCOLIGADAORIGEM').Value := 0;
        qIntegracao2.ParamByName('CODFILIALORIGEM').Value := 0;
        qIntegracao2.ParamByName('IDLANORIGEM').Value := 0;
        qIntegracao2.ParamByName('IDMOVORIGEM').Value := 0;
        cdsIntegracao2.Open;

        cdsIntegracao2.Insert;
        cdsIntegracao2.FieldByName('CODCOLIGADAORIGEM').Value := cdsIntegracao.FieldByName('CODCOLIGADAORIGEM').Value;
        cdsIntegracao2.FieldByName('CODFILIALORIGEM').Value := cdsIntegracao.FieldByName('CODFILIALORIGEM').Value;
        cdsIntegracao2.FieldByName('IDLANORIGEM').Value := cdsIntegracao.FieldByName('IDLANORIGEM').Value;
        cdsIntegracao2.FieldByName('IDMOVORIGEM').Value := cdsIntegracao.FieldByName('IDMOVORIGEM').Value;
        cdsIntegracao2.FieldByName('CODCOLIGADADESTINO').Value := cdsIntegracao.FieldByName('CODCOLIGADADESTINO').Value;
        cdsIntegracao2.FieldByName('CODFILIALDESTINO').Value := cdsIntegracao.FieldByName('CODFILIALDESTINO').Value;
        cdsIntegracao2.FieldByName('IDLANDESTINO').Value := cdsIntegracao.FieldByName('IDLANDESTINO').Value;
        cdsIntegracao2.FieldByName('IDMOVDESTINO').Value := cdsIntegracao.FieldByName('IDMOVDESTINO').Value;

        cdsIntegracao2.Post;
        cdsIntegracao2.ApplyUpdates(-1);

        cdsIntegracao.Next;
        Application.ProcessMessages;
      end;
    end;
  end;
begin
  if fMain.pnlIntegracao.Visible then
  begin
    i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + CodFilialIntegracao + '\*CRMINTEGRACAO*.xml', faAnyFile, SearchRec );

    fMain.pbProgresso.Max := 0;
    fMain.pbProgresso.Position := 0;

    while i = 0 do
    begin
      fMain.pbProgresso.Max := fMain.pbProgresso.Max + 1;
      i := FindNext( SearchRec );
    end;
  end;

  if fMain.pbProgresso.Max = 0 then
  begin
    fMain.pbProgresso.Max := 1;
    fMain.pbProgresso.Position := 1;
    Application.ProcessMessages;

    if fMain.pnlIntegracao.Visible then
    begin
      fMain.lbStatusAtualIntegracao.Caption := 'Sem arquivos para processamento';
      Application.ProcessMessages;
    end;

    Sleep(1000);
  end;

  i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + CodFilialIntegracao + '\*CRMINTEGRACAO*.xml', faAnyFile, SearchRec );

  while i = 0 do
  begin
    IntegraArquivoRetorno(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + CodFilialIntegracao + '\' + SearchRec.Name, SearchRec.Name);

    DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + CodFilialIntegracao + '\' + SearchRec.Name);

    i := FindNext( SearchRec );

    if fMain.pnlIntegracao.Visible then
      fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;

    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.ConectaFTPIntegracao;
var Senha: TLbBlowfish;
    SenhaStr: String;
begin
  Senha := TLbBlowfish.Create( nil );
  Senha.GenerateKey( 'crm sistemas' );
  SenhaStr := Senha.DecryptString( dmIntegracao.qParametrosIntegracao.FieldByName( 'PASSWORDFTP' ).AsString );

  ftpIntegracao.Disconnect();
  ftpIntegracao.Host := dmIntegracao.qParametrosIntegracao.FieldByName( 'HOSTFTP' ).AsString ;
  ftpIntegracao.Port := dmIntegracao.qParametrosIntegracao.FieldByName( 'PORTAFTP' ).AsInteger;
  ftpIntegracao.Username := dmIntegracao.qParametrosIntegracao.FieldByName( 'USUARIOFTP' ).AsString;
  ftpIntegracao.Password := SenhaStr;
  ftpIntegracao.Passive := True; { usa modo ativo }
  ftpIntegracao.RecvBufferSize := 32768;
  ftpIntegracao.SendBufferSize := 32768;

  try
    { Espera até 10 segundos pela conexão }
    ftpIntegracao.Connect(true, 10000);
  except on e: exception do
    if fMain.pnlIntegracao.Visible then
    begin
      fMain.lbStatusAtualIntegracao.Caption := 'Erro - ' + e.Message;
      Application.ProcessMessages;
    end;
  end;
end;

procedure TdmIntegracao.geraArquivosIntegracao;
begin
  if not FilialCentralizacao then
  begin
    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TMOV.xml') then
      geraArquivoTMOV;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TMOVCOMPL.xml') then
      geraArquivoTMOVCOMPL;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TMOVHISTORICO.xml') then
      geraArquivoTMOVHISTORICO;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TMOVFISCAL.xml') then
      geraArquivoTMOVFISCAL;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TMOVLAN.xml') then
      geraArquivoTMOVLAN;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FLAN.xml') then
      geraArquivoFLAN;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FLANCOMPL.xml') then
      geraArquivoFLANCOMPL;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TTRBMOV.xml') then
      geraArquivoTTRBMOV;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TITMMOV.xml') then
      geraArquivoTITMMOV;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TITMMOVCOMPL.xml') then
      geraArquivoTITMMOVCOMPL;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TITMMOVHISTORICO.xml') then
      geraArquivoTITMMOVHISTORICO;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TITMMOVFISCAL.xml') then
      geraArquivoTITMMOVFISCAL;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TITMMOVRATCCU.xml') then
      geraArquivoTITMMOVRATCCU;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TNFEESTADUAL.xml') then
      geraArquivoTNFEESTADUAL;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TNFEESTADUALEVENT.xml') then
      geraArquivoTNFEESTADUALEVENT;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TNFEESTADUALEVENTHIST.xml') then
      geraArquivoTNFEESTADUALEVENTHIST;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TNFEESTADUALHIST.xml') then
      geraArquivoTNFEESTADUALHIST;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFO.xml') then
      geraArquivoFCFO;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFOCOMPL.xml') then
      geraArquivoFCFOCOMPL;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFOCONT.xml') then
      geraArquivoFCFOCONT;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFOCONTATO.xml') then
      geraArquivoFCFOCONTATO;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFOCONTATOCOMPL.xml') then
      geraArquivoFCFOCONTATOCOMPL;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFODEF.xml') then
      geraArquivoFCFODEF;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFOHISTORICO.xml') then
      geraArquivoFCFOHISTORICO;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TTRA.xml') then
      geraArquivoTTRA;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TPRODUTO.xml') then
      geraArquivoTPRODUTO;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TPRDCOMPL.xml') then
      geraArquivoTPRDCOMPL;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'DCFOP.xml') then
      geraArquivoDCFOP;

    { CRM }
    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMVEICULO.xml') then
      geraArquivoCRMVEICULO;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMMOTORISTA.xml') then
      geraArquivoCRMMOTORISTA;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMTRANSPORTADORA.xml') then
      geraArquivoCRMTRANSPORTADORA;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMVEICULOTRANSPORTADORA.xml') then
      geraArquivoCRMVEICULOTRANSPORTADORA;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMLANCAMENTO.xml') then
//      geraArquivoCRMLANCAMENTO;             { Por enquanto não vai integrar }

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMMOVIMENTO.xml') then
      geraArquivoCRMMOVIMENTO;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMITMMOVIMENTO.xml') then
      geraArquivoCRMITMMOVIMENTO;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMRELAC.xml') then
      geraArquivoCRMRELAC;

    if not FileExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao +  '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMPESAGEM.xml') then
      geraArquivoCRMPESAGEM;

    if TrocadeArquivosFTP then
    begin
      if not ftpIntegracao.Connected then
        ConectaFTPIntegracao;

      EnviaArquivosIntegracao;
    end;
  end
  else
  begin
    ProcessaArquivosFiliais;

    if TrocadeArquivosFTP then
      EnviaArquivosIntegracao;
  end;
end;

procedure TdmIntegracao.geraArquivoTITMMOV;
begin
  cdsTITMMOV.Close;
  qTITMMOV.SQL.Clear;
  qTITMMOV.SQL.Add(' SELECT A.* ' +
                   '   FROM TITMMOV A, TMOV B ' +
                   '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                   '    AND A.IDMOV = B.IDMOV ' +
                   '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                   '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                   '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTITMMOV.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTITMMOV.Open;

  if cdsTITMMOV.RecordCount > 0 then
    cdsTITMMOV.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TITMMOV.xml');

  cdsTITMMOV.Close;
end;

procedure TdmIntegracao.geraArquivoTITMMOVCOMPL;
begin
  cdsTITMMOVCOMPL.Close;
  qTITMMOVCOMPL.SQL.Clear;
  qTITMMOVCOMPL.SQL.Add(' SELECT A.* ' +
                        '   FROM TITMMOVCOMPL A, TMOV B ' +
                        '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                        '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                        '    AND A.IDMOV = B.IDMOV ' +
                        '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                        '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                        '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTITMMOVCOMPL.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTITMMOVCOMPL.Open;

  if cdsTITMMOVCOMPL.RecordCount > 0 then
    cdsTITMMOVCOMPL.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TITMMOVCOMPL.xml');

  cdsTITMMOVCOMPL.Close;
end;

procedure TdmIntegracao.geraArquivoTITMMOVFISCAL;
begin
  cdsTITMMOVFISCAL.Close;
  qTITMMOVFISCAL.SQL.Clear;
  qTITMMOVFISCAL.SQL.Add(' SELECT A.* ' +
                         '   FROM TITMMOVFISCAL A, TMOV B ' +
                         '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                         '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                         '    AND A.IDMOV = B.IDMOV ' +
                         '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                         '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                         '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTITMMOVFISCAL.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTITMMOVFISCAL.Open;

  if cdsTITMMOVFISCAL.RecordCount > 0 then
    cdsTITMMOVFISCAL.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TITMMOVFISCAL.xml');

  cdsTITMMOVFISCAL.Close;
end;

procedure TdmIntegracao.geraArquivoTITMMOVHISTORICO;
begin
  cdsTITMMOVHISTORICO.Close;
  qTITMMOVHISTORICO.SQL.Clear;
  qTITMMOVHISTORICO.SQL.Add(' SELECT A.* ' +
                            '   FROM TITMMOVHISTORICO A, TMOV B ' +
                            '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                            '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                            '    AND A.IDMOV = B.IDMOV ' +
                            '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                            '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                            '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTITMMOVHISTORICO.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTITMMOVHISTORICO.Open;

  if cdsTITMMOVHISTORICO.RecordCount > 0 then
    cdsTITMMOVHISTORICO.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TITMMOVHISTORICO.xml');

  cdsTITMMOVHISTORICO.Close;
end;

procedure TdmIntegracao.geraArquivoTITMMOVRATCCU;
begin
  cdsTITMMOVRATCCU.Close;
  qTITMMOVRATCCU.SQL.Clear;
  qTITMMOVRATCCU.SQL.Add(' SELECT A.* ' +
                         '   FROM TITMMOVRATCCU A, TMOV B ' +
                         '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                         '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                         '    AND A.IDMOV = B.IDMOV ' +
                         '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                         '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                         '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTITMMOVRATCCU.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTITMMOVRATCCU.Open;

  if cdsTITMMOVRATCCU.RecordCount > 0 then
    cdsTITMMOVRATCCU.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TITMMOVRATCCU.xml');

  cdsTITMMOVRATCCU.Close;
end;

procedure TdmIntegracao.geraArquivoTMOV;
begin
  cdsTMOV.Close;
  qTMOV.SQL.Clear;
  qTMOV.SQL.Add(' SELECT A.* ' +
                '   FROM TMOV A ' +
                '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                '    AND A.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE STATUSORIGEM = A.STATUS AND CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTMOV.SQL.Add(' AND A.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTMOV.Open;

  if cdsTMOV.RecordCount > 0 then
    cdsTMOV.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TMOV.xml');

  cdsTMOV.Close;
end;

procedure TdmIntegracao.geraArquivoTMOVCOMPL;
begin
  cdsTMOVCOMPL.Close;
  qTMOVCOMPL.SQL.Clear;
  qTMOVCOMPL.SQL.Add(' SELECT A.* ' +
                     '   FROM TMOVCOMPL A, TMOV B ' +
                     '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                     '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                     '    AND A.IDMOV = B.IDMOV ' +
                     '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                     '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                     '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTMOVCOMPL.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTMOVCOMPL.Open;

  if cdsTMOVCOMPL.RecordCount > 0 then
    cdsTMOVCOMPL.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TMOVCOMPL.xml');

  cdsTMOVCOMPL.Close;
end;

procedure TdmIntegracao.geraArquivoTMOVFISCAL;
begin
  cdsTMOVFISCAL.Close;
  qTMOVFISCAL.SQL.Clear;
  qTMOVFISCAL.SQL.Add(' SELECT A.* ' +
                      '   FROM TMOVFISCAL A, TMOV B ' +
                      '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                      '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                      '    AND A.IDMOV = B.IDMOV ' +
                      '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                      '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                      '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTMOVFISCAL.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTMOVFISCAL.Open;

  if cdsTMOVFISCAL.RecordCount > 0 then
    cdsTMOVFISCAL.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TMOVFISCAL.xml');

  cdsTMOVFISCAL.Close;
end;

procedure TdmIntegracao.geraArquivoTNFEESTADUAL;
begin
  cdsTNFEESTADUAL.Close;
  qTNFEESTADUAL.SQL.Clear;
  qTNFEESTADUAL.SQL.Add(' SELECT A.* ' +
                        '   FROM TNFEESTADUAL A, TMOV B ' +
                        '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                        '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                        '    AND A.IDMOV = B.IDMOV ' +
                        '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                        '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                        '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTNFEESTADUAL.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTNFEESTADUAL.Open;

  if cdsTNFEESTADUAL.RecordCount > 0 then
    cdsTNFEESTADUAL.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TNFEESTADUAL.xml');

  cdsTNFEESTADUAL.Close;
end;

procedure TdmIntegracao.geraArquivoTNFEESTADUALEVENT;
begin
  cdsTNFEESTADUALEVENT.Close;
  qTNFEESTADUALEVENT.SQL.Clear;
  qTNFEESTADUALEVENT.SQL.Add(' SELECT A.* ' +
                             '   FROM TNFEESTADUALEVENT A, TMOV B ' +
                             '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                             '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                             '    AND A.IDMOV = B.IDMOV ' +
                             '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                             '    AND A.IDEVENTO NOT IN (SELECT IDEVENTOORIGEM FROM CRMINTEGRACAOEVENTO WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                             '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTNFEESTADUALEVENT.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTNFEESTADUALEVENT.Open;

  if cdsTNFEESTADUALEVENT.RecordCount > 0 then
    cdsTNFEESTADUALEVENT.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TNFEESTADUALEVENT.xml');

  cdsTNFEESTADUALEVENT.Close;
end;

procedure TdmIntegracao.geraArquivoTNFEESTADUALEVENTHIST;
begin
  cdsTNFEESTADUALEVENTHIST.Close;
  qTNFEESTADUALEVENTHIST.SQL.Clear;
  qTNFEESTADUALEVENTHIST.SQL.Add(' SELECT A.* ' +
                                 '   FROM TNFEESTADUALEVENTHIST A, TNFEESTADUALEVENT B, TMOV C ' +
                                 '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                                 '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                                 '    AND A.IDEVENTO = B.IDEVENTO ' +
                                 '    AND B.CODCOLIGADA = B.CODCOLIGADA ' +
                                 '    AND B.IDMOV = C.IDMOV ' +
                                 '    AND C.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                                 '    AND B.IDEVENTO NOT IN (SELECT IDEVENTOORIGEM FROM CRMINTEGRACAOEVENTO WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                                 '    AND B.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTNFEESTADUALEVENTHIST.SQL.Add(' AND C.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTNFEESTADUALEVENTHIST.Open;

  if cdsTNFEESTADUALEVENTHIST.RecordCount > 0 then
    cdsTNFEESTADUALEVENTHIST.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TNFEESTADUALEVENTHIST.xml');

  cdsTNFEESTADUALEVENTHIST.Close;
end;

procedure TdmIntegracao.geraArquivoTNFEESTADUALHIST;
begin
  cdsTNFEESTADUALHIST.Close;
  qTNFEESTADUALHIST.SQL.Clear;
  qTNFEESTADUALHIST.SQL.Add(' SELECT A.* ' +
                            '   FROM TNFEESTADUALHIST A, TMOV B ' +
                            '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                            '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                            '    AND A.IDMOV = B.IDMOV ' +
                            '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                            '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                            '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTNFEESTADUALHIST.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTNFEESTADUALHIST.Open;

  if cdsTNFEESTADUALHIST.RecordCount > 0 then
    cdsTNFEESTADUALHIST.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TNFEESTADUALHIST.xml');

  cdsTNFEESTADUALHIST.Close;
end;

procedure TdmIntegracao.geraArquivoTTRBMOV;
begin
  cdsTTRBMOV.Close;
  qTTRBMOV.SQL.Clear;
  qTTRBMOV.SQL.Add(' SELECT A.* ' +
                   '   FROM TTRBMOV A, TMOV B ' +
                   '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                   '    AND A.IDMOV = B.IDMOV ' +
                   '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                   '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                   '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTTRBMOV.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTTRBMOV.Open;

  if cdsTTRBMOV.RecordCount > 0 then
    cdsTTRBMOV.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TTRBMOV.xml');

  cdsTTRBMOV.Close;
end;

procedure TdmIntegracao.VerificaDiretorios;
var i : Integer;
begin
  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Integração') then
    CreateDir(ExtractFilePath(Application.ExeName) + 'Integração');

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Integração\Recebimento') then
    CreateDir(ExtractFilePath(Application.ExeName) + 'Integração\Recebimento');

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio') then
    CreateDir(ExtractFilePath(Application.ExeName) + 'Integração\Envio');

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Integração\Recebimento\' + CodFilialIntegracao) then
    CreateDir(ExtractFilePath(Application.ExeName) + 'Integração\Recebimento\' + CodFilialIntegracao);

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao) then
    CreateDir(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao);

  if FilialCentralizacao then
  begin
    for i := 1 to 10 do
    begin
      if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Integração\Recebimento\' + IntToStr(i)) then
        CreateDir(ExtractFilePath(Application.ExeName) + 'Integração\Recebimento\' + IntToStr(i));

      if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(i)) then
        CreateDir(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(i));
    end;
  end;
end;

procedure TdmIntegracao.EnviaArquivosIntegracao(AtualizaData: Boolean = False);
var i, CodFilial, Tentativas : Integer;
    SearchRec  : TSearchRec;
    ErroEnvio : Boolean;
label Inicio;
begin
  if not TrocadeArquivosFTP then
    Exit;

  Tentativas := 1;

  Inicio:

  if Tentativas >= 50 then
    Exit;

  ErroEnvio := False;

  if not ftpIntegracao.Connected then
    ConectaFTPIntegracao;

  if (dmIntegracao.ftpIntegracao.Connected) then
  begin
    VeriricaDiretoriosFTP;

    with dmIntegracao do
    begin
      if not FilialCentralizacao then
      begin
        { FILIAIS }
        if fMain.pnlIntegracao.Visible then
        begin
          i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Envio\' + CodFilialIntegracao + '\*.xml', faAnyFile, SearchRec );

          fMain.pbProgresso.Max := 0;
          fMain.pbProgresso.Position := 0;

          while i = 0 do
          begin
            fMain.pbProgresso.Max := fMain.pbProgresso.Max + 1;
            i := FindNext( SearchRec );
          end;
        end;

        if fMain.pbProgresso.Max = 0 then
        begin
          fMain.pbProgresso.Max := 1;
          fMain.pbProgresso.Position := 1;
          Application.ProcessMessages;

          if fMain.pnlIntegracao.Visible then
          begin
            fMain.lbStatusAtualIntegracao.Caption := 'Sem arquivos para envio';
            Application.ProcessMessages;
          end;

          Sleep(1000);
        end;

        i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Envio\' + CodFilialIntegracao + '\*.xml', faAnyFile, SearchRec );

        while i = 0 do
        begin
          if Pos('CRMINTEGRACAO', SearchRec.Name) = 0 then
          begin
            if fMain.pnlIntegracao.Visible then
            begin
              fMain.lbStatusAtualIntegracao.Caption := 'Enviando(' + IntToStr(Tentativas) + ') - ' + SearchRec.Name;
              Application.ProcessMessages;
            end;

            try
              if ftpIntegracao.Connected then
              begin
                ftpIntegracao.ChangeDir('/webroot/integration/' + CodFilialIntegracao);

                ftpIntegracao.Put(ExtractFilePath(Application.ExeName) + '\Integração\Envio\' + CodFilialIntegracao + '\' + SearchRec.Name, SearchRec.Name, True);

                DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Envio\' + CodFilialIntegracao + '\' + SearchRec.Name);
              end
              else
                ErroEnvio := True;
            except on e: exception do
              begin
                ErroEnvio := True;

                ConectaFTPIntegracao;

                if fMain.pnlIntegracao.Visible then
                begin
                  fMain.lbStatusAtualIntegracao.Caption := 'Erro de Envio de Arquivo (' + SearchRec.Name + ') - ' + e.Message;
                  Application.ProcessMessages;

                  Sleep(1000);
                end;
              end;
            end;
          end;

          i := FindNext( SearchRec );

          if fMain.pnlIntegracao.Visible then
            fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;

          Application.ProcessMessages;
        end;

        if ErroEnvio then
        begin
          DesconectaFTPIntegracao;
          Inc(Tentativas);
          GoTo Inicio;
        end;

        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add('UPDATE CRMPARAMETROS SET DATAGERACAOFILIAL = ' + QuotedStr(FormatDateTime('YYYY-MM-DD', Now)) + ' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa));

        if (AtualizaData) and (not ErroEnvio) then
          qAux.ExecSQL;
      end
      else
      begin
        { MATRIZ }
        for CodFilial := 1 to 10 do
        begin
          if DirectoryExists(ExtractFilePath(Application.ExeName) + '\Integração\Envio\' + IntToStr(CodFilial)) then
          begin
            if fMain.pnlIntegracao.Visible then
            begin
              i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Envio\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

              fMain.pbProgresso.Max := 0;
              fMain.pbProgresso.Position := 0;

              while i = 0 do
              begin
                fMain.pbProgresso.Max := fMain.pbProgresso.Max + 1;
                i := FindNext( SearchRec );
              end;
            end;

            if fMain.pbProgresso.Max = 0 then
            begin
              fMain.pbProgresso.Max := 1;
              fMain.pbProgresso.Position := 1;
              Application.ProcessMessages;
              Sleep(1000);
            end;

            i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Envio\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

            while i = 0 do
            begin
              if fMain.pnlIntegracao.Visible then
              begin
                fMain.lbStatusAtualIntegracao.Caption := 'Enviando(' + IntToStr(Tentativas) + ') - ' + SearchRec.Name;
                Application.ProcessMessages;
              end;

              if Pos('CRMINTEGRACAO', SearchRec.Name) <> 0 then
              begin
                try
                  if ftpIntegracao.Connected then
                  begin
                    ftpIntegracao.ChangeDir('/webroot/integration/' + IntToStr(CodFilial));

                    ftpIntegracao.Put(ExtractFilePath(Application.ExeName) + '\Integração\Envio\' + IntToStr(CodFilial) + '\' + SearchRec.Name, SearchRec.Name, True);

                    DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Envio\' + IntToStr(CodFilial) + '\' + SearchRec.Name);
                  end
                  else
                    ErroEnvio := True;
                except on e: exception do
                  begin
                    ErroEnvio := True;

                    ConectaFTPIntegracao;

                    if fMain.pnlIntegracao.Visible then
                    begin
                      fMain.lbStatusAtualIntegracao.Caption := 'Erro de Envio de Arquivo (' + SearchRec.Name + ') - ' + e.Message;
                      Application.ProcessMessages;
                      Sleep(1000);
                    end;
                  end;
                end;
              end;
              
              i := FindNext( SearchRec );

              if fMain.pnlIntegracao.Visible then
                fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;

              Application.ProcessMessages;
            end;

            if ErroEnvio then
            begin
              DesconectaFTPIntegracao;
              Inc(Tentativas);
              GoTo Inicio;
            end;
          end;
        end;
      end;
    end;
  end;
end;

procedure TdmIntegracao.ProcessaArquivosFiliais;
  function RetornaIdMovIntegracao(IdMovOriginal: Integer; CodFilialOriginal: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;

      if CodFilialOriginal <> 0 then
        qAux.SQL.Add(' SELECT ISNULL(IDMOVDESTINO, 0) IDMOVDESTINO FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDMOVORIGEM = ' + IntToStr(IdMovOriginal) + ' AND CODFILIALORIGEM = ' + IntToStr(CodFilialOriginal))
      else
        qAux.SQL.Add(' SELECT ISNULL(IDMOVDESTINO, 0) IDMOVDESTINO FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDMOVORIGEM = ' + IntToStr(IdMovOriginal));

      qAux.Open;

      Result := qAux.FieldByName('IDMOVDESTINO').AsInteger
    end;
  end;

  function RetornaIdLanIntegracao(IdLanOriginal: Integer; CodFilialOriginal: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;

      if CodFilialOriginal <> 0 then
        qAux.SQL.Add(' SELECT ISNULL(IDLANDESTINO, 0) IDLANDESTINO FROM CRMINTEGRACAOFLAN WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDLANORIGEM = ' + IntToStr(IdLanOriginal) + ' AND CODFILIALORIGEM = ' + IntToStr(CodFilialOriginal))
      else
        qAux.SQL.Add(' SELECT ISNULL(IDLANDESTINO, 0) IDLANDESTINO FROM CRMINTEGRACAOFLAN WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDLANORIGEM = ' + IntToStr(IdLanOriginal));

      qAux.Open;

      Result := qAux.FieldByName('IDLANDESTINO').AsInteger
    end;
  end;

  function RetornaIdMovLanIntegracao(IdMovOriginal: Integer; IdLanOriginal: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;

      qAux.SQL.Add(' SELECT ISNULL(IDMOVDESTINO, 0) IDMOVDESTINO FROM CRMINTEGRACAOTMOVLAN ' +
                   ' WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDMOVORIGEM = ' + IntToStr(IdMovOriginal) + ' AND IDLANORIGEM = ' + IntToStr(IdLanOriginal));

      qAux.Open;

      Result := qAux.FieldByName('IDMOVDESTINO').AsInteger
    end;
  end;

  function RetornaIdPrdIntegracao(IdPrdOriginal: Integer; CodFilialOriginal: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT ISNULL(IDPRDDESTINO, 0) IDPRDDESTINO FROM CRMINTEGRACAOTPRODUTO WHERE CODCOLPRDORIGEM = ' + IntToStr(fMain.Empresa) + ' AND IDPRDORIGEM = ' + IntToStr(IdPrdOriginal));
      qAux.Open;

      Result := qAux.FieldByName('IDPRDDESTINO').AsInteger
    end;
  end;

  function RetornaIdPrdLocal(CodigoPrd: String; Coligada: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT ISNULL(IDPRD, 0) IDPRD FROM TPRODUTO WHERE CODCOLPRD = ' + IntToStr(Coligada) + ' AND CODIGOPRD = ' + QuotedStr(CodigoPrd));
      qAux.Open;

      Result := qAux.FieldByName('IDPRD').AsInteger
    end;
  end;

  function RetornaIdNatLocal(CodNat: String; Coligada: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT ISNULL(IDNAT, 0) IDNAT FROM DCFOP WHERE CODCOLIGADA = ' + IntToStr(Coligada) + ' AND CODNAT = ' + QuotedStr(CodNat));
      qAux.Open;

      Result := qAux.FieldByName('IDNAT').AsInteger
    end;
  end;

  function RetornaIdNatIntegracao(IdNatOriginal: Integer; CodFilialOriginal: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT ISNULL(IDNATDESTINO, 0) IDNATDESTINO FROM CRMINTEGRACAODCFOP WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ' AND IDNATORIGEM = ' + IntToStr(IdNatOriginal));
      qAux.Open;

      Result := qAux.FieldByName('IDNATDESTINO').AsInteger
    end;
  end;

  function RetornaIdMovCRMIntegracao(IdMovOriginal: Integer; CodFilialOriginal: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;

      if CodFilialOriginal <> 0 then
        qAux.SQL.Add(' SELECT ISNULL(IDMOVDESTINO, 0) IDMOVDESTINO FROM CRMINTEGRACAOFILIAL2 WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDMOVORIGEM = ' + IntToStr(IdMovOriginal) + ' AND CODFILIALORIGEM = ' + IntToStr(CodFilialOriginal))
      else
        qAux.SQL.Add(' SELECT ISNULL(IDMOVDESTINO, 0) IDMOVDESTINO FROM CRMINTEGRACAOFILIAL2 WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDMOVORIGEM = ' + IntToStr(IdMovOriginal));

      qAux.Open;

      Result := qAux.FieldByName('IDMOVDESTINO').AsInteger
    end;
  end;

  function RetornaIdMovCRMIntegracaoRelac(IdMovOriginal: Integer; CodFilialOriginal: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;

      if CodFilialOriginal <> 0 then
        qAux.SQL.Add(' SELECT ISNULL(IDMOVDESTINO, 0) IDMOVDESTINO FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDMOVORIGEM = ' + IntToStr(IdMovOriginal) + ' AND CODFILIALORIGEM = ' + IntToStr(CodFilialOriginal))
      else
        qAux.SQL.Add(' SELECT ISNULL(IDMOVDESTINO, 0) IDMOVDESTINO FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDMOVORIGEM = ' + IntToStr(IdMovOriginal));

      qAux.Open;

      Result := qAux.FieldByName('IDMOVDESTINO').AsInteger
    end;
  end;

  function RetornaIdMovCRMIntegracaoRelac2(IdMovOriginal: Integer; CodFilialOriginal: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;

      if CodFilialOriginal <> 0 then
        qAux.SQL.Add(' SELECT ISNULL(IDMOVORIGEM, 0) IDMOVORIGEM FROM CRMINTEGRACAOFILIAL2 WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDMOVDESTINO = ' + IntToStr(IdMovOriginal) + ' AND CODFILIALORIGEM = ' + IntToStr(CodFilialOriginal))
      else
        qAux.SQL.Add(' SELECT ISNULL(IDMOVORIGEM, 0) IDMOVORIGEM FROM CRMINTEGRACAOFILIAL2 WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDMOVDESTINO = ' + IntToStr(IdMovOriginal));

      qAux.Open;

      Result := qAux.FieldByName('IDMOVORIGEM').AsInteger
    end;
  end;

  function RetornaNSeqCRMIntegracao(IdMovOriginal: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT ISNULL(MAX(NSEQITMMOV), 0) + 1 NSEQITMMOV FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = ' + IntToStr(IdMovOriginal));
      qAux.Open;

      Result := qAux.FieldByName('NSEQITMMOV').AsInteger
    end;
  end;

  function RetornaIdVeiculoIntegracao(IdVeiculo: Integer; CodigoFilial: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT IDVEICULODESTINO FROM CRMINTEGRACAOVEICULO WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ' AND CODFILIALORIGEM = ' + IntToStr(CodigoFilial) + ' AND IDVEICULOORIGEM = ' + IntToStr(IdVeiculo));
      qAux.Open;

      Result := qAux.FieldByName('IDVEICULODESTINO').AsInteger
    end;
  end;

  procedure AtualizaIdPesagemCRMITMMovimento(IdNovo: Integer; IdAntigo: Integer; Filial: Integer);
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMITMMOVIMENTO SET IDPESAGEM = ' + IntToStr(IdNovo) + ' WHERE IDPESAGEM = ' + IntToStr(IdAntigo) + ' AND CODFILIAL = ' + IntToStr(Filial));
      qAux.ExecSQL;
    end;
  end;

  procedure IntegraArquivo(CaminhoArquivo: String; NomeArquivo: String; Filial: Integer);
  var IndiceCampo, IdMov, IdVeiculo, IdLan, IdPesagem, IdEvento, IdHistorico : Integer;
      CodNatIntegrado, CodCFOIntegrado, CodTRAIntegrado, CodProdutoIntegrado, IdVeiculoIntegrado, IdEventoIntegrado, IdHistoricoIntegrado, CodTransportadoraIntegrado, CodMotoristaIntegrado, CodTransportadora, CodMotorista, CodLancamentoIntegrado, IdPesagemIntegrado : String;
  begin
    if Pos('TMOV.', NomeArquivo) <> 0 then
    begin
      cdsTMOV.Close;
      qTMOV.SQL.Clear;
      qTMOV.SQL.Add(' SELECT A.* ' +
                    '   FROM TMOV A ' +
                    '  WHERE 1 = 2 ');
      cdsTMOV.Open;

      cdsTMOV.LoadFromFile(CaminhoArquivo);

      IdMovIntegrado := '';
      CodColigadaIntegrado := '';
      CodFilialIntegrado := '';

      while not cdsTMOV.Eof do
      begin
        if not MovimentoJaIntegrado(cdsTMOV.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTMOV.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTMOV2.Close;
          qTMOV2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTMOV2.ParamByName('IDMOV').Value := 0;
          cdsTMOV2.Open;

          cdsTMOV2.Insert;

          for IndiceCampo := 0 to Pred(cdsTMOV.Fields.Count) do
          begin
            cdsTMOV2.FieldByName(cdsTMOV2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTMOV.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := valorAutomatico('IDMOV', 'T');
              cdsTMOV2.FieldByName('IDMOV').Value := IdMov;
            end
            else if (cdsTMOV.Fields[IndiceCampo].FieldName = 'IDNAT') and (cdsTMOV.FieldByName('IDNAT').AsString <> '') then
              cdsTMOV2.FieldByName('IDNAT').Value := RetornaIdNatIntegracao(cdsTMOV.FieldByName('IDNAT').AsInteger, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)))
            else
              cdsTMOV2.FieldByName(cdsTMOV.Fields[IndiceCampo].FieldName).Value := cdsTMOV.FieldByName(cdsTMOV.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTMOV2.FieldByName('IDMOVLCTFLUXUS').Value := IdMov;
          cdsTMOV2.Post;
          cdsTMOV2.ApplyUpdates(-1);
        end
        else if StatusDiferente(cdsTMOV.FieldByName('STATUS').AsString, cdsTMOV.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTMOV.FieldByName('CODCOLIGADA').AsString) then
        begin
          qAux.Close;
          qAux.SQL.Clear;
          qAux.SQL.Add(' UPDATE TMOV SET STATUS = ' + QuotedStr(cdsTMOV.FieldByName('STATUS').AsString) +
                       '  WHERE IDMOV = ' + IntToStr(RetornaIdMovIntegracao(cdsTMOV.FieldByName('IDMOV').AsInteger, cdsTMOV.FieldByName('CODFILIAL').AsInteger)) +
                       '    AND CODCOLIGADA = ' + cdsTMOV.FieldByName('CODCOLIGADA').AsString);
          qAux.ExecSQL;

          qAux.Close;
          qAux.SQL.Clear;
          qAux.SQL.Add(' UPDATE FLAN SET STATUSLAN = 2 ' +
                       '  WHERE IDMOV = ' + IntToStr(RetornaIdMovIntegracao(cdsTMOV.FieldByName('IDMOV').AsInteger, cdsTMOV.FieldByName('CODFILIAL').AsInteger)) +
                       '    AND CODCOLIGADA = ' + cdsTMOV.FieldByName('CODCOLIGADA').AsString +
                       '    AND STATUSLAN IN (0, 4) ');
          qAux.ExecSQL;

          qAux.Close;
          qAux.SQL.Clear;
          qAux.SQL.Add(' UPDATE TNFEESTADUAL SET STATUS = ' + QuotedStr(cdsTMOV.FieldByName('STATUS').AsString) +
                       '  WHERE IDMOV = ' + IntToStr(RetornaIdMovIntegracao(cdsTMOV.FieldByName('IDMOV').AsInteger, cdsTMOV.FieldByName('CODFILIAL').AsInteger)) +
                       '    AND CODCOLIGADA = ' + cdsTMOV.FieldByName('CODCOLIGADA').AsString);
          qAux.ExecSQL;

          qAux.Close;
          qAux.SQL.Clear;
          qAux.SQL.Add(' UPDATE CRMINTEGRACAOFILIAL SET STATUSORIGEM = ' + QuotedStr(cdsTMOV.FieldByName('STATUS').AsString) + ', STATUSDESTINO = ' + QuotedStr(cdsTMOV.FieldByName('STATUS').AsString) +
                       '  WHERE IDMOVORIGEM = ' + IntToStr(cdsTMOV.FieldByName('IDMOV').AsInteger) +
                       '    AND CODCOLIGADAORIGEM = ' + cdsTMOV.FieldByName('CODCOLIGADA').AsString);
          qAux.ExecSQL;
        end
        else
          IdMov := RetornaIdMovIntegracao(cdsTMOV.FieldByName('IDMOV').AsInteger, Filial);

        if ExisteMovimento(IntToStr(IdMov), IntToStr(fMain.Empresa)) then
        begin
          try
            IdMovIntegrado := IdMovIntegrado + cdsTMOV.FieldByName('IDMOV').AsString + ',';
            CodFilialIntegrado := cdsTMOV.FieldByName('CODFILIAL').AsString;
            CodColigadaIntegrado := cdsTMOV.FieldByName('CODCOLIGADA').AsString;

            InsertMov('CRMINTEGRACAOFILIAL', 'CODCOLIGADAORIGEM;' +
                                             'IDMOVORIGEM;' +
                                             'CODFILIALORIGEM;' +
                                             'STATUSORIGEM;' +
                                             'CODCOLIGADADESTINO;' +
                                             'IDMOVDESTINO;' +
                                             'CODFILIALDESTINO;' +
                                             'STATUSDESTINO',
                                  VarArrayOf([cdsTMOV.FieldByName('CODCOLIGADA').Value,
                                              cdsTMOV.FieldByName('IDMOV').Value,
                                              Filial,
                                              cdsTMOV.FieldByName('STATUS').Value,
                                              fMain.Empresa,
                                              IdMov,
                                              dmIntegracao.qParametrosIntegracao.FieldByName('CODFILIALINTEGRACAO').Value,
                                              cdsTMOV2.FieldByName('STATUS').Value
                                              ]));
          except
          end;
        end
        else
        begin
        end;

        cdsTMOV.Next;
        Application.ProcessMessages;
      end;

      Delete(IdMovIntegrado, Length(IdMovIntegrado), 1);

//      if Trim(IdMovIntegrado) <> '' then
//        geraArquivoRetornoIntegracao(cdsTMOV.FieldByName('CODCOLIGADA').Value, Filial, IdMovIntegrado);

      cdsTMOV.Close;
      cdsTMOV2.Close;
    end
    else if Pos('FLAN.', NomeArquivo) <> 0 then
    begin
      cdsFLAN.Close;
      qFLAN.SQL.Clear;
      qFLAN.SQL.Add(' SELECT A.* ' +
                    '   FROM FLAN A ' +
                    '  WHERE 1 = 2 ');
      cdsFLAN.Open;

      cdsFLAN.LoadFromFile(CaminhoArquivo);

      IdLanIntegrado := '';

      while not cdsFLAN.Eof do
      begin
        if not LancamentoFLANJaIntegrado(cdsFLAN.FieldByName('IDLAN').AsString, IntToStr(Filial), cdsFLAN.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsFLAN2.Close;
          qFLAN2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qFLAN2.ParamByName('IDLAN').Value := 0;
          cdsFLAN2.Open;

          cdsFLAN2.Insert;

          for IndiceCampo := 0 to Pred(cdsFLAN.Fields.Count) do
          begin
            cdsFLAN2.FieldByName(cdsFLAN2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsFLAN.Fields[IndiceCampo].FieldName = 'IDLAN' then
            begin
              IdLan := valorAutomatico('IDLAN', 'F');
              cdsFLAN2.FieldByName('IDLAN').Value := IdLan;
            end
            else if cdsFLAN.Fields[IndiceCampo].FieldName = 'IDMOV' then
              cdsFLAN2.FieldByName('IDMOV').Value := RetornaIdMovIntegracao(cdsFLAN.FieldByName('IDMOV').AsInteger, Filial)
            else
              cdsFLAN2.FieldByName(cdsFLAN.Fields[IndiceCampo].FieldName).Value := cdsFLAN.FieldByName(cdsFLAN.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsFLAN2.Post;
          cdsFLAN2.ApplyUpdates(-1);
        end
        else
          IdLan := RetornaIdLanIntegracao(cdsFLAN.FieldByName('IDLAN').AsInteger, Filial);

        if ExisteLancamento(IntToStr(IdLan), IntToStr(fMain.Empresa)) then
        begin
          try
            IdLanIntegrado := IdLanIntegrado + cdsFLAN.FieldByName('IDLAN').AsString + ',';
            CodFilialIntegrado := cdsFLAN.FieldByName('CODFILIAL').AsString;
            CodColigadaIntegrado := cdsFLAN.FieldByName('CODCOLIGADA').AsString;

            InsertMov('CRMINTEGRACAOFLAN', 'CODCOLIGADAORIGEM;' +
                                           'IDLANORIGEM;' +
                                           'CODFILIALORIGEM;' +
                                           'CODCOLIGADADESTINO;' +
                                           'IDLANDESTINO;' +
                                           'CODFILIALDESTINO',
                                VarArrayOf([cdsFLAN.FieldByName('CODCOLIGADA').Value,
                                            cdsFLAN.FieldByName('IDLAN').Value,
                                            Filial,
                                            fMain.Empresa,
                                            IdLan,
                                            dmIntegracao.qParametrosIntegracao.FieldByName('CODFILIALINTEGRACAO').Value
                                            ]));
          except
          end;
        end
        else
        begin
        end;

        cdsFLAN.Next;
        Application.ProcessMessages;
      end;

      Delete(IdLanIntegrado, Length(IdLanIntegrado), 1);

      if Trim(IdLanIntegrado) <> '' then
        geraArquivoRetornoIntegracaoLancamentoFlan(cdsFLAN.FieldByName('CODCOLIGADA').Value, Filial, IdLanIntegrado);

      cdsFLAN.Close;
      cdsFLAN2.Close;
    end
    else if Pos('FLANCOMPL.', NomeArquivo) <> 0 then
    begin
      cdsFLANCOMPL.Close;
      qFLANCOMPL.SQL.Clear;
      qFLANCOMPL.SQL.Add(' SELECT A.* ' +
                         '   FROM FLAN A ' +
                         '  WHERE 1 = 2 ');
      cdsFLANCOMPL.Open;

      cdsFLANCOMPL.LoadFromFile(CaminhoArquivo);

      while not cdsFLANCOMPL.Eof do
      begin
//        if not LancamentoFLANJaIntegrado(cdsFLAN.FieldByName('IDLAN').AsString, IntToStr(Filial), cdsFLAN.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsFLANCOMPL2.Close;
          qFLANCOMPL2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qFLANCOMPL2.ParamByName('IDLAN').Value := 0;
          cdsFLANCOMPL2.Open;

          cdsFLANCOMPL2.Insert;

          for IndiceCampo := 0 to Pred(cdsFLANCOMPL.Fields.Count) do
          begin
            cdsFLANCOMPL2.FieldByName(cdsFLANCOMPL2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsFLANCOMPL.Fields[IndiceCampo].FieldName = 'IDLAN' then
              cdsFLANCOMPL2.FieldByName('IDLAN').Value := RetornaIdLanIntegracao(cdsFLANCOMPL.FieldByName('IDLAN').AsInteger, Filial)
            else
              cdsFLANCOMPL2.FieldByName(cdsFLANCOMPL.Fields[IndiceCampo].FieldName).Value := cdsFLANCOMPL.FieldByName(cdsFLANCOMPL.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsFLANCOMPL2.Post;
          cdsFLANCOMPL2.ApplyUpdates(-1);
        end;

        cdsFLANCOMPL.Next;
        Application.ProcessMessages;
      end;

      cdsFLANCOMPL.Close;
      cdsFLANCOMPL2.Close;
    end
    else if Pos('TMOVLAN.', NomeArquivo) <> 0 then
    begin
      cdsTMOVLAN.Close;
      qTMOVLAN.SQL.Clear;
      qTMOVLAN.SQL.Add(' SELECT A.* ' +
                       '   FROM TMOVLAN A ' +
                       '  WHERE 1 = 2 ');
      cdsTMOVLAN.Open;

      cdsTMOVLAN.LoadFromFile(CaminhoArquivo);

      IdMovLanIntegrado := '';

      while not cdsTMOVLAN.Eof do
      begin
        if not LancamentoTMOVLANJaIntegrado(cdsTMOVLAN.FieldByName('IDMOV').AsString, cdsTMOVLAN.FieldByName('IDLAN').AsString, cdsTMOVLAN.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTMOVLAN2.Close;
          qTMOVLAN2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTMOVLAN2.ParamByName('IDMOV').Value := 0;
          qTMOVLAN2.ParamByName('IDLAN').Value := 0;
          cdsTMOVLAN2.Open;

          cdsTMOVLAN2.Insert;

          for IndiceCampo := 0 to Pred(cdsTMOVLAN.Fields.Count) do
          begin
            cdsTMOVLAN2.FieldByName(cdsTMOVLAN2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTMOVLAN.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              idMov := RetornaIdMovIntegracao(cdsTMOVLAN.FieldByName('IDMOV').AsInteger, Filial);
              cdsTMOVLAN2.FieldByName('IDMOV').Value := IdMov;
            end
            else if cdsTMOVLAN.Fields[IndiceCampo].FieldName = 'IDLAN' then
            begin
              IdLan := RetornaIdLanIntegracao(cdsTMOVLAN.FieldByName('IDLAN').AsInteger, Filial);
              cdsTMOVLAN2.FieldByName('IDLAN').Value := IdLan;
            end
            else
              cdsTMOVLAN2.FieldByName(cdsTMOVLAN.Fields[IndiceCampo].FieldName).Value := cdsTMOVLAN.FieldByName(cdsTMOVLAN.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTMOVLAN2.Post;
          cdsTMOVLAN2.ApplyUpdates(-1);
        end
        else
          IdMovLanIntegrado := IntToStr(RetornaIdMovLanIntegracao(cdsTMOVLAN.FieldByName('IDMOV').AsInteger, cdsTMOVLAN.FieldByName('IDLAN').AsInteger));

        if ExisteRegistroTMOVLAN(IntToStr(IdMov), IntToStr(IdLan), IntToStr(fMain.Empresa)) then
        begin
          try
            IdMovLanIntegrado := IdMovLanIntegrado + cdsTMOVLAN.FieldByName('IDMOV').AsString + ',';

            InsertMov('CRMINTEGRACAOTMOVLAN', 'CODCOLIGADAORIGEM;' +
                                              'CODFILIALORIGEM;' +
                                              'IDMOVORIGEM;' +
                                              'IDLANORIGEM;' +
                                              'CODCOLIGADADESTINO;' +
                                              'CODFILIALDESTINO;' +
                                              'IDMOVDESTINO;' +
                                              'IDLANDESTINO',
                                   VarArrayOf([cdsTMOVLAN.FieldByName('CODCOLIGADA').Value,
                                               0,
                                               cdsTMOVLAN.FieldByName('IDMOV').Value,
                                               cdsTMOVLAN.FieldByName('IDLAN').Value,
                                               fMain.Empresa,
                                               Filial,
                                               IdMov,
                                               IdLan
                                               ]));
          except
          end;
        end
        else
        begin
        end;

        cdsTMOVLAN.Next;
        Application.ProcessMessages;
      end;

      Delete(IdMovLanIntegrado, Length(IdMovLanIntegrado), 1);

      if Trim(IdMovLanIntegrado) <> '' then
        geraArquivoRetornoIntegracaoLancamentoTMOVLAN(cdsTMOVLAN.FieldByName('CODCOLIGADA').Value, Filial, IdMovLanIntegrado);

      cdsTMOVLAN.Close;
      cdsTMOVLAN2.Close;
    end
    else if Pos('TMOVCOMPL.', NomeArquivo) <> 0 then
    begin
      cdsTMOVCOMPL.Close;
      qTMOVCOMPL.SQL.Clear;
      qTMOVCOMPL.SQL.Add(' SELECT A.* ' +
                         '   FROM TMOVCOMPL A ' +
                         '  WHERE 1 = 2 ');
      cdsTMOVCOMPL.Open;

      cdsTMOVCOMPL.LoadFromFile(CaminhoArquivo);

      while not cdsTMOVCOMPL.Eof do
      begin
//        if not MovimentoJaIntegrado(cdsTMOVCOMPL.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTMOVCOMPL.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTMOVCOMPL2.Close;
          qTMOVCOMPL2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTMOVCOMPL2.ParamByName('IDMOV').Value := 0;
          cdsTMOVCOMPL2.Open;

          cdsTMOVCOMPL2.Insert;

          for IndiceCampo := 0 to Pred(cdsTMOVCOMPL.Fields.Count) do
          begin
            cdsTMOVCOMPL2.FieldByName(cdsTMOVCOMPL2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTMOVCOMPL.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTMOVCOMPL.FieldByName('IDMOV').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTMOVCOMPL2.FieldByName('IDMOV').Value := IdMov;
            end
            else
              cdsTMOVCOMPL2.FieldByName(cdsTMOVCOMPL.Fields[IndiceCampo].FieldName).Value := cdsTMOVCOMPL.FieldByName(cdsTMOVCOMPL.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTMOVCOMPL2.Post;
          cdsTMOVCOMPL2.ApplyUpdates(-1);
        end;

        cdsTMOVCOMPL.Next;
        Application.ProcessMessages;
      end;

      cdsTMOVCOMPL.Close;
      cdsTMOVCOMPL2.Close;
    end
    else if Pos('TMOVHISTORICO.', NomeArquivo) <> 0 then
    begin
      cdsTMOVHISTORICO.Close;
      qTMOVHISTORICO.SQL.Clear;
      qTMOVHISTORICO.SQL.Add(' SELECT A.* ' +
                             '   FROM TMOVHISTORICO A ' +
                             '  WHERE 1 = 2 ');
      cdsTMOVHISTORICO.Open;

      cdsTMOVHISTORICO.LoadFromFile(CaminhoArquivo);

      while not cdsTMOVHISTORICO.Eof do
      begin
//        if not MovimentoJaIntegrado(cdsTMOVCOMPL.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTMOVCOMPL.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTMOVHISTORICO2.Close;
          qTMOVHISTORICO2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTMOVHISTORICO2.ParamByName('IDMOV').Value := 0;
          cdsTMOVHISTORICO2.Open;

          cdsTMOVHISTORICO2.Insert;

          for IndiceCampo := 0 to Pred(cdsTMOVHISTORICO.Fields.Count) do
          begin
            cdsTMOVHISTORICO2.FieldByName(cdsTMOVHISTORICO2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTMOVHISTORICO.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTMOVHISTORICO.FieldByName('IDMOV').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTMOVHISTORICO2.FieldByName('IDMOV').Value := IdMov;
            end
            else
              cdsTMOVHISTORICO2.FieldByName(cdsTMOVHISTORICO.Fields[IndiceCampo].FieldName).Value := cdsTMOVHISTORICO.FieldByName(cdsTMOVHISTORICO.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTMOVHISTORICO2.Post;
          cdsTMOVHISTORICO2.ApplyUpdates(-1);
        end;

        cdsTMOVHISTORICO.Next;
        Application.ProcessMessages;
      end;

      cdsTMOVHISTORICO.Close;
      cdsTMOVHISTORICO2.Close;
    end
    else if Pos('TMOVFISCAL.', NomeArquivo) <> 0 then
    begin
      cdsTMOVFISCAL.Close;
      qTMOVFISCAL.SQL.Clear;
      qTMOVFISCAL.SQL.Add(' SELECT A.* ' +
                          '   FROM TMOVFISCAL A ' +
                          '  WHERE 1 = 2 ');
      cdsTMOVFISCAL.Open;

      cdsTMOVFISCAL.LoadFromFile(CaminhoArquivo);

      while not cdsTMOVFISCAL.Eof do
      begin
//        if not MovimentoJaIntegrado(cdsTMOVFISCAL.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTMOVFISCAL.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTMOVFISCAL2.Close;
          qTMOVFISCAL2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTMOVFISCAL2.ParamByName('IDMOV').Value := 0;
          cdsTMOVFISCAL2.Open;

          cdsTMOVFISCAL2.Insert;

          for IndiceCampo := 0 to Pred(cdsTMOVFISCAL.Fields.Count) do
          begin
            cdsTMOVFISCAL2.FieldByName(cdsTMOVFISCAL2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTMOVFISCAL.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTMOVFISCAL.FieldByName('IDMOV').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTMOVFISCAL2.FieldByName('IDMOV').Value := IdMov;
            end
            else
              cdsTMOVFISCAL2.FieldByName(cdsTMOVFISCAL.Fields[IndiceCampo].FieldName).Value := cdsTMOVFISCAL.FieldByName(cdsTMOVFISCAL.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTMOVFISCAL2.Post;
          cdsTMOVFISCAL2.ApplyUpdates(-1);
        end;

        cdsTMOVFISCAL.Next;
        Application.ProcessMessages;
      end;

      cdsTMOVFISCAL.Close;
      cdsTMOVFISCAL2.Close;
    end
    else if Pos('TTRBMOV.', NomeArquivo) <> 0 then
    begin
      cdsTTRBMOV.Close;
      qTTRBMOV.SQL.Clear;
      qTTRBMOV.SQL.Add(' SELECT A.* ' +
                       '   FROM TTRBMOV A ' +
                       '  WHERE 1 = 2 ');
      cdsTTRBMOV.Open;

      cdsTTRBMOV.LoadFromFile(CaminhoArquivo);

      while not cdsTTRBMOV.Eof do
      begin
//        if not MovimentoJaIntegrado(cdsTTRBMOV.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTTRBMOV.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTTRBMOV2.Close;
          qTTRBMOV2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTTRBMOV2.ParamByName('IDMOV').Value := 0;
          cdsTTRBMOV2.Open;

          cdsTTRBMOV2.Insert;

          for IndiceCampo := 0 to Pred(cdsTTRBMOV.Fields.Count) do
          begin
            cdsTTRBMOV2.FieldByName(cdsTTRBMOV2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTTRBMOV.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTTRBMOV.FieldByName('IDMOV').AsInteger, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTTRBMOV2.FieldByName('IDMOV').Value := IdMov;
            end
            else
              cdsTTRBMOV2.FieldByName(cdsTTRBMOV.Fields[IndiceCampo].FieldName).Value := cdsTTRBMOV.FieldByName(cdsTTRBMOV.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTTRBMOV2.Post;
          cdsTTRBMOV2.ApplyUpdates(-1);
        end;

        cdsTTRBMOV.Next;
        Application.ProcessMessages;
      end;

      cdsTTRBMOV.Close;
      cdsTTRBMOV2.Close;
    end
    else if Pos('TITMMOV.', NomeArquivo) <> 0 then
    begin
      cdsTITMMOV.Close;
      qTITMMOV.SQL.Clear;
      qTITMMOV.SQL.Add(' SELECT A.* ' +
                       '   FROM TITMMOV A ' +
                       '  WHERE 1 = 2 ');
      cdsTITMMOV.Open;

      cdsTITMMOV.LoadFromFile(CaminhoArquivo);

      while not cdsTITMMOV.Eof do
      begin
//        if not MovimentoJaIntegrado(cdsTITMMOV.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTITMMOV.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTITMMOV2.Close;
          qTITMMOV2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTITMMOV2.ParamByName('IDMOV').Value := 0;
          cdsTITMMOV2.Open;

          cdsTITMMOV2.Insert;

          for IndiceCampo := 0 to Pred(cdsTITMMOV.Fields.Count) do
          begin
            cdsTITMMOV2.FieldByName(cdsTITMMOV2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTITMMOV.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTITMMOV.FieldByName('IDMOV').AsInteger, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTITMMOV2.FieldByName('IDMOV').Value := IdMov;
            end
            else if (cdsTITMMOV.Fields[IndiceCampo].FieldName = 'IDNAT') and (cdsTITMMOV.FieldByName('IDNAT').AsString <> '') then
              cdsTITMMOV2.FieldByName('IDNAT').Value := RetornaIdNatIntegracao(cdsTITMMOV.FieldByName('IDNAT').AsInteger, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)))
            else if (cdsTITMMOV.Fields[IndiceCampo].FieldName = 'IDPRD') and (cdsTITMMOV.FieldByName('IDPRD').AsString <> '') then
              cdsTITMMOV2.FieldByName('IDPRD').Value := RetornaIdPrdIntegracao(cdsTITMMOV.FieldByName('IDPRD').AsInteger, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)))
            else
              cdsTITMMOV2.FieldByName(cdsTITMMOV.Fields[IndiceCampo].FieldName).Value := cdsTITMMOV.FieldByName(cdsTITMMOV.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTITMMOV2.Post;
          cdsTITMMOV2.ApplyUpdates(-1);
        end;

        cdsTITMMOV.Next;
        Application.ProcessMessages;
      end;

      cdsTITMMOV.Close;
      cdsTITMMOV2.Close;
    end
    else if Pos('TITMMOVCOMPL.', NomeArquivo) <> 0 then
    begin
      cdsTITMMOVCOMPL.Close;
      qTITMMOVCOMPL.SQL.Clear;
      qTITMMOVCOMPL.SQL.Add(' SELECT A.* ' +
                            '   FROM TITMMOVCOMPL A ' +
                            '  WHERE 1 = 2 ');
      cdsTITMMOVCOMPL.Open;

      cdsTITMMOVCOMPL.LoadFromFile(CaminhoArquivo);

      while not cdsTITMMOVCOMPL.Eof do
      begin
//        if not MovimentoJaIntegrado(cdsTITMMOVCOMPL.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTITMMOVCOMPL.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTITMMOVCOMPL2.Close;
          qTITMMOVCOMPL2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTITMMOVCOMPL2.ParamByName('IDMOV').Value := 0;
          cdsTITMMOVCOMPL2.Open;

          cdsTITMMOVCOMPL2.Insert;

          for IndiceCampo := 0 to Pred(cdsTITMMOVCOMPL.Fields.Count) do
          begin
            cdsTITMMOVCOMPL2.FieldByName(cdsTITMMOVCOMPL2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTITMMOVCOMPL.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTITMMOVCOMPL.FieldByName('IDMOV').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTITMMOVCOMPL2.FieldByName('IDMOV').Value := IdMov;
            end
            else
              cdsTITMMOVCOMPL2.FieldByName(cdsTITMMOVCOMPL.Fields[IndiceCampo].FieldName).Value := cdsTITMMOVCOMPL.FieldByName(cdsTITMMOVCOMPL.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTITMMOVCOMPL2.Post;
          cdsTITMMOVCOMPL2.ApplyUpdates(-1);
        end;

        cdsTITMMOVCOMPL.Next;
        Application.ProcessMessages;
      end;

      cdsTITMMOVCOMPL.Close;
      cdsTITMMOVCOMPL2.Close;
    end
    else if Pos('TITMMOVHISTORICO.', NomeArquivo) <> 0 then
    begin
      cdsTITMMOVHISTORICO.Close;
      qTITMMOVHISTORICO.SQL.Clear;
      qTITMMOVHISTORICO.SQL.Add(' SELECT A.* ' +
                                '   FROM TITMMOVHISTORICO A ' +
                                '  WHERE 1 = 2 ');
      cdsTITMMOVHISTORICO.Open;

      cdsTITMMOVHISTORICO.LoadFromFile(CaminhoArquivo);

      while not cdsTITMMOVHISTORICO.Eof do
      begin
//        if not MovimentoJaIntegrado(cdsTITMMOVHISTORICO.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTITMMOVHISTORICO.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTITMMOVHISTORICO2.Close;
          qTITMMOVHISTORICO2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTITMMOVHISTORICO2.ParamByName('IDMOV').Value := 0;
          cdsTITMMOVHISTORICO2.Open;

          cdsTITMMOVHISTORICO2.Insert;

          for IndiceCampo := 0 to Pred(cdsTITMMOVHISTORICO.Fields.Count) do
          begin
            cdsTITMMOVHISTORICO2.FieldByName(cdsTITMMOVHISTORICO2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTITMMOVHISTORICO.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTITMMOVHISTORICO.FieldByName('IDMOV').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTITMMOVHISTORICO2.FieldByName('IDMOV').Value := IdMov;
            end
            else
              cdsTITMMOVHISTORICO2.FieldByName(cdsTITMMOVHISTORICO.Fields[IndiceCampo].FieldName).Value := cdsTITMMOVHISTORICO.FieldByName(cdsTITMMOVHISTORICO.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTITMMOVHISTORICO2.Post;
          cdsTITMMOVHISTORICO2.ApplyUpdates(-1);
        end;

        cdsTITMMOVHISTORICO.Next;
        Application.ProcessMessages;
      end;

      cdsTITMMOVHISTORICO.Close;
      cdsTITMMOVHISTORICO2.Close;
    end
    else if Pos('TITMMOVFISCAL.', NomeArquivo) <> 0 then
    begin
      cdsTITMMOVFISCAL.Close;
      qTITMMOVFISCAL.SQL.Clear;
      qTITMMOVFISCAL.SQL.Add(' SELECT A.* ' +
                             '   FROM TITMMOVFISCAL A ' +
                             '  WHERE 1 = 2 ');
      cdsTITMMOVFISCAL.Open;

      cdsTITMMOVFISCAL.LoadFromFile(CaminhoArquivo);

      while not cdsTITMMOVFISCAL.Eof do
      begin
//        if not MovimentoJaIntegrado(cdsTITMMOVFISCAL.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTITMMOVFISCAL.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTITMMOVFISCAL2.Close;
          qTITMMOVFISCAL2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTITMMOVFISCAL2.ParamByName('IDMOV').Value := 0;
          cdsTITMMOVFISCAL2.Open;

          cdsTITMMOVFISCAL2.Insert;

          for IndiceCampo := 0 to Pred(cdsTITMMOVFISCAL.Fields.Count) do
          begin
            cdsTITMMOVFISCAL2.FieldByName(cdsTITMMOVFISCAL2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTITMMOVFISCAL.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTITMMOVFISCAL.FieldByName('IDMOV').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTITMMOVFISCAL2.FieldByName('IDMOV').Value := IdMov;
            end
            else
              cdsTITMMOVFISCAL2.FieldByName(cdsTITMMOVFISCAL.Fields[IndiceCampo].FieldName).Value := cdsTITMMOVFISCAL.FieldByName(cdsTITMMOVFISCAL.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTITMMOVFISCAL2.Post;
          cdsTITMMOVFISCAL2.ApplyUpdates(-1);
        end;

        cdsTITMMOVFISCAL.Next;
        Application.ProcessMessages;
      end;

      cdsTITMMOVFISCAL.Close;
      cdsTITMMOVFISCAL2.Close;
    end
    else if Pos('TITMMOVRATCCU.', NomeArquivo) <> 0 then
    begin
      cdsTITMMOVRATCCU.Close;
      qTITMMOVRATCCU.SQL.Clear;
      qTITMMOVRATCCU.SQL.Add(' SELECT A.* ' +
                             '   FROM TITMMOVRATCCU A ' +
                             '  WHERE 1 = 2 ');
      cdsTITMMOVRATCCU.Open;

      cdsTITMMOVRATCCU.LoadFromFile(CaminhoArquivo);

      while not cdsTITMMOVRATCCU.Eof do
      begin
//        if not MovimentoJaIntegrado(cdsTITMMOVRATCCU.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTITMMOVRATCCU.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTITMMOVRATCCU2.Close;
          qTITMMOVRATCCU2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTITMMOVRATCCU2.ParamByName('IDMOV').Value := 0;
          cdsTITMMOVRATCCU2.Open;

          cdsTITMMOVRATCCU2.Insert;

          for IndiceCampo := 0 to Pred(cdsTITMMOVRATCCU.Fields.Count) do
          begin
            cdsTITMMOVRATCCU2.FieldByName(cdsTITMMOVRATCCU2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTITMMOVRATCCU.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTITMMOVRATCCU.FieldByName('IDMOV').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTITMMOVRATCCU2.FieldByName('IDMOV').Value := IdMov;
            end
            else
              cdsTITMMOVRATCCU2.FieldByName(cdsTITMMOVRATCCU.Fields[IndiceCampo].FieldName).Value := cdsTITMMOVRATCCU.FieldByName(cdsTITMMOVRATCCU.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTITMMOVRATCCU2.Post;
          cdsTITMMOVRATCCU2.ApplyUpdates(-1);
        end;

        cdsTITMMOVRATCCU.Next;
        Application.ProcessMessages;
      end;

      cdsTITMMOVRATCCU.Close;
      cdsTITMMOVRATCCU2.Close;
    end
    else if Pos('TNFEESTADUAL.', NomeArquivo) <> 0 then
    begin
      cdsTNFEESTADUAL.Close;
      qTNFEESTADUAL.SQL.Clear;
      qTNFEESTADUAL.SQL.Add(' SELECT A.* ' +
                            '   FROM TNFEESTADUAL A ' +
                            '  WHERE 1 = 2 ');
      cdsTNFEESTADUAL.Open;

      cdsTNFEESTADUAL.LoadFromFile(CaminhoArquivo);

      while not cdsTNFEESTADUAL.Eof do
      begin
//        if not MovimentoJaIntegrado(cdsTNFEESTADUAL.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTNFEESTADUAL.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTNFEESTADUAL2.Close;
          qTNFEESTADUAL2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTNFEESTADUAL2.ParamByName('IDMOV').Value := 0;
          cdsTNFEESTADUAL2.Open;

          cdsTNFEESTADUAL2.Insert;

          for IndiceCampo := 0 to Pred(cdsTNFEESTADUAL.Fields.Count) do
          begin
            cdsTNFEESTADUAL2.FieldByName(cdsTNFEESTADUAL2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTNFEESTADUAL.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTNFEESTADUAL.FieldByName('IDMOV').AsInteger, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTNFEESTADUAL2.FieldByName('IDMOV').Value := IdMov;
            end
            else
              cdsTNFEESTADUAL2.FieldByName(cdsTNFEESTADUAL.Fields[IndiceCampo].FieldName).Value := cdsTNFEESTADUAL.FieldByName(cdsTNFEESTADUAL.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTNFEESTADUAL2.Post;
          cdsTNFEESTADUAL2.ApplyUpdates(-1);
        end;

        cdsTNFEESTADUAL.Next;
        Application.ProcessMessages;
      end;

      cdsTNFEESTADUAL.Close;
      cdsTNFEESTADUAL2.Close;
    end
    else if Pos('TNFEESTADUALEVENT.', NomeArquivo) <> 0 then
    begin
      cdsTNFEESTADUALEVENT.Close;
      qTNFEESTADUALEVENT.SQL.Clear;
      qTNFEESTADUALEVENT.SQL.Add(' SELECT A.* ' +
                                 '   FROM TNFEESTADUALEVENT A ' +
                                 '  WHERE 1 = 2 ');
      cdsTNFEESTADUALEVENT.Open;

      cdsTNFEESTADUALEVENT.LoadFromFile(CaminhoArquivo);

      IdEventoIntegrado := '';

      while not cdsTNFEESTADUALEVENT.Eof do
      begin
        if not EventoJaIntegrado(cdsTNFEESTADUALEVENT.FieldByName('IDEVENTO').AsString, IntToStr(Filial), cdsTNFEESTADUALEVENT.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTNFEESTADUALEVENT2.Close;
          qTNFEESTADUALEVENT2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTNFEESTADUALEVENT2.ParamByName('IDMOV').Value := 0;
          cdsTNFEESTADUALEVENT2.Open;

          cdsTNFEESTADUALEVENT2.Insert;

          for IndiceCampo := 0 to Pred(cdsTNFEESTADUALEVENT.Fields.Count) do
          begin
            cdsTNFEESTADUALEVENT2.FieldByName(cdsTNFEESTADUALEVENT2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTNFEESTADUALEVENT.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTNFEESTADUALEVENT.FieldByName('IDMOV').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTNFEESTADUALEVENT2.FieldByName('IDMOV').Value := IdMov;
            end
            else if cdsTNFEESTADUALEVENT.Fields[IndiceCampo].FieldName = 'IDEVENTO' then
            begin
              IdEvento := valorAutomatico('IDEVENTO', 'D');

              cdsTNFEESTADUALEVENT2.FieldByName(cdsTNFEESTADUALEVENT.Fields[IndiceCampo].FieldName).Value := IdEvento;
            end
            else
              cdsTNFEESTADUALEVENT2.FieldByName(cdsTNFEESTADUALEVENT.Fields[IndiceCampo].FieldName).Value := cdsTNFEESTADUALEVENT.FieldByName(cdsTNFEESTADUALEVENT.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTNFEESTADUALEVENT2.Post;
          cdsTNFEESTADUALEVENT2.ApplyUpdates(-1);
        end
        else
          IdEvento := cdsTNFEESTADUALEVENT.FieldByName('IDEVENTO').AsInteger;

        if ExisteEvento(IntToStr(IdEvento), IntToStr(fMain.Empresa), IntToStr(Filial)) then
        begin
          try
            IdEventoIntegrado := IdEventoIntegrado + cdsTNFEESTADUALEVENT.FieldByName('IDEVENTO').AsString + ',';

            InsertMov('CRMINTEGRACAOEVENTO', 'CODCOLIGADAORIGEM;' +
                                             'CODFILIALORIGEM;' +
                                             'IDEVENTOORIGEM;' +
                                             'CODCOLIGADADESTINO;' +
                                             'CODFILIALDESTINO;' +
                                             'IDEVENTODESTINO',
                                  VarArrayOf([cdsTNFEESTADUALEVENT.FieldByName('CODCOLIGADA').Value,
                                              Filial,
                                              cdsTNFEESTADUALEVENT.FieldByName('IDEVENTO').Value,
                                              fMain.Empresa,
                                              dmIntegracao.qParametrosIntegracao.FieldByName('CODFILIALINTEGRACAO').Value,
                                              IdEvento
                                              ]));
          except
          end;
        end;

        cdsTNFEESTADUALEVENT.Next;
        Application.ProcessMessages;
      end;

      Delete(IdEventoIntegrado, Length(IdEventoIntegrado), 1);

      if Trim(IdEventoIntegrado) <> '' then
        geraArquivoRetornoIntegracaoEvento(cdsTNFEESTADUALEVENT.FieldByName('CODCOLIGADA').Value, Filial, IdEventoIntegrado);

      cdsTNFEESTADUALEVENT.Close;
      cdsTNFEESTADUALEVENT2.Close;
    end
    else if Pos('TNFEESTADUALEVENTHIST.', NomeArquivo) <> 0 then
    begin
      cdsTNFEESTADUALEVENTHIST.Close;
      qTNFEESTADUALEVENTHIST.SQL.Clear;
      qTNFEESTADUALEVENTHIST.SQL.Add(' SELECT A.* ' +
                                     '   FROM TNFEESTADUALEVENTHIST A ' +
                                     '  WHERE 1 = 2 ');
      cdsTNFEESTADUALEVENTHIST.Open;

      cdsTNFEESTADUALEVENTHIST.LoadFromFile(CaminhoArquivo);

      while not cdsTNFEESTADUALEVENTHIST.Eof do
      begin
//        if not HistoricoJaIntegrado(cdsTNFEESTADUALEVENTHIST.FieldByName('CODCOLIGADA').AsString,
//                                    cdsTNFEESTADUALEVENTHIST.FieldByName('IDEVENTO').AsString, IntToStr(Filial),
//                                    cdsTNFEESTADUALEVENTHIST.FieldByName('IDEVENTHIST').AsString) then
        begin
          cdsTNFEESTADUALEVENTHIST2.Close;
          qTNFEESTADUALEVENTHIST2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTNFEESTADUALEVENTHIST2.ParamByName('IDEVENTO').Value := 0;
          qTNFEESTADUALEVENTHIST2.ParamByName('IDEVENTHIST').Value := 0;
          cdsTNFEESTADUALEVENTHIST2.Open;

          cdsTNFEESTADUALEVENTHIST2.Insert;

          for IndiceCampo := 0 to Pred(cdsTNFEESTADUALEVENTHIST.Fields.Count) do
          begin
            cdsTNFEESTADUALEVENTHIST2.FieldByName(cdsTNFEESTADUALEVENTHIST2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTNFEESTADUALEVENTHIST.Fields[IndiceCampo].FieldName = 'IDEVENTO' then
              cdsTNFEESTADUALEVENTHIST2.FieldByName(cdsTNFEESTADUALEVENTHIST.Fields[IndiceCampo].FieldName).Value := RetornaIdEvento(cdsTNFEESTADUALEVENTHIST.FieldByName('IDEVENTO').AsInteger, cdsTNFEESTADUALEVENTHIST.FieldByName('CODCOLIGADA').AsInteger, Filial)
            else if cdsTNFEESTADUALEVENTHIST.Fields[IndiceCampo].FieldName = 'IDEVENTHIST' then
              cdsTNFEESTADUALEVENTHIST2.FieldByName(cdsTNFEESTADUALEVENTHIST.Fields[IndiceCampo].FieldName).Value := valorAutomatico('IDEVENTHIST', 'D')
            else
              cdsTNFEESTADUALEVENTHIST2.FieldByName(cdsTNFEESTADUALEVENTHIST.Fields[IndiceCampo].FieldName).Value := cdsTNFEESTADUALEVENTHIST.FieldByName(cdsTNFEESTADUALEVENTHIST.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTNFEESTADUALEVENTHIST2.Post;
          cdsTNFEESTADUALEVENTHIST2.ApplyUpdates(-1);
        end;

        cdsTNFEESTADUALEVENTHIST.Next;
        Application.ProcessMessages;
      end;

      cdsTNFEESTADUALEVENTHIST.Close;
      cdsTNFEESTADUALEVENTHIST2.Close;
    end
    else if Pos('TNFEESTADUALHIST.', NomeArquivo) <> 0 then
    begin
      cdsTNFEESTADUALHIST.Close;
      qTNFEESTADUALHIST.SQL.Clear;
      qTNFEESTADUALHIST.SQL.Add(' SELECT A.* ' +
                                '   FROM TNFEESTADUALHIST A ' +
                                '  WHERE 1 = 2 ');
      cdsTNFEESTADUALHIST.Open;

      cdsTNFEESTADUALHIST.LoadFromFile(CaminhoArquivo);

      while not cdsTNFEESTADUALHIST.Eof do
      begin
//        if not MovimentoJaIntegrado(cdsTNFEESTADUALHIST.FieldByName('IDMOV').AsString, IntToStr(Filial), cdsTNFEESTADUALHIST.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTNFEESTADUALHIST2.Close;
          qTNFEESTADUALHIST2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTNFEESTADUALHIST2.ParamByName('IDMOV').Value := 0;
          cdsTNFEESTADUALHIST2.Open;

          cdsTNFEESTADUALHIST2.Insert;

          for IndiceCampo := 0 to Pred(cdsTNFEESTADUALHIST.Fields.Count) do
          begin
            cdsTNFEESTADUALHIST2.FieldByName(cdsTNFEESTADUALHIST2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTNFEESTADUALHIST.Fields[IndiceCampo].FieldName = 'IDMOV' then
            begin
              IdMov := RetornaIdMovIntegracao(cdsTNFEESTADUALHIST.FieldByName('IDMOV').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

              cdsTNFEESTADUALHIST2.FieldByName('IDMOV').Value := IdMov;
            end
            else if cdsTNFEESTADUALHIST.Fields[IndiceCampo].FieldName = 'IDHISTORICO' then
              cdsTNFEESTADUALHIST2.FieldByName(cdsTNFEESTADUALHIST.Fields[IndiceCampo].FieldName).Value := valorAutomatico('IDHISTORICO', 'D')
            else
              cdsTNFEESTADUALHIST2.FieldByName(cdsTNFEESTADUALHIST.Fields[IndiceCampo].FieldName).Value := cdsTNFEESTADUALHIST.FieldByName(cdsTNFEESTADUALHIST.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTNFEESTADUALHIST2.Post;
          cdsTNFEESTADUALHIST2.ApplyUpdates(-1);
        end;

        cdsTNFEESTADUALHIST.Next;
        Application.ProcessMessages;
      end;

      cdsTNFEESTADUALHIST.Close;
      cdsTNFEESTADUALHIST2.Close;
    end
    else if Pos('FCFO.', NomeArquivo) <> 0 then
    begin
      cdsFCFO.Close;
      qFCFO.SQL.Clear;
      qFCFO.SQL.Add(' SELECT A.* ' +
                    '   FROM FCFO A ' +
                    '  WHERE 1 = 2 ');
      cdsFCFO.Open;

      cdsFCFO.LoadFromFile(CaminhoArquivo);

      CodCFOIntegrado := '';

      while not cdsFCFO.Eof do
      begin
        if (not ClienteJaIntegrado(cdsFCFO.FieldByName('CODCFO').AsString, cdsFCFO.FieldByName('CODCOLIGADA').AsString)) and (Trim(cdsFCFO.FieldByName('CODCFO').AsString) <> '') then
        begin
          cdsFCFO2.Close;
          qFCFO2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qFCFO2.ParamByName('CODCFO').Value := '';
          cdsFCFO2.Open;

          CodCFOIntegrado := CodCFOIntegrado + QuotedStr(cdsFCFO.FieldByName('CODCFO').AsString) + ',';

          cdsFCFO2.Insert;

          for IndiceCampo := 0 to Pred(cdsFCFO.Fields.Count) do
          begin
            cdsFCFO2.FieldByName(cdsFCFO2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsFCFO.Fields[IndiceCampo].FieldName = 'IDCFO' then
              cdsFCFO2.FieldByName(cdsFCFO.Fields[IndiceCampo].FieldName).Value := valorAutomatico('IDCFO', 'F')
            else if cdsFCFO.Fields[IndiceCampo].FieldName <> 'CONTRIBUINTE' then
              cdsFCFO2.FieldByName(cdsFCFO.Fields[IndiceCampo].FieldName).Value := cdsFCFO.FieldByName(cdsFCFO.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsFCFO2.Post;
          cdsFCFO2.ApplyUpdates(-1);
        end
        else if Trim(cdsFCFO.FieldByName('CODCFO').AsString) <> '' then
        begin
          qFCFO2.Close;
          cdsFCFO2.Close;
          qFCFO2.ParamByName('CODCOLIGADA').Value := cdsFCFO.FieldByName('CODCOLIGADA').AsString;
          qFCFO2.ParamByName('CODCFO').Value := cdsFCFO.FieldByName('CODCFO').AsString;
          cdsFCFO2.Open;
          qFCFO2.Open;

          cdsFCFO2.Edit;

          for IndiceCampo := 0 to Pred(cdsFCFO.Fields.Count) do
          begin
            if (cdsFCFO.Fields[IndiceCampo].FieldName = 'CODCOLIGADA') or (cdsFCFO.Fields[IndiceCampo].FieldName = 'CODCFO') then
              qFCFO2.FieldByName(cdsFCFO.Fields[IndiceCampo].FieldName).ProviderFlags := [pfInUpdate, pfInWhere, pfInKey]
            else
              qFCFO2.FieldByName(cdsFCFO.Fields[IndiceCampo].FieldName).ProviderFlags := [pfInUpdate];

            if ((cdsFCFO.Fields[IndiceCampo].FieldName <> 'IDCFO') and (cdsFCFO.Fields[IndiceCampo].FieldName <> 'CODCFO')) and
               (cdsFCFO2.FieldByName(cdsFCFO.Fields[IndiceCampo].FieldName).Value <> cdsFCFO.FieldByName(cdsFCFO.Fields[IndiceCampo].FieldName).Value) then
              cdsFCFO2.FieldByName(cdsFCFO.Fields[IndiceCampo].FieldName).Value := cdsFCFO.FieldByName(cdsFCFO.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsFCFO2.Post;
          cdsFCFO2.ApplyUpdates(-1);
        end;

        if ExisteCliente(cdsFCFO.FieldByName('CODCFO').AsString, cdsFCFO.FieldByName('CODCOLIGADA').AsString) then
        begin
          CodCFOIntegrado := CodCFOIntegrado + QuotedStr(cdsFCFO.FieldByName('CODCFO').AsString) + ',';

          try
            InsertMov('CRMINTEGRACAOCLIENTE', 'CODCOLIGADAORIGEM;' +
                                              'CODCFOORIGEM;' +
                                              'CODCOLIGADADESTINO;' +
                                              'CODCFODESTINO',
                                  VarArrayOf([cdsFCFO.FieldByName('CODCOLIGADA').Value,
                                              cdsFCFO.FieldByName('CODCFO').Value,
                                              cdsFCFO2.FieldByName('CODCOLIGADA').Value,
                                              cdsFCFO2.FieldByName('CODCFO').Value
                                             ]));
          except
          end;
        end;

        cdsFCFO.Next;
        Application.ProcessMessages;
      end;

      Delete(CodCFOIntegrado, Length(CodCFOIntegrado), 1);

      if Trim(CodCFOIntegrado) <> '' then
        geraArquivoRetornoIntegracaoCliente(cdsFCFO.FieldByName('CODCOLIGADA').Value, Filial, CodCFOIntegrado);

      cdsFCFO.Close;
      cdsFCFO2.Close;
    end
    else if Pos('FCFOCOMPL.', NomeArquivo) <> 0 then
    begin
      cdsFCFOCOMPL.Close;
      qFCFOCOMPL.SQL.Clear;
      qFCFOCOMPL.SQL.Add(' SELECT A.* ' +
                         '   FROM FCFOCOMPL A ' +
                         '  WHERE 1 = 2 ');
      cdsFCFOCOMPL.Open;

      cdsFCFOCOMPL.LoadFromFile(CaminhoArquivo);

      while not cdsFCFOCOMPL.Eof do
      begin
//        if not ClienteJaIntegrado(cdsFCFOCOMPL.FieldByName('CODCFO').AsString, cdsFCFOCOMPL.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsFCFOCOMPL2.Close;
          qFCFOCOMPL2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qFCFOCOMPL2.ParamByName('CODCFO').Value := '';
          cdsFCFOCOMPL2.Open;

          cdsFCFOCOMPL2.Insert;

          for IndiceCampo := 0 to Pred(cdsFCFOCOMPL.Fields.Count) do
          begin
            cdsFCFOCOMPL2.FieldByName(cdsFCFOCOMPL2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            cdsFCFOCOMPL2.FieldByName(cdsFCFOCOMPL.Fields[IndiceCampo].FieldName).Value := cdsFCFOCOMPL.FieldByName(cdsFCFOCOMPL.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsFCFOCOMPL2.Post;
          cdsFCFOCOMPL2.ApplyUpdates(-1);
        end;

        cdsFCFOCOMPL.Next;
        Application.ProcessMessages;
      end;

      cdsFCFOCOMPL.Close;
      cdsFCFOCOMPL2.Close;
    end
    else if Pos('FCFOCONT.', NomeArquivo) <> 0 then
    begin
      cdsFCFOCONT.Close;
      qFCFOCONT.SQL.Clear;
      qFCFOCONT.SQL.Add(' SELECT A.* ' +
                        '   FROM FCFOCONT A ' +
                        '  WHERE 1 = 2 ');
      cdsFCFOCONT.Open;

      cdsFCFOCONT.LoadFromFile(CaminhoArquivo);

      while not cdsFCFOCONT.Eof do
      begin
//        if not ClienteJaIntegrado(cdsFCFOCONT.FieldByName('CODCFO').AsString, cdsFCFOCONT.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsFCFOCONT2.Close;
          qFCFOCONT2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qFCFOCONT2.ParamByName('CODCFO').Value := '';
          qFCFOCONT2.ParamByName('IDCFOCONT').Value := 0;
          cdsFCFOCONT2.Open;

          cdsFCFOCONT2.Insert;

          for IndiceCampo := 0 to Pred(cdsFCFOCONT.Fields.Count) do
          begin
            cdsFCFOCONT2.FieldByName(cdsFCFOCONT2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsFCFOCONT.Fields[IndiceCampo].FieldName = 'IDCFOCONT' then
              cdsFCFOCONT2.FieldByName(cdsFCFOCONT.Fields[IndiceCampo].FieldName).Value := valorAutomatico('IDCFOCONT', 'F')
            else
              cdsFCFOCONT2.FieldByName(cdsFCFOCONT.Fields[IndiceCampo].FieldName).Value := cdsFCFOCONT.FieldByName(cdsFCFOCONT.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsFCFOCONT2.Post;
          cdsFCFOCONT2.ApplyUpdates(-1);
        end;

        cdsFCFOCONT.Next;
        Application.ProcessMessages;
      end;

      cdsFCFOCONT.Close;
      cdsFCFOCONT2.Close;
    end
    else if Pos('FCFOCONTATO.', NomeArquivo) <> 0 then
    begin
      cdsFCFOCONTATO.Close;
      qFCFOCONTATO.SQL.Clear;
      qFCFOCONTATO.SQL.Add(' SELECT A.* ' +
                           '   FROM FCFOCONTATO A ' +
                           '  WHERE 1 = 2 ');
      cdsFCFOCONTATO.Open;

      cdsFCFOCONTATO.LoadFromFile(CaminhoArquivo);

      while not cdsFCFOCONTATO.Eof do
      begin
//        if not ClienteJaIntegrado(cdsFCFOCONTATO.FieldByName('CODCFO').AsString, cdsFCFOCONTATO.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsFCFOCONTATO2.Close;
          qFCFOCONTATO2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qFCFOCONTATO2.ParamByName('CODCFO').Value := '';
          qFCFOCONTATO2.ParamByName('IDCONTATO').Value := 0;
          cdsFCFOCONTATO2.Open;

          cdsFCFOCONTATO2.Insert;

          for IndiceCampo := 0 to Pred(cdsFCFOCONTATO.Fields.Count) do
          begin
            cdsFCFOCONTATO2.FieldByName(cdsFCFOCONTATO2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            cdsFCFOCONTATO2.FieldByName(cdsFCFOCONTATO.Fields[IndiceCampo].FieldName).Value := cdsFCFOCONTATO.FieldByName(cdsFCFOCONTATO.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsFCFOCONTATO2.Post;
          cdsFCFOCONTATO2.ApplyUpdates(-1);
        end;

        cdsFCFOCONTATO.Next;
        Application.ProcessMessages;
      end;

      cdsFCFOCONTATO.Close;
      cdsFCFOCONTATO2.Close;
    end
    else if Pos('FCFOCONTATOCOMPL.', NomeArquivo) <> 0 then
    begin
      cdsFCFOCONTATOCOMPL.Close;
      qFCFOCONTATOCOMPL.SQL.Clear;
      qFCFOCONTATOCOMPL.SQL.Add(' SELECT A.* ' +
                                '   FROM FCFOCONTATOCOMPL A ' +
                                '  WHERE 1 = 2 ');
      cdsFCFOCONTATOCOMPL.Open;

      cdsFCFOCONTATOCOMPL.LoadFromFile(CaminhoArquivo);

      while not cdsFCFOCONTATOCOMPL.Eof do
      begin
//        if not ClienteJaIntegrado(cdsFCFOCONTATOCOMPL.FieldByName('CODCFO').AsString, cdsFCFOCONTATOCOMPL.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsFCFOCONTATOCOMPL2.Close;
          qFCFOCONTATOCOMPL2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qFCFOCONTATOCOMPL2.ParamByName('CODCFO').Value := '';
          qFCFOCONTATOCOMPL2.ParamByName('IDCONTATO').Value := 0;
          cdsFCFOCONTATOCOMPL2.Open;

          cdsFCFOCONTATOCOMPL2.Insert;

          for IndiceCampo := 0 to Pred(cdsFCFOCONTATOCOMPL.Fields.Count) do
          begin
            cdsFCFOCONTATOCOMPL2.FieldByName(cdsFCFOCONTATOCOMPL2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            cdsFCFOCONTATOCOMPL2.FieldByName(cdsFCFOCONTATOCOMPL.Fields[IndiceCampo].FieldName).Value := cdsFCFOCONTATOCOMPL.FieldByName(cdsFCFOCONTATOCOMPL.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsFCFOCONTATOCOMPL2.Post;
          cdsFCFOCONTATOCOMPL2.ApplyUpdates(-1);
        end;

        cdsFCFOCONTATOCOMPL.Next;
        Application.ProcessMessages;
      end;

      cdsFCFOCONTATOCOMPL.Close;
      cdsFCFOCONTATOCOMPL2.Close;
    end
    else if Pos('FCFODEF.', NomeArquivo) <> 0 then
    begin
      cdsFCFODEF.Close;
      qFCFODEF.SQL.Clear;
      qFCFODEF.SQL.Add(' SELECT A.* ' +
                       '   FROM FCFODEF A ' +
                       '  WHERE 1 = 2 ');
      cdsFCFODEF.Open;

      cdsFCFODEF.LoadFromFile(CaminhoArquivo);

      while not cdsFCFODEF.Eof do
      begin
//        if not ClienteJaIntegrado(cdsFCFODEF.FieldByName('CODCFO').AsString, cdsFCFODEF.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsFCFODEF2.Close;
          qFCFODEF2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qFCFODEF2.ParamByName('CODCFO').Value := '';
          cdsFCFODEF2.Open;

          cdsFCFODEF2.Insert;

          for IndiceCampo := 0 to Pred(cdsFCFODEF.Fields.Count) do
          begin
            cdsFCFODEF2.FieldByName(cdsFCFODEF2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            cdsFCFODEF2.FieldByName(cdsFCFODEF.Fields[IndiceCampo].FieldName).Value := cdsFCFODEF.FieldByName(cdsFCFODEF.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsFCFODEF2.Post;
          cdsFCFODEF2.ApplyUpdates(-1);
        end;

        cdsFCFODEF.Next;
        Application.ProcessMessages;
      end;

      cdsFCFODEF.Close;
      cdsFCFODEF2.Close;
    end
    else if Pos('FCFOHISTORICO.', NomeArquivo) <> 0 then
    begin
      cdsFCFOHISTORICO.Close;
      qFCFOHISTORICO.SQL.Clear;
      qFCFOHISTORICO.SQL.Add(' SELECT A.* ' +
                             '   FROM FCFOHISTORICO A ' +
                             '  WHERE 1 = 2 ');
      cdsFCFOHISTORICO.Open;

      IdHistoricoIntegrado := '';

      cdsFCFOHISTORICO.LoadFromFile(CaminhoArquivo);

      while not cdsFCFOHISTORICO.Eof do
      begin
        if not HistoricoClienteJaIntegrado(cdsFCFOHISTORICO.FieldByName('CODCFO').AsString, cdsFCFOHISTORICO.FieldByName('IDHISTORICO').AsString, cdsFCFOHISTORICO.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsFCFOHISTORICO2.Close;
          qFCFOHISTORICO2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qFCFOHISTORICO2.ParamByName('CODCFO').Value := '';
          qFCFOHISTORICO2.ParamByName('IDHISTORICO').Value := 0;
          cdsFCFOHISTORICO2.Open;

          IdHistoricoIntegrado := IdHistoricoIntegrado + QuotedStr(cdsFCFOHISTORICO.FieldByName('IDHISTORICO').AsString) + ',';

          cdsFCFOHISTORICO2.Insert;

          for IndiceCampo := 0 to Pred(cdsFCFOHISTORICO.Fields.Count) do
          begin
            cdsFCFOHISTORICO2.FieldByName(cdsFCFOHISTORICO2.Fields[IndiceCampo].FieldName).ReadOnly := False;
            IdHistorico := valorAutomatico('IDHISTORICO', 'F');

            if cdsFCFOHISTORICO.Fields[IndiceCampo].FieldName = 'IDHISTORICO' then
              cdsFCFOHISTORICO2.FieldByName(cdsFCFOHISTORICO.Fields[IndiceCampo].FieldName).Value := IdHistorico
            else
              cdsFCFOHISTORICO2.FieldByName(cdsFCFOHISTORICO.Fields[IndiceCampo].FieldName).Value := cdsFCFOHISTORICO.FieldByName(cdsFCFOHISTORICO.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsFCFOHISTORICO2.Post;
          cdsFCFOHISTORICO2.ApplyUpdates(-1);
        end
        else
          IdHistoricoIntegrado := IdHistoricoIntegrado + QuotedStr(cdsFCFOHISTORICO.FieldByName('IDHISTORICO').AsString) + ',';


        try
          InsertMov('CRMINTEGRACAOCLIENTEHISTORICO', 'CODCOLIGADAORIGEM;' +
                                                     'IDHISTORICOORIGEM;' +
                                                     'CODCFOORIGEM;' +
                                                     'CODCOLIGADADESTINO;' +
                                                     'IDHISTORICODESTINO;' +
                                                     'CODCFODESTINO',
                                         VarArrayOf([cdsFCFOHISTORICO.FieldByName('CODCOLIGADA').Value,
                                                     cdsFCFOHISTORICO.FieldByName('IDHISTORICO').Value,
                                                     cdsFCFOHISTORICO.FieldByName('CODCFO').Value,
                                                     cdsFCFOHISTORICO2.FieldByName('CODCOLIGADA').Value,
                                                     IntToStr(IdHistorico),
                                                     cdsFCFOHISTORICO2.FieldByName('CODCFO').Value
                                                    ]));
        except
        end;

        cdsFCFOHISTORICO.Next;
        Application.ProcessMessages;
      end;

      Delete(IdHistoricoIntegrado, Length(IdHistoricoIntegrado), 1);

      if Trim(IdHistoricoIntegrado) <> '' then
        geraArquivoRetornoIntegracaoClienteHistorico(cdsFCFOHISTORICO.FieldByName('CODCOLIGADA').Value, Filial, IdHistoricoIntegrado);

      cdsFCFOHISTORICO.Close;
      cdsFCFOHISTORICO2.Close;
    end
    else if Pos('TTRA.', NomeArquivo) <> 0 then
    begin
      cdsTTRA.Close;
      qTTRA.SQL.Clear;
      qTTRA.SQL.Add(' SELECT A.* ' +
                    '   FROM TTRA A ' +
                    '  WHERE 1 = 2 ');
      cdsTTRA.Open;

      cdsTTRA.LoadFromFile(CaminhoArquivo);

      while not cdsTTRA.Eof do
      begin
        if not TransportadoraTTRAJaIntegrada(cdsTTRA.FieldByName('CODTRA').AsString, cdsTTRA.FieldByName('CODCOLIGADA').AsString) then
        begin
          cdsTTRA2.Close;
          qTTRA2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTTRA2.ParamByName('CODTRA').Value := '';
          cdsTTRA2.Open;

          cdsTTRA2.Insert;

          for IndiceCampo := 0 to Pred(cdsTTRA.Fields.Count) do
          begin
            cdsTTRA2.FieldByName(cdsTTRA2.Fields[IndiceCampo].FieldName).ReadOnly := False;

//            if cdsTTRA.Fields[IndiceCampo].FieldName = 'CODTRA' then
//              cdsTTRA2.FieldByName(cdsTTRA.Fields[IndiceCampo].FieldName).Value := valorAutomatico('CODTRA', 'F')
//            else
              cdsTTRA2.FieldByName(cdsTTRA.Fields[IndiceCampo].FieldName).Value := cdsTTRA.FieldByName(cdsTTRA.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTTRA2.Post;
          cdsTTRA2.ApplyUpdates(-1);
        end;

        if ExisteTransportadoraCRM(cdsTTRA.FieldByName('CODTRA').AsString, IntToStr(fMain.Empresa)) then
          try
            CodTRAIntegrado := CodTRAIntegrado + QuotedStr(cdsTTRA.FieldByName('CODTRA').AsString) + ',';

            InsertMov('CRMINTEGRACAOTTRA', 'CODCOLIGADAORIGEM;' +
                                           'CODTRAORIGEM;' +
                                           'CODCOLIGADADESTINO;' +
                                           'CODTRADESTINO',
                                  VarArrayOf([cdsTTRA.FieldByName('CODCOLIGADA').Value,
                                              cdsTTRA.FieldByName('CODTRA').Value,
                                              cdsTTRA2.FieldByName('CODCOLIGADA').Value,
                                              cdsTTRA2.FieldByName('CODTRA').Value
                                             ]));
          except
          end;

        cdsTTRA.Next;
        Application.ProcessMessages;
      end;

      Delete(CodTRAIntegrado, Length(CodTRAIntegrado), 1);

      if Trim(CodTRAIntegrado) <> '' then
        geraArquivoRetornoIntegracaoTTRA(cdsTTRA.FieldByName('CODCOLIGADA').Value, Filial, CodTRAIntegrado);

      cdsTTRA.Close;
      cdsTTRA2.Close;
    end
    else if Pos('TPRODUTO.', NomeArquivo) <> 0 then
    begin
      CodProdutoIntegrado := '';

      cdsTPRODUTO.Close;
      qTPRODUTO.SQL.Clear;
      qTPRODUTO.SQL.Add(' SELECT A.* ' +
                        '   FROM TPRODUTO A ' +
                        '  WHERE 1 = 2 ');
      cdsTPRODUTO.Open;

      cdsTPRODUTO.LoadFromFile(CaminhoArquivo);

      while not cdsTPRODUTO.Eof do
      begin
        if (not ProdutoJaIntegrado(cdsTPRODUTO.FieldByName('CODIGOPRD').AsString, cdsTPRODUTO.FieldByName('CODCOLPRD').AsString)) and
           (not ExisteProduto(cdsTPRODUTO.FieldByName('CODIGOPRD').AsString, IntToStr(fMain.Empresa))) then
        begin
          cdsTPRODUTO2.Close;
          qTPRODUTO2.ParamByName('CODCOLPRD').Value := fMain.Empresa;
          qTPRODUTO2.ParamByName('CODIGOPRD').Value := '';
          cdsTPRODUTO2.Open;

          cdsTPRODUTO2.Insert;

          for IndiceCampo := 0 to Pred(cdsTPRODUTO.Fields.Count) do
          begin
            cdsTPRODUTO2.FieldByName(cdsTPRODUTO2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTPRODUTO.Fields[IndiceCampo].FieldName = 'IDPRD' then
              cdsTPRODUTO2.FieldByName(cdsTPRODUTO.Fields[IndiceCampo].FieldName).Value := valorAutomatico('IDPRD', 'T')
            else
              cdsTPRODUTO2.FieldByName(cdsTPRODUTO.Fields[IndiceCampo].FieldName).Value := cdsTPRODUTO.FieldByName(cdsTPRODUTO.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTPRODUTO2.Post;
          cdsTPRODUTO2.ApplyUpdates(-1);
        end;

        if ExisteProduto(cdsTPRODUTO.FieldByName('CODIGOPRD').AsString, IntToStr(fMain.Empresa)) then
          try
            CodProdutoIntegrado := CodProdutoIntegrado + QuotedStr(cdsTPRODUTO.FieldByName('CODIGOPRD').AsString) + ',';

            InsertMov('CRMINTEGRACAOTPRODUTO', 'CODIGOPRD;' +
                                               'CODCOLPRDORIGEM;' +
                                               'IDPRDORIGEM;' +
                                               'CODCOLPRDDESTINO;' +
                                               'IDPRDDESTINO',
                                      VarArrayOf([cdsTPRODUTO.FieldByName('CODIGOPRD').Value,
                                                  cdsTPRODUTO.FieldByName('CODCOLPRD').Value,
                                                  cdsTPRODUTO.FieldByName('IDPRD').Value,
                                                  fMain.Empresa,
                                                  RetornaIdPrdLocal(cdsTPRODUTO.FieldByName('CODIGOPRD').Value, fMain.Empresa)
                                                 ]));
          except
          end;

        cdsTPRODUTO.Next;
        Application.ProcessMessages;
      end;

      Delete(CodProdutoIntegrado, Length(CodProdutoIntegrado), 1);

      if Trim(CodProdutoIntegrado) <> '' then
        geraArquivoRetornoIntegracaoTPRODUTO(cdsTPRODUTO.FieldByName('CODCOLPRD').Value, Filial, CodProdutoIntegrado);

      cdsTPRODUTO.Close;
      cdsTPRODUTO2.Close;
    end
    else if Pos('TPRDCOMPL.', NomeArquivo) <> 0 then
    begin
      cdsTPRDCOMPL.Close;
      qTPRDCOMPL.SQL.Clear;
      qTPRDCOMPL.SQL.Add(' SELECT A.* ' +
                         '   FROM TPRDCOMPL A ' +
                         '  WHERE 1 = 2 ');
      cdsTPRDCOMPL.Open;

      cdsTPRDCOMPL.LoadFromFile(CaminhoArquivo);

      while not cdsTPRDCOMPL.Eof do
      begin
        begin
          cdsTPRDCOMPL2.Close;
          qTPRDCOMPL2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qTPRDCOMPL2.ParamByName('IDPRD').Value := 0;
          cdsTPRDCOMPL2.Open;

          cdsTPRDCOMPL2.Insert;

          for IndiceCampo := 0 to Pred(cdsTPRDCOMPL.Fields.Count) do
          begin
            cdsTPRDCOMPL2.FieldByName(cdsTPRDCOMPL2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsTPRDCOMPL.Fields[IndiceCampo].FieldName = 'IDPRD' then
              cdsTPRDCOMPL2.FieldByName('IDPRD').Value := RetornaIdPrdIntegracao(cdsTPRDCOMPL.FieldByName('IDPRD').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)))
            else
              cdsTPRDCOMPL2.FieldByName(cdsTPRDCOMPL.Fields[IndiceCampo].FieldName).Value := cdsTPRDCOMPL.FieldByName(cdsTPRDCOMPL.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsTPRDCOMPL2.Post;
          cdsTPRDCOMPL2.ApplyUpdates(-1);
        end;

        cdsTPRDCOMPL.Next;
        Application.ProcessMessages;
      end;

      cdsTPRDCOMPL.Close;
      cdsTPRDCOMPL2.Close;
    end
    else if Pos('DCFOP.', NomeArquivo) <> 0 then
    begin
      CodNatIntegrado := '';

      cdsDCFOP.Close;
      qDCFOP.SQL.Clear;
      qDCFOP.SQL.Add(' SELECT A.* ' +
                     '   FROM DCFOP A ' +
                     '  WHERE 1 = 2 ');
      cdsDCFOP.Open;

      cdsDCFOP.LoadFromFile(CaminhoArquivo);

      while not cdsDCFOP.Eof do
      begin
        if (not NaturezaJaIntegrada(cdsDCFOP.FieldByName('CODNAT').AsString, cdsDCFOP.FieldByName('CODCOLIGADA').AsString)) and
           (not ExisteNatureza(cdsDCFOP.FieldByName('CODNAT').AsString, IntToStr(fMain.Empresa))) then
        begin
          cdsDCFOP2.Close;
          qDCFOP2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          qDCFOP2.ParamByName('CODNAT').Value := '';
          cdsDCFOP2.Open;

          cdsDCFOP2.Insert;

          for IndiceCampo := 0 to Pred(cdsDCFOP.Fields.Count) do
          begin
            cdsDCFOP2.FieldByName(cdsDCFOP2.Fields[IndiceCampo].FieldName).ReadOnly := False;

            if cdsDCFOP.Fields[IndiceCampo].FieldName = 'IDNAT' then
              cdsDCFOP2.FieldByName(cdsDCFOP.Fields[IndiceCampo].FieldName).Value := valorAutomatico('IDNAT', 'D')
            else
              cdsDCFOP2.FieldByName(cdsDCFOP.Fields[IndiceCampo].FieldName).Value := cdsDCFOP.FieldByName(cdsDCFOP.Fields[IndiceCampo].FieldName).Value;
          end;

          cdsDCFOP2.Post;
          cdsDCFOP2.ApplyUpdates(-1);
        end;

        if ExisteNatureza(cdsDCFOP.FieldByName('CODNAT').AsString, IntToStr(fMain.Empresa)) then
          try
            CodNatIntegrado := CodNatIntegrado + QuotedStr(cdsDCFOP.FieldByName('CODNAT').AsString) + ',';

            InsertMov('CRMINTEGRACAODCFOP', 'CODNAT;' +
                                            'CODCOLIGADAORIGEM;' +
                                            'IDNATORIGEM;' +
                                            'CODCOLIGADADESTINO;' +
                                            'IDNATDESTINO',
                                  VarArrayOf([cdsDCFOP.FieldByName('CODNAT').Value,
                                              cdsDCFOP.FieldByName('CODCOLIGADA').Value,
                                              cdsDCFOP.FieldByName('IDNAT').Value,
                                              fMain.Empresa,
                                              RetornaIdNatLocal(cdsDCFOP.FieldByName('CODNAT').Value, fMain.Empresa)
                                              ]));
          except
          end;

        cdsDCFOP.Next;
        Application.ProcessMessages;
      end;

      Delete(CodNatIntegrado, Length(CodNatIntegrado), 1);

      if Trim(CodNatIntegrado) <> '' then
        geraArquivoRetornoIntegracaoDCFOP(cdsDCFOP.FieldByName('CODCOLIGADA').Value, Filial, CodNatIntegrado);

      cdsDCFOP.Close;
      cdsDCFOP2.Close;
    end
    else if Pos('CRMVEICULO.', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsCRMVEICULO.Close;
        qCRMVEICULO.SQL.Clear;
        qCRMVEICULO.SQL.Add(' SELECT A.* ' +
                            '   FROM CRMVEICULO A ' +
                            '  WHERE 1 = 2 ');
        cdsCRMVEICULO.Open;

        cdsCRMVEICULO.LoadFromFile(CaminhoArquivo);

        IdVeiculoIntegrado := '';

        while not cdsCRMVEICULO.Eof do
        begin
          if not VeiculoJaIntegrado(cdsCRMVEICULO.FieldByName('IDVEICULO').AsString, cdsCRMVEICULO.FieldByName('CODCOLIGADA').AsString, IntToStr(cdsCRMVEICULO.FieldByName('CODFILIAL').AsInteger)) then
          begin
            cdsCRMVEICULO2.Close;
            qCRMVEICULO2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
            qCRMVEICULO2.ParamByName('IDVEICULO').Value := 0;
            cdsCRMVEICULO2.Open;

            cdsCRMVEICULO2.Insert;

            IdVeiculoIntegrado := IdVeiculoIntegrado + cdsCRMVEICULO.FieldByName('IDVEICULO').AsString + ',';

            for IndiceCampo := 0 to Pred(cdsCRMVEICULO.Fields.Count) do
            begin
              cdsCRMVEICULO2.FieldByName(cdsCRMVEICULO2.Fields[IndiceCampo].FieldName).ReadOnly := False;

              if cdsCRMVEICULO.Fields[IndiceCampo].FieldName = 'IDVEICULO' then
              begin
                IdVeiculo := valorAutomatico('IDVEICULO', 'C');

                try
                  InsertMov('CRMINTEGRACAOVEICULO', 'CODCOLIGADAORIGEM;' +
                                                    'CODFILIALORIGEM;' +
                                                    'IDVEICULOORIGEM;' +
                                                    'CODCOLIGADADESTINO;' +
                                                    'CODFILIALDESTINO;' +
                                                    'IDVEICULODESTINO',
                                        VarArrayOf([cdsCRMVEICULO.FieldByName('CODCOLIGADA').Value,
                                                    Filial,
                                                    cdsCRMVEICULO.FieldByName('IDVEICULO').Value,
                                                    fMain.Empresa,
                                                    dmIntegracao.qParametrosIntegracao.FieldByName('CODFILIALINTEGRACAO').Value,
                                                    IdVeiculo
                                                    ]));
                except
                end;

                cdsCRMVEICULO2.FieldByName('IDVEICULO').Value := IdVeiculo;
              end
              else
                cdsCRMVEICULO2.FieldByName(cdsCRMVEICULO.Fields[IndiceCampo].FieldName).Value := cdsCRMVEICULO.FieldByName(cdsCRMVEICULO.Fields[IndiceCampo].FieldName).Value;
            end;

            cdsCRMVEICULO2.Post;
            cdsCRMVEICULO2.ApplyUpdates(-1);
          end
          else
            IdVeiculoIntegrado := IdVeiculoIntegrado + cdsCRMVEICULO.FieldByName('IDVEICULO').AsString + ',';

          cdsCRMVEICULO.Next;
          Application.ProcessMessages;
        end;

        Delete(IdVeiculoIntegrado, Length(IdVeiculoIntegrado), 1);

        if Trim(IdVeiculoIntegrado) <> '' then
          geraArquivoRetornoIntegracaoVeiculo(cdsCRMVEICULO.FieldByName('CODCOLIGADA').Value, Filial, IdVeiculoIntegrado);

        cdsCRMVEICULO.Close;
        cdsCRMVEICULO2.Close;
      end;
    end
    else if Pos('CRMTRANSPORTADORA.', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsCRMTRANSPORTADORA.Close;
        qCRMTRANSPORTADORA.SQL.Clear;
        qCRMTRANSPORTADORA.SQL.Add(' SELECT A.* ' +
                                   '   FROM CRMTRANSPORTADORA A ' +
                                   '  WHERE 1 = 2 ');
        cdsCRMTRANSPORTADORA.Open;

        cdsCRMTRANSPORTADORA.LoadFromFile(CaminhoArquivo);

        CodTransportadoraIntegrado := '';

        while not cdsCRMTRANSPORTADORA.Eof do
        begin
          if not TransportadoraJaIntegrada(cdsCRMTRANSPORTADORA.FieldByName('CODTRANSPORTADORA').AsString, cdsCRMTRANSPORTADORA.FieldByName('CODCOLIGADA').AsString) then
          begin
            cdsCRMTRANSPORTADORA2.Close;
            qCRMTRANSPORTADORA2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
            qCRMTRANSPORTADORA2.ParamByName('CODTRANSPORTADORA').Value := '0';
            cdsCRMTRANSPORTADORA2.Open;

            cdsCRMTRANSPORTADORA2.Insert;

            for IndiceCampo := 0 to Pred(cdsCRMTRANSPORTADORA.Fields.Count) do
            begin
              cdsCRMTRANSPORTADORA2.FieldByName(cdsCRMTRANSPORTADORA2.Fields[IndiceCampo].FieldName).ReadOnly := False;

              if cdsCRMTRANSPORTADORA.Fields[IndiceCampo].FieldName = 'CODTRANSPORTADORA' then
              begin
                CodTransportadora := ZerosEsq(IntToStr(valorAutomatico('IDTRANSPORTADORA', 'C')), 6);

                cdsCRMTRANSPORTADORA2.FieldByName('CODTRANSPORTADORA').Value := CodTransportadora;
              end
              else
                cdsCRMTRANSPORTADORA2.FieldByName(cdsCRMTRANSPORTADORA.Fields[IndiceCampo].FieldName).Value := cdsCRMTRANSPORTADORA.FieldByName(cdsCRMTRANSPORTADORA.Fields[IndiceCampo].FieldName).Value;
            end;

            cdsCRMTRANSPORTADORA2.Post;
            cdsCRMTRANSPORTADORA2.ApplyUpdates(-1);
          end
          else
            CodTransportadora := cdsCRMTRANSPORTADORA.FieldByName('CODTRANSPORTADORA').AsString;

          if ExisteTransportadoraCRM(CodTransportadora, IntToStr(fMain.Empresa)) then
            try
              CodTransportadoraIntegrado := CodTransportadoraIntegrado + QuotedStr(cdsCRMTRANSPORTADORA.FieldByName('CODTRANSPORTADORA').AsString) + ',';

              InsertMov('CRMINTEGRACAOTRANSPORTADORA', 'CODCOLIGADAORIGEM;' +
                                                       'CODTRANSPORTADORAORIGEM;' +
                                                       'CODCOLIGADADESTINO;' +
                                                       'CODTRANSPORTADORADESTINO',
                                           VarArrayOf([cdsCRMTRANSPORTADORA.FieldByName('CODCOLIGADA').Value,
                                                       cdsCRMTRANSPORTADORA.FieldByName('CODTRANSPORTADORA').Value,
                                                       fMain.Empresa,
                                                       CodTransportadora
                                                       ]));
            except
            end;


          cdsCRMTRANSPORTADORA.Next;
          Application.ProcessMessages;
        end;

        Delete(CodTransportadoraIntegrado, Length(CodTransportadoraIntegrado), 1);

        if Trim(CodTransportadoraIntegrado) <> '' then
          geraArquivoRetornoIntegracaoTransportadora(cdsCRMTRANSPORTADORA.FieldByName('CODCOLIGADA').Value, Filial, CodTransportadoraIntegrado);

        cdsCRMTRANSPORTADORA.Close;
        cdsCRMTRANSPORTADORA2.Close;
      end;
    end
    else if Pos('CRMMOTORISTA.', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsCRMMOTORISTA.Close;
        qCRMMOTORISTA.SQL.Clear;
        qCRMMOTORISTA.SQL.Add(' SELECT A.* ' +
                                   '   FROM CRMMOTORISTA A ' +
                                   '  WHERE 1 = 2 ');
        cdsCRMMOTORISTA.Open;

        cdsCRMMOTORISTA.LoadFromFile(CaminhoArquivo);

        CodMotoristaIntegrado := '';

        while not cdsCRMMOTORISTA.Eof do
        begin
          if not MotoristaJaIntegrado(cdsCRMMOTORISTA.FieldByName('CODMOTORISTA').AsString, cdsCRMMOTORISTA.FieldByName('CODCOLIGADA').AsString) then
          begin
            cdsCRMMOTORISTA2.Close;
            qCRMMOTORISTA2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
            qCRMMOTORISTA2.ParamByName('CODMOTORISTA').Value := '0';
            cdsCRMMOTORISTA2.Open;

            cdsCRMMOTORISTA2.Insert;

            for IndiceCampo := 0 to Pred(cdsCRMMOTORISTA.Fields.Count) do
            begin
              cdsCRMMOTORISTA2.FieldByName(cdsCRMMOTORISTA2.Fields[IndiceCampo].FieldName).ReadOnly := False;

              if cdsCRMMOTORISTA.Fields[IndiceCampo].FieldName = 'CODMOTORISTA' then
//              begin
                CodMotorista := cdsCRMMOTORISTA.FieldByName('CODMOTORISTA').Value;
//                CodMotorista := ZerosEsq(IntToStr(valorAutomatico('IDMOTORISTA', 'C')),6);

                cdsCRMMOTORISTA2.FieldByName('CODMOTORISTA').Value := CodMotorista;
//              end
//              else
                cdsCRMMOTORISTA2.FieldByName(cdsCRMMOTORISTA.Fields[IndiceCampo].FieldName).Value := cdsCRMMOTORISTA.FieldByName(cdsCRMMOTORISTA.Fields[IndiceCampo].FieldName).Value;
            end;

            cdsCRMMOTORISTA2.Post;
            cdsCRMMOTORISTA2.ApplyUpdates(-1);
          end
          else
            CodMotorista := cdsCRMMOTORISTA.FieldByName('CODMOTORISTA').AsString;

          if ExisteMotorista(CodMotorista, IntToStr(fMain.Empresa)) then
            try
              CodMotoristaIntegrado := CodMotoristaIntegrado + QuotedStr(cdsCRMMOTORISTA.FieldByName('CODMOTORISTA').AsString) + ',';

              InsertMov('CRMINTEGRACAOMOTORISTA', 'CODCOLIGADAORIGEM;' +
                                                  'CODMOTORISTAORIGEM;' +
                                                  'CODCOLIGADADESTINO;' +
                                                  'CODMOTORISTADESTINO',
                                       VarArrayOf([cdsCRMMOTORISTA.FieldByName('CODCOLIGADA').Value,
                                                   cdsCRMMOTORISTA.FieldByName('CODMOTORISTA').Value,
                                                   fMain.Empresa,
                                                   CodMotorista
                                                   ]));
            except
            end;

          cdsCRMMOTORISTA.Next;
          Application.ProcessMessages;
        end;

        Delete(CodMotoristaIntegrado, Length(CodMotoristaIntegrado), 1);

        if Trim(CodMotoristaIntegrado) <> '' then
          geraArquivoRetornoIntegracaoMotorista(cdsCRMMOTORISTA.FieldByName('CODCOLIGADA').Value, Filial, CodMotoristaIntegrado);

        cdsCRMMOTORISTA.Close;
        cdsCRMMOTORISTA2.Close;
      end;
    end
    else if Pos('CRMVEICULOTRANSPORTADORA.', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsCRMVEICULOTRANSPORTADORA.Close;
        qCRMVEICULOTRANSPORTADORA.SQL.Clear;
        qCRMVEICULOTRANSPORTADORA.SQL.Add(' SELECT A.* ' +
                                          '   FROM CRMVEICULOTRANSPORTADORA A ' +
                                          '  WHERE 1 = 2 ');
        cdsCRMVEICULOTRANSPORTADORA.Open;

        cdsCRMVEICULOTRANSPORTADORA.LoadFromFile(CaminhoArquivo);

        IdVeiculoIntegrado := '';
        CodTransportadoraIntegrado := '';

        while not cdsCRMVEICULOTRANSPORTADORA.Eof do
        begin
          if not VeiculoTransportadoraJaIntegrado(cdsCRMVEICULOTRANSPORTADORA.FieldByName('IDVEICULO').AsString,
                                                  cdsCRMVEICULOTRANSPORTADORA.FieldByName('CODTRANSPORTADORA').AsString,
                                                  cdsCRMVEICULOTRANSPORTADORA.FieldByName('CODCOLIGADA').AsString) then
          begin
            cdsCRMVEICULOTRANSPORTADORA2.Close;
            qCRMVEICULOTRANSPORTADORA2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
            qCRMVEICULOTRANSPORTADORA2.ParamByName('IDVEICULO').Value := 0;
            qCRMVEICULOTRANSPORTADORA2.ParamByName('CODTRANSPORTADORA').Value := '0';
            cdsCRMVEICULOTRANSPORTADORA2.Open;

            cdsCRMVEICULOTRANSPORTADORA2.Insert;

            IdVeiculoIntegrado := IdVeiculoIntegrado + cdsCRMVEICULOTRANSPORTADORA.FieldByName('IDVEICULO').AsString + ',';

            CodTransportadoraIntegrado := CodTransportadoraIntegrado + QuotedStr(cdsCRMVEICULOTRANSPORTADORA.FieldByName('CODTRANSPORTADORA').AsString) + ',';

            for IndiceCampo := 0 to Pred(cdsCRMVEICULOTRANSPORTADORA.Fields.Count) do
            begin
              cdsCRMVEICULOTRANSPORTADORA2.FieldByName(cdsCRMVEICULOTRANSPORTADORA2.Fields[IndiceCampo].FieldName).ReadOnly := False;

              if cdsCRMVEICULOTRANSPORTADORA.Fields[IndiceCampo].FieldName = 'IDVEICULO' then
                cdsCRMVEICULOTRANSPORTADORA2.FieldByName('IDVEICULO').Value := RetornaIdVeiculoPara(cdsCRMVEICULOTRANSPORTADORA.FieldByName('CODCOLIGADA').AsInteger, cdsCRMVEICULOTRANSPORTADORA.FieldByName('CODFILIAL').AsInteger, cdsCRMVEICULOTRANSPORTADORA.FieldByName('IDVEICULO').AsInteger)
              else if cdsCRMVEICULOTRANSPORTADORA.Fields[IndiceCampo].FieldName = 'CODTRANSPORTADORA' then
                cdsCRMVEICULOTRANSPORTADORA2.FieldByName('CODTRANSPORTADORA').Value := RetornaCodTransportadoraPara(cdsCRMVEICULOTRANSPORTADORA.FieldByName('CODCOLIGADA').Value, cdsCRMVEICULOTRANSPORTADORA.FieldByName('CODTRANSPORTADORA').Value)
              else
                cdsCRMVEICULOTRANSPORTADORA2.FieldByName(cdsCRMVEICULOTRANSPORTADORA.Fields[IndiceCampo].FieldName).Value := cdsCRMVEICULOTRANSPORTADORA.FieldByName(cdsCRMVEICULOTRANSPORTADORA.Fields[IndiceCampo].FieldName).Value;
            end;

            try
              InsertMov('CRMINTEGRACAOVEICULOTRANSPORTADORA', 'CODCOLIGADAORIGEM;' +
                                                              'IDVEICULOORIGEM;' +
                                                              'CODTRANSPORTADORAORIGEM;' +
                                                              'CODCOLIGADADESTINO;' +
                                                              'IDVEICULODESTINO;' +
                                                              'CODTRANSPORTADORADESTINO',
                                       VarArrayOf([cdsCRMVEICULOTRANSPORTADORA.FieldByName('CODCOLIGADA').Value,
                                                   cdsCRMVEICULOTRANSPORTADORA.FieldByName('IDVEICULO').Value,
                                                   cdsCRMVEICULOTRANSPORTADORA.FieldByName('CODTRANSPORTADORA').Value,
                                                   fMain.Empresa,
                                                   cdsCRMVEICULOTRANSPORTADORA2.FieldByName('IDVEICULO').Value,
                                                   cdsCRMVEICULOTRANSPORTADORA2.FieldByName('CODTRANSPORTADORA').Value
                                                   ]));
            except
            end;

            cdsCRMVEICULOTRANSPORTADORA2.Post;
            cdsCRMVEICULOTRANSPORTADORA2.ApplyUpdates(-1);
          end;

          cdsCRMVEICULOTRANSPORTADORA.Next;
          Application.ProcessMessages;
        end;

        Delete(IdVeiculoIntegrado, Length(IdVeiculoIntegrado), 1);
        Delete(CodTransportadoraIntegrado, Length(CodTransportadoraIntegrado), 1);

        if Trim(IdVeiculoIntegrado) <> '' then
          geraArquivoRetornoIntegracaoTransportadora(cdsCRMVEICULOTRANSPORTADORA.FieldByName('CODCOLIGADA').Value, Filial, CodTransportadoraIntegrado);

        cdsCRMVEICULOTRANSPORTADORA.Close;
        cdsCRMVEICULOTRANSPORTADORA2.Close;
      end
    end
    else if Pos('CRMLANCAMENTO.', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsCRMLANCAMENTO.Close;
        qCRMLANCAMENTO.SQL.Clear;
        qCRMLANCAMENTO.SQL.Add(' SELECT A.* ' +
                               '   FROM CRMLANCAMENTO A ' +
                               '  WHERE 1 = 2 ');
        cdsCRMLANCAMENTO.Open;

        cdsCRMLANCAMENTO.LoadFromFile(CaminhoArquivo);

        CodLancamentoIntegrado := '';

        while not cdsCRMLANCAMENTO.Eof do
        begin
          if not LancamentoJaIntegrado(cdsCRMLANCAMENTO.FieldByName('CODCOLIGADA').AsString, cdsCRMLANCAMENTO.FieldByName('IDLAN').AsString) then
          begin
            cdsCRMLANCAMENTO2.Close;
            qCRMLANCAMENTO2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
            qCRMLANCAMENTO2.ParamByName('IDLAN').Value := 0;
            cdsCRMLANCAMENTO2.Open;

            cdsCRMLANCAMENTO2.Insert;

            CodLancamentoIntegrado := CodLancamentoIntegrado + cdsCRMLANCAMENTO.FieldByName('IDLAN').AsString + ',';

            for IndiceCampo := 0 to Pred(cdsCRMLANCAMENTO.Fields.Count) do
            begin
              cdsCRMLANCAMENTO2.FieldByName(cdsCRMLANCAMENTO2.Fields[IndiceCampo].FieldName).ReadOnly := False;

              if cdsCRMLANCAMENTO.Fields[IndiceCampo].FieldName = 'IDLAN' then
              begin
                IdLan := valorAutomatico('IDLAN', 'Z');

                try
                  InsertMov('CRMINTEGRACAOLANCAMENTO', 'CODCOLIGADAORIGEM;' +
                                                       'IDLANORIGEM;' +
                                                       'CODCOLIGADADESTINO;' +
                                                       'IDLANDESTINO',
                                           VarArrayOf([cdsCRMLANCAMENTO.FieldByName('CODCOLIGADA').Value,
                                                       cdsCRMLANCAMENTO.FieldByName('IDLAN').Value,
                                                       fMain.Empresa,
                                                       IdLan
                                                       ]));
                except
                end;

                cdsCRMLANCAMENTO2.FieldByName('IDLAN').Value := IdLan;
              end
              else
                cdsCRMLANCAMENTO2.FieldByName(cdsCRMLANCAMENTO.Fields[IndiceCampo].FieldName).Value := cdsCRMLANCAMENTO.FieldByName(cdsCRMLANCAMENTO.Fields[IndiceCampo].FieldName).Value;
            end;

            cdsCRMLANCAMENTO2.Post;
            cdsCRMLANCAMENTO2.ApplyUpdates(-1);
          end;

          cdsCRMLANCAMENTO.Next;
          Application.ProcessMessages;
        end;

        Delete(CodLancamentoIntegrado, Length(CodLancamentoIntegrado), 1);

        if Trim(CodLancamentoIntegrado) <> '' then
          geraArquivoRetornoIntegracaoLancamento(cdsCRMLANCAMENTO.FieldByName('CODCOLIGADA').Value, Filial, CodLancamentoIntegrado);

        cdsCRMLANCAMENTO.Close;
        cdsCRMLANCAMENTO2.Close;
      end;
    end
    else if Pos('CRMMOVIMENTO.', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsCRMMOVIMENTO.Close;
        qCRMMOVIMENTO.SQL.Clear;
        qCRMMOVIMENTO.SQL.Add(' SELECT A.* ' +
                              '   FROM CRMMOVIMENTO A ' +
                              '  WHERE 1 = 2 ');
        cdsCRMMOVIMENTO.Open;

        cdsCRMMOVIMENTO.LoadFromFile(CaminhoArquivo);

        IdMovIntegrado := '';

        while not cdsCRMMOVIMENTO.Eof do
        begin
          if not MovimentoCRMJaIntegrado(cdsCRMMOVIMENTO.FieldByName('IDMOV').AsString, cdsCRMMOVIMENTO.FieldByName('CODCOLIGADA').AsString, IntToStr(Filial)) then
          begin
            cdsCRMMOVIMENTO2.Close;
            qCRMMOVIMENTO2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
            qCRMMOVIMENTO2.ParamByName('IDMOV').Value := 0;
            cdsCRMMOVIMENTO2.Open;

            cdsCRMMOVIMENTO2.Insert;

            for IndiceCampo := 0 to Pred(cdsCRMMOVIMENTO.Fields.Count) do
            begin
              cdsCRMMOVIMENTO2.FieldByName(cdsCRMMOVIMENTO2.Fields[IndiceCampo].FieldName).ReadOnly := False;

              cdsCRMMOVIMENTO2.FieldByName(cdsCRMMOVIMENTO2.Fields[IndiceCampo].FieldName).ReadOnly := False;

              if cdsCRMMOVIMENTO.Fields[IndiceCampo].FieldName = 'IDMOV' then
              begin
                IdMov := valorAutomatico('IDMOVVENDA', 'C');

                cdsCRMMOVIMENTO2.FieldByName('IDMOV').Value := IdMov;
              end
              else
              begin
                cdsCRMMOVIMENTO2.FieldByName(cdsCRMMOVIMENTO.Fields[IndiceCampo].FieldName).Value := cdsCRMMOVIMENTO.FieldByName(cdsCRMMOVIMENTO.Fields[IndiceCampo].FieldName).Value
              end;
            end;

            cdsCRMMOVIMENTO2.Post;
            cdsCRMMOVIMENTO2.ApplyUpdates(-1);
          end
          else
            IdMov := cdsCRMMOVIMENTO.FieldByName('IDMOV').AsInteger;

          if ExisteMovimentoCRM(IntToStr(IdMov), IntToStr(fMain.Empresa)) then
          begin
            try
              IdMovIntegrado := IdMovIntegrado + cdsCRMMOVIMENTO.FieldByName('IDMOV').AsString + ',';

              InsertMov('CRMINTEGRACAOFILIAL2', 'CODCOLIGADAORIGEM;' +
                                                'IDMOVORIGEM;' +
                                                'CODFILIALORIGEM;' +
                                                'CODCOLIGADADESTINO;' +
                                                'IDMOVDESTINO;' +
                                                'CODFILIALDESTINO',
                                    VarArrayOf([cdsCRMMOVIMENTO.FieldByName('CODCOLIGADA').Value,
                                                cdsCRMMOVIMENTO.FieldByName('IDMOV').Value,
                                                Filial,
                                                fMain.Empresa,
                                                IdMov,
                                                dmIntegracao.qParametrosIntegracao.FieldByName('CODFILIALINTEGRACAO').Value
                                                ]));
            except
            end;
          end;

          cdsCRMMOVIMENTO.Next;
          Application.ProcessMessages;
        end;

        Delete(IdMovIntegrado, Length(IdMovIntegrado), 1);

        if Trim(IdMovIntegrado) <> '' then
          geraArquivoRetornoIntegracaoMovimento(cdsCRMMOVIMENTO.FieldByName('CODCOLIGADA').Value, Filial, IdMovIntegrado);

        cdsCRMMOVIMENTO.Close;
        cdsCRMMOVIMENTO2.Close;
      end;
    end
    else if Pos('CRMITMMOVIMENTO.', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsCRMITMMOVIMENTO.Close;
        qCRMITMMOVIMENTO.SQL.Clear;
        qCRMITMMOVIMENTO.SQL.Add(' SELECT A.* ' +
                                 '   FROM CRMITMMOVIMENTO A ' +
                                 '  WHERE 1 = 2 ');
        cdsCRMITMMOVIMENTO.Open;

        cdsCRMITMMOVIMENTO.LoadFromFile(CaminhoArquivo);

        while not cdsCRMITMMOVIMENTO.Eof do
        begin
//          if not MovimentoCRMJaIntegrado(cdsCRMMOVIMENTO.FieldByName('CODCOLIGADA').AsString, IntToStr(Filial), cdsCRMMOVIMENTO.FieldByName('IDMOV').AsString) then
          begin
            cdsCRMITMMOVIMENTO2.Close;
            qCRMITMMOVIMENTO2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
            qCRMITMMOVIMENTO2.ParamByName('IDMOV').Value := 0;
            qCRMITMMOVIMENTO2.ParamByName('NSEQITMMOV').Value := 0;
            cdsCRMITMMOVIMENTO2.Open;

            cdsCRMITMMOVIMENTO2.Insert;

            for IndiceCampo := 0 to Pred(cdsCRMITMMOVIMENTO.Fields.Count) do
            begin
              cdsCRMITMMOVIMENTO2.FieldByName(cdsCRMITMMOVIMENTO2.Fields[IndiceCampo].FieldName).ReadOnly := False;

              if cdsCRMITMMOVIMENTO.Fields[IndiceCampo].FieldName = 'IDMOV' then
              begin
                IdMov := RetornaIdMovCRMIntegracao(cdsCRMITMMOVIMENTO.FieldByName('IDMOV').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

                cdsCRMITMMOVIMENTO2.FieldByName('IDMOV').Value := IdMov;
              end
              else if cdsCRMITMMOVIMENTO.Fields[IndiceCampo].FieldName = 'IDPESAGEM' then
                cdsCRMITMMOVIMENTO2.FieldByName('IDPESAGEM').Value := cdsCRMITMMOVIMENTO.FieldByName('IDPESAGEM').Value * -1
              else
                cdsCRMITMMOVIMENTO2.FieldByName(cdsCRMITMMOVIMENTO.Fields[IndiceCampo].FieldName).Value := cdsCRMITMMOVIMENTO.FieldByName(cdsCRMITMMOVIMENTO.Fields[IndiceCampo].FieldName).Value;
            end;

            cdsCRMITMMOVIMENTO2.Post;
            cdsCRMITMMOVIMENTO2.ApplyUpdates(-1);
          end;

          cdsCRMITMMOVIMENTO.Next;
          Application.ProcessMessages;
        end;

        cdsCRMITMMOVIMENTO.Close;
        cdsCRMITMMOVIMENTO2.Close;
      end;
    end
    else if Pos('CRMRELAC.', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsCRMRELAC.Close;
        qCRMRELAC.SQL.Clear;
        qCRMRELAC.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMRELAC A ' +
                          '  WHERE 1 = 2 ');
        cdsCRMRELAC.Open;

        cdsCRMRELAC.LoadFromFile(CaminhoArquivo);

        while not cdsCRMRELAC.Eof do
        begin
//          if not MovimentoCRMJaIntegrado(cdsCRMMOVIMENTO.FieldByName('CODCOLIGADA').AsString, IntToStr(Filial), cdsCRMMOVIMENTO.FieldByName('IDMOV').AsString) then
          begin
            cdsCRMRELAC2.Close;
            qCRMRELAC2.ParamByName('CODCOLORIGEM').Value := fMain.Empresa;
            qCRMRELAC2.ParamByName('IDMOVORIGEM').Value := 0;
            qCRMRELAC2.ParamByName('CODCOLDESTINO').Value := 0;
            qCRMRELAC2.ParamByName('IDMOVDESTINO').Value := 0;
            cdsCRMRELAC2.Open;

            cdsCRMRELAC2.Insert;

            for IndiceCampo := 0 to Pred(cdsCRMRELAC.Fields.Count) do
            begin
              cdsCRMRELAC2.FieldByName(cdsCRMRELAC2.Fields[IndiceCampo].FieldName).ReadOnly := False;

              if cdsCRMRELAC.Fields[IndiceCampo].FieldName = 'IDMOVORIGEM' then
              begin
                IdMov := RetornaIdMovCRMIntegracaoRelac2(cdsCRMRELAC.FieldByName('IDMOVORIGEM').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

                cdsCRMRELAC2.FieldByName('IDMOVORIGEM').Value := IdMov;
              end
              else if cdsCRMRELAC.Fields[IndiceCampo].FieldName = 'IDMOVDESTINO' then
              begin
                IdMov := RetornaIdMovCRMIntegracaoRelac(cdsCRMRELAC.FieldByName('IDMOVDESTINO').Value, StrToInt(Copy(NomeArquivo, 1, Pos('_', NomeArquivo) - 1)));

                cdsCRMRELAC2.FieldByName('IDMOVDESTINO').Value := IdMov;
              end
              else
                cdsCRMRELAC2.FieldByName(cdsCRMRELAC.Fields[IndiceCampo].FieldName).Value := cdsCRMRELAC.FieldByName(cdsCRMRELAC.Fields[IndiceCampo].FieldName).Value;
            end;

            if (cdsCRMRELAC2.FieldByName('IDMOVORIGEM').Value <> 0) and (cdsCRMRELAC2.FieldByName('IDMOVDESTINO').Value <> 0) then
            begin
              cdsCRMRELAC2.Post;
              cdsCRMRELAC2.ApplyUpdates(-1);
            end;
          end;

          cdsCRMRELAC.Next;
          Application.ProcessMessages;
        end;

        cdsCRMRELAC.Close;
        cdsCRMRELAC2.Close;
      end;
    end
    else if Pos('CRMPESAGEM.', NomeArquivo) <> 0 then
    begin
      with dmIntegracaoCRM do
      begin
        cdsCRMPESAGEM.Close;
        qCRMPESAGEM.SQL.Clear;
        qCRMPESAGEM.SQL.Add(' SELECT A.* ' +
                               '   FROM CRMPESAGEM A ' +
                               '  WHERE 1 = 2 ');
        cdsCRMPESAGEM.Open;

        cdsCRMPESAGEM.LoadFromFile(CaminhoArquivo);

        IdPesagemIntegrado := '';

        while not cdsCRMPESAGEM.Eof do
        begin
          if not PesagemJaIntegrada(cdsCRMPESAGEM.FieldByName('IDPESAGEM').AsString, cdsCRMPESAGEM.FieldByName('CODCOLIGADA').AsString, cdsCRMPESAGEM.FieldByName('CODFILIAL').AsString) then
          begin
            cdsCRMPESAGEM2.Close;
            qCRMPESAGEM2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
            qCRMPESAGEM2.ParamByName('IDPESAGEM').Value := 0;
            cdsCRMPESAGEM2.Open;

            cdsCRMPESAGEM2.Insert;

            for IndiceCampo := 0 to Pred(cdsCRMPESAGEM.Fields.Count) do
            begin
              cdsCRMPESAGEM2.FieldByName(cdsCRMPESAGEM2.Fields[IndiceCampo].FieldName).ReadOnly := False;

              if cdsCRMPESAGEM.Fields[IndiceCampo].FieldName = 'IDPESAGEM' then
              begin
                IdPesagem := valorAutomatico('IDPESAGEM', 'C');

                AtualizaIdPesagemCRMITMMovimento(IdPesagem, (cdsCRMPESAGEM.FieldByName('IDPESAGEM').Value * -1), cdsCRMPESAGEM.FieldByName('CODFILIAL').AsInteger);

                cdsCRMPESAGEM2.FieldByName('IDPESAGEM').Value := IdPesagem;
              end
              else if cdsCRMPESAGEM.Fields[IndiceCampo].FieldName = 'IDVEICULO' then
                cdsCRMPESAGEM2.FieldByName('IDVEICULO').Value := RetornaIdVeiculoIntegracao(cdsCRMPESAGEM.FieldByName('IDVEICULO').Value, Filial)
              else if cdsCRMPESAGEM.Fields[IndiceCampo].FieldName = 'IDMOV' then
                cdsCRMPESAGEM2.FieldByName('IDMOV').Value := RetornaIdMovCRMIntegracao(cdsCRMPESAGEM.FieldByName('IDMOV').Value, Filial)
              else
                cdsCRMPESAGEM2.FieldByName(cdsCRMPESAGEM.Fields[IndiceCampo].FieldName).Value := cdsCRMPESAGEM.FieldByName(cdsCRMPESAGEM.Fields[IndiceCampo].FieldName).Value;
            end;

            ErroIntegracaoPesagem := '';

            if cdsCRMPESAGEM2.FieldByName('IDMOV').AsInteger <> 0 then
            begin
              cdsCRMPESAGEM2.Post;
              cdsCRMPESAGEM2.ApplyUpdates(-1);
            end;

            if Pos('MASTER RECORD MISSING', UpperCase(ErroIntegracaoPesagem)) <> 0 then
            begin
              IdPesagemIntegrado := IdPesagemIntegrado + cdsCRMPESAGEM.FieldByName('IDPESAGEM').AsString;

              InsertMov('CRMINTEGRACAOPESAGEM', 'CODCOLIGADAORIGEM;' +
                                                'CODFILIALORIGEM;' +
                                                'IDPESAGEMORIGEM;' +
                                                'CODCOLIGADADESTINO;' +
                                                'CODFILIALDESTINO;' +
                                                'IDPESAGEMDESTINO;' +
                                                'ERROINTEGRACAO',
                                       VarArrayOf([cdsCRMPESAGEM.FieldByName('CODCOLIGADA').Value,
                                                   Filial,
                                                   cdsCRMPESAGEM.FieldByName('IDPESAGEM').Value,
                                                   fMain.Empresa,
                                                   dmIntegracao.qParametrosIntegracao.FieldByName('CODFILIALINTEGRACAO').Value,
                                                   IdPesagem,
                                                   'S'
                                                   ]));
            end;
          end
          else
            IdPesagem := cdsCRMPESAGEM.FieldByName('IDPESAGEM').AsInteger;

          if ExistePesagem(IntToStr(IdPesagem), IntToStr(fMain.Empresa), IntToStr(Filial)) then
            try
              IdPesagemIntegrado := IdPesagemIntegrado + cdsCRMPESAGEM.FieldByName('IDPESAGEM').AsString + ',';

              InsertMov('CRMINTEGRACAOPESAGEM', 'CODCOLIGADAORIGEM;' +
                                                'CODFILIALORIGEM;' +
                                                'IDPESAGEMORIGEM;' +
                                                'CODCOLIGADADESTINO;' +
                                                'CODFILIALDESTINO;' +
                                                'IDPESAGEMDESTINO;' +
                                                'ERROINTEGRACAO',
                                       VarArrayOf([cdsCRMPESAGEM.FieldByName('CODCOLIGADA').Value,
                                                   Filial,
                                                   cdsCRMPESAGEM.FieldByName('IDPESAGEM').Value,
                                                   fMain.Empresa,
                                                   dmIntegracao.qParametrosIntegracao.FieldByName('CODFILIALINTEGRACAO').Value,
                                                   IdPesagem,
                                                   'N'
                                                   ]));
            except
            end;

          cdsCRMPESAGEM.Next;
          Application.ProcessMessages;
        end;

        Delete(IdPesagemIntegrado, Length(IdPesagemIntegrado), 1);

        if Trim(IdPesagemIntegrado) <> '' then
          geraArquivoRetornoIntegracaoPesagem(cdsCRMPESAGEM.FieldByName('CODCOLIGADA').Value, Filial, IdPesagemIntegrado);

        cdsCRMPESAGEM.Close;
        cdsCRMPESAGEM2.Close;
      end;
    end;
  end;

var i, CodFilial, QtdArquivos : Integer;
    SearchRec  : TSearchRec;
begin
  { Até 10 Filiais }
  for CodFilial := 1 to 10 do
  begin
    i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

    QtdArquivos := 0;

    while i = 0 do
    begin
      Inc(QtdArquivos);

      i := FindNext( SearchRec );
      Application.ProcessMessages;
    end;

   if fMain.pnlIntegracao.Visible then
   begin
     fMain.pbProgresso.Max := QtdArquivos;
     fMain.pbProgresso.Position := 1;
     Application.ProcessMessages;
   end;

    { Integro primeiramente os arquivos da TTRA }
    while i = 0 do
    begin
      if (Pos('TTRA.', SearchRec.Name) <> 0) then
      begin
        IntegraArquivo(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name, SearchRec.Name, CodFilial);
        DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name);

        if fMain.pnlIntegracao.Visible then
          fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;
      end;

      i := FindNext( SearchRec );
      Application.ProcessMessages;
    end;

    i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

    { Integro primeiramente os arquivos da CRMVEICULO, CRMTRANSPORTADORA, CRMMOTORISTA, FCFO para garantir integridade - Tabelas Pai }
    while i = 0 do
    begin
      if (Pos('CRMVEICULO.', SearchRec.Name) <> 0) or (Pos('CRMTRANSPORTADORA.', SearchRec.Name) <> 0) or
         (Pos('CRMMOTORISTA.', SearchRec.Name) <> 0) or (Pos('FCFO.', SearchRec.Name) <> 0) then
      begin
        IntegraArquivo(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name, SearchRec.Name, CodFilial);
        DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name);

        if fMain.pnlIntegracao.Visible then
          fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;
      end;

      i := FindNext( SearchRec );
      Application.ProcessMessages;
    end;

    i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

    { Integro primeiramente os arquivos da CRMMOVIMENTO para garantir integridade - Tabelas Pai }
    while i = 0 do
    begin
      if (Pos('CRMMOVIMENTO.', SearchRec.Name) <> 0) then
      begin
        IntegraArquivo(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name, SearchRec.Name, CodFilial);
        DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name);

        if fMain.pnlIntegracao.Visible then
          fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;
      end;

      i := FindNext( SearchRec );
      Application.ProcessMessages;
    end;

    i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

    { Integro primeiramente os arquivos da CRMVEICULO, CRMTRANSPORTADORA, CRMMOTORISTA, FCFO para garantir integridade - Tabelas Pai }
    while i = 0 do
    begin
      if (Pos('CRMITMMOVIMENTO.', SearchRec.Name) <> 0) then
      begin
        IntegraArquivo(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name, SearchRec.Name, CodFilial);
        DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name);

        if fMain.pnlIntegracao.Visible then
          fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;
      end;

      i := FindNext( SearchRec );
      Application.ProcessMessages;
    end;

    i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

    { Integro em segundo lugar os arquivos da  FCFOCONTATO para garantir integridade - Possuem tabelas filhas }
    while i = 0 do
    begin
      if (Pos('FCFOCONTATO.', SearchRec.Name) <> 0) then
      begin
        IntegraArquivo(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name, SearchRec.Name, CodFilial);
        DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name);

        if fMain.pnlIntegracao.Visible then
          fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;
      end;

      i := FindNext( SearchRec );
      Application.ProcessMessages;
    end;

    i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

    { Integro primeiramente os arquivos da TPRODUTO para garantir integridade - Tabelas Pai }
    while i = 0 do
    begin
      if (Pos('TPRODUTO.', SearchRec.Name) <> 0) then
      begin
        IntegraArquivo(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name, SearchRec.Name, CodFilial);
        DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name);

        if fMain.pnlIntegracao.Visible then
          fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;
      end;

      i := FindNext( SearchRec );
      Application.ProcessMessages;
    end;

    i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

    { Integro primeiramente os arquivos da CRMMOVIMENTO para garantir integridade - Tabelas Pai }
    while i = 0 do
    begin
      if (Pos('DCFOP.', SearchRec.Name) <> 0) then
      begin
        IntegraArquivo(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name, SearchRec.Name, CodFilial);
        DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name);

        if fMain.pnlIntegracao.Visible then
          fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;
      end;

      i := FindNext( SearchRec );
      Application.ProcessMessages;
    end;

    i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

    { Integro primeiramente os arquivos da TMOV para garantir integridade - Tabelas Pai }
    while i = 0 do
    begin
      if (Pos('TMOV.', SearchRec.Name) <> 0) then
      begin
        IntegraArquivo(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name, SearchRec.Name, CodFilial);
        DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name);

        if fMain.pnlIntegracao.Visible then
          fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;
      end;

      i := FindNext( SearchRec );
      Application.ProcessMessages;
    end;

    i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

    { Integro primeiramente os arquivos da TMOV para garantir integridade - Tabelas Pai }
    while i = 0 do
    begin
      if (Pos('TTRBMOV.', SearchRec.Name) = 0) then
      begin
        IntegraArquivo(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name, SearchRec.Name, CodFilial);
        DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name);

        if fMain.pnlIntegracao.Visible then
          fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;
      end;

      i := FindNext( SearchRec );
      Application.ProcessMessages;
    end;

    i := FindFirst( ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\*.xml', faAnyFile, SearchRec );

    { Integro os demais arquivos }
    while i = 0 do
    begin
      IntegraArquivo(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name, SearchRec.Name, CodFilial);
      DeleteFile(ExtractFilePath(Application.ExeName) + '\Integração\Recebimento\' + IntToStr(CodFilial) + '\' + SearchRec.Name);

      if fMain.pnlIntegracao.Visible then
        fMain.pbProgresso.Position := fMain.pbProgresso.Position + 1;

      i := FindNext( SearchRec );
      Application.ProcessMessages;
    end;

    { ROTINAS DE RETORNO ESPECIFICAS POIS DEPENDEM DE ALGUMAS CONSISTENCIAS EM TABELAS FILHAS }
    if Trim(IdMovIntegrado) <> '' then
      geraArquivoRetornoIntegracao(StrToInt(CodColigadaIntegrado), StrToInt(CodFilialIntegrado), IdMovIntegrado);
  end;
end;

procedure TdmIntegracao.VeriricaDiretoriosFTP;
begin
  if ftpIntegracao.Connected then
  begin
    with fMain do
    begin
      try
        ftpIntegracao.MakeDir('/webroot/integration/');
      except
      end;

      try
        ftpIntegracao.MakeDir('/webroot/integration/' + CodFilialIntegracao);
      except
      end;
    end;
  end;
end;

procedure TdmIntegracao.DesconectaFTPIntegracao;
begin
  ftpIntegracao.Disconnect;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracao(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; IdMovs: String);

  function TabelasFilhasIntegradas(IdMov, Coligada, Filial: Integer): Boolean;

    function RetornaTipoMovimento(IdMov2, Coligada2, Filial2: Integer): String;
    begin
      try
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' SELECT CODTMV FROM TMOV WHERE IDMOV = ' + IntToStr(IdMov2) + ' AND CODCOLIGADA = ' + IntToStr(Coligada2) + ' AND CODFILIAL = ' + IntToStr(Filial2));
        qAux2.Open;

        Result := qAux2.FieldByName('CODTMV').AsString;
      except
        Result := '';
      end;
    end;

  begin
    Result := True;

    with qAux do
    begin
      { TITMMOV }
      Close;
      SQL.Clear;
      SQL.Add(' SELECT * FROM TITMMOV WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(Coligada) + ' AND CODFILIAL = ' + IntToStr(Filial));
      Open;

      if IsEmpty then
      begin
        Result := False;
        Exit;
      end;

      { TITMMOVCOMPL }
(*      Close;
      SQL.Clear;
      SQL.Add(' SELECT * FROM TITMMOVCOMPL WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(Coligada) + ' AND CODFILIAL = ' + IntToStr(Filial));
      Open;

      if IsEmpty then
      begin
        Result := False;
        Exit;
      end;     *)

(*      { TITMMOVFISCAL }
      Close;
      SQL.Clear;
      SQL.Add(' SELECT * FROM TITMMOVFISCAL WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(Coligada));
      Open;

      if IsEmpty then
      begin
        Result := False;
        Exit;
      end;      *)

      { TMOVCOMPL }
      Close;
      SQL.Clear;
      SQL.Add(' SELECT * FROM TMOVCOMPL WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(Coligada));
      Open;

      if IsEmpty then
      begin
        Result := False;
        Exit;
      end;

      { TMOVFISCAL }
(*      Close;
      SQL.Clear;
      SQL.Add(' SELECT * FROM TMOVFISCAL WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(Coligada));
      Open;

      if IsEmpty then
      begin
        Result := False;
        Exit;
      end;     *)

      { TTRBMOV }
      Close;
      SQL.Clear;
      SQL.Add(' SELECT CODTRB FROM TTRBTMV WHERE CODCOLIGADA = ' + IntToStr(Coligada) + ' AND CODTMV = ' + QuotedStr(RetornaTipoMovimento(IdMov, Coligada, Filial)) +
              ' AND CODTRB NOT IN (SELECT CODTRB FROM TTRBMOV WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(Coligada) + ')');
      Open;

      if not IsEmpty then
      begin
        Result := False;
        Exit;
      end;

      { TNFEESTADUAL }
      Close;
      SQL.Clear;
      SQL.Add(' SELECT * FROM TNFEESTADUAL WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(Coligada));
      Open;

      if IsEmpty then
      begin
        Result := False;
        Exit;
      end;

(*      { TNFEESTADUALEVENT }
      Close;
      SQL.Clear;
      SQL.Add(' SELECT * FROM TNFEESTADUALEVENT WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(Coligada));
      Open;

      if IsEmpty then
      begin
        Result := False;
        Exit;
      end; *)

      { TNFEESTADUALEVENTHIST }
(*      Close;
      SQL.Clear;
      SQL.Add(' SELECT * FROM TNFEESTADUALEVENTHIST WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(Coligada));
      Open;

      if IsEmpty then
      begin
        Result := False;
        Exit;
      end;   *)

      { TNFEESTADUALHIST }
(*      Close;
      SQL.Clear;
      SQL.Add(' SELECT * FROM TNFEESTADUALHIST WHERE IDMOV = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(Coligada));
      Open;

      if IsEmpty then
      begin
        Result := False;
        Exit;
      end;       *)
    end;
  end;

begin
  with dmIntegracao do
  begin
    IdMovIntegrado := '';

    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) + ' AND CODFILIALORIGEM = ' + IntToStr(CodFilialOrigem) +
                        '    AND IDMOVORIGEM IN (' + IdMovs + ') ');
    cdsIntegracao.Open;

    while not cdsIntegracao.Eof do
    begin
      if TabelasFilhasIntegradas(cdsIntegracao.FieldByName('IDMOVDESTINO').AsInteger, CodColigadaOrigem, CodFilialOrigem) then
        cdsIntegracao.Next
      else
        cdsIntegracao.Delete;
    end;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOFILIAL.xml');

    cdsIntegracao.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoVeiculo(CodColigadaOrigem: Integer; CodFilialOrigem: Integer; IdVeiculos: String);
begin
  with dmIntegracaoCRM do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOVEICULO WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) + ' AND CODFILIALORIGEM = ' + IntToStr(CodFilialOrigem) + ' AND IDVEICULOORIGEM IN (' + IdVeiculos + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOVEICULO.xml');

    cdsIntegracao.Close;
  end;
end;

function TdmIntegracao.MovimentoJaIntegrado(IdMov, CodFilial,
  Coligada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 '    AND CODFILIALORIGEM = ' + CodFilial + ' AND IDMOVORIGEM = ' + IdMov);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

procedure TdmIntegracao.geraArquivoCRMVEICULO;
begin
  with dmIntegracaoCRM do
  begin
    cdsCRMVEICULO.Close;
    qCRMVEICULO.SQL.Clear;
    qCRMVEICULO.SQL.Add(' SELECT A.* ' +
                        '   FROM CRMVEICULO A ' +
                        '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                        '    AND A.IDVEICULO NOT IN (SELECT IDVEICULOORIGEM FROM CRMINTEGRACAOVEICULO WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');
    cdsCRMVEICULO.Open;

    if cdsCRMVEICULO.RecordCount > 0 then
      cdsCRMVEICULO.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMVEICULO.xml');

    cdsCRMVEICULO.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoCRMTRANSPORTADORA;
begin
  with dmIntegracaoCRM do
  begin
    cdsCRMTRANSPORTADORA.Close;
    qCRMTRANSPORTADORA.SQL.Clear;
    qCRMTRANSPORTADORA.SQL.Add(' SELECT A.* ' +
                               '   FROM CRMTRANSPORTADORA A ' +
                               '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                               '    AND A.CODTRANSPORTADORA NOT IN (SELECT CODTRANSPORTADORA FROM CRMINTEGRACAOTRANSPORTADORA WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');
    cdsCRMTRANSPORTADORA.Open;

    if cdsCRMTRANSPORTADORA.RecordCount > 0 then
      cdsCRMTRANSPORTADORA.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMTRANSPORTADORA.xml');

    cdsCRMTRANSPORTADORA.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoCRMVEICULOTRANSPORTADORA;
begin
  with dmIntegracaoCRM do
  begin
    cdsCRMVEICULOTRANSPORTADORA.Close;
    qCRMVEICULOTRANSPORTADORA.SQL.Clear;
    qCRMVEICULOTRANSPORTADORA.SQL.Add(' SELECT A.* ' +
                                      '   FROM CRMVEICULOTRANSPORTADORA A ' +
                                      '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                                      '    AND A.IDVEICULO NOT IN (SELECT IDVEICULOORIGEM FROM CRMINTEGRACAOVEICULO WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');
    cdsCRMVEICULOTRANSPORTADORA.Open;

    if cdsCRMVEICULOTRANSPORTADORA.RecordCount > 0 then
      cdsCRMVEICULOTRANSPORTADORA.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMVEICULOTRANSPORTADORA.xml');

    cdsCRMVEICULOTRANSPORTADORA.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoCRMMOTORISTA;
begin
  with dmIntegracaoCRM do
  begin
    cdsCRMMOTORISTA.Close;
    qCRMMOTORISTA.SQL.Clear;
    qCRMMOTORISTA.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMMOTORISTA A ' +
                          '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                          '    AND A.CODMOTORISTA NOT IN (SELECT CODMOTORISTAORIGEM FROM CRMINTEGRACAOMOTORISTA WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');
    cdsCRMMOTORISTA.Open;

    if cdsCRMMOTORISTA.RecordCount > 0 then
      cdsCRMMOTORISTA.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMMOTORISTA.xml');

    cdsCRMMOTORISTA.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoCRMMOVIMENTO;
begin
  with dmIntegracaoCRM do
  begin
    cdsCRMMOVIMENTO.Close;
    qCRMMOVIMENTO.SQL.Clear;
    qCRMMOVIMENTO.SQL.Add(' SELECT A.* ' +
                          '   FROM CRMMOVIMENTO A ' +
                          '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                          '    AND A.STATUS = ''F'' ' +
                          '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL2 WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');

    if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
      qCRMMOVIMENTO.SQL.Add(' AND A.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

    cdsCRMMOVIMENTO.Open;

    if cdsCRMMOVIMENTO.RecordCount > 0 then
      cdsCRMMOVIMENTO.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMMOVIMENTO.xml');

    cdsCRMMOVIMENTO.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoCRMITMMOVIMENTO;
begin
  with dmIntegracaoCRM do
  begin
    cdsCRMITMMOVIMENTO.Close;
    qCRMITMMOVIMENTO.SQL.Clear;
    qCRMITMMOVIMENTO.SQL.Add(' SELECT A.* ' +
                             '   FROM CRMITMMOVIMENTO A, CRMMOVIMENTO B ' +
                             '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                             '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                             '    AND A.IDMOV = B.IDMOV ' +
                             '    AND B.STATUS = ''F'' ' +
                             '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL2 WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');

    if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
      qCRMITMMOVIMENTO.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

    cdsCRMITMMOVIMENTO.Open;

    if cdsCRMITMMOVIMENTO.RecordCount > 0 then
      cdsCRMITMMOVIMENTO.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMITMMOVIMENTO.xml');

    cdsCRMITMMOVIMENTO.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoCRMPESAGEM;
begin
  with dmIntegracaoCRM do
  begin
    cdsCRMPESAGEM.Close;
    qCRMPESAGEM.SQL.Clear;
    qCRMPESAGEM.SQL.Add(' SELECT A.* ' +
                        '   FROM CRMPESAGEM A ' +
                        '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                        '    AND A.IDPESAGEM NOT IN (SELECT IDPESAGEMORIGEM FROM CRMINTEGRACAOPESAGEM WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');

    if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
      qCRMPESAGEM.SQL.Add(' AND A.DATACRIACAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

    cdsCRMPESAGEM.Open;

    if cdsCRMPESAGEM.RecordCount > 0 then
      cdsCRMPESAGEM.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMPESAGEM.xml');

    cdsCRMPESAGEM.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoCRMRELAC;
begin
  with dmIntegracaoCRM do
  begin
    cdsCRMRELAC.Close;
    qCRMRELAC.SQL.Clear;
    qCRMRELAC.SQL.Add(' SELECT A.* ' +
                      '   FROM CRMRELAC A, CRMMOVIMENTO B ' +
                      '  WHERE A.CODCOLORIGEM = ' + IntToStr(fMain.Empresa) +
                      '    AND A.CODCOLORIGEM = B.CODCOLIGADA ' +
                      '    AND A.IDMOVORIGEM = B.IDMOV ' +
                      '    AND B.STATUS = ''F'' ' +
                      '    AND A.IDMOVORIGEM NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL2 WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');

    if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
      qCRMRELAC.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

    cdsCRMRELAC.Open;

    if cdsCRMRELAC.RecordCount > 0 then
      cdsCRMRELAC.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMRELAC.xml');

    cdsCRMRELAC.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoCRMLANCAMENTO;
begin
  with dmIntegracaoCRM do
  begin
    cdsCRMLANCAMENTO.Close;
    qCRMLANCAMENTO.SQL.Clear;
    qCRMLANCAMENTO.SQL.Add(' SELECT A.* ' +
                           '   FROM CRMLANCAMENTO A ' +
                           '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                           '    AND A.IDLAN NOT IN (SELECT IDLANORIGEM FROM CRMINTEGRACAOLANCAMENTO WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');

    if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
      qCRMLANCAMENTO.SQL.Add(' AND A.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)) +
                             ' AND A.IDMOV IN (SELECT IDMOV ' +
                             '                   FROM TMOV ' +
                             '                  WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                             '                    AND CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'') ' +
                             '                    AND A.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)) + ')');

    cdsCRMLANCAMENTO.Open;

    if cdsCRMLANCAMENTO.RecordCount > 0 then
      cdsCRMLANCAMENTO.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMLANCAMENTO.xml');

    cdsCRMLANCAMENTO.Close;
  end;
end;

function TdmIntegracao.VeiculoJaIntegrado(IdVeiculo,
  Coligada, CodFilial: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOVEICULO WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 '    AND CODFILIALORIGEM = ' + CodFilial +
                 '    AND IDVEICULOORIGEM = ' + IdVeiculo);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

function TdmIntegracao.TransportadoraJaIntegrada(CodTra,
  Coligada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOTRANSPORTADORA WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 '    AND CODTRANSPORTADORAORIGEM = ' + CodTra);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

function TdmIntegracao.MotoristaJaIntegrado(CodMot,
  Coligada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOMOTORISTA WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 '    AND CODMOTORISTAORIGEM = ' + CodMot);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoTransportadora(
  CodColigadaOrigem, CodFilialOrigem: Integer; CodTransportadoras: String);
begin
  with dmIntegracaoCRM do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOTRANSPORTADORA WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) + ' AND CODTRANSPORTADORAORIGEM IN (' + CodTransportadoras + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOTRANSPORTADORA.xml');

    cdsIntegracao.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoMotorista(
  CodColigadaOrigem, CodFilialOrigem: Integer; CodMotoristas: String);
begin
  with dmIntegracaoCRM do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOMOTORISTA WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) + ' AND CODMOTORISTAORIGEM IN (' + CodMotoristas + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOMOTORISTA.xml');

    cdsIntegracao.Close;
  end;
end;

function TdmIntegracao.ExisteMovimento(IdMovimento,
  CodigoColigada: String): Boolean;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM TMOV WHERE CODCOLIGADA = ' + CodigoColigada +
               '    AND IDMOV = ' + IdMovimento);
  qAux.Open;

  Result := not qAux.IsEmpty;
end;

function TdmIntegracao.ExisteMovimentoCRM(IdMovimento,
  CodigoColigada: String): Boolean;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + CodigoColigada +
               '    AND IDMOV = ' + IdMovimento);
  qAux.Open;

  Result := not qAux.IsEmpty;
end;

function TdmIntegracao.ExistePesagem(IdPesagem,
  CodigoColigada, CodigoFilial: String): Boolean;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM CRMPESAGEM WHERE CODCOLIGADA = ' + CodigoColigada +
               '    AND CODFILIAL = '  + CodigoFilial +
               '    AND IDPESAGEM = ' + IdPesagem);
  qAux.Open;

  Result := not qAux.IsEmpty;
end;

function TdmIntegracao.ExisteMotorista(CodigoMotorista, CodigoColigada: String): Boolean;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM CRMMOTORISTA WHERE CODCOLIGADA = ' + CodigoColigada +
               '    AND CODMOTORISTA = ' + QuotedStr(CodigoMotorista));
  qAux.Open;

  Result := not qAux.IsEmpty;
end;

function TdmIntegracao.ExisteTransportadora(CodigoTra, CodigoColigada: String): Boolean;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM TTRA WHERE CODCOLIGADA = ' + CodigoColigada +
               '    AND CODTRA = ' + QuotedStr(CodigoTra));
  qAux.Open;

  Result := not qAux.IsEmpty;
end;

function TdmIntegracao.ExisteTransportadoraCRM(CodigoTra, CodigoColigada: String): Boolean;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM CRMTRANSPORTADORA WHERE CODCOLIGADA = ' + CodigoColigada +
               '    AND CODTRA = ' + QuotedStr(CodigoTra));
  qAux.Open;

  Result := not qAux.IsEmpty;
end;

procedure TdmIntegracao.geraArquivoFCFO;
begin
  cdsFCFO.Close;
  qFCFO.SQL.Clear;
  qFCFO.SQL.Add(' SELECT A.* ' +
                '   FROM FCFO A ' +
                '  WHERE ((A.CODCOLIGADA = 0) OR (A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '))' +
                '    AND ((A.CODCFO NOT IN (SELECT CODCFOORIGEM FROM CRMINTEGRACAOCLIENTE WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ')) OR ' +
                '         (A.CODCFO IN ( SELECT SA.CODCFO ' +
                '                          FROM FCFOHISTORICO SA ' +
                '                         WHERE ((SA.CODCOLIGADA = 0) OR (SA.CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '))' +
                '                           AND SA.IDHISTORICO NOT IN (SELECT IDHISTORICOORIGEM FROM CRMINTEGRACAOCLIENTEHISTORICO WHERE CODCFOORIGEM = SA.CODCFO AND CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' );

  if Trim(dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString) <> '' then
    qFCFO.SQL.Add(' AND A.CODCFO >= ' + dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString);

  qFCFO.SQL.Add(')))' );

  if Trim(dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString) <> '' then
    qFCFO.SQL.Add(' AND A.CODCFO >= ' + dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString);

  cdsFCFO.Open;

  if cdsFCFO.RecordCount > 0 then
    cdsFCFO.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFO.xml');

  cdsFCFO.Close;
end;

procedure TdmIntegracao.geraArquivoFCFOCOMPL;
begin
  cdsFCFOCOMPL.Close;
  qFCFOCOMPL.SQL.Clear;
  qFCFOCOMPL.SQL.Add(' SELECT A.* ' +
                     '   FROM FCFOCOMPL A ' +
                     '  WHERE ((A.CODCOLIGADA = 0) OR (A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '))' +
                     '    AND A.CODCFO NOT IN (SELECT CODCFOORIGEM FROM CRMINTEGRACAOCLIENTE WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' );

  if Trim(dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString) <> '' then
    qFCFOCOMPL.SQL.Add(' AND A.CODCFO >= ' + dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString);

  cdsFCFOCOMPL.Open;

  if cdsFCFOCOMPL.RecordCount > 0 then
    cdsFCFOCOMPL.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFOCOMPL.xml');

  cdsFCFOCOMPL.Close;
end;

procedure TdmIntegracao.geraArquivoFCFOCONT;
begin
  cdsFCFOCONT.Close;
  qFCFOCONT.SQL.Clear;
  qFCFOCONT.SQL.Add(' SELECT A.* ' +
                    '   FROM FCFOCONT A ' +
                    '  WHERE ((A.CODCOLIGADA = 0) OR (A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '))' +
                    '    AND A.CODCFO NOT IN (SELECT CODCFOORIGEM FROM CRMINTEGRACAOCLIENTE WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' );

  if Trim(dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString) <> '' then
    qFCFOCONT.SQL.Add(' AND A.CODCFO >= ' + dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString);

  cdsFCFOCONT.Open;

  if cdsFCFOCONT.RecordCount > 0 then
    cdsFCFOCONT.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFOCONT.xml');

  cdsFCFOCONT.Close;
end;

procedure TdmIntegracao.geraArquivoFCFOCONTATO;
begin
  cdsFCFOCONTATO.Close;
  qFCFOCONTATO.SQL.Clear;
  qFCFOCONTATO.SQL.Add(' SELECT A.* ' +
                       '   FROM FCFOCONTATO A ' +
                       '  WHERE ((A.CODCOLIGADA = 0) OR (A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '))' +
                       '    AND A.CODCFO NOT IN (SELECT CODCFOORIGEM FROM CRMINTEGRACAOCLIENTE WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' );

  if Trim(dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString) <> '' then
    qFCFOCONTATO.SQL.Add(' AND A.CODCFO >= ' + dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString);

  cdsFCFOCONTATO.Open;

  if cdsFCFOCONTATO.RecordCount > 0 then
    cdsFCFOCONTATO.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFOCONTATO.xml');

  cdsFCFOCONTATO.Close;
end;

procedure TdmIntegracao.geraArquivoFCFOCONTATOCOMPL;
begin
  cdsFCFOCONTATOCOMPL.Close;
  qFCFOCONTATOCOMPL.SQL.Clear;
  qFCFOCONTATOCOMPL.SQL.Add(' SELECT A.* ' +
                            '   FROM FCFOCONTATOCOMPL A ' +
                            '  WHERE ((A.CODCOLIGADA = 0) OR (A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '))' +
                            '    AND A.CODCFO NOT IN (SELECT CODCFOORIGEM FROM CRMINTEGRACAOCLIENTE WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' );

  if Trim(dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString) <> '' then
    qFCFOCONTATOCOMPL.SQL.Add(' AND A.CODCFO >= ' + dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString);

  cdsFCFOCONTATOCOMPL.Open;

  if cdsFCFOCONTATOCOMPL.RecordCount > 0 then
    cdsFCFOCONTATOCOMPL.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFOCONTATOCOMPL.xml');

  cdsFCFOCONTATOCOMPL.Close;
end;

procedure TdmIntegracao.geraArquivoFCFODEF;
begin
  cdsFCFODEF.Close;
  qFCFODEF.SQL.Clear;
  qFCFODEF.SQL.Add(' SELECT A.* ' +
                   '   FROM FCFODEF A ' +
                   '  WHERE ((A.CODCOLIGADA = 0) OR (A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '))' +
                   '    AND A.CODCFO NOT IN (SELECT CODCFOORIGEM FROM CRMINTEGRACAOCLIENTE WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' );

  if Trim(dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString) <> '' then
    qFCFODEF.SQL.Add(' AND A.CODCFO >= ' + dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString);

  cdsFCFODEF.Open;

  if cdsFCFODEF.RecordCount > 0 then
    cdsFCFODEF.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFODEF.xml');

  cdsFCFODEF.Close;
end;

procedure TdmIntegracao.geraArquivoFCFOHISTORICO;
begin
  cdsFCFOHISTORICO.Close;
  qFCFOHISTORICO.SQL.Clear;
  qFCFOHISTORICO.SQL.Add(' SELECT A.* ' +
                         '   FROM FCFOHISTORICO A ' +
                         '  WHERE ((A.CODCOLIGADA = 0) OR (A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '))' +
                         '    AND A.IDHISTORICO NOT IN (SELECT IDHISTORICOORIGEM FROM CRMINTEGRACAOCLIENTEHISTORICO WHERE CODCFOORIGEM = A.CODCFO AND CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' );

  if Trim(dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString) <> '' then
    qFCFOHISTORICO.SQL.Add(' AND A.CODCFO >= ' + dmIntegracao.qParametrosIntegracao.FieldByName('CODIGOCFOINTEGRACAO').AsString);

  cdsFCFOHISTORICO.Open;

  if cdsFCFOHISTORICO.RecordCount > 0 then
    cdsFCFOHISTORICO.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FCFOHISTORICO.xml');

  cdsFCFOHISTORICO.Close;
end;

function TdmIntegracao.ClienteJaIntegrado(CodigoCFO,
  CodigoColigada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOCLIENTE WHERE CODCOLIGADAORIGEM = ' + CodigoColigada +
                 ' AND CODCFOORIGEM = ' + QuotedStr(CodigoCFO));
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

function TdmIntegracao.ExisteCliente(CodigoCFO,
  CodigoColigada: String): Boolean;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM FCFO WHERE CODCOLIGADA = ' + CodigoColigada +
               '    AND CODCFO = ' + QuotedStr(CodigoCFO));
  qAux.Open;

  Result := not qAux.IsEmpty;
end;

procedure TdmIntegracao.dspTMOV2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TMOV - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTMOVCOMPL2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TMOVCOMPL - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTMOVFISCAL2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TMOVFISCAL - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTTRBMOV2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TTRBMOV - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTITMMOV2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TITMMOV - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTITMMOVCOMPL2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TITMMOVCOMPL - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTITMMOVHISTORICO2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TITMMOVHISTORICO - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTITMMOVFISCAL2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TITMMOVFISCAL - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTITMMOVRATCCU2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TITMMOVRATCCU - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTNFEESTADUAL2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TNFEESTADUAL - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTNFEESTADUALEVENT2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TNFEESTADUALEVENT - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTNFEESTADUALHIST2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TNFEESTADUALHIST - ' + e.Message;
    Application.ProcessMessages;
  end;
end;
      
procedure TdmIntegracao.dspFCFO2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro FCFO - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspFCFOCOMPL2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro FCFOCOMPL - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspFCFOCONT2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro FCFOCONT - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspFCFOCONTATO2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro FCFOCONTATO - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspFCFOCONTATOCOMPL2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro FCFOCONTATOCOMPL - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspFCFODEF2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro FCFODEF - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspFCFOHISTORICO2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro FCFOHISTORICO - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoCliente(
  CodColigadaOrigem: Integer; CodFilialOrigem: Integer; CodCFOs: String);
begin
  with dmIntegracao do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOCLIENTE WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) +
                         '    AND CODCFOORIGEM IN (' + CodCFOs + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOCLIENTE.xml');

    cdsIntegracao.Close;
  end;
end;

function TdmIntegracao.VeiculoTransportadoraJaIntegrado(IdVeiculo, CodTra,
  Coligada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOVEICULOTRANSPORTADORA WHERE CODCOLIGADAORIGEM = ' + Coligada +
               '    AND IDVEICULOORIGEM = ' + IdVeiculo + ' AND CODTRANSPORTADORAORIGEM = ' + CodTra);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

function TdmIntegracao.RetornaIdVeiculoPara(Coligada, CodFilial,
  IdVeiculo: Integer): Integer;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOVEICULO WHERE CODCOLIGADAORIGEM = ' + IntToStr(Coligada) +
               ' AND CODFILIALORIGEM = ' + IntToStr(CodFilial) +
               ' AND IDVEICULOORIGEM = ' + IntToStr(IdVeiculo));
  qAux.Open;

  Result := qAux.FieldByName('IDVEICULODESTINO').AsInteger;
end;

function TdmIntegracao.RetornaCodTransportadoraPara(Coligada: Integer;
  CodTra: String): String;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOTRANSPORTADORA WHERE CODCOLIGADAORIGEM = ' + IntToStr(Coligada) +
               ' AND CODTRANSPORTADORAORIGEM = ' + CodTra);
  qAux.Open;

  Result := qAux.FieldByName('CODTRANSPORTADORADESTINO').AsString;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoVeiculoTransportadora(
  CodColigadaOrigem: Integer; CodFilialOrigem: Integer; IdVeiculos: String);
begin
  with dmIntegracaoCRM do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOVEICULOTRANSPORTADORA WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) + ' AND IDVEICULOORIGEM IN (' + IdVeiculos + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOVEICULOTRANSPORTADORA.xml');

    cdsIntegracao.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoLancamento(
  CodColigadaOrigem, CodFilialOrigem: Integer; CodLancamentos: String);
begin
  with dmIntegracaoCRM do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOLANCAMENTO WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) + ' AND IDMOVORIGEM IN (' + CodLancamentos + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOLANCAMENTO.xml');

    cdsIntegracao.Close;
  end;
end;

function TdmIntegracao.LancamentoJaIntegrado(IdLan, Coligada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOLANCAMENTO WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 ' AND IDLANORIGEM = ' + IdLan);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

function TdmIntegracao.MovimentoCRMJaIntegrado(IdMov, CodFilial,
  Coligada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOFILIAL2 WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 '    AND CODFILIALORIGEM = ' + CodFilial + ' AND IDMOVORIGEM = ' + IdMov);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoMovimento(
  CodColigadaOrigem, CodFilialOrigem: Integer; CodLancamentos: String);
begin
  with dmIntegracaoCRM do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOFILIAL2 WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) + ' AND CODFILIALORIGEM = ' + IntToStr(CodFilialOrigem) +
                        '    AND IDMOVORIGEM IN (' + CodLancamentos + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOMOVIMENTO.xml');

    cdsIntegracao.Close;
  end;
end;

procedure TdmIntegracao.geraArquivoTMOVHISTORICO;
begin
  cdsTMOVHISTORICO.Close;
  qTMOVHISTORICO.SQL.Clear;
  qTMOVHISTORICO.SQL.Add(' SELECT A.* ' +
                         '   FROM TMOVHISTORICO A, TMOV B ' +
                         '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                         '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                         '    AND A.IDMOV = B.IDMOV ' +
                         '    AND B.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                         '    AND A.IDMOV NOT IN (SELECT IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' +
                         '    AND A.IDMOV IN (SELECT IDMOV FROM TNFEESTADUAL WHERE STATUS IN (''A'', ''C'', ''W'') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTMOVHISTORICO.SQL.Add(' AND B.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsTMOVHISTORICO.Open;

  if cdsTMOVHISTORICO.RecordCount > 0 then
    cdsTMOVHISTORICO.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TMOVHISTORICO.xml');

  cdsTMOVHISTORICO.Close;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoPesagem(
  CodColigadaOrigem, CodFilialOrigem: Integer; IdPesagens: String);
begin
  with dmIntegracaoCRM do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOPESAGEM WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) + ' AND CODFILIALORIGEM = ' + IntToStr(CodFilialOrigem) + ' AND IDPESAGEMORIGEM IN (' + IdPesagens + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOPESAGEM.xml');

    cdsIntegracao.Close;
  end;
end;

function TdmIntegracao.PesagemJaIntegrada(IdPesagem, Coligada, CodFilial: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOPESAGEM WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 '    AND CODFILIALORIGEM = ' + CodFilial +
                 '    AND IDPESAGEMORIGEM = ' + IdPesagem);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

procedure TdmIntegracao.geraArquivoTTRA;
begin
  cdsTTRA.Close;
  qTTRA.SQL.Clear;
  qTTRA.SQL.Add(' SELECT A.* ' +
                '   FROM TTRA A ' +
                '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                '    AND A.CODTRA NOT IN (SELECT CODTRAORIGEM FROM CRMINTEGRACAOTTRA WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ' );
  cdsTTRA.Open;

  if cdsTTRA.RecordCount > 0 then
    cdsTTRA.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TTRA.xml');

  cdsTTRA.Close;
end;

function TdmIntegracao.TransportadoraTTRAJaIntegrada(CodigoTRA,
  CodigoColigada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOTTRA WHERE CODCOLIGADAORIGEM = ' + CodigoColigada +
                 ' AND CODTRAORIGEM = ' + QuotedStr(CodigoTRA));
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoTTRA(CodColigadaOrigem,
  CodFilialOrigem: Integer; CodTRAs: String);
begin
  with dmIntegracao do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOTTRA WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) +
                        '    AND CODTRAORIGEM IN (' + CodTRAs + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOTTRA.xml');

    cdsIntegracao.Close;
  end;
end;

function TdmIntegracao.RetornaIdEvento(IdEvento,
  Coligada, CodFilial: Integer): Integer;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOEVENTO WHERE CODCOLIGADAORIGEM = ' + IntToStr(Coligada) +
               ' AND CODFILIALORIGEM = ' + IntToStr(CodFilial) +
               ' AND IDEVENTOORIGEM = ' + IntToStr(IdEvento));
  qAux.Open;

  Result := qAux.FieldByName('IDEVENTODESTINO').AsInteger;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoEvento(
  CodColigadaOrigem, CodFilialOrigem: Integer; IdEventos: String);
begin
  with dmIntegracao do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOEVENTO WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) + ' AND CODFILIALORIGEM = ' + IntToStr(CodFilialOrigem) +
                        '    AND IDEVENTOORIGEM IN (' + IdEventos + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOEVENTO.xml');

    cdsIntegracao.Close;
  end;
end;

function TdmIntegracao.EventoJaIntegrado(IdEvento, CodFilial,
  Coligada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOEVENTO WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 '    AND CODFILIALORIGEM = ' + CodFilial + ' AND IDEVENTOORIGEM = ' + IdEvento);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

function TdmIntegracao.ExisteEvento(IdEvento, CodigoColigada,
  CodFilial: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM TNFEESTADUALEVENT WHERE CODCOLIGADA = ' + CodigoColigada +
                 '    AND IDEVENTO = ' + IdEvento);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := False;
  end;
end;

function TdmIntegracao.StatusDiferente(Status, IdMov, CodFilial,
  Coligada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 '    AND CODFILIALORIGEM = ' + CodFilial + ' AND IDMOVORIGEM = ' + IdMov +
                 '    AND STATUSORIGEM <> ' + QuotedStr(Status));
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := False;
  end;
end;

function TdmIntegracao.StatusDiferente2(Status, IdMov, CodFilial,
  Coligada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 '    AND CODFILIALORIGEM = ' + CodFilial + ' AND IDMOVORIGEM = ' + IdMov +
                 '    AND STATUSORIGEM = ' + QuotedStr(Status));
    qAux.Open;

    Result := qAux.IsEmpty;
  except
    Result := False;
  end;
end;

function TdmIntegracao.HistoricoClienteJaIntegrado(CodigoCFO, IdHistorico,
  CodigoColigada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOCLIENTEHISTORICO WHERE CODCOLIGADAORIGEM = ' + CodigoColigada +
                 ' AND IDHISTORICOORIGEM = ' + IdHistorico + ' AND CODCFOORIGEM = ' + QuotedStr(CodigoCFO));
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoClienteHistorico(
  CodColigadaOrigem, CodFilialOrigem: Integer; IdHistoricos: String);
begin
  with dmIntegracao do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOCLIENTEHISTORICO WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) +
                        '    AND IDHISTORICOORIGEM IN (' + IdHistoricos + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAO_CLIENTEHISTORICO.xml');

    cdsIntegracao.Close;
  end;
end;

function TdmIntegracao.TrocadeArquivosFTP: Boolean;
begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  Result := DM.qParTotal.FieldByName('ENVIAARQUIVOSFTP').AsString = 'S';

  DM.qParTotal.Close;
end;

procedure TdmIntegracao.dspTMOVHISTORICO2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TMOVHISTORICO - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTNFEESTADUALEVENTHIST2UpdateError(
  Sender: TObject; DataSet: TCustomClientDataSet; E: EUpdateError;
  UpdateKind: TUpdateKind; var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TNFEESTADUALEVENTHIST - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTTRA2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TTRA - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspIntegracaoUpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro Integração - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspIntegracao2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro Integração II - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.geraArquivoTPRODUTO;
begin
  cdsTPRODUTO.Close;
  qTPRODUTO.SQL.Clear;
  qTPRODUTO.SQL.Add(' SELECT A.* ' +
                    '   FROM TPRODUTO A ' +
                    '  WHERE A.CODCOLPRD = ' + IntToStr(fMain.Empresa) +
                    '    AND A.INATIVO = 0 ' +
                    '    AND A.IDPRD NOT IN (SELECT IDPRDORIGEM FROM CRMINTEGRACAOTPRODUTO WHERE CODCOLPRDORIGEM = ' + IntToStr(fMain.Empresa) + ') ' );
  cdsTPRODUTO.Open;

  if cdsTPRODUTO.RecordCount > 0 then
    cdsTPRODUTO.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TPRODUTO.xml');

  cdsTPRODUTO.Close;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoTPRODUTO(CodColigadaOrigem: Integer;
  CodFilialOrigem: Integer; CodProdutos: String);
begin
  with dmIntegracao do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOTPRODUTO WHERE CODCOLPRDORIGEM = ' + IntToStr(CodColigadaOrigem) +
                        '    AND CODIGOPRD IN (' + CodProdutos + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOTPRODUTO.xml');

    cdsIntegracao.Close;
  end;
end;

function TdmIntegracao.ProdutoJaIntegrado(CodigoPRD,
  CodigoColigada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOTPRODUTO WHERE CODCOLPRDORIGEM = ' + CodigoColigada +
                 ' AND CODIGOPRD = ' + QuotedStr(CodigoPRD));
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

procedure TdmIntegracao.dspTPRODUTO2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TPRODUTO - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

function TdmIntegracao.ExisteProduto(CodigoPrd,
  CodigoColigada: String): Boolean;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM TPRODUTO WHERE CODCOLPRD = ' + CodigoColigada +
               '    AND CODIGOPRD = ' + QuotedStr(CodigoPrd));
  qAux.Open;

  Result := not qAux.IsEmpty;
end;

procedure TdmIntegracao.geraArquivoTPRDCOMPL;
begin
  cdsTPRDCOMPL.Close;
  qTPRDCOMPL.SQL.Clear;
  qTPRDCOMPL.SQL.Add(' SELECT A.* ' +
                     '   FROM TPRDCOMPL A, TPRODUTO B ' +
                     '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                     '    AND A.CODCOLIGADA = B.CODCOLPRD ' +
                     '    AND A.IDPRD = B.IDPRD ' +
                     '    AND A.IDPRD NOT IN (SELECT IDPRDORIGEM FROM CRMINTEGRACAOTPRODUTO WHERE CODCOLPRDORIGEM = ' + IntToStr(fMain.Empresa) + ') ');
  cdsTPRDCOMPL.Open;

  if cdsTPRDCOMPL.RecordCount > 0 then
    cdsTPRDCOMPL.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TPRDCOMPL.xml');

  cdsTPRDCOMPL.Close;
end;

procedure TdmIntegracao.dspTPRDCOMPL2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TPRDCOMPL - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.geraArquivoDCFOP;
begin
  cdsDCFOP.Close;
  qDCFOP.SQL.Clear;
  qDCFOP.SQL.Add(' SELECT A.* ' +
                 '   FROM DCFOP A ' +
                 '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 '    AND A.CODNAT NOT IN (SELECT CODNAT FROM CRMINTEGRACAODCFOP WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') ' );
  cdsDCFOP.Open;

  if cdsDCFOP.RecordCount > 0 then
    cdsDCFOP.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'DCFOP.xml');

  cdsDCFOP.Close;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoDCFOP(
  CodColigadaOrigem, CodFilialOrigem: Integer; CodNats: String);
begin
  with dmIntegracao do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAODCFOP WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) +
                        '    AND CODNAT IN (' + CodNats + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAODCFOP.xml');

    cdsIntegracao.Close;
  end;
end;

function TdmIntegracao.ExisteNatureza(CodigoNat,
  CodigoColigada: String): Boolean;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM DCFOP WHERE CODCOLIGADA = ' + CodigoColigada +
               '    AND CODNAT = ' + QuotedStr(CodigoNat));
  qAux.Open;

  Result := not qAux.IsEmpty;
end;

procedure TdmIntegracao.dspDCFOP2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro DCFOP - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

function TdmIntegracao.NaturezaJaIntegrada(CodNat,
  CodigoColigada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAODCFOP WHERE CODCOLIGADAORIGEM = ' + CodigoColigada +
                 ' AND CODNAT = ' + QuotedStr(CodNat));
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

procedure TdmIntegracao.geraArquivoFLAN;
begin
  cdsFLAN.Close;
  qFLAN.SQL.Clear;
  qFLAN.SQL.Add(' SELECT A.* ' +
                '   FROM FLAN A ' +
                '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
//                '    AND A.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                '    AND A.IDLAN NOT IN (SELECT IDLANORIGEM FROM CRMINTEGRACAOFLAN WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qFLAN.SQL.Add(' AND A.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)));

  cdsFLAN.Open;

  if cdsFLAN.RecordCount > 0 then
    cdsFLAN.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FLAN.xml');

  cdsFLAN.Close;
end;

procedure TdmIntegracao.geraArquivoFLANCOMPL;
begin
  cdsFLANCOMPL.Close;
  qFLANCOMPL.SQL.Clear;
  qFLANCOMPL.SQL.Add(' SELECT A.* ' +
                     '   FROM FLANCOMPL A ' +
                     '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
//                '    AND A.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'', ''2.2.30'', ''2.2.50'', ''2.2.51'', ''2.2.52'', ''2.2.61'')' +
                     '    AND A.IDLAN NOT IN (SELECT IDLANORIGEM FROM CRMINTEGRACAOFLAN WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qFLANCOMPL.SQL.Add('    AND A.IDLAN IN (SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + 
                       '                      AND DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)) + ')');

  cdsFLANCOMPL.Open;

  if cdsFLANCOMPL.RecordCount > 0 then
    cdsFLANCOMPL.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'FLANCOMPL.xml');

  cdsFLANCOMPL.Close;
end;

procedure TdmIntegracao.geraArquivoTMOVLAN;
begin
  cdsTMOVLAN.Close;
  qTMOVLAN.SQL.Clear;
  qTMOVLAN.SQL.Add(' SELECT A.* ' +
                   '   FROM TMOVLAN A ' +
                   '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '    AND A.IDLAN NOT IN (SELECT IDLANORIGEM FROM CRMINTEGRACAOTMOVLAN WHERE CODCOLIGADAORIGEM = ' + IntToStr(fMain.Empresa) + ') ');

  if dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').AsVariant <> Null then
    qTMOVLAN.SQL.Add(' AND A.IDLAN IN (SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmIntegracao.qParametrosIntegracao.FieldByName('DATAINICIALINTEGRACAO').Value)) + ')');

  cdsTMOVLAN.Open;

  if cdsTMOVLAN.RecordCount > 0 then
    cdsTMOVLAN.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + CodFilialIntegracao + '\' + CodFilialIntegracao + '_' + FormatDateTime('YYYYMMDD', Now) + 'TMOVLAN.xml');

  cdsTMOVLAN.Close;
end;

procedure TdmIntegracao.dspFLAN2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro FLAN - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspFLANCOMPL2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro FLANCOMPL - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.dspTMOVLAN2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro TMOVLAN - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

function TdmIntegracao.LancamentoFLANJaIntegrado(IdLan, Coligada,
  CodFilial: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOFLAN WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 ' AND CODFILIALORIGEM = ' + CodFilial +
                 ' AND IDLANORIGEM = ' + IdLan);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

function TdmIntegracao.ExisteLancamento(IdLancamento,
  CodigoColigada: String): Boolean;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM FLAN WHERE CODCOLIGADA = ' + CodigoColigada +
               '    AND IDLAN = ' + IdLancamento);
  qAux.Open;

  Result := not qAux.IsEmpty;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoLancamentoFlan(
  CodColigadaOrigem, CodFilialOrigem: Integer; CodLancamentos: String);
begin
  with dmIntegracaoCRM do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOFLAN WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) + ' AND IDLANORIGEM IN (' + CodLancamentos + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOFLAN.xml');

    cdsIntegracao.Close;
  end;
end;

function TdmIntegracao.LancamentoTMOVLANJaIntegrado(IdMov, IdLan,
  Coligada: String): Boolean;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMINTEGRACAOTMOVLAN WHERE CODCOLIGADAORIGEM = ' + Coligada +
                 ' AND IDMOVORIGEM = ' + IdMov +
                 ' AND IDLANORIGEM = ' + IdLan);
    qAux.Open;

    Result := not qAux.IsEmpty;
  except
    Result := True;
  end;
end;

function TdmIntegracao.ExisteRegistroTMOVLAN(IdMov, IdLan,
  CodigoColigada: String): Boolean;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM TMOVLAN WHERE CODCOLIGADA = ' + CodigoColigada +
               '    AND IDMOV = ' + IdMov +
               '    AND IDLAN = ' + IdLan);
  qAux.Open;

  Result := not qAux.IsEmpty;
end;

procedure TdmIntegracao.geraArquivoRetornoIntegracaoLancamentoTMOVLAN(
  CodColigadaOrigem: Integer; CodFilialOrigem: Integer; IdMovs: String);
begin
  with dmIntegracaoCRM do
  begin
    cdsIntegracao.Close;
    qIntegracao.SQL.Clear;
    qIntegracao.SQL.Add(' SELECT * FROM CRMINTEGRACAOTMOVLAN WHERE CODCOLIGADAORIGEM = ' + IntToStr(CodColigadaOrigem) + ' AND IDMOVORIGEM IN (' + IdMovs + ') ');
    cdsIntegracao.Open;

    if cdsIntegracao.RecordCount > 0 then
      cdsIntegracao.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(CodFilialOrigem) + '\' + IntToStr(CodFilialOrigem) + '_' + FormatDateTime('YYYYMMDD', Now) + 'CRMINTEGRACAOTMOVLAN.xml');

    cdsIntegracao.Close;
  end;
end;

procedure TdmIntegracao.dspRetornoDLAF2UpdateError(Sender: TObject;
  DataSet: TCustomClientDataSet; E: EUpdateError; UpdateKind: TUpdateKind;
  var Response: TResolverResponse);
begin
  if fMain.pnlIntegracao.Visible then
  begin
    fMain.lbStatusAtualIntegracao.Caption := 'Erro DLAF - ' + e.Message;
    Application.ProcessMessages;
  end;
end;

procedure TdmIntegracao.geraArquivoRetornoDLAF(Filial: Integer);
var IdMovOrigem : Integer;

  function RetornaIdMovIntegracao(IdMovDestino: Integer; CodFilialOriginal: Integer): Integer;
  begin
    with dmIntegracao do
    begin
      qAux.Close;
      qAux.SQL.Clear;

      if CodFilialOriginal <> 0 then
        qAux.SQL.Add(' SELECT ISNULL(IDMOVORIGEM, 0) IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDMOVDESTINO = ' + IntToStr(IdMovDestino) + ' AND CODFILIALORIGEM = ' + IntToStr(CodFilialOriginal))
      else
        qAux.SQL.Add(' SELECT ISNULL(IDMOVORIGEM, 0) IDMOVORIGEM FROM CRMINTEGRACAOFILIAL WHERE CODCOLIGADADESTINO = ' + IntToStr(fMain.Empresa) + ' AND IDMOVDESTINO = ' + IntToStr(IdMovDestino));

      qAux.Open;

      Result := qAux.FieldByName('IDMOVORIGEM').AsInteger
    end;
  end;

begin
  cdsRetornoDLAF.Close;
  qRetornoDLAF.SQL.Clear;
  qRetornoDLAF.SQL.Add(' SELECT A.* ' +
                       '   FROM DLAF A ' +
                       '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                       '    AND A.CODFILIAL = ' + IntToStr(Filial) +
                       '    AND A.IDMOV IN (SELECT IDMOV FROM TMOV WHERE DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', Now - 30)) +
                       '    AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND CODFILIAL = ' + IntToStr(Filial) + ') ' );
  cdsRetornoDLAF.Open;

  while not cdsRetornoDLAF.Eof do
  begin
    IdMovOrigem := RetornaIdMovIntegracao(cdsRetornoDLAF.FieldByName('IDMOV').AsInteger, Filial);

    if IdMovOrigem = 0 then
      cdsRetornoDLAF.Delete
    else
    begin
      cdsRetornoDLAF.Edit;
      cdsRetornoDLAF.FieldByName('IDMOV').AsInteger := IdMovOrigem;
      cdsRetornoDLAF.Post;

      cdsRetornoDLAF.Next;
    end;
  end;

  if cdsRetornoDLAF.RecordCount > 0 then
    cdsRetornoDLAF.SaveToFile(ExtractFilePath(Application.ExeName) + 'Integração\Envio\' + IntToStr(Filial) + '\' + IntToStr(Filial) + '_' + FormatDateTime('YYYYMMDD', Now) + 'DLAF.xml');

  cdsRetornoDLAF.Close;
end;

end.
