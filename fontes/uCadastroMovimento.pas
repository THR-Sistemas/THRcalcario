unit uCadastroMovimento;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, JvExMask, JvToolEdit, JvMaskEdit,
  JvCheckedMaskEdit, JvDatePickerEdit, JvDBDatePickerEdit, JvExControls,
  JvDBLookup, Buttons, JvExButtons, JvBitBtn, JvExStdCtrls, JvDBCombobox,
  DBCtrls, JvSpeedButton, GridsEh, DBGridEh, ExtCtrls, DB, DBTables,         
  Menus, JvCaptionPanel, AdvToolBar, AdvGlowButton, JvExExtCtrls,
  JvExtComponent, JvDBRadioPanel, JvCombobox, ComCtrls, JvDBControls, JvEdit,
  JvValidateEdit, ToolEdit, RXDBCtrl, Grids, DBGrids, JvExDBGrids, JvDBGrid;

type
  TfCadastroMovimento = class(TForm)
    dsCliente: TDataSource;
    qCliente: TQuery;
    qClienteCODCFO: TStringField;
    qClienteNOME: TStringField;
    qClienteNOMEFANTASIA: TStringField;
    qClienteTELEFONE: TStringField;
    qClienteFAX: TStringField;
    qClienteEMAIL: TStringField;
    qClienteCODCOLIGADA: TSmallintField;
    qFilial: TQuery;
    qFilialCODFILIAL: TSmallintField;
    qFilialNOME: TStringField;
    dsFilial: TDataSource;
    qCondPagto: TQuery;
    dsCondPagto: TDataSource;
    qClienteCGCCFO: TStringField;
    qClienteCIDADE: TStringField;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    dbDataEmissao: TJvDBDateEdit;
    Label6: TLabel;
    Label3: TLabel;
    dbUsuario: TDBText;
    dbIDMov: TDBText;
    Label5: TLabel;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    dbNPedClienteGerado: TDBText;
    dbIdMovGerado: TDBText;
    dbNumeroMovGerado: TDBText;
    Label7: TLabel;
    dbDataValidade: TJvDBDateEdit;
    lbVencimento: TLabel;
    dbDataEntrega: TJvDBDateEdit;
    Label9: TLabel;
    lcbFilial: TJvDBLookupCombo;
    lcbNomeFilial: TJvDBLookupCombo;
    lcbCliente: TJvDBLookupCombo;
    lcbNomeCliente: TJvDBLookupCombo;
    Label10: TLabel;
    Label11: TLabel;
    dbFoneCliente: TDBText;
    Label12: TLabel;
    dbFaxCliente: TDBText;
    Label13: TLabel;
    dbEmailCliente: TDBText;
    dbCidade: TDBText;
    Label33: TLabel;
    Label20: TLabel;
    dbCotacao: TDBEdit;
    Panel1: TPanel;
    dbgItens: TDBGridEh;
    btIncluirItem: TJvSpeedButton;
    sbAlteraColunas: TJvSpeedButton;
    btAlterarItem: TJvSpeedButton;
    btExluirItem: TJvSpeedButton;
    TabSheet3: TTabSheet;
    Label25: TLabel;
    lcbCondPagto: TJvDBLookupCombo;
    lcbNomeCondPagto: TJvDBLookupCombo;
    Label21: TLabel;
    dbHistorico: TDBMemo;
    Label26: TLabel;
    Label22: TLabel;
    Panel5: TPanel;
    sbCalcular: TJvSpeedButton;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label32: TLabel;
    dbValorBruto: TDBEdit;
    dbTotalIPI: TDBEdit;
    dbTotalOrcamento: TDBEdit;
    dbQuantidade: TDBEdit;
    qTipoFaturamento: TQuery;
    dsTipoFaturamento: TDataSource;
    Qrpr: TQuery;
    DSrpr: TDataSource;
    QrprCODRPR: TStringField;
    QrprNOME: TStringField;
    cbStatus: TJvDBComboBox;
    qNat: TQuery;
    dsNat: TDataSource;
    qNatCODNAT: TStringField;
    qNatNOME: TStringField;
    qClienteCODETD: TStringField;
    qClienteATIVO: TSmallintField;
    qClienteCFOIMOB: TSmallintField;
    qMotivo: TQuery;
    dsMotivo: TDataSource;
    qMotivoDESCRICAO: TStringField;
    qMotivoCODCLIENTE: TStringField;
    qLocEstoque: TQuery;
    dsLocEstoque: TDataSource;
    qTransportadora: TQuery;
    dsTransportadora: TDataSource;
    qTransportadoraCODTRA: TStringField;
    qTransportadoraNOME: TStringField;
    qLocEstoqueCODLOC: TStringField;
    qLocEstoqueNOME: TStringField;
    qTipoFaturamentoCODTB5FLX: TStringField;
    qTipoFaturamentoDESCRICAO: TStringField;
    qVen: TQuery;
    dsVen: TDataSource;
    qVenCODVEN: TStringField;
    qVenNOME: TStringField;
    Label19: TLabel;
    DBText1: TDBText;
    qCxa: TQuery;
    dsCxa: TDataSource;
    qCxaCODCXA: TStringField;
    qCxaDESCRICAO: TStringField;
    qIndice: TQuery;
    dsIndice: TDataSource;
    qIndiceCODINDICE: TStringField;
    qIndiceDESCRICAO: TStringField;
    qCxaCODCOLIGADA: TSmallintField;
    Label24: TLabel;
    lcbCodTransp: TJvDBLookupCombo;
    lcbDescTrans: TJvDBLookupCombo;
    Panel3: TPanel;
    Label31: TLabel;
    Label36: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    JvDBLookupCombo5: TJvDBLookupCombo;
    Panel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    btNovo: TAdvGlowButton;
    AdvToolBar3: TAdvToolBar;
    sbPrimeiro: TAdvToolBarButton;
    sbAnterior: TAdvToolBarButton;
    sbProximo: TAdvToolBarButton;
    sbUltimo: TAdvToolBarButton;
    DBEdit5: TDBEdit;
    QrprPERCENTUAL: TFloatField;
    JvDBLookupCombo1: TJvDBLookupCombo;
    JvDBLookupCombo2: TJvDBLookupCombo;
    Label14: TLabel;
    qNatIDNAT: TIntegerField;
    JvDBRadioPanel1: TJvDBRadioPanel;
    Label15: TLabel;
    qryTprdLocLabel: TLabel;
    sbCliente: TSpeedButton;
    Label16: TLabel;
    DBEdit6: TDBEdit;
    Label17: TLabel;
    DBEdit7: TDBEdit;
    Label18: TLabel;
    cbDestaca: TDBCheckBox;
    DBCheckBox1: TDBCheckBox;
    pmMens: TPopupMenu;
    InserirMensagem1: TMenuItem;
    dbmPeso: TDBMemo;
    dbmNota: TDBMemo;
    Label23: TLabel;
    Label30: TLabel;
    qClienteCODTCF: TStringField;
    sbNat: TSpeedButton;
    lcbTipoNf: TJvDBLookupCombo;
    lcbDescrTipoNf: TJvDBLookupCombo;
    Label34: TLabel;
    dtsTipoNF: TDataSource;
    qryTipoNF: TQuery;
    qryTipoNFIDTIPONF: TIntegerField;
    qryTipoNFDESCRICAO: TStringField;
    sbGeraFin: TSpeedButton;
    DBCheckBox2: TDBCheckBox;
    JvSpeedButton1: TJvSpeedButton;
    JvSpeedButton2: TJvSpeedButton;
    pnlAlteracaoSaldo: TJvCaptionPanel;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvGlowButton2: TAdvGlowButton;
    AdvGlowButton1: TAdvGlowButton;
    rbAdicionar: TRadioButton;
    rbRetirar: TRadioButton;
    edQuantidade: TEdit;
    Label8: TLabel;
    lcbCultura: TDBLookupComboBox;
    lbAspasSimples: TLabel;
    dbValorFreteFOB: TDBEdit;
    dtDataValidade: TJvDBDateEdit;
    Label35: TLabel;
    dbcOperacaoTerceiro: TDBCheckBox;
    DBEdit8: TDBEdit;
    Label37: TLabel;
    Label38: TLabel;
    lcbCODUND: TJvDBLookupCombo;
    lcbCODUND2: TJvDBLookupCombo;
    Label41: TLabel;
    dbConsultaSerasa: TDBEdit;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btSairClick(Sender: TObject);
    procedure dbObservacaoExit(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure btAlterarItemClick(Sender: TObject);
    procedure sbCalcularClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure dbgItensDblClick(Sender: TObject);
    procedure btExluirItemClick(Sender: TObject);
    procedure btIncluirItemClick(Sender: TObject);
    procedure lcbClienteChange(Sender: TObject);
    procedure VerificaCampos(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sbAlteraColunasClick(Sender: TObject);
    procedure dbObservacaoKeyPress(Sender: TObject; var Key: Char);
    procedure lcbNomeCondPagtoEnter(Sender: TObject);
    procedure lcbClienteEnter(Sender: TObject);
    procedure lcbNomeClienteEnter(Sender: TObject);
    procedure dbFreteExtraExit(Sender: TObject);
    procedure lcbPlanoFinEnter(Sender: TObject);
    procedure lcbDescPlanofinEnter(Sender: TObject);
    procedure lcbRepresEnter(Sender: TObject);
    procedure lcbDescRepresEnter(Sender: TObject);
    procedure JvDBLookupCombo5Enter(Sender: TObject);
    procedure JvDBLookupCombo6Enter(Sender: TObject);
    procedure JvDBLookupCombo7Enter(Sender: TObject);
    procedure feArquivosExit(Sender: TObject);
    procedure dbrCIFFOBClick(Sender: TObject);
    procedure lcbCodTranspEnter(Sender: TObject);
    procedure lcbDescTransEnter(Sender: TObject);
    procedure lcbCodRPR2Enter(Sender: TObject);
    procedure lcbNomeRPR2Enter(Sender: TObject);
    procedure JvDBLookupCombo1Enter(Sender: TObject);
    procedure JvDBLookupCombo2Enter(Sender: TObject);
    procedure qFilialAfterScroll(DataSet: TDataSet);
    procedure lcbFilialChange(Sender: TObject);
    procedure JvDBLookupCombo1Change(Sender: TObject);
    procedure JvDBLookupCombo2Change(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure sbPrimeiroClick(Sender: TObject);
    procedure sbAnteriorClick(Sender: TObject);
    procedure sbProximoClick(Sender: TObject);
    procedure sbUltimoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sbClienteClick(Sender: TObject);
    procedure InserirMensagem1Click(Sender: TObject);
    procedure sbNatClick(Sender: TObject);
    procedure lcbTipoNfEnter(Sender: TObject);
    procedure lcbDescrTipoNfEnter(Sender: TObject);
    procedure sbGeraFinClick(Sender: TObject);
    procedure lcbCondPagtoEnter(Sender: TObject);
    procedure lcbCondPagtoChange(Sender: TObject);
    procedure JvSpeedButton1Click(Sender: TObject);
    procedure JvSpeedButton2Click(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure AdvGlowButton2Click(Sender: TObject);
    procedure edQuantidadeKeyPress(Sender: TObject; var Key: Char);
    procedure edQuantidadeExit(Sender: TObject);
    procedure DBEdit5KeyPress(Sender: TObject; var Key: Char);
    procedure dbHistoricoKeyPress(Sender: TObject; var Key: Char);
    procedure JvDBRadioPanel1Change(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure JvDBRadioPanel1Enter(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure ChecaEdicaoNumeroProcesso;
    procedure lcbCODUNDEnter(Sender: TObject);
    procedure lcbCODUND2Enter(Sender: TObject);
    procedure BloqueiaTipoFrete;
  private
    { Private declarations }
  public
    { Public declarations }
    AtualizaFrete : Boolean;
  end;

var
  fCadastroMovimento: TfCadastroMovimento;
  cOrdem : String;
  flag : integer;
  Erro : string;

implementation

uses uDM, uFuncCustom, uMain, uCadastroItensMovimento,
  uConfiguraColuna, MaskUtils, uVisaoMovimento, utnTelas, uCadastroFCFO,
  udmEmbracal, ActnList;

{$R *.dfm}

procedure TfCadastroMovimento.FormShow(Sender: TObject);
var campo : string;
    testo : integer;
begin
  dtDataValidade.ReadOnly := not fMain.A060115.Enabled;

  try
    with dmEmbracal do
    begin
      dbIB.Close;
      dbIB.Open;

      qCultura.Close;
      qCultura.Open;
    end;
  except
  end;

   testo := 0;
   PageControl1.ActivePage := TabSheet1;

   CarregaGrid( dbgItens );

   cOrdem := OrdemGrid( dbgItens );

   IF NOT ( fMain.A020402.Enabled ) THEN
      btSalvar.Enabled := FALSE;

   IF Not ( fMain.A020401.Enabled ) THEN
      btNovo.Enabled := FALSE;

   if fMain.TipoMov = '1' then
   begin
      Label20.Caption := 'Pedido do Cliente';
      Label16.Visible := false;
      DBEdit6.Visible := false;
      lcbCultura.Visible := false;
      Label17.Visible := false;
   end
   ELSE
   if fMain.TipoMov = '2' then
   begin
      Label20.Caption := 'Representante';
      Label16.Visible := true;
      DBEdit6.Visible := true;
      lcbCultura.Visible := true;
      Label17.Visible := true;
   end;

   top := 0;

   qFilial.Close;
   qFilial.Params[0].Value := fMain.Empresa;
   qFilial.Open;

   qIndice.Close;
   qIndice.Params[0].Value := fMain.Empresa;
   qIndice.Open;
   
   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;
   qCliente.Open;

   qCondPagto.Close;
   qCondPagto.SQL.Clear;

   if fMain.TipoMov = '2' then
     qCondPagto.SQL.Add(' SELECT A.CODCPG, A.NOME ' +
                        '   FROM TCPG A, CRMPLANODELPHIRM B ' +
                        '  WHERE A.CODCOLIGADA = :P_CODCOLIGADA ' +
                        '    AND A.PLANOVENDA = 1 ' +
                        '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                        '    AND A.CODCPG = B.CODCPG ')
   else
     qCondPagto.SQL.Add(' SELECT CODCPG,NOME ' +
                        '   FROM TCPG ' +
                        '  WHERE CODCOLIGADA = :P_CODCOLIGADA AND PLANOVENDA = 1 ');

   qCondPagto.Params[0].Value := fMain.Empresa;
   qCondPagto.Open;

   qTipoFaturamento.Close;
   qTipoFaturamento.Params[0].Value := FMAIN.Empresa;
   qTipoFaturamento.Open;

   Qrpr.Close;
   Qrpr.Params[0].Value := FMAIN.Empresa;
   Qrpr.Open;

   qVen.Close;
   qVen.Params[0].Value := FMAIN.Empresa;
   qVen.Open;

   qCxa.Close;
   qCxa.Params[0].Value := FMAIN.Empresa;
   qCxa.Open;

   qTipoFaturamento.Close;
   qTipoFaturamento.Params[0].Value := FMAIN.Empresa;
   qTipoFaturamento.Open;

   qTransportadora.Close;
   qTransportadora.Params[0].Value := FMAIN.Empresa;
   qTransportadora.Open;

   qNat.Close;
   qNat.Params[0].Value := FMAIN.Empresa;
   qNat.Open;

   qryTipoNF.Close;
   qryTipoNF.Params[0].Value := FMAIN.Empresa;
   qryTipoNF.Params[1].Value := DM.qMovimentoIDTIPONF.AsInteger;
   qryTipoNF.Open;


   if pos(' DESC', cOrdem) > 0 then
      flag := 1
   else
      flag := 0;

   if pos(' DESC', cOrdem) > 0 then
      campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
   else
      campo := cOrdem;

   lcbNomeCliente.SetFocus;

   qLocEstoque.Close;
   qLocEstoque.Params[0].Value := fMain.Empresa;
   qLocEstoque.Open;

   lcbCondPagtoChange(Sender);

   AtualizaFrete := False;

   if DM.IntegraDelphi then
   begin
     dbCotacao.Color := clInfoBk;
     DBEdit6.Color := clInfoBk;
//     lcbCultura.Color := clInfoBk;
   end
   else
   begin
     dbCotacao.Color := clWindow;
     DBEdit6.Color := clWindow;
//     lcbCultura.Color := clWindow;
   end;

   ChecaEdicaoNumeroProcesso;

   DM.qMovimentoIDTIPONFChange(Nil);

  if ( DM.qMovimentoSTATUS.AsString <> 'A' ) and ( DM.qMovimentoSTATUS.AsString <> '' ) then
    DM.BloqueiaEdicao(True)
  else
    DM.BloqueiaEdicao(False);

  BloqueiaTipoFrete;
end;

procedure TfCadastroMovimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if FormAtivo( fCadastroItensMovimento ) then
  begin
    Action := caNone;
    fCadastroItensMovimento.Show;
  end
  else
  if ( dm.qMovimento.State in [dsInsert,dsEdit] ) then
    Action := caNone
  else
  begin
    fMain.DeletaMenu( fCadastroMovimento );
    fCadastroMovimento := nil;
    Action := caFree;
  end;
end;

procedure TfCadastroMovimento.btSairClick(Sender: TObject);
var botao : integer;
    campo : string;
begin
  if DM.qMovimento.State in [dsEdit, dsInsert] then
  begin
    if fMain.A020402.Enabled = true then
    begin
      botao := MessageDlg('[00105] - Aviso: Deseja Salvar as Alterações?', mtConfirmation, [mbYes,mbNo,mbCancel], 0);
      if botao = 6 then
      begin
        btSalvarClick( sender );

        if erro <> '' then
          exit;

        fVisaoMovimento.qVisaoItens.Close;
        campo:= FloatToStr( fVisaoMovimento.qVisaoMovimentoIDMOV.Value );
        fVisaoMovimento.sbAtualizarClick(Sender);
        fVisaoMovimento.qVisaoMovimento.Locate('IDMOV',campo,[loCaseInsensitive,loPartialKey]);
        DM.qItens.Close;
        if formativo(fVisaoMovimento) then
           fVisaoMovimento.sbAtualizarClick(Sender);
        Self.Close;
      end

      else
      if botao = 7 then
      begin
        DM.qMovimento.Cancel;
        fVisaoMovimento.qVisaoItens.Close;
        campo:= FloatToStr( fVisaoMovimento.qVisaoMovimentoIDMOV.Value );
        fVisaoMovimento.sbAtualizarClick(Sender);
        fVisaoMovimento.qVisaoMovimento.Locate('IDMOV',campo,[loCaseInsensitive,loPartialKey]);
        DM.qItens.Close;
        Self.Close;
      end;
    end;
  end
  else
  begin
    DM.qMovimento.Cancel;
    campo:= FloatToStr( fVisaoMovimento.qVisaoMovimentoIDMOV.Value );
    fVisaoMovimento.sbAtualizarClick(Sender);
    fVisaoMovimento.qVisaoMovimento.Locate('IDMOV',campo,[loCaseInsensitive,loPartialKey]);
    DM.qItens.Close;
    Self.Close;
  end;
end;

procedure TfCadastroMovimento.dbObservacaoExit(Sender: TObject);
begin
   btIncluirItemClick(Sender);
end;

procedure TfCadastroMovimento.btSalvarClick(Sender: TObject);
var campo, mensagemBloq, Campos : string;
    qAliqIPI, qAliqICMS, qryItmPedido, qryConsultaIb : TQuery;
    IDMOV : INTEGER ;
begin
  IF NOT fMain.A020402.Enabled THEN
  BEGIN
    Application.MessageBox('Aviso: Não possui direito a Salvar Registro !', 'CRMi', MB_OK+MB_ICONEXCLAMATION);
    Exit;
  END;

  VerificaCampos( sender );

  with DM.QAux do
  begin
    Close;
    SQL.Clear;
    SQL.Add( ' SELECT CODTCF, TIPORUA, TIPOBAIRRO FROM FCFO WHERE CODCOLIGADA = ' + inttostr( fMain.Empresa ) );
    SQL.Add( ' AND CODCFO = ' + QuotedStr( qClienteCODCFO.Value ) );
    Open;

    Campos := '';

    if Trim(FieldByName('CODTCF').AsString) = '' then
      Campos := 'CODTCF';

    if Trim(FieldByName('TIPORUA').AsString) = '' then
      Campos := Campos + #13 + 'TIPORUA';

    if Trim(FieldByName('TIPOBAIRRO').AsString) = '' then
      Campos := Campos + #13 + 'TIPOBAIRRO';

    if Trim(Campos) <> '' then
    begin
      Application.MessageBox(PChar('Atenção campos existem campos nao preenchidos no cadastro!' + #13 + #13 + Campos), 'CRMi', MB_ICONWARNING);
      Abort;
    end;
  end;

  if not ( DM.qMovimento.State in [dsEdit, dsInsert]) then
     DM.qMovimento.Edit;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT STATUS FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(dm.qMovimentoIDMOV.Value));
  DM.QAux.Open;
  
  if not dm.QAux.IsEmpty then
  begin
    if ( DM.QAux.FieldByName( 'STATUS' ).AsString <> 'A' ) then
    begin
      if ( ( not fMain.A060014.Enabled ) and ( fMain.TipoMov = '1' ) ) or ( ( not fMain.A060114.Enabled ) and ( fMain.TipoMov = '2' ) ) then
      BEGIN
        Application.MessageBox('Aviso: Movimento diferente de Aberto, não pode ser alterado !', 'CRMi', MB_OK+MB_ICONINFORMATION);
        dm.qMovimento.Cancel;
        exit;
      END;
    end;
  end;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT B.CODIGOPRD FROM CRMITMMOVIMENTO A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND A.IDMOV = ' + IntToStr(dm.qMovimentoIDMOV.Value));
  DM.QAux.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
  DM.QAux.Open;

  IF DM.QAux.IsEmpty then
  begin
    Application.MessageBox(PChar('[00489] - Aviso: Não Existe Item no Movimento! '), 'CRMi', MB_ICONHAND or MB_OK);
    exit;
  end;

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  { VERIFICO SE O NÚMERO DO PROCESSO JÁ EXISTE NO SGA }
  if ((fMain.TipoMov = '2') and (DM.QAux.FieldByName('CODIGOPRD').AsString = '01.00001')) and
      (DM.qMovimentoIDTIPONF.Value <> 4) and
      (DM.qMovimentoIDTIPONF.Value <> 3) and
      (DM.qMovimentoIDTIPONF.Value <> 7) and
      (not dbcOperacaoTerceiro.Checked) and
      (DM.qMovimento.State = dsInsert) and (DM.qParTotal.FieldByName('INTEGRADELPHI').AsString = 'S') then
  begin
    qryConsultaIb := TQuery.Create(nil);
    qryConsultaIb.DatabaseName := dmEmbracal.dbIB.DatabaseName;

    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add( ' SELECT * FROM PEDIDO WHERE PEDNUMFORM = ' +  Trim(DBEdit6.Text)  );
    qryConsultaIb.Open;

    if not qryConsultaIb.IsEmpty then
    begin
      Application.MessageBox('Atenção! Número de Processo já cadastrado no SGA!', 'CRMi', MB_ICONWARNING);
      qryConsultaIb.Destroy;
      DBEdit6.SetFocus;
      Abort;
    end
    else
      qryConsultaIb.Destroy;
  end;

  dm.QAux2.Close;
  dm.QAux2.SQL.Clear;
  dm.QAux2.SQL.Add( ' SELECT MSGBLOQUEIO FROM FCFOCOMPL WHERE CODCOLIGADA = ' + IntToStr( qClienteCODCOLIGADA.Value ) );
  dm.QAux2.SQL.Add( ' AND CODCFO = ' + QuotedStr( qClienteCODCFO.Value ) );
  DM.QAux2.Open;

  IF ( AllTrim( DM.QAux2.FieldByName( 'MSGBLOQUEIO' ).AsString ) <> '' ) THEN
       ShowMessage( DM.QAux2.FieldByName( 'MSGBLOQUEIO' ).AsString );


  Erro := '';
  campo := '';

  if (Erro = '') and (DM.qMovimento.State in [dsEdit, dsInsert]) then
  begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' SELECT CODRPR FROM FCFODEF WHERE CODCOLIGADA = ' + inttostr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr( qClienteCODCFO.Value ) );
    DM.QAux.SQL.Add( ' AND CODCOLCFO = ' + inttostr( qClienteCODCOLIGADA.Value ) );
    DM.QAux.Open;

    campo := IntToStr(DM.qMovimentoIDMOV.Value);

    fMain.MudaFonteTiraGrifado( DM.qMovimento, Self );

    if ( DM.qMovimentoSTATUS.AsString = 'A' ) then
    begin
      if lcbTipoNf.KeyValue > 1 then
         DM.qMovimentoNOTAMAE.AsInteger := 1
      else
         DM.qMovimentoNOTAMAE.AsInteger := 0;

      sbCalcularClick( sender );

      DM.qMovimentoOBSERVACAO.Value := StringReplace(StringReplace(DM.qMovimentoOBSERVACAO.Value, '"', '', [rfReplaceAll]), PChar(lbAspasSimples.Caption), '', [rfReplaceAll]);
      DM.qMovimentoHISTORICOLONGO.Value := StringReplace(StringReplace(DM.qMovimentoHISTORICOLONGO.Value, '"', '', [rfReplaceAll]), PChar(lbAspasSimples.Caption), '', [rfReplaceAll]);
    end;

    DM.qMovimento.Post;
    sbNatClick(Sender);

    IF FormAtivo(fVisaoMovimento) then
       fVisaoMovimento.SqlBotao := ' STATUS = ' + QuotedStr( DM.qMovimentoSTATUS.AsString ) ;

    IF FormAtivo(fVisaoMovimento) then
       fVisaoMovimento.sbAtualizarClick( sender );

    IF NOT fVisaoMovimento.qVisaoMovimento.Locate('IDMOV', campo, [loCaseInsensitive, loPartialKey]) then
       Self.Close;

    fVisaoMovimento.qVisaoMovimento.Locate('IDMOV', campo, [loCaseInsensitive, loPartialKey]);
    fVisaoMovimento.dbgGrid.SelectedRows.CurrentRowSelected := true;

    DM.qMovimento.Close;
    DM.qMovimento.Params[0].Value := fVisaoMovimento.qVisaoMovimentoCODCOLIGADA.Value;
    DM.qMovimento.Params[1].Value := campo;
    DM.qMovimento.Open;

    fVisaoMovimento.qVisaoItens.Close;
    fVisaoMovimento.qVisaoItens.Params[0].Value := fVisaoMovimento.qVisaoMovimentoIDMOVGERADO.Value;
    fVisaoMovimento.qVisaoItens.Params[1].Value := fMain.Empresa;
    fVisaoMovimento.qVisaoItens.Params[2].Value := campo;
    fVisaoMovimento.qVisaoItens.Open;

    DM.qVisaoItens1.Close;
    DM.qVisaoItens1.Open;

    DM.qItens.Close;
    DM.qItens.Open;

    dm.qMovimento.Edit;

    geraImposto( StrToInt( campo ) );

    fMain.NFouPed := 2;

    geraFinanceiro( StrToInt( campo ), '2.2.10' );
    acertaParcela( StrToInt( campo ), fMain.Empresa );
    (*
    qryItmPedido := TQuery.Create(nil);
    qryItmPedido.DatabaseName := DM.CRM.DatabaseName;

    qryItmPedido.Close;
    qryItmPedido.SQL.Clear;
    qryItmPedido.SQL.Add( ' SELECT B.CODIGOPRD FROM CRMITMMOVIMENTO A, TPRD B WHERE A.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qryItmPedido.SQL.Add( ' AND A.IDMOV = ' + campo );
    qryItmPedido.SQL.Add( ' AND A.IDPRD = B.IDPRD AND A.CODCOLIGADA = B.CODCOLIGADA ' );
    qryItmPedido.Open;

    IF ((fMain.TipoMov = '2') and (qryItmPedido.FieldByName('CODIGOPRD').AsString = '01.00001')) and (DM.qMovimentoIDTIPONF.Value <> 4) and (DM.qMovimentoIDTIPONF.Value <> 3) THEN
    BEGIN
      try
//        verificaCliente( qClienteCGCCFO.AsString );
        verificaPedido( DM.qMovimentoIDMOV.AsInteger, DM.qMovimentoIDMOVGERADO.AsInteger );
      except
        if DM.IntegraDelphi then
          Application.MessageBox( ' Erro: Pedido não gerado no SGA! ', 'Erro', MB_OK or MB_ICONHAND );
      end;
    END;
    qryItmPedido.Close;
    qryItmPedido.Free;  *)
  end;


  if not ( fVisaoMovimento.qVisaoMovimentoMOVIMPRESSO.Value = 1 ) then
  BEGIN
    if ( Application.MessageBox( 'Aviso: Deseja Imprimir o Pedido','CRMi', MB_YESNO  ) = mryes ) then
       fVisaoMovimento.sbEnviaCartaClick(Sender);
  END;
//  btSalvar.SetFocus;
end;

procedure TfCadastroMovimento.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgItens;
  fConfiguraColuna.ShowModal;
end;

procedure TfCadastroMovimento.btAlterarItemClick(Sender: TObject);
begin
  if fVisaoMovimento.qVisaoItens.IsEmpty then
     exit;

  if ( (fCadastroItensMovimento = nil) and (FormAtivo(fCadastroMovimento) ) ) then
  begin
    DM.qItens.Close;
    DM.qItens.Params[0].Value := fMain.Empresa;
    DM.qItens.Params[1].Value := fVisaoMovimento.qVisaoItensIDMOV.Value;
    DM.qItens.Params[2].Value := fVisaoMovimento.qVisaoItensNSEQITMMOV.Value; 
    DM.qItens.Open;

    Application.CreateForm( TfCadastroItensMovimento, fCadastroItensMovimento);
    fMain.AdicionaMenu( fCadastroItensMovimento );

    fCadastroItensMovimento.vePrecoTabela.Value := fCadastroItensMovimento.qProdutoPRECO1.Value;
    fCadastroItensMovimento.veDifValor.Value := fCadastroItensMovimento.vePrecoTabela.Value - DM.qItensPRECOUNITARIO.Value;

    if fCadastroItensMovimento.vePrecoTabela.Value > 0 then
       fCadastroItensMovimento.veDifPerc.Value := (fCadastroItensMovimento.veDifValor.Value * 100) / fCadastroItensMovimento.vePrecoTabela.Value;

    fCadastroItensMovimento.Show;
  end
  else
    fCadastroItensMovimento.Show;
end;

procedure TfCadastroMovimento.sbCalcularClick(Sender: TObject);
begin
   if not (DM.qMovimento.State in [dsEdit, dsInsert]) then
      DM.qMovimento.Edit;

   DM.QAux.Close;
   DM.QAux.SQL.Clear;
   DM.QAux.SQL.Add( ' SELECT SUM(VALORIPI) VALORIPI,SUM(QUANTIDADE) QUANTIDADE, SUM(VALORTOTALITEM) TOTALPRD ');
   DM.QAux.SQL.Add( ' FROM CRMITMMOVIMENTO ');
   DM.QAux.SQL.Add( ' WHERE IDMOV = ' + IntToStr(DM.qMovimentoIDMOV.Value) );
   DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) );   
   DM.QAux.Open;

   DM.qMovimentoVALORTOTALIPI.Value := DM.QAux.FieldByName('VALORIPI').AsFloat;
   DM.qMovimentoQUANTIDADETOTAL.Value := DM.QAux.FieldByName('QUANTIDADE').AsFloat;
   DM.qMovimentoVALORBRUTO.Value := DM.QAux.FieldByName('TOTALPRD').AsFloat;
   DM.qMovimentoPESOLIQUIDO.Value := DM.QAux.FieldByName('QUANTIDADE').AsFloat;
   DM.qMovimentoPESOBRUTO.Value := DM.QAux.FieldByName('QUANTIDADE').AsFloat;

   DM.qMovimentoVALORLIQUIDO.Value := (DM.qMovimentoVALORBRUTO.Value + DM.qMovimentoVALORTOTALIPI.Value + DM.qMovimentoVALOREXTRA2.Value) - DM.qMovimentoVALORDESC.Value;
end;

procedure TfCadastroMovimento.btCancelarClick(Sender: TObject);
begin
  if DM.qMovimento.State in [dsEdit, dsInsert] then
  begin
    if MessageDlg('[00104] - Aviso: Deseja Cancelar as Alterações?', mtConfirmation, [mbYes,mbNo], 0) = mrYes then
    begin
        fMain.MudaFonteTiraGrifado( DM.qMovimento, Self );
        DM.qMovimento.Cancel;
    end;
  end;
end;

procedure TfCadastroMovimento.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroMovimento.dbgItensDblClick(Sender: TObject);
begin
   btAlterarItemClick(Sender);
end;

procedure TfCadastroMovimento.btExluirItemClick(Sender: TObject);
begin
  try
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(fVisaoMovimento.qVisaoItensIDMOV.Value));
    DM.QAux.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr(fVisaoMovimento.qVisaoItensNSEQITMMOV.Value));
    DM.QAux.ExecSQL;

    fVisaoMovimento.qVisaoItens.Close;
    fVisaoMovimento.qVisaoItens.Params[0].Value := DM.qMovimentoIDMOVORIGEM.Value;
    fVisaoMovimento.qVisaoItens.Params[1].Value := DM.qMovimentoCODCOLIGADA.Value;
    fVisaoMovimento.qVisaoItens.Params[2].Value := DM.qMovimentoIDMOV.Value;
    fVisaoMovimento.qVisaoItens.Open;
  except
    MessageDlg('[00101] - Erro: Impossível Excluir Registro!', mtError, [mbOK], 0);
  end;

  BloqueiaTipoFrete;
end;

procedure TfCadastroMovimento.btIncluirItemClick(Sender: TObject);
begin
  if fMain.TipoMov = '1' then
  begin
    if ( (fCadastroItensMovimento = nil) ) then
    begin
      Application.CreateForm( TfCadastroItensMovimento, fCadastroItensMovimento );
      fmain.AdicionaMenu( fCadastroItensMovimento );

      DM.qItens.Close;
      DM.qItens.Open;

      DM.qItens.Append;
      DM.qItensIDMOV.Value := DM.qMovimentoIDMOV.Value;

      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' SELECT ISNULL(MAX(NSEQITMMOV),0) + 1 ULTIMO FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa)  );
      DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(DM.qItensIDMOV.Value)  );
      DM.QAux.Open;

      DM.qItensNSEQITMMOV.Value := DM.QAux.FieldByName('ULTIMO').AsInteger;
      DM.qItensMOEDA.Value := 'Real';
      fCadastroItensMovimento.Show;
    end
    else
      fCadastroItensMovimento.Show;
  end
  else if fMain.TipoMov = '2' then
  begin
    Application.CreateForm( TfrmTelas, frmTelas );
    frmTelas.View := 1;
    frmTelas.ShowModal;
  end
  else if fMain.TipoMov = '3' then
  begin
    Application.CreateForm( TfrmTelas, frmTelas );
    frmTelas.View := 1;
    frmTelas.ShowModal;
  end;

  BloqueiaTipoFrete;
end;

procedure TfCadastroMovimento.lcbClienteChange(Sender: TObject);
var Campos : String;
begin
  with DM.QAux do
  begin
    Close;
    SQL.Clear;
    SQL.Add( ' SELECT CODTCF, TIPORUA, TIPOBAIRRO FROM FCFO WHERE CODCOLIGADA = ' + inttostr( fMain.Empresa ) );
    SQL.Add( ' AND CODCFO = ' + QuotedStr( qClienteCODCFO.Value ) );
    Open;

    Campos := '';

    if Trim(FieldByName('CODTCF').AsString) = '' then
      Campos := 'CODTCF';

    if Trim(FieldByName('TIPORUA').AsString) = '' then
      Campos := Campos + #13 + 'TIPORUA';

    if Trim(FieldByName('TIPOBAIRRO').AsString) = '' then
      Campos := Campos + #13 + 'TIPOBAIRRO';

    if Trim(Campos) <> '' then
      Application.MessageBox(PChar('Atenção campos existem campos nao preenchidos no cadastro!' + #13 + #13 + Campos), 'CRMi', MB_ICONWARNING);
  end;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT CODRPR FROM FCFODEF WHERE CODCOLIGADA = ' + inttostr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND CODCFO = ' + QuotedStr( qClienteCODCFO.Value ) );
  DM.QAux.SQL.Add( ' AND CODCOLCFO = ' + inttostr( qClienteCODCOLIGADA.Value ) );
  DM.QAux.Open;

  DM.QAux2.Close;
  DM.QAux2.SQL.Clear;
  DM.QAux2.SQL.Add( ' SELECT CODCPGVENDA FROM TCPGFCFO WHERE CODCOLIGADA = ' + inttostr( fMain.Empresa ) );
  DM.QAux2.SQL.Add( ' AND CODCFO = ' + QuotedStr( qClienteCODCFO.Value ) );
  DM.QAux2.SQL.Add( ' AND CODCOLCFO = ' + inttostr( qClienteCODCOLIGADA.Value ) );
  DM.QAux2.Open;

  dm.QAux3.Close;
  dm.QAux3.SQL.Clear;
  dm.QAux3.SQL.Add( ' SELECT MSGBLOQUEIO FROM FCFOCOMPL WHERE CODCOLIGADA = ' + IntToStr( qClienteCODCOLIGADA.Value ) );
  dm.QAux3.SQL.Add( ' AND CODCFO = ' + QuotedStr( qClienteCODCFO.Value ) );
  DM.QAux3.Open;

  if DM.qMovimento.State in [dsEdit, dsInsert] then
  BEGIN
     DM.qMovimentoCODCOLCFO.Value := qClienteCODCOLIGADA.Value;
     if NOT ( DM.QAux.IsEmpty ) then
     BEGIN
        DM.qMovimentoCODRPR.AsString := DM.QAux.FIELDBYNAME( 'CODRPR' ).AsString;
        DM.qMovimentoCODCPG.AsString := DM.QAux2.FIELDBYNAME( 'CODCPGVENDA' ).AsString;

     END;
     DM.qMovimentoMENSAGEMPESAGEM.AsString := DM.QAux3.FieldByName( 'MSGBLOQUEIO' ).AsString;
  END;

end;

procedure TfCadastroMovimento.VerificaCampos(Sender: TObject);

  function NumeroProcessoJaCadastrado: Boolean;
  begin
    Result := False;

    with DM do
    begin
      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   ' AND NUMPROCESSO = ' + QuotedStr(DBEdit6.Text) +
//                   ' AND IDMOV <> IDMOVORIGEM ' +
                   ' AND IDMOV <> ' + qMovimentoIDMOV.AsString);
      QAux.Open;

      Result := not QAux.IsEmpty;
    end;
  end;

  function ClienteBloqueado(CodigoCFO: String): Boolean;
  begin
    with DM do
    begin
      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' SELECT CFOIMOB FROM FCFO WHERE ((CODCOLIGADA = 0) OR (CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '))' +
                   ' AND CODCFO = ' + QuotedStr(CodigoCFO));
      QAux.Open;

      Result := QAux.FieldByName('CFOIMOB').AsString = '1';
    end;
  end;

begin
  Erro := '';

  IF dbDataEmissao.Date = 0 then Erro := Erro + 'Data de Emissão' + Chr(10);
  IF dtDataValidade.Date = 0 then Erro := Erro + 'Data de Validade' + Chr(10);
  IF Trim(lcbFilial.Value) = '' then Erro := Erro + 'Filial' + Chr(10);
  IF Trim(lcbCliente.Value) = '' then Erro := Erro + 'Cliente / Fornecedor' + Chr(10);
  IF Trim(lcbCODUND.Value) = '' then Erro := Erro + 'Unidade' + Chr(10);
  IF (fMain.TipoMov <> '3') and (Trim(JvDBLookupCombo1.Text) = '') then Erro := Erro + 'Natureza' + Chr(10);
  IF Trim(lcbCondPagto.Value) = '' then Erro := Erro + 'Cond. Pagto' + Chr(10);
  IF (DM.IntegraDelphi) and ( Trim(dbCotacao.Text) = '' ) and ( fMain.TipoMov = '2' ) then Erro := Erro + 'Representante' + Chr(10);
  IF (DM.IntegraDelphi) and ( Trim(DBEdit6.Text) = '' ) and ( fMain.TipoMov = '2' ) and ( DM.qMovimentoCODFILIAL.Value <> 5) then Erro := Erro + 'Número do Processo' + Chr(10);
  IF (DM.IntegraDelphi) and ( Trim(lcbCultura.Text) = '' ) and ( fVisaoMovimento.qVisaoItensCODIGOPRD.AsString = '01.00001' ) then Erro := Erro + 'Cultura' + Chr(10);

  If Erro <> '' Then
  begin
     MessageDlg('[00267] - Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     Abort;
  end
  else if (fMain.TipoMov = '2') and (not dbcOperacaoTerceiro.Checked) and (Trim(DBEdit6.Text) <> '') and ((DM.qMovimento.State = dsInsert) and (NumeroProcessoJaCadastrado)) Then
  begin
     MessageDlg('Aviso: Número de Processo já cadastrado para outro Pedido!', mtInformation,[mbOk], 1);
     Abort;
  end
  else IF (lcbCliente.Text <> '') and ClienteBloqueado(lcbCliente.KeyValue) then
  begin
     MessageDlg('Aviso: Cliente bloqueado para Pedidos!', mtInformation,[mbOk], 1);
     Abort;
  end;
end;

procedure TfCadastroMovimento.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroMovimento.sbAlteraColunasClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgItens;
  fConfiguraColuna.ShowModal;
end;

procedure TfCadastroMovimento.dbObservacaoKeyPress(Sender: TObject;
  var Key: Char);
begin
  if (Key = #13) then
     btIncluirItemClick( sender );
end;

procedure TfCadastroMovimento.lcbNomeCondPagtoEnter(Sender: TObject);
begin
  qCondPagto.Close;
  qCondPagto.SQL.Clear;

  if fMain.TipoMov = '2' then
    qCondPagto.SQL.Add(' SELECT A.CODCPG, A.NOME ' +
                       '   FROM TCPG A, CRMPLANODELPHIRM B ' +
                       '  WHERE A.CODCOLIGADA = :P_CODCOLIGADA ' +
                       '    AND A.PLANOVENDA = 1 ' +
                       '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                       '    AND A.CODCPG = B.CODCPG ORDER BY NOME ')
  else
    qCondPagto.SQL.Add(' SELECT CODCPG,NOME ' +
                       '   FROM TCPG ' +
                       '  WHERE CODCOLIGADA = :P_CODCOLIGADA AND PLANOVENDA = 1 ORDER BY NOME ');

  qCondPagto.Params[0].Value := fMain.Empresa;
  qCondPagto.Open;
end;

procedure TfCadastroMovimento.lcbClienteEnter(Sender: TObject);
begin
   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;
   qCliente.SQL[12] := ' ORDER BY CODCFO ';
   qCliente.Open;
end;

procedure TfCadastroMovimento.lcbNomeClienteEnter(Sender: TObject);
begin
   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;
   qCliente.SQL[12] := ' ORDER BY CGCCFO ';
   qCliente.Open;
end;

procedure TfCadastroMovimento.dbFreteExtraExit(Sender: TObject);
begin
  btSalvar.SetFocus;
end;

procedure TfCadastroMovimento.lcbPlanoFinEnter(Sender: TObject);
begin
  qTipoFaturamento.Close;
  qTipoFaturamento.Params[0].Value := FMAIN.Empresa;
  qTipoFaturamento.SQL[10] := ' ORDER BY CODTB5FLX ' ;
  qTipoFaturamento.Open;
end;

procedure TfCadastroMovimento.lcbDescPlanofinEnter(Sender: TObject);
begin
  qTipoFaturamento.Close;
  qTipoFaturamento.Params[0].Value := FMAIN.Empresa;
  qTipoFaturamento.SQL[10] := ' ORDER BY DESCRICAO ' ;
  qTipoFaturamento.Open;
end;

procedure TfCadastroMovimento.lcbRepresEnter(Sender: TObject);
begin
  Qrpr.Close;
  Qrpr.Params[0].Value := fMain.Empresa;
  Qrpr.SQL[10] := ' ORDER BY CODRPR ';
  Qrpr.Open;
end;

procedure TfCadastroMovimento.lcbDescRepresEnter(Sender: TObject);
begin
  Qrpr.Close;
  Qrpr.Params[0].Value := fMain.Empresa;
  Qrpr.SQL[10] := ' ORDER BY NOME ';
  Qrpr.Open;
end;

procedure TfCadastroMovimento.JvDBLookupCombo5Enter(Sender: TObject);
begin
   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;
   qCliente.SQL[12] := ' ORDER BY NOME ';
   qCliente.Open;
end;

procedure TfCadastroMovimento.JvDBLookupCombo6Enter(Sender: TObject);
begin
   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;
   qCliente.SQL[12] := ' ORDER BY CODCFO ';
   qCliente.Open;
end;

procedure TfCadastroMovimento.JvDBLookupCombo7Enter(Sender: TObject);
begin
   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;
   qCliente.SQL[12] := ' ORDER BY NOMEFANTASIA ';
   qCliente.Open;
end;

procedure TfCadastroMovimento.feArquivosExit(Sender: TObject);
begin
  PageControl1.ActivePage := TabSheet2;
end;

procedure TfCadastroMovimento.dbrCIFFOBClick(Sender: TObject);
begin
  if dm.qMovimento.State in [dsInsert, dsEdit] then
     DM.qMovimento.Edit;

end;

procedure TfCadastroMovimento.lcbCodTranspEnter(Sender: TObject);
begin
   qTransportadora.Close;
   qTransportadora.Params[0].Value := FMAIN.Empresa;
   qTransportadora.SQL[10] := ' ORDER BY CODTRANSPORTADORA ';
   qTransportadora.Open;
end;

procedure TfCadastroMovimento.lcbDescTransEnter(Sender: TObject);
begin
   qTransportadora.Close;
   qTransportadora.Params[0].Value := FMAIN.Empresa;
   qTransportadora.SQL[10] := ' ORDER BY NOME ';
   qTransportadora.Open;
end;

procedure TfCadastroMovimento.lcbCodRPR2Enter(Sender: TObject);
begin
  qVen.Close;
  qVen.Params[0].Value := fMain.Empresa;
  qVen.SQL[10] := ' ORDER BY CODVEN ';
  qVen.Open;
end;

procedure TfCadastroMovimento.lcbNomeRPR2Enter(Sender: TObject);
begin
  qVen.Close;
  qVen.Params[0].Value := fMain.Empresa;
  qVen.SQL[10] := ' ORDER BY NOME ';
  qVen.Open;

end;

procedure TfCadastroMovimento.JvDBLookupCombo1Enter(Sender: TObject);
begin
  qNat.Close;
  qNat.Params[0].Value := fMain.Empresa;
  qNat.SQL[10] := ' ORDER BY NOME ';
  qNat.Open;
end;

procedure TfCadastroMovimento.JvDBLookupCombo2Enter(Sender: TObject);
begin
  qNat.Close;
  qNat.Params[0].Value := fMain.Empresa;
  qNat.SQL[10] := ' ORDER BY CODNAT ';
  qNat.Open;

end;

procedure TfCadastroMovimento.qFilialAfterScroll(DataSet: TDataSet);
begin
  qLocEstoque.Close;
  qLocEstoque.Params[0].Value := fMain.Empresa;
  qLocEstoque.SQL[8] := ' AND CODFILIAL = ' + qFilialCODFILIAL.AsString;
  qLocEstoque.Open;
end;

procedure TfCadastroMovimento.lcbFilialChange(Sender: TObject);
begin
  qLocEstoque.Close;
  qLocEstoque.Params[0].Value := fMain.Empresa;
  qLocEstoque.SQL[8] := ' AND CODFILIAL = ' + qFilialCODFILIAL.AsString;
  qLocEstoque.Open;
end;

procedure TfCadastroMovimento.JvDBLookupCombo1Change(Sender: TObject);
begin
  IF NOT( DM.qMovimento.State IN [dsEdit,dsInserT] ) then
    DM.qMovimento.Edit;

end;

procedure TfCadastroMovimento.JvDBLookupCombo2Change(Sender: TObject);
begin
  IF NOT( DM.qMovimento.State IN [dsEdit,dsInserT] ) then
    DM.qMovimento.Edit;

end;

procedure TfCadastroMovimento.btNovoClick(Sender: TObject);
begin
  if DM.qMovimento.State in [dsEdit, dsInsert] then
  begin
    IF TRUE then
    begin
      if (Application.MessageBox('[00409] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        btSalvarClick( sender );

          if Erro <> '' then
             exit;

        DM.qMovimento.Append;

      end
      else
      begin
        DM.qMovimento.Cancel;
        DM.qMovimento.Append;
      end;
    end
    else
    begin
      DM.qMovimento.Cancel;
      DM.qMovimento.Append;
    end;
  end
  else
    DM.qMovimento.Append;
end;

procedure TfCadastroMovimento.sbPrimeiroClick(Sender: TObject);
begin
  Erro := '';

  if DM.qMovimento.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00263] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          fVisaoMovimento.qVisaoMovimento.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qMovimento, Self );
          DM.qMovimento.Cancel;
          fVisaoMovimento.qVisaoMovimento.First;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qMovimento, Self );
         DM.qMovimento.Cancel;
         fVisaoMovimento.qVisaoMovimento.First;
      end;
    end;
  end
  else
  begin
    fVisaoMovimento.qVisaoMovimento.First;
  end;

  BloqueiaTipoFrete;
end;

procedure TfCadastroMovimento.sbAnteriorClick(Sender: TObject);
begin
  Erro := '';

  if DM.qMovimento.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00263] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          fVisaoMovimento.qVisaoMovimento.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qMovimento, Self );
          DM.qMovimento.Cancel;
          fVisaoMovimento.qVisaoMovimento.Prior;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qMovimento, Self );
         DM.qMovimento.Cancel;
         fVisaoMovimento.qVisaoMovimento.Prior;
      end;
    end;
  end
  else
  begin
    fVisaoMovimento.qVisaoMovimento.Prior;
  end;

  BloqueiaTipoFrete;
end;

procedure TfCadastroMovimento.sbProximoClick(Sender: TObject);
begin
  Erro := '';

  if DM.qMovimento.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00263] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          fVisaoMovimento.qVisaoMovimento.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qMovimento, Self );
          DM.qMovimento.Cancel;
          fVisaoMovimento.qVisaoMovimento.Next;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qMovimento, Self );
         DM.qMovimento.Cancel;
         fVisaoMovimento.qVisaoMovimento.Next;
      end;
    end;
  end
  else
  begin
    fVisaoMovimento.qVisaoMovimento.Next;
  end;

  BloqueiaTipoFrete;
end;

procedure TfCadastroMovimento.sbUltimoClick(Sender: TObject);
begin
  Erro := '';

  if DM.qMovimento.State in [dsEdit, dsInsert] then
  begin
    VerificaCampos( sender );
    if Erro = '' then
    begin
      if fMain.A020402.Enabled = true then
      begin
        if (Application.MessageBox('[00263] - Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          fVisaoMovimento.qVisaoMovimento.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qMovimento, Self );
          DM.qMovimento.Cancel;
          fVisaoMovimento.qVisaoMovimento.Last;
        end;
      end
      else
      begin
         fMain.MudaFonteTiraGrifado( DM.qMovimento, Self );
         DM.qMovimento.Cancel;
         fVisaoMovimento.qVisaoMovimento.Last;
      end;
    end;
  end
  else
  begin
    fVisaoMovimento.qVisaoMovimento.Last;
  end;

  BloqueiaTipoFrete;
end;

procedure TfCadastroMovimento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
     btNovoClick( sender );

  if Key = VK_F3 then
     btSalvarClick( sender );

  if Key = VK_F5 then
     btCancelarClick( sender );

  if Key = VK_F6 then
     btOKClick( sender );

  if Key = VK_F9 then
     btSairClick( sender );
end;

procedure TfCadastroMovimento.sbClienteClick(Sender: TObject);
begin
  if fCadastroFCFO = nil then
  begin
    dm.qFCFO.Close;

    Application.CreateForm( TfCadastroFCFO, fCadastroFCFO );
    fMain.AdicionaMenu( fCadastroFCFO );

    DM.qFCFO.Open;

    DM.qFCFO.Append;

    fCadastroFCFO.FCFOCOMPL.Close;
    fCadastroFCFO.FCFOCOMPL.open;

    fCadastroFCFO.FCFOCOMPL.Append;

    fCadastroFCFO.FCFODEF.Close;
    fCadastroFCFO.FCFODEF.open;

    fCadastroFCFO.FCFODEF.Append;

    fCadastroFCFO.Show;
  end
  else
    fCadastroFCFO.Show;


end;

procedure TfCadastroMovimento.InserirMensagem1Click(Sender: TObject);
begin
  fMain.flag_cancela := false;
  
  Application.CreateForm( TfrmTelas, frmTelas );
  frmTelas.View := 3;
  frmTelas.ShowModal;

  if fMain.flag_cancela then
     Exit;
     
  if not ( DM.qMovimento.State in [dsInsert, dsEdit] ) then
     dm.qMovimento.Edit;

  if Trim(DM.qMovimentoHISTORICOLONGO.AsString) = '' then
    DM.qMovimentoHISTORICOLONGO.AsString := fMain.mMensagem
  else
   DM.qMovimentoHISTORICOLONGO.AsString := DM.qMovimentoHISTORICOLONGO.AsString + #13 + #13 + fMain.mMensagem;
end;

procedure TfCadastroMovimento.sbNatClick(Sender: TObject);
VAR idprd, IDNAT: INTEGER;
begin
    DM.qItens.Close;
    DM.qItens.Params[0].Value := fMain.Empresa;
    DM.qItens.Params[1].Value := DM.qMovimentoIDMOV.AsInteger;
    DM.qItens.Params[2].Value := 1;
    DM.qItens.Open;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' SELECT B.CODINDICE, CAST( B.UNITARIO AS VARCHAR ) UNITARIO FROM CRMINDEX A, CRMITMINDEX B  ' );
    DM.QAux.SQL.Add( ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' );
    DM.QAux.SQL.Add( ' AND A.IDINDEX = B.IDINDEX ' );
    DM.QAux.SQL.Add( ' and B.IDPRD2 +''-''+ cast( B.UNITARIO as varchar ) = ' + QuotedStr( dm.qItensIDPRD2.AsString ) );
    DM.QAux.SQL.Add( ' AND B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND A.CODCFO = ' + QuotedStr( DM.qMovimentoCODCFO.AsString ) );
    DM.QAux.SQL.Add( ' AND A.CODCOLCFO = ' + IntToStr( DM.qMovimentoCODCOLCFO.AsInteger ) );
    DM.QAux.Open;

    try
      idprd := StrToInt( StringReplace( StringReplace( DM.qItensIDPRD2.AsString , DM.qItensIDPRD.AsString + '-', '', [rfReplaceAll, rfIgnoreCase] ), '-' + DM.QAux.FieldByName( 'UNITARIO' ).AsString, '', [rfReplaceAll, rfIgnoreCase] ) ) ;
    except
      idprd := DM.qItensIDPRD.AsInteger;
    end;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;

    if DM.qMovimentoFLAGOPERACAOTERCEIRO.AsString = 'S' then
      DM.QAux.SQL.Add( ' SELECT CR.IDNATALTERNATIVO IDNAT ' )
    else
      DM.QAux.SQL.Add( ' SELECT DN.IDNAT ' );

    DM.QAux.SQL.Add( ' FROM DNATUREZA DN, CRMCFOCFOP CR ' );
    DM.QAux.SQL.Add( ' WHERE DN.CODCOLIGADA = CR.CODCOLIGADA ' );
    DM.QAux.SQL.Add( ' AND DN.IDNAT = CR.IDNAT ' );
    DM.QAux.SQL.Add( ' AND CR.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND ( CR.IDPRD = ' + IntToStr( idprd ) + ' OR CR.IDPRD IS NULL OR CR.IDPRD = 0 ) ' );
    DM.QAux.SQL.Add( ' AND ( CR.CODTCF = ' + QuotedStr( qClienteCODTCF.AsString ) + ' OR CR.CODTCF IS NULL ) ' );
    DM.QAux.SQL.Add( ' AND ( CR.IDREGIAO IN ( SELECT IDREGIAO FROM DETDREGIAO WHERE CODCOLIGADA = CR.CODCOLIGADA ' );
    DM.QAux.SQL.Add( ' AND CODETD = ' + QuotedStr( qClienteCODETD.AsString ) + ' ) OR ' );
    DM.QAux.SQL.Add( ' CODETDREGIAO = ' + QuotedStr( qClienteCODETD.AsString )+ ' ) ' );
    DM.QAux.SQL.Add( ' AND CR.IDTIPONF = ' + IntToStr( lcbTipoNf.KeyValue ) );

//    if dbcOperacaoTerceiro.Checked then
//      DM.QAux.SQL.Add(' AND CR.OPERACAOTERCEIRO = ''S'' ');

    DM.QAux.Open;

    IDNAT := DM.QAux.FieldByName( 'IDNAT' ).AsInteger;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET IDNAT = ' + IntToStr( IDNAT ) );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( DM.qMovimentoIDMOV.AsInteger ) );
    DM.QAux.ExecSQL;

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE CRMITMMOVIMENTO SET IDNAT = ' + IntToStr( IDNAT ) );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( DM.qMovimentoIDMOV.AsInteger ) );
    DM.QAux.ExecSQL;

end;

procedure TfCadastroMovimento.lcbTipoNfEnter(Sender: TObject);
begin
   qryTipoNF.Close;
   qryTipoNF.SQL[10] := 'ORDER BY IDTIPONF';
   qryTipoNF.Params[0].Value := FMAIN.Empresa;
   qryTipoNF.Params[1].Value := DM.qMovimentoIDTIPONF.AsInteger;
   qryTipoNF.Open;
end;

procedure TfCadastroMovimento.lcbDescrTipoNfEnter(Sender: TObject);
begin
   qryTipoNF.Close;
   qryTipoNF.SQL[10] := 'ORDER BY DESCRICAO';
   qryTipoNF.Params[0].Value := FMAIN.Empresa;
   qryTipoNF.Params[1].Value := DM.qMovimentoIDTIPONF.AsInteger;
   qryTipoNF.Open;
end;

procedure TfCadastroMovimento.sbGeraFinClick(Sender: TObject);
begin
  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT IDMOV, CODTMV FROM TMOV WHERE IDMOV IN ( SELECT IDMOVDESTINO FROM CRMRELAC WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND IDMOVORIGEM = ' + IntToStr( DM.qMovimentoIDMOV.AsInteger ) );
  DM.QAux.SQL.Add( ' ) AND CODTMV IN ( ' + QuotedStr( DM.qParTotal.FieldByName( 'CODTMVCLASSE' ).AsString ) + ',' + QuotedStr( DM.qParTotal.FieldByName( 'CODTMVMAE' ).AsString ) + ' ) ' );
  DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.Open;

  WHILE NOT DM.QAux.Eof DO
  BEGIN
    geraFinanceiro( DM.QAux.FieldByName( 'IDMOV' ).AsInteger , DM.QAux.FieldByName( 'CODTMV' ).AsString );

    DM.QAux.Next;
  END;
end;

procedure TfCadastroMovimento.lcbCondPagtoEnter(Sender: TObject);
begin
  qCondPagto.Close;
  qCondPagto.SQL.Clear;

  if fMain.TipoMov = '2' then
    qCondPagto.SQL.Add(' SELECT A.CODCPG, A.NOME ' +
                       '   FROM TCPG A, CRMPLANODELPHIRM B ' +
                       '  WHERE A.CODCOLIGADA = :P_CODCOLIGADA ' +
                       '    AND A.PLANOVENDA = 1 ' +
                       '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                       '    AND A.CODCPG = B.CODCPG ORDER BY A.CODCPG ')
  else
    qCondPagto.SQL.Add(' SELECT CODCPG,NOME ' +
                       '   FROM TCPG ' +
                       '  WHERE CODCOLIGADA = :P_CODCOLIGADA AND PLANOVENDA = 1 ORDER BY CODCPG ');

  qCondPagto.Params[0].Value := fMain.Empresa;
  qCondPagto.Open;
end;

procedure TfCadastroMovimento.lcbCondPagtoChange(Sender: TObject);
var qConsulta: TQuery;
    
begin
  qConsulta := TQuery.Create(nil);
  qConsulta.DatabaseName := DM.CRM.DatabaseName;

  qConsulta.SQL.Clear;

  qConsulta.SQL.Add( ' SELECT * FROM CRMPARAMETROS WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa  )  );
  qConsulta.SQL.Add( ' AND CODTCPGDATAFIXA = '  + QuotedStr( DM.qMovimentoCODCPG.AsString  ) );
  qConsulta.Open;

  IF qConsulta.IsEmpty THEN
  BEGIN
    lbVencimento.Visible := false;
    dbDataEntrega.Visible := false;
  END
  ELSE
  BEGIN
    lbVencimento.Visible := True;
    dbDataEntrega.Visible := True;
  END;

  qConsulta.Close;
  qConsulta.Free;

end;

procedure TfCadastroMovimento.JvSpeedButton1Click(Sender: TObject);
var qAux, qAuxIB : TQuery;
    NumeroPedidoDelphi : String;
begin
  if fVisaoMovimento.qVisaoMovimentoSTATUS.AsString <> 'P' then
  begin
    Application.MessageBox('Operação não pode ser realizada neste movimento!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if Application.MessageBox('Deseja zerar o saldo deste Pedido?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = IDYES then
  begin
    qAux:= TQuery.Create(nil);
    qAux.DatabaseName := DM.CRM.DatabaseName;

    qAuxIB:= TQuery.Create(nil);
    qAuxIB.DatabaseName := dmEmbracal.dbIB.DatabaseName;

    try
      { Atualiza o Status no CRM }
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMMOVIMENTO SET STATUS = ''F'' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = ' + IntToStr(fVisaoMovimento.qVisaoMovimentoIDMOV.AsInteger));
      qAux.ExecSQL;

      if fMain.TipoMov = '2' then
      begin
        { Busca o Número do Pedido no Delphi }
        qAuxIB.Close;
        qAuxIB.SQL.Clear;
        qAuxIB.SQL.Add(' SELECT * FROM PEDIDO WHERE PEDNUMFORM = ' + fVisaoMovimento.qVisaoMovimentoNUMPROCESSO.AsString);
        qAuxIB.Open;

        NumeroPedidoDelphi := qAuxIB.FieldByName('PEDNUM').AsString;

        { Iguala as Quantidades no Delphi }
        qAuxIB.Close;
        qAuxIB.SQL.Clear;
        qAuxIB.SQL.Add(' UPDATE ITEMPEDIDO SET IPEDQUANT = IPEDQUANTDESP WHERE IPEDPED = ' + NumeroPedidoDelphi);
        qAuxIB.ExecSQL;

        { Atualiza o Status no Delphi para retransmissão }
        qAuxIB.Close;
        qAuxIB.SQL.Clear;
        qAuxIB.SQL.Add(' UPDATE PEDIDO SET PEDCENTSTATUS = 2 WHERE PEDNUM = ' + NumeroPedidoDelphi);
        qAuxIB.ExecSQL;
      end;

      try
        { grava histórico de alteração }
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' INSERT INTO CRMMOVIMENTOSALDO(CODCOLIGADA, ' +
                     '                               IDMOV, ' +
                     '                               IDCRMMOVIMENTOSALDO, ' +
                     '                               TIPO, ' +
                     '                               QUANTIDADE, ' +
                     '                               USUARIO, ' +
                     '                               DATA) ' +
                     '                               VALUES (' +
                                                     IntToStr(fVisaoMovimento.qVisaoMovimentoCODCOLIGADA.AsInteger) + ', ' +
                                                     IntToStr(fVisaoMovimento.qVisaoMovimentoIDMOV.AsInteger) + ', ' +
                                                     IntToStr(valorAutomatico( 'IDCRMMOVIMENTOSALDO','C' )) + ', ' +
                                                     QuotedStr('=') + ', ' +
                                                     StringReplace(FloatToStr(0), ',', '.', []) + ', ' +
                                                     QuotedStr(fMain.Usuario) + ', ' +
                                                     QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) +
                     ' )');
        qAux.ExecSQL;
      except
      end;

      Application.MessageBox('Processo concluído!', 'CRMi', MB_ICONINFORMATION);
    except on e: exception do
      Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
    end;

    qAux.Free;
    qAuxIB.Free;
  end;
end;

procedure TfCadastroMovimento.JvSpeedButton2Click(Sender: TObject);
begin
  if fVisaoMovimento.qVisaoMovimentoSTATUS.AsString <> 'P' then
  begin
    Application.MessageBox('Operação não pode ser realizada neste movimento!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  pnlAlteracaoSaldo.Left := Round(fCadastroMovimento.Width / 2) - Round(pnlAlteracaoSaldo.Width / 2);
  pnlAlteracaoSaldo.Top := Round(fCadastroMovimento.Height / 2) - Round(pnlAlteracaoSaldo.Height / 2);
  pnlAlteracaoSaldo.Visible := True;
  edQuantidade.SetFocus;
end;

procedure TfCadastroMovimento.AdvGlowButton1Click(Sender: TObject);
begin
  rbAdicionar.Checked := True;
  edQuantidade.Text := '0,00';
  pnlAlteracaoSaldo.Visible := False;
end;

procedure TfCadastroMovimento.AdvGlowButton2Click(Sender: TObject);
var qAux, qAuxIB : TQuery;
    NumeroPedidoDelphi, varTipo : String;
    Quantidade : Real;
begin
  if rbAdicionar.Checked then
    varTipo := '+'
  else
    varTipo := '-';

  if Application.MessageBox('Deseja alterar o saldo deste Pedido?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = IDYES then
  begin
    Quantidade := StrToFloat(StringReplace(edQuantidade.Text, '.', '', [rfReplaceAll]));

    if rbRetirar.Checked then
      Quantidade :=  Quantidade * -1;

    qAux:= TQuery.Create(nil);
    qAux.DatabaseName := DM.CRM.DatabaseName;

    qAuxIB:= TQuery.Create(nil);
    qAuxIB.DatabaseName := dmEmbracal.dbIB.DatabaseName;

    try
      { Atualiza a Quantidade no CRM }
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMITMMOVIMENTO SET QUANTIDADE = QUANTIDADE + (' + StringReplace(FloatToStr(Quantidade), ',', '.', []) + ') WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = ' + IntToStr(fVisaoMovimento.qVisaoMovimentoIDMOV.AsInteger));
      qAux.ExecSQL;

      { Atualiza o Valor Total no CRM }
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMITMMOVIMENTO SET VALORTOTALITEM = (PRECOUNITARIO * QUANTIDADE) WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = ' + IntToStr(fVisaoMovimento.qVisaoMovimentoIDMOV.AsInteger));
      qAux.ExecSQL;

      DM.qParTotal.Close;
      DM.qParTotal.Params[0].Value := fMain.Empresa;
      DM.qParTotal.Open;

      if (fMain.TipoMov = '2') and (DM.qParTotal.FieldByName('INTEGRADELPHI').AsString = 'S') then
      begin
        { Busca o Número do Pedido no Delphi }
        qAuxIB.Close;
        qAuxIB.SQL.Clear;
        qAuxIB.SQL.Add(' SELECT * FROM PEDIDO WHERE PEDNUMFORM = ' + fVisaoMovimento.qVisaoMovimentoNUMPROCESSO.AsString);
        qAuxIB.Open;

        NumeroPedidoDelphi := qAuxIB.FieldByName('PEDNUM').AsString;

        if Trim(NumeroPedidoDelphi) <> '' then
        begin
          { Atualiza as Quantidades no Delphi }
          qAuxIB.Close;
          qAuxIB.SQL.Clear;
          qAuxIB.SQL.Add(' UPDATE ITEMPEDIDO SET IPEDQUANT = IPEDQUANT + ( ' + StringReplace(FloatToStr(Quantidade), ',', '.', []) + ' ) WHERE IPEDPED = ' + NumeroPedidoDelphi);
          qAuxIB.ExecSQL;

          { Atualiza os Valores no Delphi }
          qAuxIB.Close;
          qAuxIB.SQL.Clear;
          qAuxIB.SQL.Add(' UPDATE ITEMPEDIDO SET IPEDTOTAL = (IPEDQUANT * IPEDUNIT) WHERE IPEDPED = ' + NumeroPedidoDelphi);
          qAuxIB.ExecSQL;

          { Atualiza o Status no Delphi para retransmissão }
          qAuxIB.Close;
          qAuxIB.SQL.Clear;
          qAuxIB.SQL.Add(' UPDATE PEDIDO SET PEDCENTSTATUS = 2 WHERE PEDNUM = ' + NumeroPedidoDelphi);
          qAuxIB.ExecSQL;
        end;
      end;

      try
        { grava histórico de alteração }
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' INSERT INTO CRMMOVIMENTOSALDO(CODCOLIGADA, ' +
                     '                               IDMOV, ' +
                     '                               IDCRMMOVIMENTOSALDO, ' +
                     '                               TIPO, ' +
                     '                               QUANTIDADE, ' +
                     '                               USUARIO, ' +
                     '                               DATA) ' +
                     '                               VALUES (' +
                                                     IntToStr(fVisaoMovimento.qVisaoMovimentoCODCOLIGADA.AsInteger) + ', ' +
                                                     IntToStr(fVisaoMovimento.qVisaoMovimentoIDMOV.AsInteger) + ', ' +
                                                     IntToStr(valorAutomatico( 'IDCRMMOVIMENTOSALDO','C' )) + ', ' +
                                                     QuotedStr(varTipo) + ', ' +
                                                     StringReplace(FloatToStr(Quantidade), ',', '.', []) + ', ' +
                                                     QuotedStr(fMain.Usuario) + ', ' +
                                                     QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) +
                     ' )');
        qAux.ExecSQL;
      except
      end;

      Application.MessageBox('Processo concluído!', 'CRMi', MB_ICONINFORMATION);
    except on e: exception do
      Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
    end;

    qAux.Free;
    qAuxIB.Free;

    AdvGlowButton1Click(Nil);

    fCadastroMovimento.Close;
    fVisaoMovimento.sbAtualizarClick(Nil);
  end;
end;

procedure TfCadastroMovimento.edQuantidadeKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not (Key in ['0'..'9', ',', #35, #36, #37, #38, #13, #8]) then
    Abort;
end;

procedure TfCadastroMovimento.edQuantidadeExit(Sender: TObject);
begin
  try
    StrToFloat(StringReplace((Sender as TEdit).Text, '.', '', [rfReplaceAll]));
  except
    (Sender as TEdit).Text := '0,00';
  end;
end;

procedure TfCadastroMovimento.DBEdit5KeyPress(Sender: TObject;
  var Key: Char);
begin
  if (Key = '"') or (Key = PChar(lbAspasSimples.Caption)) then
    Abort;
end;

procedure TfCadastroMovimento.dbHistoricoKeyPress(Sender: TObject;
  var Key: Char);
begin
  if (Key = '"') or (Key = PChar(lbAspasSimples.Caption)) then
    Abort;
end;

procedure TfCadastroMovimento.JvDBRadioPanel1Change(Sender: TObject);
begin
  if JvDBRadioPanel1.ItemIndex = 0 then
  begin
    Label18.Caption := 'Valor Frete';
    dbValorFreteFOB.Visible := False;
    DBEdit7.Visible := True;
  end
  else
  begin
    Label18.Caption := 'Cotação Frete';
    DBEdit7.Visible := False;
    dbValorFreteFOB.Visible := True;
  end;
end;

procedure TfCadastroMovimento.FormCreate(Sender: TObject);
begin
  AtualizaFrete := False;
end;

procedure TfCadastroMovimento.JvDBRadioPanel1Enter(Sender: TObject);
begin
  AtualizaFrete := True;
end;

procedure TfCadastroMovimento.FormPaint(Sender: TObject);
begin
  if fCadastroMovimento.Tag = 0 then
  begin
    fCadastroMovimento.Tag := 1;
    fCadastroMovimento.Top := fCadastroMovimento.Top - 75;
  end;
end;

procedure TfCadastroMovimento.ChecaEdicaoNumeroProcesso;
begin
  if DM.qMovimento.State = dsInsert then
  begin
    DM.qMovimentoNUMPROCESSO.ReadOnly := False;
    DBEdit6.Enabled := True;
    DBEdit6.Color := clInfoBk;
  end
  else
  begin
    if not fMain.A060219.Enabled then
    begin
      DM.qMovimentoNUMPROCESSO.ReadOnly := True;
      DBEdit6.Enabled := False;
      DBEdit6.Color := clBtnFace;
    end
    else
    begin
      DM.qMovimentoNUMPROCESSO.ReadOnly := False;
      DBEdit6.Enabled := True;
      DBEdit6.Color := clInfoBk;
    end;
  end;
end;

procedure TfCadastroMovimento.lcbCODUNDEnter(Sender: TObject);
begin
  with DM do
  begin
   qTUND.Close;
   qTUND.SQL[3] := 'ORDER BY CODUND';
   qTUND.Open;
  end;
end;

procedure TfCadastroMovimento.lcbCODUND2Enter(Sender: TObject);
begin
  with DM do
  begin
   qTUND.Close;
   qTUND.SQL[3] := 'ORDER BY DESCRICAO';
   qTUND.Open;
  end;
end;

procedure TfCadastroMovimento.BloqueiaTipoFrete;
begin
  JvDBRadioPanel1.Enabled := fVisaoMovimento.qVisaoItens.IsEmpty;
end;

end.







