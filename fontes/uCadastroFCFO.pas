unit uCadastroFCFO;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, DBLookupEh, ToolEdit, DBGridEh,
  JvExControls, JvComponent, JvSpeedButton, JvDBLookup, JvExMask,
  JvToolEdit, JvDBControls, AdvGlowButton, AdvToolBar, ComCtrls,
  JvExStdCtrls, JvDBCombobox, JvCombobox, GridsEh;

type
  TfCadastroFCFO = class(TForm)
    pCheque: TPanel;
    qTra: TQuery;
    dsTra: TDataSource;
    dsCidade: TDataSource;
    qCidade: TQuery;
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    sbPrimeiro: TAdvToolBarButton;
    sbAnterior: TAdvToolBarButton;
    sbProximo: TAdvToolBarButton;
    sbUltimo: TAdvToolBarButton;
    AdvToolBar2: TAdvToolBar;
    btNovo: TAdvGlowButton;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    PageControl1: TPageControl;
    tsIdentificacao: TTabSheet;
    tsEndereco: TTabSheet;
    tsDados: TTabSheet;
    Label1: TLabel;
    dbIdentificador: TDBEdit;
    Label10: TLabel;
    dbNomeFantasia: TDBEdit;
    Label4: TLabel;
    lcbTipo: TJvDBLookupCombo;
    lcbTipoDesc: TJvDBLookupCombo;
    cbGlobal: TDBCheckBox;
    Label12: TLabel;
    dbNome: TDBEdit;
    rgClassificacao: TDBRadioGroup;
    rgCategoria: TDBRadioGroup;
    Label13: TLabel;
    dbCPFCGC: TDBEdit;
    Label14: TLabel;
    dbCEI: TDBEdit;
    Label15: TLabel;
    dbIE: TDBEdit;
    Label16: TLabel;
    dbIM: TDBEdit;
    lbultimo: TLabel;
    lbcliente: TLabel;
    lbNumUltiF: TLabel;
    lbUltinCl: TLabel;
    PageControl2: TPageControl;
    tsPrincipal: TTabSheet;
    Label5: TLabel;
    Label18: TLabel;
    Label17: TLabel;
    Label6: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label22: TLabel;
    Label8: TLabel;
    sbCopia: TSpeedButton;
    dbCEP: TDBEdit;
    dbComplemento: TDBEdit;
    lcbTipoRua: TJvDBLookupCombo;
    dbRua: TDBEdit;
    lcbTipoBairro: TJvDBLookupCombo;
    dbBairro: TDBEdit;
    dbPais: TDBEdit;
    dbNum: TDBEdit;
    tsPagamento: TTabSheet;
    tsEntrega: TTabSheet;
    Label2: TLabel;
    dbEtd: TDBEdit;
    lcbEtd: TJvDBLookupCombo;
    Label3: TLabel;
    dbCodMun: TDBEdit;
    LcbCodMun: TJvDBLookupCombo;
    dbCP: TDBEdit;
    Label7: TLabel;
    Label9: TLabel;
    dbCEPCP: TDBEdit;
    Fones: TGroupBox;
    eletronico: TGroupBox;
    dbTelefone: TDBEdit;
    Label11: TLabel;
    Label21: TLabel;
    dbCelular: TDBEdit;
    Label23: TLabel;
    bdFax: TDBEdit;
    Label24: TLabel;
    dbEmail: TDBEdit;
    Label25: TLabel;
    dbContato: TDBEdit;
    DBCheckBox1: TDBCheckBox;
    dbCepPag: TDBEdit;
    Label26: TLabel;
    Label27: TLabel;
    cbTipoRuaPag: TJvDBLookupCombo;
    dbRuaPag: TDBEdit;
    Label28: TLabel;
    dbNumPag: TDBEdit;
    Label29: TLabel;
    lcbPaisPag: TJvDBLookupCombo;
    dbPaisPag: TDBEdit;
    Label30: TLabel;
    dbBairroPag: TDBEdit;
    Label31: TLabel;
    cbTipoBairPag: TJvDBLookupCombo;
    Label32: TLabel;
    Label33: TLabel;
    dbComplPag: TDBEdit;
    dbEstPag: TDBEdit;
    lcbEstPag: TJvDBLookupCombo;
    dbCodMunPag: TDBEdit;
    lcbMunPag: TJvDBLookupCombo;
    dbCPPag: TDBEdit;
    GroupBox1: TGroupBox;
    Label38: TLabel;
    Label39: TLabel;
    dbEmailPag: TDBEdit;
    dbContatoPag: TDBEdit;
    GroupBox2: TGroupBox;
    Label40: TLabel;
    Label42: TLabel;
    dbTelPag: TDBEdit;
    dbFaxPag: TDBEdit;
    dbCepEntrega: TDBEdit;
    Label43: TLabel;
    Label44: TLabel;
    cbTipoRuaEntrega: TJvDBLookupCombo;
    dbRuaentrega: TDBEdit;
    Label45: TLabel;
    dbNumEntrega: TDBEdit;
    Label46: TLabel;
    lcbPaisEntrega: TJvDBLookupCombo;
    dbPaisEntrega: TDBEdit;
    Label47: TLabel;
    dbBairroEntrega: TDBEdit;
    Label48: TLabel;
    cbTipoBairroEntrega: TJvDBLookupCombo;
    Label49: TLabel;
    Label50: TLabel;
    dbComplEntrega: TDBEdit;
    dbEtdEntrega: TDBEdit;
    lcbEtdEntrega: TJvDBLookupCombo;
    dbMunEntrega: TDBEdit;
    lcbMunEntrega: TJvDBLookupCombo;
    dbCPEntrega: TDBEdit;
    GroupBox3: TGroupBox;
    Label37: TLabel;
    Label41: TLabel;
    dbFoneEntrega: TDBEdit;
    dbFaxEntrega: TDBEdit;
    GroupBox4: TGroupBox;
    Label54: TLabel;
    Label55: TLabel;
    dbEmailEntrega: TDBEdit;
    dbContadoEntrega: TDBEdit;
    GroupBox5: TGroupBox;
    Label56: TLabel;
    dbCampoLivre: TDBEdit;
    dbFunc: TDBEdit;
    Label57: TLabel;
    Label58: TLabel;
    dbValorFrete: TDBEdit;
    dbPatrimonio: TDBEdit;
    Label59: TLabel;
    dbLimCredito: TDBEdit;
    Label60: TLabel;
    GroupBox6: TGroupBox;
    Label61: TLabel;
    Label62: TLabel;
    Label63: TLabel;
    Label64: TLabel;
    dbDataCriacao: TDBEdit;
    dbUltMovimento: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbInicioAtividades: TDBEdit;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    qRua: TQuery;
    dsRua: TDataSource;
    qBairro: TQuery;
    dsBairro: TDataSource;
    qPais: TQuery;
    dsPais: TDataSource;
    qETD: TQuery;
    dsETD: TDataSource;
    TabSheet1: TTabSheet;
    FCFOCOMPL: TQuery;
    dsfcfoCompl: TDataSource;
    dsMotivo: TDataSource;
    qMotivo: TQuery;
    qTPCF: TQuery;
    dsTPCF: TDataSource;
    qAcordo: TQuery;
    dsAcordo: TDataSource;
    Label72: TLabel;
    Label73: TLabel;
    lcbPais: TJvDBLookupCombo;
    Qrpr: TQuery;
    DSrpr: TDataSource;
    FCFODEF: TQuery;
    DSFCFODEF: TDataSource;
    Label78: TLabel;
    dbCampoAlfaOP01: TDBEdit;
    dbCampoAlfaOP02: TDBEdit;
    Label79: TLabel;
    dbCampoAlfaOP03: TDBEdit;
    Label80: TLabel;
    dbValorOP1: TDBEdit;
    Label81: TLabel;
    Label65: TLabel;
    Panel1: TPanel;
    dbDataNascv: TJvDBDateEdit;
    Label76: TLabel;
    DBLookupComboBox1: TDBLookupComboBox;
    qEstadoCivil: TQuery;
    dsEstadoCivil: TDataSource;
    GroupBox7: TGroupBox;
    Label77: TLabel;
    dbCedIdent: TDBEdit;
    Label82: TLabel;
    dbOEmiss: TDBEdit;
    Label83: TLabel;
    dbEsEmi: TDBEdit;
    Label84: TLabel;
    lcbEmissor: TDBLookupComboBox;
    dbNumDep: TDBEdit;
    Label85: TLabel;
    DBRadioGroup1: TDBRadioGroup;
    dbMSGBLOQUEIO: TDBMemo;
    Label74: TLabel;
    qCodColigada: TQuery;
    dsCodColigada: TDataSource;
    FCFOCOMPLCODCOLIGADA: TSmallintField;
    FCFOCOMPLCODCFO: TStringField;
    FCFOCOMPLFPECAS: TStringField;
    FCFOCOMPLMSGBLOQUEIO: TMemoField;
    FCFOCOMPLRECCREATEDBY: TStringField;
    FCFOCOMPLRECCREATEDON: TDateTimeField;
    FCFOCOMPLRECMODIFIEDBY: TStringField;
    FCFOCOMPLRECMODIFIEDON: TDateTimeField;
    dbPecas: TDBEdit;
    qTraCODCOLIGADA: TSmallintField;
    qTraCODTCF: TStringField;
    qTraDESCRICAO: TStringField;
    qCidadeCODMUNICIPIO: TStringField;
    qCidadeNOMEMUNICIPIO: TStringField;
    qCidadeCODETDMUNICIPIO: TStringField;
    qPaisIDPAIS: TSmallintField;
    qPaisDESCRICAO: TStringField;
    qETDCODETD: TStringField;
    qETDNOME: TStringField;
    QrprCODRPR: TStringField;
    QrprNOME: TStringField;
    QrprPERCENTUAL: TFloatField;
    qRuaCODIGO: TSmallintField;
    qRuaDESCRICAO: TStringField;
    qRuaRECCREATEDBY: TStringField;
    qRuaRECCREATEDON: TDateTimeField;
    qRuaRECMODIFIEDBY: TStringField;
    qRuaRECMODIFIEDON: TDateTimeField;
    qBairroCODIGO: TSmallintField;
    qBairroDESCRICAO: TStringField;
    qBairroRECCREATEDBY: TStringField;
    qBairroRECCREATEDON: TDateTimeField;
    qBairroRECMODIFIEDBY: TStringField;
    qBairroRECMODIFIEDON: TDateTimeField;
    qMotivoCODCLIENTE: TStringField;
    qMotivoDESCRICAO: TStringField;
    qTPCFCODCLIENTE: TStringField;
    qTPCFDESCRICAO: TStringField;
    qAcordoCODCLIENTE: TStringField;
    qAcordoDESCRICAO: TStringField;
    FCFODEFCODCOLIGADA: TSmallintField;
    FCFODEFCODCFO: TStringField;
    FCFODEFCODTB1FLX: TStringField;
    FCFODEFCODTB2FLX: TStringField;
    FCFODEFCODTB3FLX: TStringField;
    FCFODEFCODTB4FLX: TStringField;
    FCFODEFCODTB5FLX: TStringField;
    FCFODEFCODDEPARTAMENTO: TStringField;
    FCFODEFCODCCUSTO: TStringField;
    FCFODEFCODFILIAL: TSmallintField;
    FCFODEFCODCOLCFO: TSmallintField;
    FCFODEFCODBANCOCOBRANCA: TStringField;
    FCFODEFCNABCARTEIRA: TSmallintField;
    FCFODEFCODCPG: TStringField;
    FCFODEFCODVEN: TStringField;
    FCFODEFPERCENTUALDESC: TFloatField;
    FCFODEFCODRPR: TStringField;
    FCFODEFCODTDO: TStringField;
    FCFODEFCODCOLCXA: TSmallintField;
    FCFODEFCODCXA: TStringField;
    FCFODEFCODTRA: TStringField;
    FCFODEFTIPOCONTABILLAN: TSmallintField;
    FCFODEFCODCPGVENDA: TStringField;
    FCFODEFCIFFOB: TSmallintField;
    FCFODEFCODTRA2: TStringField;
    FCFODEFDIASVENCSEMANA: TIntegerField;
    FCFODEFPERCDESCCOMPRA: TFloatField;
    FCFODEFCODIGOINSS: TStringField;
    FCFODEFRECCREATEDBY: TStringField;
    FCFODEFRECCREATEDON: TDateTimeField;
    FCFODEFRECMODIFIEDBY: TStringField;
    FCFODEFRECMODIFIEDON: TDateTimeField;
    qCodColigadaCODCOLIGADA: TSmallintField;
    qCodColigadaNOMEFANTASIA: TStringField;
    qEstadoCivilCODINTERNO: TStringField;
    qEstadoCivilDESCRICAO: TStringField;
    Label66: TLabel;
    lcbCLC1: TJvDBLookupCombo;
    lcbCLC2: TJvDBLookupCombo;
    FCFOCOMPLINDNATRET: TStringField;
    FCFOCOMPLTCF_BKP: TIntegerField;
    FCFOCOMPLTCFBKP: TIntegerField;
    FCFOCOMPLIDINTEGRACAO: TIntegerField;
    dsCLC: TDataSource;
    qCLC: TQuery;
    qCLCCODCOLIGADA: TSmallintField;
    qCLCAPLICACAO: TStringField;
    qCLCCODTABELA: TStringField;
    qCLCCODCLIENTE: TStringField;
    qCLCCODINTERNO: TStringField;
    qCLCDESCRICAO: TStringField;
    qCLCPODEALTERAR: TSmallintField;
    qCLCRECCREATEDBY: TStringField;
    qCLCRECCREATEDON: TDateTimeField;
    qCLCRECMODIFIEDBY: TStringField;
    qCLCRECMODIFIEDON: TDateTimeField;
    FCFOCOMPLCLICLC: TStringField;
    cbAtivo: TDBCheckBox;
    cbBloqueado: TDBCheckBox;
    qCidade2: TQuery;
    dsCidade2: TDataSource;
    qCidade3: TQuery;
    dsCidade3: TDataSource;
    qCidade2CODMUNICIPIO: TStringField;
    qCidade2NOMEMUNICIPIO: TStringField;
    qCidade2CODETDMUNICIPIO: TStringField;
    qCidade3CODMUNICIPIO: TStringField;
    qCidade3NOMEMUNICIPIO: TStringField;
    qCidade3CODETDMUNICIPIO: TStringField;
    dbcContribuinte: TJvDBComboBox;
    Label67: TLabel;
    procedure btNovoClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure sbPrimeiroClick(Sender: TObject);
    procedure sbAnteriorClick(Sender: TObject);
    procedure sbProximoClick(Sender: TObject);
    procedure sbUltimoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure VerificaCampos(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbIdentificadorChange(Sender: TObject);
    procedure dbIdentificadorMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure lcbTipoDescEnter(Sender: TObject);
    procedure lcbTipoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure dbDataMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure lcbCodCidadeChange(Sender: TObject);
    procedure sbCopiaClick(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure dbTelefoneEnter(Sender: TObject);
    procedure dbCPFCGCExit(Sender: TObject);
    procedure rgCategoriaClick(Sender: TObject);
    procedure LcbCodMunChange(Sender: TObject);
    procedure lcbPaisChange(Sender: TObject);
    procedure lcbMunEntregaChange(Sender: TObject);
    procedure lcbPaisPagChange(Sender: TObject);
    procedure lcbPaisEntregaChange(Sender: TObject);
    procedure rgClassificacaoChange(Sender: TObject);
    procedure lcbRepresExit(Sender: TObject);
    procedure lcbRepresEnter(Sender: TObject);
    procedure lcbDescRepresEnter(Sender: TObject);
    procedure lcbDescRepresChange(Sender: TObject);
    procedure FCFODEFAfterInsert(DataSet: TDataSet);
    procedure FCFODEFAfterEdit(DataSet: TDataSet);
    procedure lcbRepresChange(Sender: TObject);
    procedure FCFOCOMPLAfterEdit(DataSet: TDataSet);
    procedure FCFOCOMPLAfterInsert(DataSet: TDataSet);
    procedure lcbCodMotChange(Sender: TObject);
    procedure dbNomeFantasiaExit(Sender: TObject);
    procedure lcbEtdChange(Sender: TObject);
    procedure lcbEstPagChange(Sender: TObject);
    procedure lcbEtdEntregaChange(Sender: TObject);
    procedure lcbCodColigadaEnter(Sender: TObject);
    procedure lcbNomeColigadaEnter(Sender: TObject);
    procedure tsLimiteShow(Sender: TObject);
    procedure dbCodMunEnter(Sender: TObject);
    procedure dbCodMunPagEnter(Sender: TObject);
    procedure dbMunEntregaEnter(Sender: TObject);
    procedure lcbMunEntregaEnter(Sender: TObject);
    procedure LcbCodMunEnter(Sender: TObject);
    procedure lcbCLC1Change(Sender: TObject);
    procedure lcbCLC2Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dbEtdEnter(Sender: TObject);
    procedure lcbEtdEnter(Sender: TObject);
    procedure dbEtdExit(Sender: TObject);
    procedure lcbEtdExit(Sender: TObject);
    procedure dbEstPagEnter(Sender: TObject);
    procedure lcbEstPagEnter(Sender: TObject);
    procedure dbEtdEntregaEnter(Sender: TObject);
    procedure lcbEtdEntregaEnter(Sender: TObject);
    procedure dbEstPagExit(Sender: TObject);
    procedure lcbEstPagExit(Sender: TObject);
    procedure dbEtdEntregaExit(Sender: TObject);
    procedure lcbEtdEntregaExit(Sender: TObject);
    procedure lcbMunPagEnter(Sender: TObject);
  private
    { Private declarations }
    LimpaCidade, LimpaCidade2, LimpaCidade3 : Boolean;
  public
    { Public declarations }
  end;

var
  fCadastroFCFO: TfCadastroFCFO;
  Erro : string;

implementation

uses uDM, uMain, uFuncCustom, uVisaoFCFO, uCadastroMovimento, ActnList;

{$R *.dfm}

procedure TfCadastroFCFO.btNovoClick(Sender: TObject);
begin
  PageControl1.ActivePage := tsIdentificacao;
  
  if DM.qFCFO.State in [dsEdit, dsInsert] then
  begin
    IF fMain.A020902.Enabled then
    begin
      if (Application.MessageBox('[00260] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );
        DM.qFCFO.Append;
      end
      else
      begin
        DM.qFCFO.Cancel;
        DM.qFCFO.Append;
      end;
    end
    else
    begin
      DM.qFCFO.Cancel;
      DM.qFCFO.Append;
    end;
  end
  else
      DM.qFCFO.Append;

  dbNomeFantasia.SetFocus;

  FCFODEF.DataSource.CleanupInstance;
end;

procedure TfCadastroFCFO.btSalvarClick(Sender: TObject);
var campo, RAMO, SCPF1, SCPF2, SCPF3, CSOCIO1, CSOCIO2, CSOCIO3, MSGBLOQUEIO: string;
begin

  Erro := '';
  VerificaCampos( sender );

  if (Erro = '') and (DM.qFCFO.State in [dsEdit, dsInsert]) then
  begin
    if DM.qFCFO.State in [dsInsert] then
    begin

       DM.qFCFOIDCFO.Value := valorAutomatico('IDCFO', 'F');

//       DM.qFCFOCODCFO.Value := ZerosEsq(IntToStr(valorAutomatico('CODCFO','F')),6);

       DM.qFCFOATIVO.Value := 1;

       DM.qFCFODATACRIACAO.Value := Now;

       DM.qFCFOUSUARIOCRIACAO.Value := fMain.Usuario;

       DM.qFCFOTIPOCONTRIBUINTEINSS.Value := 0;

    end;

    fMain.MudaFonteTiraGrifado( DM.qFCFO, Self );

    DM.qFCFODATAULTALTERACAO.Value := Now;

    DM.qFCFOUSUARIOALTERACAO.Value := fMain.Usuario;

    DM.qFCFOPAIS.Value := lcbPais.Text;

    DM.qFCFOPAISPAGTO.Value := lcbPaisPag.Text;

    DM.qFCFOPAISENTREGA.Value := lcbPaisEntrega.Text;

    DM.qFCFO.Post;

    try
    if FCFOCOMPL.State in [dsInsert, dsEdit] then
    begin
      FCFOCOMPLCODCOLIGADA.Value := DM.qFCFOCODCOLIGADA.Value;
      FCFOCOMPLCODCFO.Value := DM.qFCFOCODCFO.Value;

       FCFOCOMPL.Post;
    end;
    except on e: exception do
//      ShowMessage(e.Message);
    end;
  end;

  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add( ' SELECT * FROM FCFOCOMPL ' );
  DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( DM.qFCFOCODCOLIGADA.Value ) );
  DM.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr( DM.qFCFOCODCFO.Value) );
  DM.QAux.Open;

  if dbPecas.Text = '' then
     RAMO := ''
  ELSE
     RAMO := dbPecas.Text;

  if dbMSGBLOQUEIO.Text = '' then
     SCPF1 := ''
  ELSE
     SCPF1 := dbMSGBLOQUEIO.Text;


  if ( DM.QAux.IsEmpty ) and ( dm.qFCFO.State <> dsInsert ) then
  begin
    InsertMov('FCFOCOMPL','CODCOLIGADA;CODCFO;FPECAS;MSGBLOQUEIO;RECCREATEDBY;RECCREATEDON;RECMODIFIEDBY;RECMODIFIEDON',
               VarArrayOf( [ DM.qFCFOCODCOLIGADA.Value, DM.qFCFOCODCFO.Value , RAMO,
                             SCPF1, fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) ),
                                    fMain.Usuario, FormatDateTime( 'MM/DD/YYYY', TRUNC( NOW ) )
                              ] ) );

    FCFOCOMPL.CANCEL;

  end;

  if ( erro = '' ) and ( FCFODEF.State in [dsEdit,dsInsert] ) then
  begin
    if FCFODEF.State in [dsInsert] then
    begin
      FCFODEFCODCOLIGADA.Value := fMain.Empresa;
      FCFODEFCODCFO.Value := DM.qFCFOCODCFO.Value;
      FCFODEFCODCOLCFO.Value := DM.qFCFOCODCOLIGADA.Value;
    end;

    FCFODEF.Post;
  end;
  if erro = '' then
  begin
    campo := INTTOSTR( DM.qFCFOIDCFO.Value );

    IF FormAtivo(fVisaoFCFO) then
    begin
       fVisaoFCFO.sbAtualizarClick( sender );
       DM.qVisaoFCFO.Locate('IDCFO', campo, [loCaseInsensitive, loPartialKey]);
    end
    else
    if FormAtivo( fCadastroMovimento ) then
    begin
      fMain.codcfo := DM.qFCFOCODCFO.AsString;
      fCadastroMovimento.lcbCliente.KeyValue :=  fMain.codcfo;
      fCadastroMovimento.lcbNomeCliente.KeyValue := fMain.codcfo;
      fCadastroMovimento.JvDBLookupCombo5.KeyValue := fMain.codcfo;

      fCadastroMovimento.qCliente.Close;
      fCadastroMovimento.qCliente.Params[0].Value := fMain.Empresa;
      fCadastroMovimento.qCliente.Open;

    end;

    PageControl1Change(Sender);

    SpeedButton2Click(Sender);
  end;
end;

procedure TfCadastroFCFO.btCancelarClick(Sender: TObject);
begin
  if DM.qFcfo.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('[00261] - Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      fMain.MudaFonteTiraGrifado( DM.qFCFO, Self );
      DM.qFCFO.Cancel;
    end;
  end;
  SpeedButton2Click(Sender);
end;

procedure TfCadastroFCFO.btSairClick(Sender: TObject);
var botao : integer;
begin
  if ( DM.qFCFO.State in [dsEdit, dsInsert] ) then
  begin
    if fMain.A020902.Enabled = true then
    begin
      if ( Application.MessageBox('[00262] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = mrYes ) then
      begin
        btSalvarClick( sender );
        if Erro = '' then
           Self.close;
      end
      else
      begin
        DM.qFCFO.Cancel;
        Self.Close;
      end;
    end
    else
    begin
      DM.qFCFO.Cancel;
      Self.Close;
    end;
  end
  else
  begin
    DM.qFCFO.Cancel;
    Self.Close;
  end;

end;

procedure TfCadastroFCFO.sbPrimeiroClick(Sender: TObject);
begin

  Erro := '';

  if DM.qFCFO.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020902.Enabled = true then
      begin
        if (Application.MessageBox('[00263] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          DM.qVisaoFCFO.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qFcfo, Self );
          DM.qFCFO.Cancel;
          DM.qVisaoFCFO.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qFcfo, Self );
         DM.qFCFO.Cancel;
         DM.qVisaoFCFO.First;
      end;
    end;
  end
  else
  begin
    DM.qVisaoFCFO.First;
  end;
  SpeedButton2Click(Sender);
  PageControl1Change(Sender);
end;

procedure TfCadastroFCFO.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if DM.qFCFO.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020902.Enabled = true then
      begin
        if (Application.MessageBox('[00264] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          DM.qVisaoFCFO.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qFCFO, Self );
          DM.qFCFO.Cancel;
          DM.qVisaoFCFO.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qFCFO, Self );
         DM.qFCFO.Cancel;
         DM.qVisaoFCFO.Prior;
      end;
    end;
  end
  else
  begin
    DM.qVisaoFCFO.Prior;
  end;
  SpeedButton2Click(Sender);
  PageControl1Change(Sender);
end;

procedure TfCadastroFCFO.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if DM.qFCFO.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020902.Enabled = true then
      begin
        if (Application.MessageBox('[00265] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          DM.qVisaoFCFO.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qFCFO, Self );
          DM.qFCFO.Cancel;
          DM.qVisaoFCFO.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qFCFO, Self );
         DM.qFCFO.Cancel;
         DM.qVisaoFCFO.Next;
      end;
    end;
  end
  else
  begin
    DM.qVisaoFCFO.Next;
  end;
  SpeedButton2Click(Sender);
  PageControl1Change(Sender);
end;

procedure TfCadastroFCFO.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if DM.qFCFO.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020902.Enabled = true then
      begin
        if (Application.MessageBox('[00266] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          DM.qVisaoFCFO.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qFCFO, Self );
          DM.qFCFO.Cancel;
          DM.qVisaoFCFO.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qFCFO, Self );
         DM.qFCFO.Cancel;
         DM.qVisaoFCFO.Last;
      end;
    end;
  end
  else
  begin
    DM.qVisaoFCFO.Last;
  end;
  SpeedButton2Click(Sender);
  PageControl1Change(Sender);  
end;

procedure TfCadastroFCFO.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroFCFO );
  fCadastroFCFO := nil;
  Action := caFree;
end;

procedure TfCadastroFCFO.btOKClick(Sender: TObject);
begin
  btSairClick( sender );
end;

procedure TfCadastroFCFO.FormShow(Sender: TObject);
begin
  PageControl1.ActivePage := tsIdentificacao;

  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add( ' SELECT MAX(CODCFO) CLIENTE FROM FCFO WHERE PAGREC = 1 ' );
  DM.QAux.Open;

  lbUltinCl.Caption := DM.QAux.FIELDBYNAME( 'CLIENTE' ).AsString;

  dm.QAux2.Close;
  dm.QAux2.SQL.Clear;
  dm.QAux2.SQL.Add( ' SELECT MAX(CODCFO) FORNECEDOR FROM FCFO WHERE PAGREC = 2 ' );
  DM.QAux2.Open;

  qCodColigada.ClosE;
  qCodColigada.Open;  

  SpeedButton2Click(Sender);

  lbNumUltiF.Caption := DM.QAux2.FIELDBYNAME( 'FORNECEDOR' ).AsString;

   if fMain.A021001.Enabled = false then
      btNovo.Enabled := false;

   if fMain.A021002.Enabled = false then
      btSalvar.Enabled := false;

   cbBloqueado.Enabled := fMain.A021008.Enabled;

   DM.qParTotal.Close;
   DM.qParTotal.Params[0].Value := fMain.Empresa;
   DM.qParTotal.Open;

   qTra.Close;
   qTra.Params[0].Value := fMain.Empresa;
   qTra.Open;

   qCLC.Close;
   qCLC.Params[0].Value := fMain.Empresa;
   qCLC.Open;

   qRua.Close;
   qRua.Open;

   qEstadoCivil.Close;
   qEstadoCivil.Open;

   qCidade.Close;
   qCidade.Open;

   qBairro.Close;
   qBairro.Open;

   qPais.Close;
   qPais.Open;

   qETD.Close;
   qETD.Open;

   if ( FCFOCOMPL.State <> dsInsert ) then
   begin
     FCFOCOMPL.Close;
     FCFOCOMPL.Params[0].Value := DM.qVisaoFCFOCODCFO.Value;
     FCFOCOMPL.Params[1].Value := DM.qVisaoFCFOCODCOLIGADA.Value;
     FCFOCOMPL.open;
   end;

   if ( FCFODEF.State <> dsInsert ) then
   begin
      FCFODEF.Close;
      FCFODEF.Params[0].Value := FMAIN.Empresa;
      FCFODEF.Params[1].Value := DM.qVisaoFCFOCODCFO.Value;
      FCFODEF.open;
   end;

   Qrpr.Close;
   Qrpr.Params[0].Value := FMAIN.Empresa;
   Qrpr.open;

   qMotivo.Close;
   qMotivo.Params[0].Value := fMain.Empresa;
   qMotivo.Open;

   qTPCF.Close;
   qTPCF.Params[0].Value := fMain.Empresa;
   qTPCF.Open;

  qAcordo.Close;
  qAcordo.Params[0].Value := fMain.Empresa;
  qAcordo.Open;

  if DM.qVisaoFCFOPESSOAFISOUJUR.Value = 'PESSOA FÍSICA' then
  begin
     DM.qFCFOCGCCFO.EditMask := '999\.999\.999\-99;1;_';
     Panel1.Visible := true;
  end
  else if DM.qVisaoFCFOPESSOAFISOUJUR.Value = 'PESSOA JURÍDICA' then
  begin
     DM.qFCFOCGCCFO.EditMask := '99\.999\.999\/9999\-99;1;_';
     Panel1.Visible := false;
  end;

  if DM.IntegraDelphi then
  begin
    lcbCLC1.Color := clInfoBk;
    lcbCLC2.Color := clInfoBk;
  end
  else
  begin
    lcbCLC1.Color := clWindow;
    lcbCLC2.Color := clWindow;
  end;

  if fMain.A021007.Enabled then
  begin
    dbNome.Enabled := True;
    dbNome.Color := clInfoBk;

    dbNomeFantasia.Enabled := True;
    dbNomeFantasia.Color := clInfoBk;

    dbCEP.Enabled := True;
    dbCEP.Color := clInfoBk;

    dbRua.Enabled := True;
    dbRua.Color := clInfoBk;

    dbNum.Enabled := True;
    dbNum.Color := clInfoBk;

    dbBairro.Enabled := True;
    dbBairro.Color := clInfoBk;

    dbEtd.Enabled := True;
    dbEtd.Color := clInfoBk;
    lcbEtd.Enabled := True;
    lcbEtd.Color := clInfoBk;

    dbCodMun.Enabled := True;
    dbCodMun.Color := clInfoBk;
    lcbCodMun.Enabled := True;
    lcbCodMun.Color := clInfoBk;
  end
  else
  begin
    dbNome.Enabled := False;
    dbNome.Color := clBtnFace;

    dbNomeFantasia.Enabled := False;
    dbNomeFantasia.Color := clBtnFace;

    dbCEP.Enabled := False;
    dbCEP.Color := clBtnFace;

    dbRua.Enabled := False;
    dbRua.Color := clBtnFace;

    dbNum.Enabled := False;
    dbNum.Color := clBtnFace;

    dbBairro.Enabled := False;
    dbBairro.Color := clBtnFace;

    dbEtd.Enabled := False;
    dbEtd.Color := clBtnFace;
    lcbEtd.Enabled := False;
    lcbEtd.Color := clBtnFace;

    dbCodMun.Enabled := False;
    dbCodMun.Color := clBtnFace;
    lcbCodMun.Enabled := False;
    lcbCodMun.Color := clBtnFace;
  end;
end;

procedure TfCadastroFCFO.VerificaCampos(Sender: TObject);
var numero: string;
begin
  numero := StringReplace(StringReplace(dbCPFCGC.Text,'.','',[rfReplaceAll,rfIgnoreCase]),'-','',[rfReplaceAll,rfIgnoreCase]);

  IF not LetrasENumeros(dbIdentificador.Text) then Erro := Erro + 'Código Cliente Inválido' + Chr(10);
  IF dbNomeFantasia.Text     = '' then Erro := Erro + 'Nome Fantasia' + Chr(10);
  IF dbNome.Text             = '' then Erro := Erro + 'Nome' + Chr(10);
  IF lcbTipo.Text            = '' then Erro := Erro + 'Tipo Cliente / Fornecedor' + Chr(10);
  IF dbCEP.Text              = '' then Erro := Erro + 'CEP' + Chr(10);
  IF lcbTipoRua.Text         = '' then Erro := Erro + 'Tipo Rua' + Chr(10);
  IF dbRua.Text              = '' then Erro := Erro + 'Rua' + Chr(10);
  IF dbNum.Text              = '' then Erro := Erro + 'Número' + Chr(10);
  IF lcbTipoBairro.Text      = '' then Erro := Erro + 'Tipo Bairro' + Chr(10);
  IF dbBairro.Text           = '' then Erro := Erro + 'Bairro' + Chr(10);
  IF dbEtd.Text              = '' then Erro := Erro + 'Estado' + Chr(10);
  IF dbCodMun.Text           = '' then Erro := Erro + 'Município' + Chr(10);
  if dbPais.Text             = '' then Erro := Erro + 'País' + Chr(10);
  if rgCategoria.ItemIndex   = 1  then if dbIE.Text = '' then Erro := Erro + 'Inscrição Estadual' + Chr(10);
  if dbEmail.Text            = '' then Erro := Erro + 'E-mail' + Chr(10);
  if dbCPFCGC.Text           = '' then Erro := Erro + 'CPF / CNPJ' + Chr(10);
  if dbIdentificador.Text    = '' then Erro := Erro + 'Cód. Cliente' + Chr(10);
  if (DM.IntegraDelphi) and (lcbCLC1.Text = '') then Erro := Erro + 'Classificação Delphi' + Chr(10);

  try
    if rgCategoria.ItemIndex   = 0 then if not cpf( numero ) then Erro := Erro + 'CPF Inválido' + Chr(10);
    if rgCategoria.ItemIndex   = 1 then if not Cnpj( numero ) then Erro := Erro + 'CNPJ Inválido' + Chr(10);
  except
    Erro := Erro + 'CPF / CNPJ' + Chr(10);
  end;
  If Erro <> '' Then
  Begin
     MessageDlg('[00267] - Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     if dbNomeFantasia.CanFocus then dbNomeFantasia.SetFocus;
  end;
end;

procedure TfCadastroFCFO.FormKeyPress(Sender: TObject; var Key: Char);
begin
   fmain.flag_comp := false;
   fmain.flag_comp_enter := false;

   AchaComponente( Self );

  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

  if (key = #27) and not ( fmain.flag_comp ) then
     btSairClick( sender );
end;

procedure TfCadastroFCFO.dbIdentificadorChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( DM.qFCFO, Self );

  if DM.qFCFO.State IN [dsEdit, dsInsert] then
  begin
     DM.qFCFOCODCOLTCF.Value := qTraCODCOLIGADA.Value;
     dm.qFCFOPAIS.Value := qPaisDESCRICAO.Value;
  end      
end;

procedure TfCadastroFCFO.dbIdentificadorMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
 NomeCampoForm(Self, DM.qFCFO, TDBEdit(Sender).Name, TDBEdit(Sender).Hint);
end;

procedure TfCadastroFCFO.lcbTipoDescEnter(
  Sender: TObject);
begin
   qTra.Close;
   qTra.Params[0].Value := fMain.Empresa;
   qTra.SQL[10] := ' ORDER BY DESCRICAO ';
   qTra.Open;
end;

procedure TfCadastroFCFO.lcbTipoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, DM.qFCFO, TJvDBLookupCombo(Sender).Name, TJvDBLookupCombo(Sender).Hint);
end;

procedure TfCadastroFCFO.dbDataMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, DM.qFCFO, TJvDBDateEdit(Sender).Name, TJvDBDateEdit(Sender).Hint);
end;

procedure TfCadastroFCFO.lcbCodCidadeChange(Sender: TObject);
begin
  DM.qFCFOCODETDPGTO.OnChange := Nil;

  fMain.MudaFonteGrifa( DM.qFCFO, Self );

  if dm.qFCFO.State in [dsEdit,dsInsert] then
  begin
     DM.qFCFOCODETDPGTO.Value := qCidade2CODETDMUNICIPIO.Value;
     dm.qFCFOCIDADEPGTO.Value := lcbMunPag.Text;
  end;

  DM.qFCFOCODETDPGTO.OnChange := DM.qFCFOCODETDPGTOChange;
end;

procedure TfCadastroFCFO.sbCopiaClick(Sender: TObject);
begin
  if ( Application.MessageBox('Deseja Copiar os dados do Endereço principal para entrega e Pagto?','CRMi',MB_YESNO+MB_ICONQUESTION ) = mryes ) then
  begin
    IF DM.qFCFO.State IN [dsEdit,dsInsert] then
    begin
      DM.qFCFORUAPGTO.Value := DM.qFCFORUA.Value ;
      DM.qFCFORUAENTREGA.Value := DM.qFCFORUA.Value ;

      DM.qFCFONUMEROPGTO.Value := DM.qFCFONUMERO.Value ;
      DM.qFCFONUMEROENTREGA.Value := DM.qFCFONUMERO.Value ;

      DM.qFCFOBAIRROPGTO.Value := DM.qFCFOBAIRRO.Value;
      DM.qFCFOBAIRROENTREGA.Value := DM.qFCFOBAIRRO.Value;

      DM.qFCFOCOMPLEMENTOPGTO.Value := DM.qFCFOCOMPLEMENTO.Value;
      DM.qFCFOCOMPLEMENTREGA.Value := DM.qFCFOCOMPLEMENTO.Value;

      DM.qFCFOCIDADEPGTO.Value := DM.qFCFOCIDADE.Value;
      DM.qFCFOCIDADEENTREGA.Value := DM.qFCFOCIDADE.Value;

      DM.qFCFOCODETDPGTO.Value := DM.qFCFOCODETD.Value;
      DM.qFCFOCODETDENTREGA.Value := DM.qFCFOCODETD.Value;

      DM.qFCFOCEPPGTO.Value := DM.qFCFOCEP.Value;
      DM.qFCFOCEPENTREGA.Value := DM.qFCFOCEP.Value;

      DM.qFCFOPAISPAGTO.Value := DM.qFCFOPAIS.Value;
      DM.qFCFOPAISENTREGA.Value := DM.qFCFOPAIS.Value;

      DM.qFCFOCODMUNICIPIOPGTO.Value := DM.qFCFOCODMUNICIPIO.Value;
      DM.qFCFOCODMUNICIPIOENTREGA.Value := DM.qFCFOCODMUNICIPIO.Value;

      DM.qFCFOTIPORUAPGTO.Value := DM.qFCFOTIPORUA.Value;
      DM.qFCFOTIPORUAENTREGA.Value := DM.qFCFOTIPORUA.Value;

      DM.qFCFOTIPOBAIRROPGTO.Value := DM.qFCFOTIPOBAIRRO.Value;
      DM.qFCFOTIPOBAIRROENTREGA.Value := DM.qFCFOTIPOBAIRRO.Value;

      dm.qFCFOTELEFONEPGTO.Value := dm.qFCFOTELEFONE.Value;
      dm.qFCFOTELEFONEENTREGA.Value := dm.qFCFOTELEFONE.Value;

      dm.qFCFOIDPAISPGTO.Value := dm.qFCFOIDPAIS.Value;
      dm.qFCFOIDPAISENTREGA.Value := dm.qFCFOIDPAIS.Value;

      dm.qFCFOEMAILPGTO.Value := dm.qFCFOEMAIL.Value;
      dm.qFCFOEMAILENTREGA.Value := dm.qFCFOEMAIL.Value;
    end
    else
    begin
      DM.qFCFO.Edit;

      DM.qFCFORUAPGTO.Value := DM.qFCFORUA.Value ;
      DM.qFCFORUAENTREGA.Value := DM.qFCFORUA.Value ;

      DM.qFCFONUMEROPGTO.Value := DM.qFCFONUMERO.Value ;
      DM.qFCFONUMEROENTREGA.Value := DM.qFCFONUMERO.Value ;

      DM.qFCFOBAIRROPGTO.Value := DM.qFCFOBAIRRO.Value;
      DM.qFCFOBAIRROENTREGA.Value := DM.qFCFOBAIRRO.Value;

      DM.qFCFOCOMPLEMENTOPGTO.Value := DM.qFCFOCOMPLEMENTO.Value;
      DM.qFCFOCOMPLEMENTREGA.Value := DM.qFCFOCOMPLEMENTO.Value;

      DM.qFCFOCIDADEPGTO.Value := DM.qFCFOCIDADE.Value;
      DM.qFCFOCIDADEENTREGA.Value := DM.qFCFOCIDADE.Value;

      DM.qFCFOCODETDPGTO.Value := DM.qFCFOCODETD.Value;
      DM.qFCFOCODETDENTREGA.Value := DM.qFCFOCODETD.Value;

      DM.qFCFOCEPPGTO.Value := DM.qFCFOCEP.Value;
      DM.qFCFOCEPENTREGA.Value := DM.qFCFOCEP.Value;

      DM.qFCFOPAISPAGTO.Value := DM.qFCFOPAIS.Value;
      DM.qFCFOPAISENTREGA.Value := DM.qFCFOPAIS.Value;

      DM.qFCFOCODMUNICIPIOPGTO.Value := DM.qFCFOCODMUNICIPIO.Value;
      DM.qFCFOCODMUNICIPIOENTREGA.Value := DM.qFCFOCODMUNICIPIO.Value;

      DM.qFCFOTIPORUAPGTO.Value := DM.qFCFOTIPORUA.Value;
      DM.qFCFOTIPORUAENTREGA.Value := DM.qFCFOTIPORUA.Value;

      DM.qFCFOTIPOBAIRROPGTO.Value := DM.qFCFOTIPOBAIRRO.Value;
      DM.qFCFOTIPOBAIRROENTREGA.Value := DM.qFCFOTIPOBAIRRO.Value;

      dm.qFCFOTELEFONEPGTO.Value := dm.qFCFOTELEFONE.Value;
      dm.qFCFOTELEFONEENTREGA.Value := dm.qFCFOTELEFONE.Value;

      dm.qFCFOIDPAISPGTO.Value := dm.qFCFOIDPAIS.Value;
      dm.qFCFOIDPAISENTREGA.Value := dm.qFCFOIDPAIS.Value;

      dm.qFCFOEMAILPGTO.Value := dm.qFCFOEMAIL.Value;
      dm.qFCFOEMAILENTREGA.Value := dm.qFCFOEMAIL.Value;
    end;
  end
end;

procedure TfCadastroFCFO.SpeedButton2Click(Sender: TObject);
begin
  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAUX.SQL.ADD('SELECT ISNULL( SUM( VALORORIGINAL ), 0 ) VALORORIGINAL FROM FLAN ');
  DM.QAUX.SQL.ADD(' WHERE STATUSLAN = 0 ');
  DM.QAUX.SQL.ADD('   AND NFOUDUP <> 1 ');
  DM.QAux.SQL.ADD( '  AND CODCFO =  ' + QuotedStr(DM.qFCFOCODCFO.Value));
  DM.QAux.SQL.ADD( '  AND CODCOLCFO =  ' + INTTOSTR(DM.qFCFOCODCOLIGADA.Value));
  DM.QAUX.OPEN;

  IF NOT DM.QAUX.IsEmpty THEN
  BEGIN
    LABEL72.Caption := 'VR. Aberto: ';

    LABEL73.Caption := FloatToStrF(dm.QAux.fieldbyname('VALORORIGINAL').Value,ffNumber,18,2 );
  END;
end;

procedure TfCadastroFCFO.PageControl1Change(Sender: TObject);
begin
  LcbCodMunEnter(Sender);
  lcbMunPagEnter(Sender);
  lcbMunEntregaEnter(Sender);
end;

procedure TfCadastroFCFO.dbTelefoneEnter(Sender: TObject);
begin
  dm.qFCFOTELEFONE.EditMask :=  '!\(99\)90000-0000;1;_';
end;

procedure TfCadastroFCFO.dbCPFCGCExit(Sender: TObject);
var MENSAGEM : STRING;
begin
  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( 'SELECT * FROM FCFO WHERE CGCCFO = ' + QuotedStr( DM.qFCFOCGCCFO.Value ) );
  DM.QAux.SQL.Add( ' AND CODCFO <> ' + QuotedStr( DM.qFCFOCODCFO.Value ) );
  DM.QAux.Open;

  IF NOT ( DM.QAux.IsEmpty )  THEN
  BEGIN
    MENSAGEM := '[00489] - Aviso: Cliente / Fonecedor já cadastrado com o código ' + QuotedStr( DM.QAux.FieldByName('CODCFO').Value );
    Application.MessageBox( pchar( MENSAGEM ),'CRMi', MB_OK+MB_ICONQUESTION );
    if dbCPFCGC.CanFocus then dbCPFCGC.SetFocus;;
  END;
end;

procedure TfCadastroFCFO.rgCategoriaClick(Sender: TObject);
begin
  if rgCategoria.ItemIndex = 0 then
  begin
     DM.qFCFOCGCCFO.EditMask := '999\.999\.999\-99;1;_';
     Panel1.Visible := true;
  end
  else 
  begin
     DM.qFCFOCGCCFO.EditMask := '99\.999\.999\/9999\-99;1;_';
     Panel1.Visible := false;
  end;
end;

procedure TfCadastroFCFO.LcbCodMunChange(Sender: TObject);
begin
  DM.qFCFOCODETD.OnChange := Nil;

  if dm.qFCFO.State in [dsEdit,dsInsert] then
  begin
     DM.qFCFOCODETD.Value := qCidadeCODETDMUNICIPIO.Value;
     dm.qFCFOCIDADE.Value := LcbCodMun.Text;
  end;

  DM.qFCFOCODETD.OnChange := DM.qFCFOCODETDChange;
end;

procedure TfCadastroFCFO.lcbPaisChange(Sender: TObject);
begin
  if dm.qFCFO.State in [dsEdit,dsInsert] then
     dm.qFCFOPAIS.Value := lcbPais.Text;
end;

procedure TfCadastroFCFO.lcbMunEntregaChange(Sender: TObject);
begin
  DM.qFCFOCODETDENTREGA.OnChange := Nil;

  if dm.qFCFO.State in [dsEdit,dsInsert] then
  begin
     DM.qFCFOCODETDENTREGA.Value := qCidade3CODETDMUNICIPIO.Value;
     dm.qFCFOCIDADEENTREGA.Value := lcbMunEntrega.Text;
  end;

  DM.qFCFOCODETDENTREGA.OnChange := DM.qFCFOCODETDENTREGAChange;
end;

procedure TfCadastroFCFO.lcbPaisPagChange(Sender: TObject);
begin
  if dm.qFCFO.State in [dsEdit,dsInsert] then
     dm.qFCFOPAISPAGTO.Value := lcbPaisPag.Text;
end;

procedure TfCadastroFCFO.lcbPaisEntregaChange(Sender: TObject);
begin
  if dm.qFCFO.State in [dsEdit,dsInsert] then
     dm.qFCFOPAISENTREGA.Value := lcbPaisEntrega.Text;
end;

procedure TfCadastroFCFO.rgClassificacaoChange(Sender: TObject);
begin
  if DM.qFCFOPAGREC.Value = 2 then
end;

procedure TfCadastroFCFO.lcbRepresExit(Sender: TObject);
begin
    if FCFODEF.State in [dsInsert] then
    begin
      FCFODEFCODCOLIGADA.Value := fMain.Empresa;
      FCFODEFCODCFO.Value := DM.qFCFOCODCFO.Value;
      FCFODEFCODCOLCFO.Value := DM.qFCFOCODCOLIGADA.Value;
    end;
end;

procedure TfCadastroFCFO.lcbRepresEnter(Sender: TObject);
begin
  Qrpr.Close;
  Qrpr.Params[0].Value := fMain.Empresa;
  Qrpr.SQL[10] := ' ORDER BY CODRPR ';
  Qrpr.Open;

end;

procedure TfCadastroFCFO.lcbDescRepresEnter(Sender: TObject);
begin
  Qrpr.Close;
  Qrpr.Params[0].Value := fMain.Empresa;
  Qrpr.SQL[10] := ' ORDER BY NOME ';
  Qrpr.Open;

end;

procedure TfCadastroFCFO.lcbDescRepresChange(Sender: TObject);
begin
    if not ( dm.qFCFO.State in [dsEdit, dsInsert] ) then
       dm.qFCFO.Edit;

    if FCFODEF.State in [dsInsert] then
    begin
      FCFODEFCODCOLIGADA.Value := fMain.Empresa;
      FCFODEFCODCFO.Value := DM.qFCFOCODCFO.Value;
      FCFODEFCODCOLCFO.Value := DM.qFCFOCODCOLIGADA.Value;
    end;end;

procedure TfCadastroFCFO.FCFODEFAfterInsert(DataSet: TDataSet);
begin
  FCFODEFCODCOLIGADA.Value := fMain.Empresa;
  FCFODEFCODCFO.Value := DM.qFCFOCODCFO.Value;
  FCFODEFCODCOLCFO.Value := DM.qFCFOCODCOLIGADA.Value;
end;

procedure TfCadastroFCFO.FCFODEFAfterEdit(DataSet: TDataSet);
begin
  FCFODEFCODCOLCFO.Value := dm.qFCFOCODCOLIGADA.Value ;
end;

procedure TfCadastroFCFO.lcbRepresChange(Sender: TObject);
begin
    if not ( dm.qFCFO.State in [dsEdit, dsInsert] ) then
       dm.qFCFO.Edit;

    if not ( FCFODEF.State in [dsInsert,dsEdit] ) then
    begin
      if dm.qFCFO.state = dsInsert then
         FCFODEF.Append;

      if dm.qFCFO.state = dsInsert then
         FCFODEF.Edit;
    end;

    if FCFODEF.State in [dsInsert] then
    begin
      FCFODEFCODCOLIGADA.Value := fMain.Empresa;
      FCFODEFCODCFO.Value := DM.qFCFOCODCFO.Value;
      FCFODEFCODCOLCFO.Value := DM.qFCFOCODCOLIGADA.Value;
    end;
end;

procedure TfCadastroFCFO.FCFOCOMPLAfterEdit(DataSet: TDataSet);
begin
  if not ( dm.qFCFO.State in [dsInsert, dsEdit] ) then
     DM.qFCFO.Edit;
end;

procedure TfCadastroFCFO.FCFOCOMPLAfterInsert(DataSet: TDataSet);
begin
  if not ( dm.qFCFO.State in [dsInsert, dsEdit] ) then
     DM.qFCFO.Edit;
end;

procedure TfCadastroFCFO.lcbCodMotChange(Sender: TObject);
begin
 if ( FCFOCOMPL.State in [dsBrowse] ) then
    FCFOCOMPL.Edit;
end;

procedure TfCadastroFCFO.dbNomeFantasiaExit(Sender: TObject);
begin
  IF DM.qFCFO.State IN [dsEdit, dsInsert ] then
  begin
    if dm.qFCFONOME.Value = '' then
       dm.qFCFONOME.Value := DM.qFCFONOMEFANTASIA.Value;
  end;
end;

procedure TfCadastroFCFO.lcbEtdChange(Sender: TObject);
begin
//  if LimpaCidade then
//    LcbCodMun.KeyValue := '';

  if lcbEtd.KeyValue <> Null then
  begin
    qCidade.Close;
    qCidade.SQL[10] := ' WHERE CODETDMUNICIPIO = ' + QuotedStr( lcbEtd.KeyValue );
    qCidade.Open;
  end;
end;

procedure TfCadastroFCFO.lcbEstPagChange(Sender: TObject);
begin
//  if LimpaCidade2 then
//    lcbMunPag.KeyValue := '';

  if lcbEstPag.KeyValue <> Null then
  begin
    qCidade2.Close;
    qCidade2.SQL[10] := ' WHERE CODETDMUNICIPIO = ' + QuotedStr( lcbEstPag.KeyValue );
    qCidade2.Open;
  end;
end;

procedure TfCadastroFCFO.lcbEtdEntregaChange(Sender: TObject);
begin
//  if LimpaCidade3 then
//    lcbMunEntrega.KeyValue := '';

  if lcbEtdEntrega.KeyValue <> Null then
  begin
    qCidade3.Close;
    qCidade3.SQL[10] := ' WHERE CODETDMUNICIPIO = ' + QuotedStr( lcbEtdEntrega.KeyValue );
    qCidade3.Open;
  end;
end;

procedure TfCadastroFCFO.lcbCodColigadaEnter(Sender: TObject);
begin
  qCodColigada.Close;
  qCodColigada.SQL[10] := ' ORDER BY CODCOLIGADA ';
  qCodColigada.Open;
end;

procedure TfCadastroFCFO.lcbNomeColigadaEnter(Sender: TObject);
begin
  qCodColigada.Close;
  qCodColigada.SQL[10] := ' ORDER BY NOMEFANTASIA ';
  qCodColigada.Open;
end;

procedure TfCadastroFCFO.tsLimiteShow(Sender: TObject);
begin
  if ( dm.qFCFO.State in [dsEdit, dsInsert] ) then
  begin
    if ( Application.MessageBox( ' [00872] - Aviso: Para continuar é necessário salvar o Cliente. Deseja Salvar ? ','CRMi',MB_YESNO or MB_ICONQUESTION )= mrYes ) then
        btSalvarClick(Sender)
    else
        PageControl1.ActivePage := tsIdentificacao;
  end;
end;

procedure TfCadastroFCFO.dbCodMunEnter(Sender: TObject);
begin
   try
     qCidade.Close;
     qCidade.SQL[10] := ' WHERE CODETDMUNICIPIO = ' + QuotedStr( lcbEtd.KeyValue );
     qCidade.Open;
   except
   end;
end;

procedure TfCadastroFCFO.dbCodMunPagEnter(Sender: TObject);
begin
   try
     qCidade2.Close;
     qCidade2.SQL[10] := ' WHERE CODETDMUNICIPIO = ' + QuotedStr( lcbEstPag.KeyValue );
     qCidade2.Open;
   except
   end;
end;

procedure TfCadastroFCFO.dbMunEntregaEnter(Sender: TObject);
begin
   try
     qCidade3.Close;
     qCidade3.SQL[10] := ' WHERE CODETDMUNICIPIO = ' + QuotedStr( lcbEtdEntrega.KeyValue );
     qCidade3.Open;
   except
   end;
end;

procedure TfCadastroFCFO.lcbMunEntregaEnter(Sender: TObject);
begin
   try
     qCidade3.Close;
     qCidade3.SQL[10] := ' WHERE CODETDMUNICIPIO = ' + QuotedStr( lcbEtdEntrega.KeyValue );
     qCidade3.Open;
   except
   end;  
end;

procedure TfCadastroFCFO.LcbCodMunEnter(Sender: TObject);
begin
   try
     qCidade.Close;
     qCidade.SQL[10] := ' WHERE CODETDMUNICIPIO = ' + QuotedStr( lcbEtd.KeyValue );
     qCidade.Open;
   except
   end;     
end;

procedure TfCadastroFCFO.lcbCLC1Change(Sender: TObject);
begin
  lcbCLC2.KeyValue := lcbCLC1.KeyValue;
end;

procedure TfCadastroFCFO.lcbCLC2Change(Sender: TObject);
begin
  lcbCLC1.KeyValue := lcbCLC2.KeyValue;
end;

procedure TfCadastroFCFO.FormCreate(Sender: TObject);
begin
  LimpaCidade := False;
  LimpaCidade2 := False;
  LimpaCidade3 := False;
end;

procedure TfCadastroFCFO.dbEtdEnter(Sender: TObject);
begin
  LimpaCidade := True;
end;

procedure TfCadastroFCFO.lcbEtdEnter(Sender: TObject);
begin
  LimpaCidade := True;
end;

procedure TfCadastroFCFO.dbEtdExit(Sender: TObject);
begin
  LimpaCidade := False;
end;

procedure TfCadastroFCFO.lcbEtdExit(Sender: TObject);
begin
  LimpaCidade := False;
end;

procedure TfCadastroFCFO.dbEstPagEnter(Sender: TObject);
begin
  LimpaCidade2 := True;
end;

procedure TfCadastroFCFO.lcbEstPagEnter(Sender: TObject);
begin
  LimpaCidade2 := True;
end;

procedure TfCadastroFCFO.dbEtdEntregaEnter(Sender: TObject);
begin
  LimpaCidade3 := True;
end;

procedure TfCadastroFCFO.lcbEtdEntregaEnter(Sender: TObject);
begin
  LimpaCidade3 := True;
end;

procedure TfCadastroFCFO.dbEstPagExit(Sender: TObject);
begin
  LimpaCidade2 := False;
end;

procedure TfCadastroFCFO.lcbEstPagExit(Sender: TObject);
begin
  LimpaCidade2 := False;
end;

procedure TfCadastroFCFO.dbEtdEntregaExit(Sender: TObject);
begin
  LimpaCidade3 := True;
end;

procedure TfCadastroFCFO.lcbEtdEntregaExit(Sender: TObject);
begin
  LimpaCidade3 := True;
end;

procedure TfCadastroFCFO.lcbMunPagEnter(Sender: TObject);
begin
  try
   qCidade2.Close;
   qCidade2.SQL[10] := ' WHERE CODETDMUNICIPIO = ' + QuotedStr( lcbEstPag.KeyValue );
   qCidade2.Open;
  except
  end;
end;

end.
