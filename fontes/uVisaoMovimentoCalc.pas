unit uVisaoMovimentoCalc;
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
  TfVisaoMovimentoCalc = class(TForm)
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
    dbgItens: TJvDBGrid;
    dbgGrid: TJvDBGrid;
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
    reArquivoTexto: TJvEditor;
    qCliente: TQuery;
    qClienteLIMITECREDITO: TBCDField;
    stb: TStatusBar;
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
    procedure InsereMovimento( serie, tipoMovimento: string; tipoIntegracao: Integer );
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

  private
    { Private declarations }
    function verificaTransportadora: String;
  public
     data, dataExtra : TDateTime;
     flag_senha : boolean;
     NPedido, sqlWhereTemp, SqlWhere, SqlBotao, negativo, SQLCLASSE, SQLESTOQUE, CODCFO: string;
     idmov, CODCOLCFO: integer;
     valorInformado: Double;
     PlacaInformada : String;
    { Public declarations }
  end;

var
  fVisaoMovimentoCalc: TfVisaoMovimentoCalc;
  flag : integer;
  colUltColuna : TColumnEh;
  cOrdem, SQLCOMPRAS, SQLPRINCIPAL, SQLREMESSA, SQLFRETE, CODTRA, sqlVendaOrdem : String;
  Grid : integer;
  a1, a2, a3, a4, a5, a6, a7 , a8, a9, a10, a11, a12, a13, a14,
  a15, a16, a17, a18, a19, a20, a21, a22, a23, a24, a25, a26, a27,
  a28, a29, a30, a31, a32, a33, a34, a35, a36, a37, a38, a39, a40 : Variant;
  aux,UserSend, cCodTmve, cCodTmvs, cCodLoc, numerodoc : string;
  nIdMov, nIdSeqMov, cIdMov, nNovoIdMov, nSeq, xMov, x, y, troca : integer;


implementation

uses uDM, uMain, uFuncCustom, uConfiguraColuna, uSelecionaFiltro, uSelecionaRelatorios,
  uCadastroMovimento, uCadastroItensMovimento, uCadastroControleBalanca,
  Math, utnTelas, uVisaoMovimento;

{$R *.dfm}

procedure TfVisaoMovimentoCalc.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfVisaoMovimentoCalc.FormShow(Sender: TObject);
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

  Ajustatela( fVisaoMovimento );

  CarregaGridj( dbgItens );

  CarregaGridj( dbgGrid );

  CarregaGrid( dbgGrid1 );

  ColocaFooterValores(dbgGrid1, 'VALORLIQUIDO, VALORBRUTO, VALORTOTALIPI');

  cOrdem := ' DATAEMISSAO DESC, IDMOV DESC ';

  //if DM.qParTotal.FieldByName('USARFILTROANTES').AsInteger = 1 then
  //   sbFiltroClick( self )
  //else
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

procedure TfVisaoMovimentoCalc.RxSpeedButton2Click(Sender: TObject);
begin
{  dbgItens.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;
 }
  qVisaoMovimento.First;
end;

procedure TfVisaoMovimentoCalc.RxSpeedButton7Click(Sender: TObject);
begin
{  dbgItens.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;
 }
  qVisaoMovimento.Prior;
end;

procedure TfVisaoMovimentoCalc.RxSpeedButton8Click(Sender: TObject);
begin
{  dbgItens.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;
 }
  qVisaoMovimento.Next;
end;

procedure TfVisaoMovimentoCalc.RxSpeedButton9Click(Sender: TObject);
begin
{  dbgItens.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;
 }
  qVisaoMovimento.Last;
end;

procedure TfVisaoMovimentoCalc.sbAtualizarClick(Sender: TObject);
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

  if dbgItens.Visible then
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
  qVisaoMovimento.SQL.Add( ' SELECT * FROM ( ' + DM.sqlMovimento + ' ) X WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qVisaoMovimento.SQL.Add( ' AND TIPOMOVIMENTO = ' + QuotedStr( fMain.TipoMov ) );

  if SqlBotao <> '' then
     qVisaoMovimento.sql.Add( ' AND ' + SqlBotao );

  if (deDataInicial.Date > 0) and (deDataFinal.Date > 0) then
  begin
    qVisaoMovimento.SQL.Add( ' AND DATAEMISSAO >= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataInicial.Date))) );
    qVisaoMovimento.SQL.Add( ' AND DATAEMISSAO <= ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(deDataFinal.Date))) );
  end;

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

procedure TfVisaoMovimentoCalc.mePesquisaKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    sbPesquisaClick( sender );
end;

procedure TfVisaoMovimentoCalc.sbPesquisaClick(Sender: TObject);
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


  dbgGrid.SelectedRows.CurrentRowSelected := true;

end;

procedure TfVisaoMovimentoCalc.sbAlteraColunaClick(Sender: TObject);
VAR I : INTEGER;
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgGrid;
  fConfiguraColuna.ShowModal;

  CarregaGrid( dbgGrid1 );

  ColocaFooterValores(dbgGrid1, 'VALORLIQUIDO, VALORBRUTO, VALORTOTALIPI');

end;

procedure TfVisaoMovimentoCalc.dbgGridColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  //SalvaGrid ( dbgGrid, True, flag );
end;

procedure TfVisaoMovimentoCalc.sbFiltroClick(Sender: TObject);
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

procedure TfVisaoMovimentoCalc.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoMovimentoCalc.sbNovoClick(Sender: TObject);
begin
  simula := 0;

  sqlWhereTemp := sqlwhere;

  sbAtualizarClick( sender );

  if dbgItens.Visible then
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

procedure TfVisaoMovimentoCalc.sbEditarClick(Sender: TObject);
begin

  simula:= 0;

  sqlWhereTemp := sqlwhere;

  if dbgItens.Visible then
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

procedure TfVisaoMovimentoCalc.sbExcluirClick(Sender: TObject);
begin
   DM.QAux.Close;
   DM.QAux.SQL.Clear;
   DM.QAux.SQL.Add( ' SELECT * FROM TMOVRELAC WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
   DM.QAux.SQL.Add( ' AND IDMOVORIGEM = ' + IntToStr(qVisaoMovimentoIDMOVGERADO.Value) );
   DM.QAux.Open;

   IF NOT ( DM.QAux.IsEmpty ) THEN
   BEGIN
     Application.MessageBox('Aviso: Movimento não pode ser estornado pois existem movimentos'+#13+
                            ' desdobrado no RM Nucleus !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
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
     DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
     DM.QAux.ExecSQL;

     DM.QAux2.Close;
     DM.QAux2.SQL.Clear;
     DM.QAux2.SQL.Add( ' DELETE CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
     DM.QAux2.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
     DM.QAux2.ExecSQL;

     //DM.qMovimento.Delete;
  end;

  sbAtualizarClick( sender );

end;

procedure TfVisaoMovimentoCalc.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if Key = VK_F6 then
     sbFiltraClick( sender );

  if Key = VK_F1 then
  begin
    dbgGrid.SelectedRows.CurrentRowSelected := true;
    dbgItens.SelectedRows.CurrentRowSelected := true;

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

procedure TfVisaoMovimentoCalc.dbgGridDblClick(Sender: TObject);
begin
  if fMain.A020403.Enabled then
     sbEditarClick( sender );
end;

procedure TfVisaoMovimentoCalc.dbgGridMouseMove(Sender: TObject;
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

procedure TfVisaoMovimentoCalc.sbEnviaCartaClick(Sender: TObject);
var cNomeRel, cId, CAMPO : string;
    folder_id, i : integer;
    lSelectedList: TList;
    lSQL : TdaSQL;
    lFields: TStringList;
    lCriteria: TdaCriteria;
    liIndex: Integer;
begin

  if dbgGrid.SelectedRows.Count = 0 then
  begin
   Application.MessageBox('[00305] - Aviso: Nenhum Registro Selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
   exit;
  end;

  cId := '';

  for i := 0 to dbgGrid.SelectedRows.Count - 1 do
  begin
    qVisaoMovimento.GotoBookmark(pointer(dbgGrid.SelectedRows.Items[i]));

    if cId <> '' then
       cId := cId + ' , ';

    cId := cId + qVisaoMovimento.FieldByName( 'IDMOV' ).AsString;
  end;

  fMain.ppReport1.EmailSettings.Recipients.Clear;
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

  sbAtualizarClick( SENDER );

  qVisaoMovimento.Locate( 'IDMOV',CAMPO,[loCaseInsensitive,loPartialKey] );

end;

procedure TfVisaoMovimentoCalc.Horizontal1Click(Sender: TObject);
begin
  Imprimir(0, dbgGrid1, print);
end;

procedure TfVisaoMovimentoCalc.Vertical1Click(Sender: TObject);
begin
  Imprimir(1, dbgGrid1, print);
end;

procedure TfVisaoMovimentoCalc.Salvar1Click(Sender: TObject);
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

procedure TfVisaoMovimentoCalc.sbIOtensClick(Sender: TObject);
begin
  dbgItens.Visible := not dbgItens.Visible;
  sp.Visible := not sp.Visible;
  sbAlterarItens.Visible := not sbAlterarItens.Visible;

  if dbgItens.Visible then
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

procedure TfVisaoMovimentoCalc.sbAlterarItensClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgItens;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoMovimentoCalc.sbFaturarClick(Sender: TObject);
var idmovorigem, idmovdestino, IDPRD, IDNAT : integer;
    Motivo, CODTMVCLASSE, CODTMVESTOQUE, CODTMVPRINCIPAL, CODTMVFRETE, CODTMVCOMPRAS, CODTMVREMESSA, codTmvVOrdem,
    SERIECLASSE, SERIEESTOQUE, SERIEPRINCIPAL, SERIEFRETE, SERIECOMPRAS, SERIEREMESSA, serieVendaOrdem: string;
    qSelItem, qUpdate, qConsulta, qryCliente: TQuery;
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

      qConsulta.SQL.Clear;
      qConsulta.SQL.Add( ' SELECT *, ( DIFERENCA * PRECOUNITARIO ) TOTALBRUTO FROM( SELECT IDPRD, IDPRD2, ( ( QUANTIDADE )-( ( ISNULL( PESOLIQUIDOTOTAL, 0 ) ) / 1000 ) ) DIFERENCA, PRECOUNITARIO FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      qConsulta.SQL.Add( ' AND IDMOV = ' + IntToStr( ident ) );
      qConsulta.SQL.Add( ' )X WHERE X.DIFERENCA > 0 ' );
      qConsulta.Open;

      if not qConsulta.IsEmpty then
      begin
        Application.MessageBox( PChar( 'Aviso: O Pedido n.º ' + qVisaoMovimentoIDMOV.AsString + ' não foi totalmente atendido e será desdobrado. ' ), 'CRMi', MB_OK or MB_ICONINFORMATION );

        idmovdes := valorAutomatico( 'IDMOVVENDA', 'C' );

        InsertMov( 'CRMMOVIMENTO','CODCOLIGADA;IDMOV;CODFILIAL;CODCFO;STATUS;DATAEMISSAO;DATASAIDA;NORDEM;CODCPG;VALORBRUTO;VALORTOTALIPI;QUANTIDADETOTAL;' +
                                  'VALORLIQUIDO;OBSERVACAO;VALORDESC;PESOLIQUIDO;PESOBRUTO;DATAMOVIMENTO;FRETECIFOUFOB;VALORFRETE;CODTRA;CODCOLCFO;CODUSUARIO;' +
                                  'DATAENTREGA;USUARIOCRIACAO;DATACRIACAO;USUARIOALTERACAO;DATAALTERACAO;HISTORICOLONGO;VALOREXTRA2;' +
                                  'TIPOMOVIMENTO;IDMOVDESDOBRA;IDNAT;IDTIPONF;VALORFRETE2;NUMPROCESSO;CULTURA;IDMOVORIGEM;CARREGATTRA',
                                  VarArrayOf( [ fMain.Empresa, idmovdes, qVisaoMovimentoCODFILIAL.AsInteger, qVisaoMovimentoCODCFO.AsString,
                                                fMain.statusMov, FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATAEMISSAO.AsDateTime ), FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATASAIDA.AsDateTime ),
                                                qVisaoMovimentoNORDEM.AsString, qVisaoMovimentoCODCPG.AsString, DECIMAL( qConsulta.FieldByName( 'TOTALBRUTO' ).AsFloat ),
                                                DECIMAL( 0 ),  DECIMAL( qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ), DECIMAL( qConsulta.FieldByName( 'TOTALBRUTO' ).AsFloat ),
                                                qVisaoMovimentoOBSERVACAO.AsString, DECIMAL( 0 ), DECIMAL( qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ),
                                                DECIMAL( qConsulta.FieldByName( 'DIFERENCA' ).AsFloat ), FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATAMOVIMENTO.AsDateTime ),
                                                qVisaoMovimentoFRETECIFOUFOB.AsInteger, DECIMAL( qVisaoMovimentoVALORFRETE.AsFloat ),
                                                qVisaoMovimentoCODTRA.AsString, qVisaoMovimentoCODCOLCFO.AsInteger, qVisaoMovimentoCODUSUARIO.AsString,
                                                FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATAENTREGA.AsDateTime ), qVisaoMovimentoUSUARIOCRIACAO.AsString,
                                                FormatDateTime( 'MM/DD/YYYY' , qVisaoMovimentoDATACRIACAO.AsDateTime ), fMain.Usuario, FormatDateTime( 'MM/DD/YYYY HH:NN:SS' , Now ),
                                                qVisaoMovimentoHISTORICOLONGO.AsString, DECIMAL( qVisaoMovimentoVALOREXTRA2.AsFloat ), qVisaoMovimentoTIPOMOVIMENTO.AsInteger,
                                                ident, qVisaoMovimentoIDNAT.AsInteger, qVisaoMovimentoIDTIPONF.AsInteger, DECIMAL( qVisaoMovimentoVALORFRETE2.AsFloat ),
                                                qVisaoMovimentoNUMPROCESSO.AsString, qVisaoMovimentoCULTURA.AsString, qVisaoMovimentoIDMOVORIGEM.AsInteger, qVisaoMovimentoCARREGATTRA.AsInteger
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
                                        'CLASSEPRODUTO;CODINDICE;VROP1;VROP2;VROP3;IDPRD2;IDNAT;SERIE',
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
                                                      DM.qAux3.FieldByName( 'IDPRD2' ).AsString, DM.qAux3.FieldByName( 'IDNAT' ).AsInteger, DM.qAux3.FieldByName( 'SERIE' ).AsString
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

  fMain.statusMov := qVisaoMovimentoSTATUS.AsString;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( 'SELECT * FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.Value ) );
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

  if ( qVisaoMovimentoIDMOVGERADO.Value > 0 ) and ( qVisaoMovimentoSTATUS.Value <> 'O' ) then
  begin
       Application.MessageBox(' Aviso: Movimento Já Integrado no RM Nucleus !', 'CRMi', MB_ICONWARNING or MB_OK);
       exit;
  end;

  if qVisaoMovimentoCODCFO.Value = '' then
  begin
       Application.MessageBox(' Aviso: Cliente em Branco !', 'CRMi', MB_ICONWARNING or MB_OK);
       exit;
  end;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
  DM.QAux.SQL.Add( ' AND PRECOUNITARIO = 0 ' );
  DM.QAux.Open;

  IF not DM.QAux.IsEmpty then
  begin
    Application.MessageBox(' Aviso: Existe(m) Produto(s) com Preço Unitário igual a 0 !', 'CRMi', MB_ICONWARNING or MB_OK);
    exit;
  end;

  if ( fMain.TipoMov = '1' ) or ( fMain.TipoMov = '2' ) then
  begin
    IF qVisaoMovimentoNOTAMAE.AsInteger = 0 THEN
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

      if DM.qAux3.IsEmpty then
      begin
         InsereMovimento( SERIEPRINCIPAL, CODTMVPRINCIPAL, 1 );

         idmovorigem := idmov;

      end;

      InsereMovimento( SERIEESTOQUE, CODTMVESTOQUE, 3 );

      if DM.qAux3.IsEmpty then
        idmovdestino := idmov;

      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
      DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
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
      DM.QAux.SQL.Add( ' , CODUSUARIOAPROVACAO = ' + QuotedStr(fMain.Usuario) );
      DM.QAux.SQL.Add( ' , DATAAPROVACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:MM:SS', now)) );
      DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
      DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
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
        DM.QAux.SQL.Add( ' SELECT IDMOVDESTINO FROM CRMRELAC WHERE IDMOVORIGEM = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
        DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.Open;

        qqtpesada := DM.QAux.FieldByName( 'TOT' ).AsFloat;

        DM.QAux.close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT ISNULL( SUM( QUANTIDADE ),0) TOT, ISNULL( SUM( PESOLIQUIDOTOTAL ),0) TOTP ' );
        DM.QAux.SQL.Add( ' FROM CRMITMMOVIMENTO ' );
        DM.QAux.SQL.Add( ' WHERE IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
        DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.Open;

        qqtordem:= DM.QAux.FieldByName( 'TOT' ).AsFloat + DM.QAux.FieldByName( 'TOTP' ).AsFloat;

        IF qqtordem < qqtpesada THEN
        BEGIN
          Application.MessageBox( 'Aviso: A quantidade pesado está excendendo ao pedido! Verifique.', 'CRMi', MB_OK OR MB_ICONHAND );
          Exit;
        END;

        InsereMovimento( SERIEREMESSA, CODTMVREMESSA, 1 );

        InsereMovimento( SERIEESTOQUE, CODTMVESTOQUE, 3 );

        DM.QAux.close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET IDMOVGERADO = ' + IntToStr(idmovorigem));
        DM.QAux.SQL.Add( ' , STATUS = ''F'''   );
        DM.QAux.SQL.Add( ' , CODUSUARIOAPROVACAO = ' + QuotedStr(fMain.Usuario) );
        DM.QAux.SQL.Add( ' , DATAAPROVACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:MM:SS', now)) );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
        DM.QAux.ExecSQL;

        verificadesdobra( qVisaoMovimentoIDMOV.AsInteger  );

      END
      else
      if dm.qMovimentoIDTIPONF.AsInteger = 3 then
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

        InsereMovimento( SERIEREMESSA, CODTMVREMESSA, 5 );

        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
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
        DM.QAux.SQL.Add( ' , STATUS = ''O'''   );
        DM.QAux.SQL.Add( ' , CODUSUARIOAPROVACAO = ' + QuotedStr(fMain.Usuario) );
        DM.QAux.SQL.Add( ' , DATAAPROVACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:MM:SS', now)) );
        DM.QAux.SQL.Add( ' , IDTIPONF = 3 ' );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
        DM.QAux.ExecSQL;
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

        InsereMovimento( serieVendaOrdem, codTmvVOrdem, 5 );

        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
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
        DM.QAux.SQL.Add( ' , STATUS = ''O'''   );
        DM.QAux.SQL.Add( ' , CODUSUARIOAPROVACAO = ' + QuotedStr(fMain.Usuario) );
        DM.QAux.SQL.Add( ' , DATAAPROVACAO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:MM:SS', now)) );
        DM.QAux.SQL.Add( ' , IDTIPONF = 3 '  );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ));
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
        DM.QAux.ExecSQL;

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
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
        DM.QAux.Open;

        idprd := DM.QAux.FieldByName( 'IDPRD' ).AsInteger;

        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' SELECT DN.IDNAT ' );
        DM.QAux.SQL.Add( ' FROM DNATUREZA DN, CRMCFOCFOP CR ' );
        DM.QAux.SQL.Add( ' WHERE DN.CODCOLIGADA = CR.CODCOLIGADA ' );
        DM.QAux.SQL.Add( ' AND DN.IDNAT = CR.IDNAT ' );
        DM.QAux.SQL.Add( ' AND CR.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.SQL.Add( ' AND ( CR.IDPRD = ' + IntToStr( idprd ) + ' OR CR.IDPRD IS NULL OR CR.IDPRD = 0 ) ' );
        DM.QAux.SQL.Add( ' AND ( CR.CODTCF = ' + QuotedStr( qryCliente.FieldByName( 'CODTCF' ).AsString ) + ' OR CR.CODTCF IS NULL ) ' );
        DM.QAux.SQL.Add( ' AND ( CR.IDREGIAO = ( SELECT IDREGIAO FROM DETDREGIAO WHERE CODCOLIGADA = CR.CODCOLIGADA ' );
        DM.QAux.SQL.Add( ' AND CODETD = ' + QuotedStr( qryCliente.FieldByName( 'CODETD' ).AsString ) + ' ) OR ' );
        DM.QAux.SQL.Add( ' CODETDREGIAO = ' + QuotedStr( qryCliente.FieldByName( 'CODETD' ).AsString )+ ' ) ' );
        DM.QAux.SQL.Add( ' AND CR.IDTIPONF = 3 ' );
        DM.QAux.Open;

        qryCliente.Close;
        qryCliente.Free;

        IDNAT := DM.QAux.FieldByName( 'IDNAT' ).AsInteger;

        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET IDNAT = ' + IntToStr( IDNAT ) );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.Value ) );
        DM.QAux.ExecSQL;

        DM.QAux.Close;
        DM.QAux.SQL.Clear;
        DM.QAux.SQL.Add( ' UPDATE CRMITMMOVIMENTO SET IDNAT = ' + IntToStr( IDNAT ) );
        DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.Value ) );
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

function TfVisaoMovimentoCalc.verificaTransportadora : String;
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


procedure TfVisaoMovimentoCalc.InsereMovimento( serie, tipoMovimento: string; tipoIntegracao: Integer );
var qUpdate, qSelItem, qSelTTMV: TQuery;
    contador, idprd : integer;
    nummov, CODTMVPRINCIPAL, CODTMVCLASSE, SERIECLASSE, SERIEPRINCIPAL, sqlPlaca, SERIECONSIDERADA, especie, ESTADO : string;
    valorUn, valorcl, vlTotalItem, valorttrb, PESO, pesobruto, pesoloquido, pesoAux, pesoIntegrado : Real;
    VALORTOTAL : BOOLEAN;
    flagValor: boolean;
    Placa, statusmov : String;

begin
  IF tipoIntegracao <> 90 THEN
  BEGIN
    sqlPlaca := ' SELECT DISTINCT REPLACE( B.PLACA, ''-'', '''' ) PLACA, B.CODETD, D.CODTRA ';
    sqlPlaca := sqlPlaca + ' FROM CRMPESAGEM A, CRMVEICULO B, CRMITMMOVIMENTO C, CRMTRANSPORTADORA D, CRMVEICULOTRANSPORTADORA E ';
    sqlPlaca := sqlPlaca + ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ';
    sqlPlaca := sqlPlaca + ' AND D.CODTRANSPORTADORA = E.CODTRANSPORTADORA AND E.IDVEICULO = B.IDVEICULO ';
    sqlPlaca := sqlPlaca + ' AND D.CODCOLIGADA = E.CODCOLIGADA AND E.CODCOLIGADA = B.CODCOLIGADA ';
//    sqlPlaca := sqlPlaca + ' AND D.IDVEICULO = E.IDVEICULO AND E.IDVEICULO = B.IDVEICULO '
    sqlPlaca := sqlPlaca + ' AND A.IDVEICULO = B.IDVEICULO ';
    sqlPlaca := sqlPlaca + ' AND A.IDPESAGEM = C.IDPESAGEM ';
    sqlPlaca := sqlPlaca + ' AND A.CODCOLIGADA = C.CODCOLIGADA ' ;
    sqlPlaca := sqlPlaca + ' AND C.IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.Value ) ;
  END
  ELSE
  BEGIN
    sqlPlaca := ' SELECT DISTINCT REPLACE( B.PLACA, ''-'', '''' ) PLACA, B.CODETD, D.CODTRA ';
    sqlPlaca := sqlPlaca + ' FROM CRMVEICULO B, CRMTRANSPORTADORA D, CRMVEICULOTRANSPORTADORA E ';
    sqlPlaca := sqlPlaca + ' WHERE B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) ;
    sqlPlaca := sqlPlaca + ' AND B.PLACA = ' + QuotedStr( PlacaInformada ) ;
    sqlPlaca := sqlPlaca + ' AND D.CODTRANSPORTADORA = E.CODTRANSPORTADORA AND E.IDVEICULO = B.IDVEICULO ';
    sqlPlaca := sqlPlaca + ' AND D.CODCOLIGADA = E.CODCOLIGADA AND E.CODCOLIGADA = B.CODCOLIGADA ';
  END;

  statusmov := 'N';

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( sqlPlaca );
  DM.QAux.Open;

  if not ( DM.QAux.IsEmpty ) then
  begin
    Placa := DM.QAux.FieldByName( 'PLACA' ).AsString;
    ESTADO := DM.QAux.FieldByName( 'CODETD' ).AsString;
    CODTRA := DM.QAux.FieldByName( 'CODTRA' ).AsString;
  end
  else if not ( qVisaoMovimentoIDTIPONF.Value = 2 ) then
  begin
    Application.MessageBox( 'Aviso: Placa não Cadastrada!', 'CRMi', MB_OK or MB_ICONHAND );
    Exit;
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

  pesoAux := 0;
  pesoIntegrado := 0;

  VALORTOTAL := FALSE;

  qUpdate := TQuery.Create( nil );
  qUpdate.DataBaseName := DM.CRM.DatabaseName;

  qSelItem := TQuery.Create( nil );
  qSelItem.DatabaseName := DM.CRM.DatabaseName;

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
    qSelItem.SQL.Add( ' SELECT * FROM CRMITMMOVIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
    qSelItem.Open;

    DM.QAux1.Close;
    DM.QAux1.SQL.Clear;
    DM.QAux1.SQL.Add( ' SELECT B.CODINDICE, ISNULL( B.COEFICIENTE, 0 ) COEFICIENTE, CAST( B.UNITARIO AS VARCHAR ) UNITARIO FROM CRMINDEX A, CRMITMINDEX B  ' );
    DM.QAux1.SQL.Add( ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' );
    DM.QAux1.SQL.Add( ' AND A.IDINDEX = B.IDINDEX ' );
    DM.QAux1.SQL.Add( ' and B.IDPRD2 + ''-'' + cast( B.UNITARIO as varchar ) = ' + QuotedStr( qSelItem.FieldByName('IDPRD2').AsString ) );
    DM.QAux1.SQL.Add( ' AND B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux1.SQL.Add( ' AND A.CODCFO = ' + QuotedStr( qVisaoMovimentoCODCFO.AsString ) );
    DM.QAux1.SQL.Add( ' AND A.CODCOLCFO = ' + IntToStr( qVisaoMovimentoCODCOLCFO.AsInteger ) );
    DM.QAux1.Open;

    IF ( qSelItem.FieldByName('VROP1').AsFloat = 0 ) AND ( fMain.TipoMov = '1' ) AND ( tipoIntegracao = 1 ) THEN
      Exit;

    IF ( qSelItem.FieldByName( 'SERIE' ).AsString <> '' ) and ( CODTMVPRINCIPAL = tipoMovimento ) THEN
       SERIECONSIDERADA := qSelItem.FieldByName( 'SERIE' ).AsString
    ELSE
       SERIECONSIDERADA := serie;

    qSelTTMV.Close;
    qSelTTMV.SQL.Clear;
    qSelTTMV.SQL.Add( ' SELECT * FROM TTMV WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelTTMV.SQL.Add( ' AND CODTMV = ' + QuotedStr( tipoMovimento) );
    qSelTTMV.Open;

    idmov := valorAutomatico('IDMOV', 'T');

    nummov := ZerosEsq(IntToStr(ValorAutomatico(EspacosDir( SERIECONSIDERADA, 3) + '00000' + qVisaoMovimentoCODFILIAL.AsString, 'T')),6);

    IF ( tipoMovimento = CODTMVCLASSE ) AND ( tipoIntegracao = 1 ) THEN
        nummov := nummov;
        
    IF DM.qMovimentoCARREGATTRA.AsInteger = 0 THEN
      CODTRA := '';

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' SELECT * FROM TITMTMV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND CODTMV = ' + QuotedStr( tipoMovimento ) );
    DM.QAux.Open;

    InsertMov('TMOV', 'CODCOLIGADA;IDMOV;CODFILIAL;CODLOC;CODCFO;CODCFONATUREZA;NUMEROMOV;SERIE;CODTMV;TIPO;STATUS;DATAEMISSAO;' +
                      'DATASAIDA;NORDEM;CODCPG;VALORBRUTO;VALORLIQUIDO;VALOROUTROS;CODMOEVALORLIQUIDO;DATAMOVIMENTO;' +
                      'FRETECIFOUFOB;CODCFOAUX;CODUSUARIO;DATAENTREGA;USUARIOCRIACAO;DATACRIACAO;VALORBRUTOINTERNO;' +
                      'CODCOLCFO;INTEGRAAPLICACAO;IDNAT;CODTDO;PLACA;CODETDPLACA;CODCXA;CODCOLCXA;CODLOTE;DATALANCAMENTO;CODTRA',
                      VarArrayOf( [ fMain.Empresa, idmov, qVisaoMovimentoCODFILIAL.Value, '01', CODCFO,
                                    CODCFO, nummov, SERIECONSIDERADA , tipoMovimento , 'A', 'A',
                                    FormatDateTime('MM/DD/YYYY', now ), FormatDateTime('MM/DD/YYYY', now),
                                    qVisaoMovimentoNORDEM.Value, qVisaoMovimentoCODCPG.Value,
                                    StringReplace(StringReplace(FloatToStr(qVisaoMovimentoVALORBRUTO.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    StringReplace(StringReplace(FloatToStr(qVisaoMovimentoVALORLIQUIDO.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    StringReplace(StringReplace(FloatToStr(qVisaoMovimentoVALORBRUTO.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    'R$', FormatDateTime('MM/DD/YYYY', trunc(now)), qVisaoMovimentoFRETECIFOUFOB.AsInteger, 'CXXXXXXXXXX',
                                    fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(qVisaoMovimentoDATAENTREGA.Value)),
                                    fMain.Usuario, FormatDateTime('MM/DD/YYYY HH:NN:SS', now),
                                    StringReplace(StringReplace(FloatToStr(qVisaoMovimentoVALORBRUTO.Value), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    CODCOLCFO, 'T', qVisaoMovimentoIDNAT.AsInteger, '55', Placa , ESTADO ,
                                    qSelTTMV.FieldByName('CODCXALAN').AsString, qSelTTMV.FieldByName('CODCOLCXA').AsString, DM.QAux.FieldByName('CODLOTESALDUS').AsString, FormatDateTime('MM/DD/YYYY', trunc(now) ),
                                    CODTRA
                                     ] ));


    if qVisaoMovimentoHISTORICOLONGO.Value <> '' then
    begin
      InsertMov('TMOVHISTORICO', 'CODCOLIGADA;IDMOV;HISTORICOLONGO',
                                 VarArrayOf( [ fMain.Empresa, idmov, qVisaoMovimentoHISTORICOLONGO.Value] ));
    end;

    InsertMov('TMOVCOMPL', 'CODCOLIGADA;IDMOV;STATUSMOV', VarArrayOf( [ fMain.Empresa, idmov, statusmov] ));

    nseq := 1;

    qSelItem.First;

    contador := contador + 1;

    while not qSelItem.Eof do
    begin
      DM.QAux1.Close;
      DM.QAux1.SQL.Clear;
      DM.QAux1.SQL.Add( ' SELECT B.CODINDICE, ISNULL( B.COEFICIENTE, 0 ) COEFICIENTE, CAST( B.UNITARIO AS VARCHAR ) UNITARIO FROM CRMINDEX A, CRMITMINDEX B  ' );
      DM.QAux1.SQL.Add( ' WHERE A.CODCOLIGADA = B.CODCOLIGADA ' );
      DM.QAux1.SQL.Add( ' AND A.IDINDEX = B.IDINDEX ' );
      DM.QAux1.SQL.Add( ' and B.IDPRD2 + ''-'' + cast( B.UNITARIO as varchar ) = ' + QuotedStr( qSelItem.FieldByName('IDPRD2').AsString ) );
      DM.QAux1.SQL.Add( ' AND B.CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      DM.QAux1.SQL.Add( ' AND A.CODCFO = ' + QuotedStr( qVisaoMovimentoCODCFO.AsString ) );
      DM.QAux1.SQL.Add( ' AND A.CODCOLCFO = ' + IntToStr( qVisaoMovimentoCODCOLCFO.AsInteger ) );
      DM.QAux1.Open;

      IF tipoIntegracao = 1 then
      BEGIN
         IF DM.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat = 0 THEN
         BEGIN
           valorUn := qSelItem.FieldByName('VROP1').AsFloat;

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

           pesoAux := ( ( ( qSelItem.FieldByName('PESOLIQUIDOTOTAL').AsFloat / 1000 ) * qSelItem.FieldByName('VROP1').AsFloat ) / DM.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat );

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

      END;

      IF tipoIntegracao = 2 then
      BEGIN
         valorUn := qSelItem.FieldByName('VROP2').AsFloat;
         PESO := qSelItem.FieldByName('PESOLIQUIDOTOTAL').AsFloat / 1000;

         VALORTOTAL := TRUE;

         try
           idprd := StrToInt( StringReplace( StringReplace( qSelItem.FieldByName('IDPRD2').AsString , qSelItem.FieldByName('IDPRD').AsString + '-', '', [rfReplaceAll, rfIgnoreCase] ), '-' + DM.qAux1.FieldByName('UNITARIO').AsString, '', [rfReplaceAll, rfIgnoreCase] ) ) ;
         except
           idprd := qSelItem.FieldByName('IDPRD').AsInteger;
         end;
      END;

      IF tipoIntegracao = 3 then
      BEGIN
         valorUn := qSelItem.FieldByName('VROP2').AsFloat + qSelItem.FieldByName('VROP1').AsFloat ;
         PESO := qSelItem.FieldByName('PESOLIQUIDOTOTAL').AsFloat / 1000;
         VALORTOTAL := TRUE;

        idprd := qSelItem.FieldByName('IDPRD').AsInteger;
      END;

      IF tipoIntegracao = 4 then
      BEGIN
        valorUn := qSelItem.FieldByName('VROP2').AsFloat + qSelItem.FieldByName('VROP1').AsFloat;
        PESO := qSelItem.FieldByName('PESOLIQUIDOTOTAL').AsFloat / 1000;

        VALORTOTAL := TRUE;

         try
           idprd := StrToInt( StringReplace( StringReplace( qSelItem.FieldByName('IDPRD2').AsString , qSelItem.FieldByName('IDPRD').AsString + '-', '', [rfReplaceAll, rfIgnoreCase] ), '-' + DM.qAux1.FieldByName('UNITARIO').AsString, '', [rfReplaceAll, rfIgnoreCase] ) ) ;
         except
           idprd := qSelItem.FieldByName('IDPRD').AsInteger;
         end;
      END;

      IF tipoIntegracao = 5 then
      BEGIN
        valorUn := qSelItem.FieldByName('VROP1').AsFloat;

        PESO := 0;
        PESO :=  qSelItem.FieldByName('QUANTIDADE').AsFloat;
        try
           idprd := StrToInt( StringReplace( StringReplace( qSelItem.FieldByName('IDPRD2').AsString , qSelItem.FieldByName('IDPRD').AsString + '-', '', [rfReplaceAll, rfIgnoreCase] ), '-' + DM.qAux1.FieldByName('UNITARIO').AsString, '', [rfReplaceAll, rfIgnoreCase] ) ) ;
        except
           idprd := qSelItem.FieldByName('IDPRD').AsInteger;
         end;

      END;

      IF tipoIntegracao = 90 then
      BEGIN
         IF DM.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat = 0 THEN
         BEGIN
           valorUn := qSelItem.FieldByName('VROP1').AsFloat;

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

      DM.QAux.Close;
      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( ' SELECT INDICE FROM CRMINDICE WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
      DM.QAux.SQL.Add( ' AND CODINDICE = ' + QuotedStr( qSelItem.FieldByName('CODINDICE').AsString ) );
      DM.QAux.Open;

      valorcl := DM.QAux.FIELDBYNAME('INDICE').AsFloat;

     IF PESO > 0 THEN
     BEGIN
       PESO := RoundTo( PESO , -2 );
       
       InsertMov('TITMMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;NUMEROSEQUENCIAL;IDPRD;QUANTIDADE;PRECOUNITARIO;DATAEMISSAO;' +
                            'CODUND;QUANTIDADEARECEBER;DATAENTREGA;QUANTIDADEORIGINAL;VALORTOTALITEM;IDNAT;CST;CODFILIAL;CODLOC',
                            VarArrayOf( [ fMain.Empresa, idmov, nseq, nseq, idprd,
                                          StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          StringReplace(StringReplace(FloatToStr(valorUn), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          FormatDateTime('MM/DD/YYYY', trunc(now)),
                                          qSelItem.FieldByName('CODUND').AsString,
                                          StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          FormatDateTime('MM/DD/YYYY', trunc(qVisaoMovimentoDATAENTREGA.Value)),
                                          StringReplace(StringReplace(FloatToStr(PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          StringReplace(StringReplace(FloatToStr(PESO * valorUn), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                          qSelItem.FieldByName('IDNAT').AsInteger, '000', qVisaoMovimentoCODFILIAL.AsString, qSelItem.FieldByName( 'CODLOC' ).AsString ] ));

        qUpdate.Close;
        qUpdate.SQL.Clear;
        qUpdate.SQL.Add( ' UPDATE TITMMOV SET PRECOUNITARIO = ROUND ( PRECOUNITARIO, 2)'  );
        qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
        qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov));
        qUpdate.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr(nseq));
        qUpdate.ExecSQL;

{       IF  tipoIntegracao = 1 THEN
       begin
         DM.QAux.Close;
         DM.QAux.SQL.Clear;
         DM.QAux.SQL.Add( ' SELECT * FROM CRMTTRBMOV WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
         DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qSelItem.FieldByName( 'IDMOV' ).AsInteger ) );
         DM.QAux.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr( qSelItem.FieldByName( 'NSEQITMMOV' ).AsInteger ) );
         DM.QAux.Open;

         WHILE NOT DM.QAux.Eof DO
         BEGIN

           InsertMov('TTRBMOV', 'CODCOLIGADA;IDMOV;NSEQITMMOV;CODTRB;BASEDECALCULO;ALIQUOTA;VALOR;BASEDECALCULOCALCULADA;EDITADO',
                                VarArrayOf( [ fMain.Empresa, idmov, nseq, DM.QAux.FieldByName( 'CODTRB' ).AsString,
                                             StringReplace(StringReplace(FloatToStr(valorUn * PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                             StringReplace(StringReplace(FloatToStr(DM.QAux.FieldByName('ALIQUOTA').AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                             StringReplace(StringReplace(FloatToStr( (valorUn * PESO) * (qSelItem.FieldByName('ALIQUOTA').AsFloat / 100) ), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                             StringReplace(StringReplace(FloatToStr(valorUn * PESO), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                            0 ] ));

           DM.QAux.Next;
         END;
       END;   }


        nseq := nseq + 1;
      END;
      qSelItem.Next;

    end;

    IF tipoIntegracao = 3 then
       MovimentaEstoque( idmov );

    DM.QAux.Close;
    DM.QAux.SQL.Clear;

    if DM.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat = 0 then
      DM.QAux.SQL.Add( ' SELECT SUM( ISNULL( ( PESOLIQUIDOTOTAL / 1000  ), 0 ) - ISNULL( INTEGRADO, 0 ) )SALDO FROM CRMITMMOVIMENTO ' )
    else
    begin
      DM.QAux.SQL.Add( ' SELECT SUM( ISNULL( ( ( ( PESOLIQUIDOTOTAL / 1000 )  *  ' + Decimal( qSelItem.FieldByName('VROP1').AsFloat ) );
      DM.QAux.SQL.Add( ' ) / ' + Decimal( dm.QAux1.FieldByName( 'COEFICIENTE' ).AsFloat ) + ' ) ' );
      DM.QAux.SQL.Add( ' , 0 ) - ISNULL( INTEGRADO, 0 ) )SALDO FROM CRMITMMOVIMENTO ' );
    end;

    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDMOV = ' + IntToStr( qVisaoMovimentoIDMOV.AsInteger ) );

    DM.QAux.Open;

    InsertMov( 'CRMRELAC' , 'CODCOLORIGEM;IDMOVORIGEM;CODCOLDESTINO;IDMOVDESTINO',  VarArrayOf( [ fMain.Empresa, qVisaoMovimentoIDMOV.AsInteger, fMain.Empresa, idmov ] ) );

    try
      if ( fMain.TipoMov = '2' ) then
         verificaNotaFiscal( qVisaoMovimentoIDMOV.AsInteger , idmov);
    except
      begin
        DecimalSeparator  := ',';
        ThousandSeparator := '.';
      end;
    end;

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

    qSelItem.close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' SELECT TARA TOT FROM CRMVEICULO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND PLACA = ' + QuotedStr(Placa) );
    qSelItem.Open;

    pesobruto := pesoloquido + qSelItem.FieldByName('TOT').AsFloat;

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
    qSelItem.SQL.Add( ' , VALOROUTROS = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
    qSelItem.SQL.Add( ' , VALORLIQUIDO = ' + StringReplace(StringReplace(FloatToStr(vlTotalItem ), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]));
    qSelItem.SQL.Add( ' , PESOLIQUIDO = ' + Decimal( pesoloquido ) );
    qSelItem.SQL.Add( ' , PESOBRUTO = ' + Decimal( pesobruto ) );
    qSelItem.SQL.Add( ' , ESPECIE = ' + QuotedStr( especie ) );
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

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE TTRBMOV SET BASEDECALCULO = ROUND ( BASEDECALCULO, 2)'  );
    qUpdate.SQL.Add( ' , VALOR = ROUND ( VALOR, 2)'  );
    qUpdate.SQL.Add( ' , BASEDECALCULOCALCULADA = ROUND ( BASEDECALCULOCALCULADA, 2)'  );
    qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov));
    qUpdate.ExecSQL;

    IF tipoIntegracao = 90 THEN
       VALORTOTAL := TRUE;

    IF NOT VALORTOTAL THEN
    BEGIN
      IF ( Application.MessageBox( 'Aviso: Deseja Emitir nota Complementar?' , 'CRMi' , MB_YESNO ) = mrYes ) then
      BEGIN
         tipoMovimento := CODTMVPRINCIPAL;
         serie := SERIEPRINCIPAL;
         statusmov := 'C';
      END
      ELSE
      BEGIN
         tipoMovimento := CODTMVCLASSE;
         serie := SERIECLASSE;
         statusmov := 'C';
      END;

    END;

    if qSelTTMV.FieldByName( 'FATURA' ).AsInteger = 1 then
    begin
       geraFinanceiro( idmov, tipoMovimento );
       acertaParcela( idmov, fMain.Empresa );
    end;

  END;
  qSelItem.Close;
  qSelItem.Free;

  qUpdate.Close;
  qUpdate.Free;

end;

procedure TfVisaoMovimentoCalc.rbAbertoClick(Sender: TObject);
begin
  SqlBotao := '';
  sbAtualizarClick( sender );
  dbgGrid.SetFocus;
end;

procedure TfVisaoMovimentoCalc.sbFiltraClick(Sender: TObject);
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

procedure TfVisaoMovimentoCalc.AprovarOramento1Click(Sender: TObject);
begin
//
end;

procedure TfVisaoMovimentoCalc.lcbCodRprEnter(Sender: TObject);
begin
  qRpr.Close;
  qRpr.Params[0].Value :=  fMain.Empresa;
  qRpr.SQL[10] := 'ORDER BY CODRPR';
  qRpr.Open;
end;

procedure TfVisaoMovimentoCalc.lcbNomeRprEnter(Sender: TObject);
begin
  qRpr.Close;
  qRpr.Params[0].Value :=  fMain.Empresa;
  qRpr.SQL[10] := 'ORDER BY NOME';
  qRpr.Open;
end;

procedure TfVisaoMovimentoCalc.sbFiltraRPRClick(Sender: TObject);
begin
  dbgItens.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;


  SqlWhere := '';

  SqlWhere := ' CODRPR =  ' + QuotedStr(qRprCODRPR.Value) ;

  sbAtualizarClick( SENDER );
  dbgGrid.SetFocus;

  //pRepresentante.Visible := false;
end;

procedure TfVisaoMovimentoCalc.qVisaoMovimentoAfterScroll(DataSet: TDataSet);
begin

   //qVisaoItens.Close;
   //qVisaoItens.Open;

   dm.qMovimento.Close;
   DM.qMovimento.Params[0].Value := qVisaoMovimentoCODCOLIGADA.Value;
   DM.qMovimento.Params[1].Value := qVisaoMovimentoIDMOV.Value;   
   dm.qMovimento.Open;

   qVisaoItens.Close;
   qVisaoItens.Params[0].Value := qVisaoMovimentoIDMOVGERADO.Value;
   qVisaoItens.Params[1].Value := qVisaoMovimentoCODCOLIGADA.Value;
   qVisaoItens.Params[2].Value := qVisaoMovimentoIDMOV.Value;
   qVisaoItens.Open;

end;

procedure TfVisaoMovimentoCalc.ePesquisaExit(Sender: TObject);
begin
  sbFiltraClick( SENDER );
  dbgGrid.SetFocus;
end;

procedure TfVisaoMovimentoCalc.cbSomarClick(Sender: TObject);
begin
  sbAtualizarClick( sender );
  dbgGrid.SetFocus;
end;

procedure TfVisaoMovimentoCalc.JvSpeedButton1Click(Sender: TObject);
begin
  dbgItens.Visible := FALSE;
  sp.Visible := FALSE;
  sbAlterarItens.Visible := FALSE;

  InformacoesForm;

  ePesquisaExit( sender );
  dbgGrid.SetFocus;
end;

procedure TfVisaoMovimentoCalc.JvSpeedButton2Click(Sender: TObject);
begin
  Estorno1Click( Sender );
end;

procedure TfVisaoMovimentoCalc.dbgGridDrawColumnCell(Sender: TObject;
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

procedure TfVisaoMovimentoCalc.dbgGridTitleClick(Column: TColumn);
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


procedure TfVisaoMovimentoCalc.SpeedButton1Click(Sender: TObject);
begin

  SqlBotao := ' ( STATUS = ''A'' ) ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimentoCalc.SpeedButton2Click(Sender: TObject);
begin

  SqlBotao := ' STATUS = ''P'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimentoCalc.SpeedButton3Click(Sender: TObject);
begin

  SqlBotao := ' STATUS = ''F'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimentoCalc.SpeedButton4Click(Sender: TObject);
begin
  SqlBotao := ' STATUS = ''C''  ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimentoCalc.SpeedButton5Click(Sender: TObject);
begin
  SqlBotao := ' STATUS IN ( ''F'', ''A'', ''C'', ''M'', ''N'',''I'',''P'',''R'',''O'' ) AND FRETEEMITIDO = 1 ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimentoCalc.qVisaoItensAfterScroll(DataSet: TDataSet);
begin
    DM.qItens.Close;
    DM.qItens.Params[0].Value := fMain.Empresa;
    DM.qItens.Params[1].Value := qVisaoMovimentoIDMOV.Value;
    DM.qItens.Params[2].Value := qVisaoItensNSEQITMMOV.Value;
    DM.qItens.Open;
end;

procedure TfVisaoMovimentoCalc.Estorno1Click(Sender: TObject);
begin
   dm.QAux2.Close;
   dm.qaux2.sql.Clear;
   dm.qaux2.sql.Add( ' SELECT STATUS, CODTMV FROM TMOV WHERE IDMOV = ' + INTTOSTR( qVisaoMovimentoIDMOVGERADO.Value ) );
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
                            ' desdobrado no RM Nucleus !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
     exit;
   END;

   if ( dm.qaux2.FieldByName('STATUS').VALUE = 'A' ) or ( dm.qaux.IsEmpty ) THEN
   BEGIN
     if ( Application.MessageBox( '[00502] - Aviso: Deseja estornar o Movimento Selecionado ?', 'CRMi', MB_YESNO+MB_ICONINFORMATION )= mrYes ) then
     begin
       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete titmmovhistorico where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete titmmovrelac where codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmovorigem in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete titmmovcompl where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete TITMLOTEPRD where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete titmmov where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete ttrbmov where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete tmovhistorico where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete tmovcompl where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete tmovrelac where codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmovdestino in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete tmov where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete crmttrbmov where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete CRMLANCAMENTO where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete crmitmmovimento where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmov in ( select idmovdestino from crmrelac where idmovorigem = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( ' and codcolorigem = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' ) ' );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete CRMRELAC where CODCOLORIGEM = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and IDMOVORIGEM = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' delete crmmovimento where codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       dm.qaux.sql.Add( ' and idmovdesdobra = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       DM.QAux.ExecSQL;

       dm.qaux.Close;
       dm.qaux.sql.Clear;
       dm.qaux.sql.Add( ' update crmmovimento set status = ''P'' , idmovgerado = null ');
       dm.qaux.sql.Add( ' WHERE idmov = ' + INTTOSTR( qVisaoMovimentoIDMOV.Value ) );
       dm.qaux.sql.Add( '   AND codcoligada = ' + INTTOSTR( fMain.Empresa ) );
       DM.QAux.ExecSQL;
     end;
   END
   ELSE
     SHOWMESSAGE( '[000299] - Aviso: Movimento não pode ser estornado, pois o movimento '+ INTTOSTR( qVisaoMovimentoIDMOVGERADO.Value ) +' no Tipo Mov ' + DM.QAux2.FIELDBYNAME( 'CODTMV' ).AsString + ' já está faturado !' );

  sbAtualizarClick( Sender );

end;

procedure TfVisaoMovimentoCalc.sbCancelarClick(Sender: TObject);
begin
   if dbgGrid.SelectedRows.Count = 0 then
   begin
     Application.MessageBox('Aviso: Nenhum movimento a selecionado !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
     Exit;
   end;

   DM.QAux.Close;
   DM.QAux.SQL.Clear;
   DM.QAux.SQL.Add( ' SELECT * FROM TMOVRELAC WHERE CODCOLORIGEM = ' + IntToStr( fMain.Empresa ) );
   DM.QAux.SQL.Add( ' AND IDMOVORIGEM = ' + IntToStr(qVisaoMovimentoIDMOVGERADO.AsInteger) );
   DM.QAux.Open;

   IF NOT ( DM.QAux.IsEmpty ) THEN
   BEGIN
     Application.MessageBox('Aviso: Movimento não pode ser estornado pois existem movimentos'+#13+
                            ' desdobrado no RM Nucleus !', 'CRMi', MB_ICONEXCLAMATION or MB_OK);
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

procedure TfVisaoMovimentoCalc.mnuOrcAprovarClick(Sender: TObject);
begin
  sbFaturarClick( Sender );
end;

procedure TfVisaoMovimentoCalc.FormCreate(Sender: TObject);
begin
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
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODCOLIGADA = B.CODCOLIGADA ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.PRINCIPAL = 1 ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODTMV = ( SELECT CRMPARAMETROS.CODTMVMAE FROM CRMPARAMETROS ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) + ' ) ';
  SQLPRINCIPAL := SQLPRINCIPAL + ' AND A.CODCOLIGADA = ' + IntToStr( fMain.Empresa );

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
end;

procedure TfVisaoMovimentoCalc.sbAprovarClick(Sender: TObject);
var i:integer;
    cId: String;
begin
  if dbgGrid.SelectedRows.Count > 0 then
  begin
    for i := 0 to dbgGrid.SelectedRows.Count - 1 do
    begin
      qVisaoMovimento.GotoBookmark(pointer(dbgGrid.SelectedRows.Items[i]));

      if cId <> '' then cId := cId + ' , ';
         cId := cId + inttostr( qVisaoMovimentoIDMOV.AsInteger ) ;
    end;
  end;

  if ( Application.MessageBox( 'Aviso: Deseja Aprovar o Pedido?','CRMi', MB_YESNO or MB_ICONQUESTION ) = mrYes ) then
  begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE CRMMOVIMENTO SET STATUS = ''P'' ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDMOV IN( ' + cId + ' ) ' );
    try
      DM.QAux.ExecSQL;

      Application.MessageBox( 'Aviso: Aprovado com Sucesso!', 'CRMi', MB_OK or MB_ICONINFORMATION );
    except
      Application.MessageBox( 'Aviso: Erro na aprovação! Contate o Administrador', 'CRMi', MB_OK or MB_ICONWARNING );
    end;

  end;
  sbAtualizarClick(Sender);
end;

procedure TfVisaoMovimentoCalc.AdvGlowButton2Click(Sender: TObject);
var i:integer;
    cId: String;
begin
  if dbgGrid.SelectedRows.Count = 0 then
  begin
    Application.MessageBox( 'Aviso: Selecione pelo menos um pedido para Reprovar!','CRMi', MB_OK or MB_ICONEXCLAMATION );
    Exit;
  end;

  if dbgGrid.SelectedRows.Count > 0 then
  begin
    for i := 0 to dbgGrid.SelectedRows.Count - 1 do
    begin
      qVisaoMovimento.GotoBookmark(pointer(dbgGrid.SelectedRows.Items[i]));

      if cId <> '' then cId := cId + ' , ';
         cId := cId + inttostr( qVisaoMovimentoIDMOV.AsInteger ) ;
    end;
  end;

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

procedure TfVisaoMovimentoCalc.AdvGlowButton1Click(Sender: TObject);
begin
  fMain.statusMov := qVisaoMovimentoSTATUS.AsString;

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

  dm.qControleBalanca.Close;
  dm.qControleBalanca.Params[0].Value := fMain.Empresa;
  dm.qControleBalanca.Params[1].Value := qVisaoItensIDPESAGEM.AsInteger;
  dm.qControleBalanca.Open;

  DM.qControleBalanca.RequestLive := true;

  if fMain.TipoMov = '3' then
     fMain.EmiteNota := false
  else
     fMain.EmiteNota := true;

  fMain.codloc := DM.qVisaoItens1CODLOC.AsString;

  if ( dbgItens.SelectedRows.Count = 0 ) and ( fMain.TipoMov <> '3' ) then
  begin
    Application.MessageBox( 'Aviso: Selecione pelo menos um item para pesagem!', 'CRMi', MB_OK or MB_ICONINFORMATION );
    Exit;
  end;

  if dm.qItensIDPESAGEM.AsInteger = 0 then
      DM.qControleBalanca.Append;

  if fCadastroControleBalanca = nil then
  begin
    Application.CreateForm( TfCadastroControleBalanca, fCadastroControleBalanca );
    fMain.AdicionaMenu( fCadastroControleBalanca );
    fCadastroControleBalanca.Show;
  end
  else
    fCadastroControleBalanca.Show;
end;

procedure TfVisaoMovimentoCalc.EnviaFrete1Click(Sender: TObject);
var serie, codtmv, nummov, codcfo: string;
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

    nummov := ZerosEsq(IntToStr(ValorAutomatico(EspacosDir( serie, 3) + '000000', 'T')),6);

    qSelItem.Close;
    qSelItem.SQL.Clear;
    qSelItem.SQL.Add( ' SELECT SUM( ( A.PESOLIQUIDOTOTAL /1000 ) * C.VRUNITFRETE ) VRFRETE, SUM( A.PESOLIQUIDOTOTAL ) PESO FROM CRMITMMOVIMENTO A, CRMINDEX B, CRMITMINDEX C WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
    qSelItem.SQL.Add( ' AND A.CODCOLIGADA = B.CODCOLIGADA AND A.CODCOLIGADA = C.CODCOLIGADA AND A.IDPRD = C.IDPRD AND B.IDINDEX = C.IDINDEX ' );
    qSelItem.SQL.Add( ' AND B.CODCFO = ' + QuotedStr( qVisaoMovimentoCODCFO.AsString ) );
    qSelItem.SQL.Add( ' AND IDMOV = ' + IntToStr(qVisaoMovimentoIDMOV.Value) );
    qSelItem.Open;

    VRFRETE := qSelItem.FieldByName( 'VRFRETE' ).AsFloat;

    PESO := qSelItem.FieldByName( 'PESO' ).AsFloat;


    InsertMov('TMOV', 'CODCOLIGADA;IDMOV;CODFILIAL;CODLOC;CODCFO;CODCFONATUREZA;NUMEROMOV;SERIE;CODTMV;TIPO;STATUS;DATAEMISSAO;' +
                      'DATASAIDA;NORDEM;CODCPG;VALORBRUTO;VALORLIQUIDO;VALOROUTROS;CODMOEVALORLIQUIDO;DATAMOVIMENTO;' +
                      'FRETECIFOUFOB;CODTRA;CODCFOAUX;CODUSUARIO;DATAENTREGA;USUARIOCRIACAO;DATACRIACAO;VALORBRUTOINTERNO;' +
                      'CODCOLCFO;INTEGRAAPLICACAO;CODTDO',
                      VarArrayOf( [ fMain.Empresa, idmov, qVisaoMovimentoCODFILIAL.Value, '01', codcfo,
                                    codcfo, nummov, serie , codtmv , 'A', 'A',
                                    FormatDateTime('MM/DD/YYYY', now), FormatDateTime('MM/DD/YYYY', now),
                                    qVisaoMovimentoNORDEM.Value, qVisaoMovimentoCODCPG.Value,
                                    StringReplace(StringReplace(FloatToStr(VRFRETE), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    StringReplace(StringReplace(FloatToStr(VRFRETE), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    StringReplace(StringReplace(FloatToStr(VRFRETE), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    'R$', FormatDateTime('MM/DD/YYYY', trunc(now)), 0, CODTRA, 'CXXXXXXXXXX',
                                    fMain.Usuario, FormatDateTime('MM/DD/YYYY', trunc(qVisaoMovimentoDATAENTREGA.Value)),
                                    fMain.Usuario, FormatDateTime('MM/DD/YYYY HH:NN:SS', now),
                                    StringReplace(StringReplace(FloatToStr(VRFRETE), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]),
                                    codcolcfo, 'T', 'NF'] ));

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
                                       qSelItem.FieldByName('IDNAT').AsInteger, '000' ] )
                                       );

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE TITMMOV SET PRECOUNITARIO = ROUND ( PRECOUNITARIO, 2)'  );
    qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov));
    qUpdate.SQL.Add( ' AND NSEQITMMOV = ' + IntToStr(nseq));
    qUpdate.ExecSQL;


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

    qSelItem.Close;
    qSelItem.Free;

    qUpdate.Close;
    qUpdate.Free;

  end;


end;

procedure TfVisaoMovimentoCalc.SpeedButton6Click(Sender: TObject);
begin
  SqlBotao := ' STATUS = ''I'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimentoCalc.sbCancelClick(Sender: TObject);
var i: integer;
    cId: String;
begin
  if dbgGrid.SelectedRows.Count = 0 then
  begin
    Application.MessageBox( 'Aviso: Selecione pelo menos um pedido para o Cancelamento !','CRMi', MB_OK or MB_ICONEXCLAMATION );
    Exit;
  end;

  if dbgGrid.SelectedRows.Count > 0 then
  begin
    for i := 0 to dbgGrid.SelectedRows.Count - 1 do
    begin
      qVisaoMovimento.GotoBookmark(pointer(dbgGrid.SelectedRows.Items[i]));

      if cId <> '' then cId := cId + ' , ';
         cId := cId + inttostr( qVisaoMovimentoIDMOV.AsInteger ) ;
    end;
  end;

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
    try
      DM.QAux.ExecSQL;

      Application.MessageBox( 'Aviso: Cancelado com Sucesso!', 'CRMi', MB_OK or MB_ICONINFORMATION );
    except
      Application.MessageBox( 'Aviso: Erro no Cancelamento! Contate o Administrador', 'CRMi', MB_OK or MB_ICONWARNING );
    end;

  end;
  sbAtualizarClick( Sender );
end;

procedure TfVisaoMovimentoCalc.SpeedButton8Click(Sender: TObject);
begin
  SqlBotao := ' STATUS = ''C'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimentoCalc.SpeedButton7Click(Sender: TObject);
begin
  SqlBotao := ' STATUS = ''R'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimentoCalc.InformacoesForm;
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
procedure TfVisaoMovimentoCalc.sbReimprimirClick(Sender: TObject);
var idPesagem: integer;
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

procedure TfVisaoMovimentoCalc.sbCnsultaClick(Sender: TObject);
begin
  Application.CreateForm( TfrmTelas, frmTelas );
  frmTelas.View := 2;
  frmTelas.ShowModal;
end;

procedure TfVisaoMovimentoCalc.SpeedButton9Click(Sender: TObject);
begin
  SqlBotao := ' STATUS = ''O'' ';

  ePesquisaExit( sender );
end;

procedure TfVisaoMovimentoCalc.AdvGlowButton3Click(Sender: TObject);
var verdade: boolean;
begin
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
end;

end.                                                               
