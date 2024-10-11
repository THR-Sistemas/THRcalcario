unit uCadastroMovimentoCalc;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, JvExMask, JvToolEdit, JvMaskEdit,
  JvCheckedMaskEdit, JvDatePickerEdit, JvDBDatePickerEdit, JvExControls,
  JvDBLookup, Buttons, JvExButtons, JvBitBtn, JvExStdCtrls, JvDBCombobox,
  DBCtrls, JvSpeedButton, GridsEh, DBGridEh, ExtCtrls, DB, DBTables,
  JvDBControls, JvEdit, JvValidateEdit, ToolEdit, RXDBCtrl, AdvGlowButton,
  AdvToolBar, ComCtrls, Grids, DBGrids, JvExDBGrids, JvDBGrid, JvCombobox,
  JvExExtCtrls, JvExtComponent, JvDBRadioPanel, DBCtrlsEh, Menus;

type
  TfCadastroMovimentoCalc = class(TForm)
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
    Label8: TLabel;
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
    DBComboBoxEh1: TDBComboBoxEh;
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroMovimentoCalc: TfCadastroMovimentoCalc;
  cOrdem : String;
  flag : integer;
  Erro : string;

implementation

uses uDM, uFuncCustom, uMain, uCadastroItensMovimento,
  uConfiguraColuna, MaskUtils, uVisaoMovimento, utnTelas, uCadastroFCFO,
  uCadastroMovimento;

{$R *.dfm}

procedure TfCadastroMovimentoCalc.FormShow(Sender: TObject);
var campo : string;
    testo : integer;
begin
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
      DBComboBoxEh1.Visible := false;
      Label17.Visible := false;
   end
   ELSE
   if fMain.TipoMov = '2' then
   begin
      Label20.Caption := 'Representante';
      Label16.Visible := true;
      DBEdit6.Visible := true;
      DBComboBoxEh1.Visible := true;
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


end;

procedure TfCadastroMovimentoCalc.FormClose(Sender: TObject;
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

procedure TfCadastroMovimentoCalc.btSairClick(Sender: TObject);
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

procedure TfCadastroMovimentoCalc.dbObservacaoExit(Sender: TObject);
begin
   btIncluirItemClick(Sender);
end;

procedure TfCadastroMovimentoCalc.btSalvarClick(Sender: TObject);
var campo, mensagemBloq : string;
    qAliqIPI, qAliqICMS : TQuery;
    IDMOV : INTEGER ;
begin
  IF NOT fMain.A020402.Enabled THEN
  BEGIN
    Application.MessageBox('Aviso: Não possui direito a Salvar Registro !', 'CRMi', MB_OK+MB_ICONEXCLAMATION);
    Exit;
  END;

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
  DM.QAux.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(dm.qMovimentoIDMOV.Value));
  DM.QAux.Open;

  IF DM.QAux.IsEmpty then
  begin
    Application.MessageBox(PChar('[00489] - Aviso: Não Existe Item no Movimento! '), 'CRMi', MB_ICONHAND or MB_OK);
    exit;
  end;

  dm.QAux2.Close;
  dm.QAux2.SQL.Clear;
  dm.QAux2.SQL.Add( ' SELECT MSGBLOQUEIO FROM FCFOCOMPL WHERE CODCOLIGADA = ' + IntToStr( qClienteCODCOLIGADA.Value ) );
  dm.QAux2.SQL.Add( ' AND CODCFO = ' + QuotedStr( qClienteCODCFO.Value ) );
  DM.QAux2.Open;

  IF ( AllTrim( DM.QAux2.FieldByName( 'MSGBLOQUEIO' ).AsString ) <> '' ) THEN
       ShowMessage( DM.QAux2.FieldByName( 'MSGBLOQUEIO' ).AsString );


  Erro := '';
  VerificaCampos( sender );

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

    if lcbTipoNf.KeyValue > 1 then
       DM.qMovimentoNOTAMAE.AsInteger := 1
    else
       DM.qMovimentoNOTAMAE.AsInteger := 0;

    sbCalcularClick( sender );
       
    DM.qMovimento.Post;

    sbNatClick(Sender);

    IF fMain.TipoMov = '2' THEN
    BEGIN
      try
      verificaCliente( qClienteCGCCFO.AsString );

      verificaPedido( DM.qMovimentoIDMOV.AsInteger );
      except
      end;

    END;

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

  end;

  if not ( fVisaoMovimento.qVisaoMovimentoMOVIMPRESSO.Value = 1 ) then
  BEGIN
    if ( Application.MessageBox( 'Aviso: Deseja Imprimir o Pedido','CRMi', MB_YESNO  ) = mryes ) then
       fVisaoMovimento.sbEnviaCartaClick(Sender);
  END;
//  btSalvar.SetFocus;
end;

procedure TfCadastroMovimentoCalc.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgItens;
  fConfiguraColuna.ShowModal;
end;

procedure TfCadastroMovimentoCalc.btAlterarItemClick(Sender: TObject);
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

procedure TfCadastroMovimentoCalc.sbCalcularClick(Sender: TObject);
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

procedure TfCadastroMovimentoCalc.btCancelarClick(Sender: TObject);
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

procedure TfCadastroMovimentoCalc.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroMovimentoCalc.dbgItensDblClick(Sender: TObject);
begin
   btAlterarItemClick(Sender);
end;

procedure TfCadastroMovimentoCalc.btExluirItemClick(Sender: TObject);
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
end;

procedure TfCadastroMovimentoCalc.btIncluirItemClick(Sender: TObject);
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
end;

procedure TfCadastroMovimentoCalc.lcbClienteChange(Sender: TObject);
begin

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

procedure TfCadastroMovimentoCalc.VerificaCampos(Sender: TObject);
begin
  IF dbDataEmissao.Date     = 0 then Erro := Erro + 'Data de Emissão' + Chr(10);
  IF lcbFilial.Value        = '' then Erro := Erro + 'Filial' + Chr(10);
  IF lcbCliente.Value       = '' then Erro := Erro + 'Cliente / Fornecedor' + Chr(10);
  IF lcbCondPagto.Value     = '' then Erro := Erro + 'Cond. Pagto' + Chr(10);
  IF ( dbCotacao.Text      = '' ) and ( fMain.TipoMov = '2' ) then Erro := Erro + 'Representante' + Chr(10);


  If Erro <> '' Then
  begin
     MessageDlg('[00267] - Aviso: O(s) seguinte(s) campo(s) não pode(m) ficar em branco:' + Chr(10) + Chr(10) + Erro, mtInformation,[mbOk], 1);
     btok.SetFocus;
  end;
end;

procedure TfCadastroMovimentoCalc.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroMovimentoCalc.sbAlteraColunasClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtual := dbgItens;
  fConfiguraColuna.ShowModal;
end;

procedure TfCadastroMovimentoCalc.dbObservacaoKeyPress(Sender: TObject;
  var Key: Char);
begin
  if (Key = #13) then
     btIncluirItemClick( sender );
end;

procedure TfCadastroMovimentoCalc.lcbNomeCondPagtoEnter(Sender: TObject);
begin
  qCondPagto.Close;
  qCondPagto.Params[0].Value := fMain.Empresa;
  qCondPagto.SQL[10] := ' ORDER BY NOME ';
  qCondPagto.Open;
end;

procedure TfCadastroMovimentoCalc.lcbClienteEnter(Sender: TObject);
begin
   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;
   qCliente.SQL[12] := ' ORDER BY CODCFO ';
   qCliente.Open;
end;

procedure TfCadastroMovimentoCalc.lcbNomeClienteEnter(Sender: TObject);
begin
   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;
   qCliente.SQL[12] := ' ORDER BY CGCCFO ';
   qCliente.Open;
end;

procedure TfCadastroMovimentoCalc.dbFreteExtraExit(Sender: TObject);
begin
  btSalvar.SetFocus;
end;

procedure TfCadastroMovimentoCalc.lcbPlanoFinEnter(Sender: TObject);
begin
  qTipoFaturamento.Close;
  qTipoFaturamento.Params[0].Value := FMAIN.Empresa;
  qTipoFaturamento.SQL[10] := ' ORDER BY CODTB5FLX ' ;
  qTipoFaturamento.Open;
end;

procedure TfCadastroMovimentoCalc.lcbDescPlanofinEnter(Sender: TObject);
begin
  qTipoFaturamento.Close;
  qTipoFaturamento.Params[0].Value := FMAIN.Empresa;
  qTipoFaturamento.SQL[10] := ' ORDER BY DESCRICAO ' ;
  qTipoFaturamento.Open;
end;

procedure TfCadastroMovimentoCalc.lcbRepresEnter(Sender: TObject);
begin
  Qrpr.Close;
  Qrpr.Params[0].Value := fMain.Empresa;
  Qrpr.SQL[10] := ' ORDER BY CODRPR ';
  Qrpr.Open;
end;

procedure TfCadastroMovimentoCalc.lcbDescRepresEnter(Sender: TObject);
begin
  Qrpr.Close;
  Qrpr.Params[0].Value := fMain.Empresa;
  Qrpr.SQL[10] := ' ORDER BY NOME ';
  Qrpr.Open;
end;

procedure TfCadastroMovimentoCalc.JvDBLookupCombo5Enter(Sender: TObject);
begin
   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;
   qCliente.SQL[12] := ' ORDER BY NOME ';
   qCliente.Open;
end;

procedure TfCadastroMovimentoCalc.JvDBLookupCombo6Enter(Sender: TObject);
begin
   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;
   qCliente.SQL[12] := ' ORDER BY CODCFO ';
   qCliente.Open;
end;

procedure TfCadastroMovimentoCalc.JvDBLookupCombo7Enter(Sender: TObject);
begin
   qCliente.Close;
   qCliente.Params[0].Value := fMain.Empresa;
   qCliente.SQL[12] := ' ORDER BY NOMEFANTASIA ';
   qCliente.Open;
end;

procedure TfCadastroMovimentoCalc.feArquivosExit(Sender: TObject);
begin
  PageControl1.ActivePage := TabSheet2;
end;

procedure TfCadastroMovimentoCalc.dbrCIFFOBClick(Sender: TObject);
begin
  if dm.qMovimento.State in [dsInsert, dsEdit] then
     DM.qMovimento.Edit;

end;

procedure TfCadastroMovimentoCalc.lcbCodTranspEnter(Sender: TObject);
begin
   qTransportadora.Close;
   qTransportadora.Params[0].Value := FMAIN.Empresa;
   qTransportadora.SQL[10] := ' ORDER BY CODTRANSPORTADORA ';
   qTransportadora.Open;
end;

procedure TfCadastroMovimentoCalc.lcbDescTransEnter(Sender: TObject);
begin
   qTransportadora.Close;
   qTransportadora.Params[0].Value := FMAIN.Empresa;
   qTransportadora.SQL[10] := ' ORDER BY NOME ';
   qTransportadora.Open;
end;

procedure TfCadastroMovimentoCalc.lcbCodRPR2Enter(Sender: TObject);
begin
  qVen.Close;
  qVen.Params[0].Value := fMain.Empresa;
  qVen.SQL[10] := ' ORDER BY CODVEN ';
  qVen.Open;
end;

procedure TfCadastroMovimentoCalc.lcbNomeRPR2Enter(Sender: TObject);
begin
  qVen.Close;
  qVen.Params[0].Value := fMain.Empresa;
  qVen.SQL[10] := ' ORDER BY NOME ';
  qVen.Open;

end;

procedure TfCadastroMovimentoCalc.JvDBLookupCombo1Enter(Sender: TObject);
begin
  qNat.Close;
  qNat.Params[0].Value := fMain.Empresa;
  qNat.SQL[10] := ' ORDER BY NOME ';
  qNat.Open;
end;

procedure TfCadastroMovimentoCalc.JvDBLookupCombo2Enter(Sender: TObject);
begin
  qNat.Close;
  qNat.Params[0].Value := fMain.Empresa;
  qNat.SQL[10] := ' ORDER BY CODNAT ';
  qNat.Open;

end;

procedure TfCadastroMovimentoCalc.qFilialAfterScroll(DataSet: TDataSet);
begin
  qLocEstoque.Close;
  qLocEstoque.Params[0].Value := fMain.Empresa;
  qLocEstoque.SQL[8] := ' AND CODFILIAL = ' + qFilialCODFILIAL.AsString;
  qLocEstoque.Open;
end;

procedure TfCadastroMovimentoCalc.lcbFilialChange(Sender: TObject);
begin
  qLocEstoque.Close;
  qLocEstoque.Params[0].Value := fMain.Empresa;
  qLocEstoque.SQL[8] := ' AND CODFILIAL = ' + qFilialCODFILIAL.AsString;
  qLocEstoque.Open;
end;

procedure TfCadastroMovimentoCalc.JvDBLookupCombo1Change(Sender: TObject);
begin
  IF NOT( DM.qMovimento.State IN [dsEdit,dsInserT] ) then
    DM.qMovimento.Edit;

end;

procedure TfCadastroMovimentoCalc.JvDBLookupCombo2Change(Sender: TObject);
begin
  IF NOT( DM.qMovimento.State IN [dsEdit,dsInserT] ) then
    DM.qMovimento.Edit;

end;

procedure TfCadastroMovimentoCalc.btNovoClick(Sender: TObject);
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

procedure TfCadastroMovimentoCalc.sbPrimeiroClick(Sender: TObject);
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
end;

procedure TfCadastroMovimentoCalc.sbAnteriorClick(Sender: TObject);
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
end;

procedure TfCadastroMovimentoCalc.sbProximoClick(Sender: TObject);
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
end;

procedure TfCadastroMovimentoCalc.sbUltimoClick(Sender: TObject);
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

end;

procedure TfCadastroMovimentoCalc.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroMovimentoCalc.sbClienteClick(Sender: TObject);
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

procedure TfCadastroMovimentoCalc.InserirMensagem1Click(Sender: TObject);
begin
  fMain.flag_cancela := false;
  
  Application.CreateForm( TfrmTelas, frmTelas );
  frmTelas.View := 3;
  frmTelas.ShowModal;

  if fMain.flag_cancela then
     Exit;
     
  if not ( DM.qMovimento.State in [dsInsert, dsEdit] ) then
     dm.qMovimento.Edit;

  DM.qMovimentoHISTORICOLONGO.AsString := DM.qMovimentoHISTORICOLONGO.AsString + #13 + fMain.mMensagem;
  
end;

procedure TfCadastroMovimentoCalc.sbNatClick(Sender: TObject);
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

procedure TfCadastroMovimentoCalc.lcbTipoNfEnter(Sender: TObject);
begin
   qryTipoNF.Close;
   qryTipoNF.SQL[10] := 'ORDER BY IDTIPONF';
   qryTipoNF.Params[0].Value := FMAIN.Empresa;
   qryTipoNF.Open;
end;

procedure TfCadastroMovimentoCalc.lcbDescrTipoNfEnter(Sender: TObject);
begin
   qryTipoNF.Close;
   qryTipoNF.SQL[10] := 'ORDER BY DESCRICAO';
   qryTipoNF.Params[0].Value := FMAIN.Empresa;
   qryTipoNF.Open;
end;

procedure TfCadastroMovimentoCalc.sbGeraFinClick(Sender: TObject);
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

end.
