unit uParametrosGerais;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, DBCtrls, Mask, ExtCtrls, Buttons, db, DBTables,
  DBCtrlsEh, DBLookupEh, Menus, ToolEdit, RxLookup, RxDBComb, RxRichEd,
  DBRichEd, FormatButtons, RXCtrls, DBGridEh, LbCipher, LbClass,
  JvExControls, JvComponent, JvDBLookup, JvExStdCtrls, JvDBCombobox,
  AdvToolBar, AdvGlowButton, GridsEh, JvExMask, JvToolEdit, JvDBControls;

type
  TfParametrosGerais = class(TForm)
    PageControl1: TPageControl;
    tsGerais: TTabSheet;
    cbEnterComoTab: TDBCheckBox;
    DBCheckBox1: TDBCheckBox;
    qRel: TQuery;
    dsRel: TDataSource;
    qRelITEM_ID: TAutoIncField;
    qRelITEM_NAME: TStringField;
    qTTmv: TQuery;
    dsTTmv: TDataSource;
    qTTmvCODTMV: TStringField;
    qTTmvNOME: TStringField;
    qSerie: TQuery;
    dsSerie: TDataSource;
    qSerieSERIE: TStringField;
    qCxa: TQuery;
    dsCxa: TDataSource;
    qCxaCODCOLIGADA: TSmallintField;
    qCxaCODCXA: TStringField;
    qCxaDESCRICAO: TStringField;
    qTdo: TQuery;
    dsTdo: TDataSource;
    qTdoCODTDO: TStringField;
    qTdoDESCRICAO: TStringField;
    dsFornecedor: TDataSource;
    qFornecedor: TQuery;
    qFornecedorCODCOLIGADA: TSmallintField;
    qFornecedorCODCFO: TStringField;
    qFornecedorNOME: TStringField;
    dsTTmvEntrada: TDataSource;
    qTTmvEntradaQuery: TQuery;
    qTTmvEntradaQueryCODTMV: TStringField;
    qTTmvEntradaQueryNOME: TStringField;
    dsProduto: TDataSource;
    qProduto: TQuery;
    qProdutoIDPRD: TIntegerField;
    qProdutoCODIGOPRD: TStringField;
    qProdutoNOMEFANTASIA: TStringField;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarSeparator1: TAdvToolBarSeparator;
    btOK: TAdvGlowButton;
    btSair: TAdvGlowButton;
    JvDBLookupCombo9: TJvDBLookupCombo;
    Label4: TLabel;
    JvDBLookupCombo12: TJvDBLookupCombo;
    Label5: TLabel;
    JvDBLookupCombo13: TJvDBLookupCombo;
    JvDBLookupCombo14: TJvDBLookupCombo;
    TabSheet1: TTabSheet;
    Label3: TLabel;
    lcbCodTmv: TJvDBLookupCombo;
    lcbDescTmv: TJvDBLookupCombo;
    Label7: TLabel;
    JvDBLookupCombo4: TJvDBLookupCombo;
    JvDBLookupCombo5: TJvDBLookupCombo;
    Label8: TLabel;
    JvDBLookupCombo7: TJvDBLookupCombo;
    JvDBLookupCombo8: TJvDBLookupCombo;
    Label9: TLabel;
    JvDBLookupCombo10: TJvDBLookupCombo;
    JvDBLookupCombo11: TJvDBLookupCombo;
    Label2: TLabel;
    JvDBLookupCombo1: TJvDBLookupCombo;
    JvDBLookupCombo2: TJvDBLookupCombo;
    Label1: TLabel;
    JvDBLookupCombo3: TJvDBLookupCombo;
    JvDBLookupCombo6: TJvDBLookupCombo;
    Label6: TLabel;
    JvDBLookupCombo15: TJvDBLookupCombo;
    JvDBLookupCombo16: TJvDBLookupCombo;
    Label10: TLabel;
    JvDBLookupCombo17: TJvDBLookupCombo;
    JvDBLookupCombo18: TJvDBLookupCombo;
    Panel1: TPanel;
    DBGridEh1: TDBGridEh;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    qSerieFilail: TQuery;
    dsSerieFilial: TDataSource;
    Label11: TLabel;
    JvDBLookupCombo19: TJvDBLookupCombo;
    JvDBLookupCombo20: TJvDBLookupCombo;
    qTcpg: TQuery;
    dsTcPg: TDataSource;
    qTcpgCODCPG: TStringField;
    qTcpgNOME: TStringField;
    qSerieFilailCODFILIAL: TSmallintField;
    qSerieFilailNOME: TStringField;
    qSerieFilailSERIE: TStringField;
    dbSerie: TEdit;
    Label12: TLabel;
    dbHost: TDBEdit;
    Label13: TLabel;
    Label14: TLabel;
    dbUsuarioFTP: TDBEdit;
    dbSenhaFTP: TDBEdit;
    Label15: TLabel;
    Label16: TLabel;
    dbPortaFTP: TDBEdit;
    edSenhaFTP: TEdit;
    Senha: TLbBlowfish;
    dbCbSincronizaInt: TDBCheckBox;
    dbCbSincronizaExt: TDBCheckBox;
    Label17: TLabel;
    dbIntervalo: TDBEdit;
    Label18: TLabel;
    DBEdit1: TDBEdit;
    Label19: TLabel;
    Label20: TLabel;
    JvDBLookupCombo21: TJvDBLookupCombo;
    JvDBLookupCombo22: TJvDBLookupCombo;
    qFilial: TQuery;
    qFilialCODFILIAL: TSmallintField;
    qFilialNOME: TStringField;
    dsFilial: TDataSource;
    DBCheckBox2: TDBCheckBox;
    dtDataInicioIntegracao: TJvDBDateEdit;
    Label21: TLabel;
    Label22: TLabel;
    dbCodigoCFO: TDBEdit;
    DBCheckBox3: TDBCheckBox;
    Label25: TLabel;
    DBEdit2: TDBEdit;
    DBCheckBox4: TDBCheckBox;
    TabSheet2: TTabSheet;
    Label23: TLabel;
    Label24: TLabel;
    dbcAlias: TDBComboBox;
    lcbTDO: TJvDBLookupCombo;
    lcbTDO2: TJvDBLookupCombo;
    Label26: TLabel;
    JvDBLookupCombo23: TJvDBLookupCombo;
    JvDBLookupCombo24: TJvDBLookupCombo;
    Label27: TLabel;
    JvDBLookupCombo25: TJvDBLookupCombo;
    JvDBLookupCombo26: TJvDBLookupCombo;
    Label28: TLabel;
    JvDBLookupCombo27: TJvDBLookupCombo;
    JvDBLookupCombo28: TJvDBLookupCombo;
    Label29: TLabel;
    JvDBLookupCombo29: TJvDBLookupCombo;
    JvDBLookupCombo30: TJvDBLookupCombo;
    dsFTB1: TDataSource;
    qFTB1: TQuery;
    qFTB1CODTB1FLX: TStringField;
    qFTB1DESCRICAO: TStringField;
    Label30: TLabel;
    dsFCXA: TDataSource;
    qFCXA: TQuery;
    qFCXACODCXA: TStringField;
    qFCXADESCRICAO: TStringField;
    JvDBLookupCombo33: TJvDBLookupCombo;
    JvDBLookupCombo34: TJvDBLookupCombo;
    Label31: TLabel;
    JvDBLookupCombo31: TJvDBLookupCombo;
    JvDBLookupCombo32: TJvDBLookupCombo;
    TabSheet3: TTabSheet;
    GroupBox1: TGroupBox;
    Label32: TLabel;
    Label33: TLabel;
    JvDBLookupCombo35: TJvDBLookupCombo;
    JvDBLookupCombo36: TJvDBLookupCombo;
    JvDBLookupCombo37: TJvDBLookupCombo;
    JvDBLookupCombo38: TJvDBLookupCombo;
    GroupBox2: TGroupBox;
    Label34: TLabel;
    Label35: TLabel;
    JvDBLookupCombo39: TJvDBLookupCombo;
    JvDBLookupCombo40: TJvDBLookupCombo;
    JvDBLookupCombo41: TJvDBLookupCombo;
    JvDBLookupCombo42: TJvDBLookupCombo;
    dsEvento: TDataSource;
    qEvento: TQuery;
    qEventoCODEVENTO: TSmallintField;
    qEventoNOME: TStringField;
    Label36: TLabel;
    JvDBLookupCombo43: TJvDBLookupCombo;
    dsUsuario: TDataSource;
    qUsuario: TQuery;
    qUsuarioCODUSUARIO: TStringField;
    qUsuarioNOME: TStringField;
    DBCheckBox5: TDBCheckBox;
    Label37: TLabel;
    Label38: TLabel;
    JvDBLookupCombo44: TJvDBLookupCombo;
    JvDBLookupCombo45: TJvDBLookupCombo;
    JvDBLookupCombo46: TJvDBLookupCombo;
    JvDBLookupCombo47: TJvDBLookupCombo;
    qTipoNF: TQuery;
    dsTipoNF: TDataSource;
    qTipoNFCODCOLIGADA: TSmallintField;
    qTipoNFIDTIPONF: TIntegerField;
    qTipoNFDESCRICAO: TStringField;
    DBCheckBox6: TDBCheckBox;
    TabSheet4: TTabSheet;
    GroupBox3: TGroupBox;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    edtHost: TDBEdit;
    edtUsuario: TDBEdit;
    edtSenha: TDBEdit;
    edtPorta: TDBEdit;
    chkAutenticar: TDBCheckBox;
    GroupBox4: TGroupBox;
    Label43: TLabel;
    edtDe: TDBEdit;
    GroupBox5: TGroupBox;
    Label44: TLabel;
    DBEdit3: TDBEdit;
    Button1: TButton;
    GroupBox6: TGroupBox;
    Label46: TLabel;
    DBEdit5: TDBEdit;
    Label45: TLabel;
    DBEdit4: TDBEdit;
    Label47: TLabel;
    DBEdit6: TDBEdit;
    procedure btSairClick(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cbEnterComoTabMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cbEnterComoTabClick(Sender: TObject);
    procedure lcbCodTmvOrdemturnoMouseMove(Sender: TObject;
      Shift: TShiftState; X, Y: Integer);
    procedure lcbCodCxaImpEnter(Sender: TObject);
    procedure lcbDescCxaImpEnter(Sender: TObject);
    procedure lcbCodTdoPrevEnter(Sender: TObject);
    procedure lcbDescTdoPrevEnter(Sender: TObject);
    procedure lcbCodCfoDefTrb1Enter(Sender: TObject);
    procedure lcbDescCfoDefTrb1Enter(Sender: TObject);
    procedure lcbCodTmvImportacaoEnter(Sender: TObject);
    procedure lcbDescTmvImportacaoEnter(Sender: TObject);
    procedure lcbCodPrdFreteEnter(Sender: TObject);
    procedure lcbDescPrdFreteEnter(Sender: TObject);
    procedure JvDBLookupCombo19Enter(Sender: TObject);
    procedure JvDBLookupCombo20Enter(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure qSerieFilailAfterScroll(DataSet: TDataSet);
    procedure qSerieFilailAfterOpen(DataSet: TDataSet);
    procedure qSerieFilailAfterPost(DataSet: TDataSet);
    procedure qSerieFilailAfterEdit(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure CarregaAlias;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fParametrosGerais: TfParametrosGerais;

implementation

uses uDM, Math, uFuncCustom, uMain, udmEmail;

{$R *.dfm}

procedure TfParametrosGerais.btSairClick(Sender: TObject);
var SenhaStr: String;
begin

  if DM.qParametro.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('[00122] - Aviso: Salvar as Alterações dos Parâmetros?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      if (dbCbSincronizaInt.Checked) and (dbCbSincronizaExt.Checked) then
      begin
        Application.MessageBox('Sincronização externa e interna não' + #13 +
                               'podem ser habilitadas simultaneamente!', 'CRMi', MB_ICONWARNING);
        Abort;
      end;

       Senha.GenerateKey( 'crm sistemas' );

       SenhaStr := Senha.EncryptString( edSenhaFTP.Text );

       DM.qParametroPASSWORDFTP.AsString := SenhaStr;

       DM.qParametroCODCOLIGADA.Value := fMain.Empresa;

       if dtDataInicioIntegracao.Date = 0 then
         DM.qParametroDATAINICIALINTEGRACAO.Clear;

       DM.qParametro.Post;

       fMain.ConfiguraTimerSeguranca;

       fParametrosGerais.Close;
    end
    else
    begin
       DM.qParametro.Cancel;
       fParametrosGerais.Close;
    end;
  end
  else
     fParametrosGerais.Close;
end;

procedure TfParametrosGerais.btOKClick(Sender: TObject);
begin
  btSairClick( Sender );
end;

procedure TfParametrosGerais.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fParametrosGerais );
  fParametrosGerais := nil;
  Action := caFree;

  DM.VerificaIntegracaoDelphi;
end;

procedure TfParametrosGerais.FormShow(Sender: TObject);
begin
  DM.qParametro.Close;
  DM.qParametro.Params[0].Value := fMain.Empresa;
  DM.qParametro.Open;

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  qRel.Close;
  qRel.Open;

  qTTmv.Close;
  qTTmv.Params[0].Value := fMain.Empresa;
  qTTmv.Open;

  qTipoNF.Close;
  qTipoNF.Params[0].Value := fMain.Empresa;
  qTipoNF.Open;

  qTdo.Close;
  qTdo.Params[0].Value := fMain.Empresa;

  if DM.CRMGerencial.Connected then
    qTdo.Open;

  qEvento.Close;
  qEvento.Params[0].Value := fMain.Empresa;

  if DM.CRMGerencial.Connected then
    qEvento.Open;

  qFTB1.Close;
  qFTB1.Params[0].Value := fMain.Empresa;
  qFTB1.Open;

  qFornecedor.Close;
  qFornecedor.Params[0].Value := fMain.Empresa;
  qFornecedor.Open;

  qTcpg.Close;
  qTcpg.Params[0].Value := fMain.Empresa;
  qTcpg.Open;

  qSerieFilail.Close;
  qSerieFilail.Params[0].Value := fMain.Empresa;
  qSerieFilail.Open;

  qProduto.Close;
  qProduto.Params[0].Value := fMain.Empresa;
  qProduto.Open;

  qSerie.Close;
  qSerie.Params[0].Value := fMain.Empresa;
  qSerie.Open;

  qTTmvEntradaQuery.Close;
  qTTmvEntradaQuery.Params[0].Value := fMain.Empresa;
  qTTmvEntradaQuery.Open;

  qCxa.Close;
  qCxa.Params[0].Value := fMain.Empresa;
  qCxa.Open;

  PageControl1.ActivePage := tsGerais;

  Ajustatela( fParametrosGerais );
end;

procedure TfParametrosGerais.cbEnterComoTabMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm( fParametrosGerais, DM.qParametro, TCheckBox(Sender).Name, TCheckBox(Sender).Hint );
end;

procedure TfParametrosGerais.FormKeyPress(Sender: TObject; var Key: Char);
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
  begin
    if DM.qParametro.State in [dsedit, dsInsert] then
    begin
       if (Application.MessageBox('[00123] - Aviso: Cancelar as Alterções nos Parâmentros gerais?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
       begin
          DM.qParametro.Cancel;
          Self.Close;
       end;
    end
    else
      Self.Close;
  end;
end;

procedure TfParametrosGerais.cbEnterComoTabClick(Sender: TObject);
begin
  fMain.MudaFonteGrifa( DM.qParametro, Self );
end;

procedure TfParametrosGerais.lcbCodTmvOrdemturnoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm( fParametrosGerais, DM.qParametro, TJvDBLookupCombo(Sender).Name, TJvDBLookupCombo(Sender).Hint );
end;

procedure TfParametrosGerais.lcbCodCxaImpEnter(Sender: TObject);
begin
  qCxa.Close;
  qCxa.Params[0].Value := fMain.Empresa;
  qCxa.SQL[10] := 'ORDER BY CODCXA';
  qCxa.Open;
end;

procedure TfParametrosGerais.lcbDescCxaImpEnter(Sender: TObject);
begin
  qCxa.Close;
  qCxa.Params[0].Value := fMain.Empresa;
  qCxa.SQL[10] := 'ORDER BY DESCRICAO';
  qCxa.Open;
end;

procedure TfParametrosGerais.lcbCodTdoPrevEnter(Sender: TObject);
begin
  qTdo.Close;
  qTdo.Params[0].Value := fMain.Empresa;
  qTdo.SQL[10] := 'ORDER BY CODTDO';
  qTdo.Open;
end;

procedure TfParametrosGerais.lcbDescTdoPrevEnter(Sender: TObject);
begin
  qTdo.Close;
  qTdo.Params[0].Value := fMain.Empresa;
  qTdo.SQL[10] := 'ORDER BY DESCRICAO';
  qTdo.Open;
end;

procedure TfParametrosGerais.lcbCodCfoDefTrb1Enter(Sender: TObject);
begin
  qFornecedor.Close;
  qFornecedor.Params[0].Value := fMain.Empresa;
  qFornecedor.SQL[10] := 'ORDER BY CODCFO';
  qFornecedor.Open;
end;

procedure TfParametrosGerais.lcbDescCfoDefTrb1Enter(Sender: TObject);
begin
  qFornecedor.Close;
  qFornecedor.Params[0].Value := fMain.Empresa;
  qFornecedor.SQL[10] := 'ORDER BY NOME';
  qFornecedor.Open;
end;
                
procedure TfParametrosGerais.lcbCodTmvImportacaoEnter(Sender: TObject);
begin
  qTTmvEntradaQuery.Close;
  qTTmvEntradaQuery.Params[0].Value := fMain.Empresa;
  qTTmvEntradaQuery.SQL[10] := ' ORDER BY CODTMV';
  qTTmvEntradaQuery.Open;
end;

procedure TfParametrosGerais.lcbDescTmvImportacaoEnter(Sender: TObject);
begin
  qTTmvEntradaQuery.Close;
  qTTmvEntradaQuery.Params[0].Value := fMain.Empresa;
  qTTmvEntradaQuery.SQL[10] := ' ORDER BY NOME';
  qTTmvEntradaQuery.Open;
end;

procedure TfParametrosGerais.lcbCodPrdFreteEnter(Sender: TObject);
begin
  qProduto.Close;
  qProduto.Params[0].Value := fMain.Empresa;
  qProduto.SQL[10] := ' ORDER BY CODIGOPRD';
  qProduto.Open;
end;

procedure TfParametrosGerais.lcbDescPrdFreteEnter(Sender: TObject);
begin
  qProduto.Close;
  qProduto.Params[0].Value := fMain.Empresa;
  qProduto.SQL[10] := ' ORDER BY NOMEFANTASIA';
  qProduto.Open;
end;

procedure TfParametrosGerais.JvDBLookupCombo19Enter(Sender: TObject);
begin
  qTcpg.Close;
  qTcpg.Params[0].Value := fMain.Empresa;
  qTcpg.SQL[10] := 'ORDER BY CODCPG ';
  qTcpg.Open;
end;

procedure TfParametrosGerais.JvDBLookupCombo20Enter(Sender: TObject);
begin
  qTcpg.Close;
  qTcpg.Params[0].Value := fMain.Empresa;
  qTcpg.SQL[10] := 'ORDER BY NOME ';
  qTcpg.Open;
end;

procedure TfParametrosGerais.BitBtn1Click(Sender: TObject);
var campo: String;
begin

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT * FROM CRMSERIECALCFILIAL ' );
  DM.QAux.SQL.Add( ' WHERE CODFILIAL = ' + IntToStr( qSerieFilailCODFILIAL.AsInteger ) );
  DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.Open;

  IF DM.QAux.IsEmpty THEN
  BEGIN
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' SELECT ISNULL( MAX( IDSERIE ),0 ) +1 ULTIMO FROM CRMSERIECALCFILIAL ' );
    DM.QAux.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.Open;

    InsertMov( 'CRMSERIECALCFILIAL', 'CODCOLIGADA;CODFILIAL;IDSERIE;SERIE' , VarArrayOf( [ fMain.Empresa, qSerieFilailCODFILIAL.AsInteger, DM.QAux.FieldByName('ULTIMO').AsInteger, dbSerie.Text ] ) );

  END
  ELSE
  BEGIN

    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' UPDATE CRMSERIECALCFILIAL SET SERIE = ' + QuotedStr( dbSerie.Text ) );
    DM.QAux.SQL.Add( ' WHERE CODFILIAL = ' + IntToStr( qSerieFilailCODFILIAL.AsInteger ) );
    DM.QAux.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    TRY
      BEGIN
        DM.QAux.ExecSQL;
        ShowMessage( ' Aviso: Alterado com sucesso ! ' );
      END;
    EXCEPT
      begin
        ShowMessage( ' Aviso: Erro na Alteração ! ' );
      end;

    END;
  END;

  campo := IntToStr( qSerieFilailCODFILIAL.AsInteger );

  qSerieFilail.Close;
  qSerieFilail.Params[0].Value := fMain.Empresa;
  qSerieFilail.Open;

  qSerieFilail.Locate( 'CODFILIAL', campo, [ loCaseInsensitive, loPartialKey ] );

end;

procedure TfParametrosGerais.qSerieFilailAfterScroll(DataSet: TDataSet);
begin
  dbSerie.Text := qSerieFilailSERIE.AsString;
end;

procedure TfParametrosGerais.qSerieFilailAfterOpen(DataSet: TDataSet);
begin
  dbSerie.Text := qSerieFilailSERIE.AsString;
end;

procedure TfParametrosGerais.qSerieFilailAfterPost(DataSet: TDataSet);
begin
  dbSerie.Text := qSerieFilailSERIE.AsString;
end;

procedure TfParametrosGerais.qSerieFilailAfterEdit(DataSet: TDataSet);
begin
  dbSerie.Text := qSerieFilailSERIE.AsString;
end;

procedure TfParametrosGerais.FormCreate(Sender: TObject);
begin
  CarregaAlias;

  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;

    qFCXA.Close;
    qFCXA.Params[0].AsInteger := fMain.Empresa;

    if Trim(DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString) <> '' then
      qFCXA.Open;
  end;

  qUsuario.Close;
  qUsuario.Open;

  qFilial.Close;
  qFilial.Params[0].Value := fMain.Empresa;
  qFilial.Open;
end;

procedure TfParametrosGerais.CarregaAlias;
var StrList : TStringList;
    Menu    : TMenuItem;
    I,j : Integer;

begin
  StrList := TStringList.Create;

  dbcAlias.Items.Clear;
  try
    Session.GetAliasNames(StrList);
    { fill a list box with alias names for the user to select from }
    StrList.Sort;
    j := 0;
    for I := 0 to StrList.Count - 1 do
    begin
      If LowerCase(copy (StrList[I],1,7)) = 'corpore' then
        dbcAlias.items.add(StrList[I]);
    end;

    finally
    StrList.Free;
  end;
end;

procedure TfParametrosGerais.Button1Click(Sender: TObject);
begin
  with dmEmail do
  begin
    ConectaSMTP;

    if SMTP.Connected then
    begin
      MandaEmailTeste;
      DesconectaSMTP;
    end;
  end;
end;

end.
