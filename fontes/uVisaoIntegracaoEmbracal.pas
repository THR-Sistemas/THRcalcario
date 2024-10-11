unit uVisaoIntegracaoEmbracal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, ExtCtrls, AdvToolBar,
  AdvGlowButton, StdCtrls, Mask, JvExMask, JvToolEdit, DB, DBClient,
  DBTables, ComCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel;

type
  TfVisaoIntegracaoEmbracal = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer1: TAdvToolBarContainer;
    Label3: TLabel;
    Label4: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    btPesquisar: TAdvGlowButton;
    Panel1: TPanel;
    lbTotalNotas: TLabel;
    dbgIntegracao: TJvDBGrid;
    btIntegrar: TAdvGlowButton;
    cdsNotas: TClientDataSet;
    dsNotas: TDataSource;
    qAux: TQuery;
    qAuxFuncoes: TQuery;
    pnlIntegracao: TJvCaptionPanel;
    Label1: TLabel;
    lbStatusIntegracao: TLabel;
    pbProgresso: TProgressBar;
    Panel2: TPanel;
    lbStatusAtualIntegracao: TLabel;
    procedure btPesquisarClick(Sender: TObject);
    procedure btIntegrarClick(Sender: TObject);
    function RetornaIDMOVCRMMOVIMENTO(IdMovTMOV: Integer; Coligada: Integer): Integer;
    function NotaIntegradaSGA(IdMovCRMMOVIMENTO: Integer; Coligada: Integer): Boolean;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure cdsNotasAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoIntegracaoEmbracal: TfVisaoIntegracaoEmbracal;

implementation

uses uDM, uMain, uFuncCustom, udmEmbracal;

{$R *.dfm}

procedure TfVisaoIntegracaoEmbracal.btPesquisarClick(Sender: TObject);
var CRMMOVIMENTO_IDMOV : Integer;
begin
  DM.qParametro.Close;
  DM.qParametro.Params[0].Value := fMain.Empresa;
  DM.qParametro.Open;

  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT T.CODCOLIGADA, ' +
               '        T.NUMEROMOV, ' +
               '        T.DATACRIACAO, ' +
               '        T.CODTMV, ' + 
               '        T.IDMOV, ' +  
               '        SUM(TT.QUANTIDADE)QTDE , ' + 
               '        SUM(TT.QUANTIDADE*PRECOUNITARIO)VLRTOT , ' +
               '        (SELECT SUM(TTRBMOV.VALOR) ' + 
               '           FROM TTRBMOV ' +
               '          WHERE TTRBMOV.CODCOLIGADA = T.CODCOLIGADA ' + 
               '            AND TTRBMOV.IDMOV = T.IDMOV ' + 
               '            AND TTRBMOV.CODTRB = ''ICMS'') ICMS , ' +
               '        F.NOME ' +
               ' FROM TMOV T, TITMMOV TT, TPRD P, FCFO F, TNFEESTADUAL TN, CRMRELAC C ' +
               ' WHERE T.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
               '   AND T.CODCOLIGADA = TT.CODCOLIGADA ' +
               '   AND T.IDMOV = TT.IDMOV ' + 
               '   AND TT.CODCOLIGADA = P.CODCOLIGADA ' + 
               '   AND TT.IDPRD = P.IDPRD ' + 
               '   AND T.CODCOLCFO = F.CODCOLIGADA ' + 
               '   AND T.CODCFO = F.CODCFO ' +
               '   AND T.CODCOLIGADA = C.CODCOLDESTINO ' +
               '   AND T.IDMOV = C.IDMOVDESTINO ' +
               '   AND T.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'', ''2.2.22'') ' + { ALTERAÇÃO NOVA ROTINA COOPERCITRUS }
//               '   AND T.CODTMV IN (''2.2.10'', ''2.2.20'', ''2.2.21'') ' +
               '   AND P.CODIGOPRD = ''01.00001'' ' +
               '   AND T.CODFILIAL = ' + IntToStr(DM.qParametroCODFILIALINTEGRACAO.AsInteger) +
               '   AND T.CODCOLIGADA = TN.CODCOLIGADA ' +
               '   AND T.IDMOV = TN.IDMOV ' +
               '   AND T.DATAEMISSAO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)) +
               '   AND TN.STATUS IN (''A'', ''C'') ' +
               '   AND C.IDMOVORIGEM NOT IN (SELECT TMOVIDMOV FROM CRMRELMOVIMENTODELPHI WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND NOTAFISCAL <> 1)' +
               ' GROUP BY T.CODCOLIGADA,  T.NUMEROMOV, T.DATACRIACAO   , T.CODTMV, T.CODCOLIGADA, T.IDMOV  , F.NOME ' +
               ' ORDER BY T.DATACRIACAO DESC ');
  qAux.Open;

  cdsNotas.EmptyDataSet;

  while not qAux.Eof do
  begin
    CRMMOVIMENTO_IDMOV := RetornaIDMOVCRMMOVIMENTO(qAux.FieldByName('IDMOV').AsInteger, qAux.FieldByName('CODCOLIGADA').AsInteger);

    if not NotaIntegradaSGA(qAux.FieldByName('IDMOV').AsInteger, qAux.FieldByName('CODCOLIGADA').AsInteger) then
    begin
      cdsNotas.Append;
      cdsNotas.FieldByName('CODCOLIGADA').AsInteger := qAux.FieldByName('CODCOLIGADA').AsInteger;
      cdsNotas.FieldByName('NUMEROMOV').AsString := qAux.FieldByName('NUMEROMOV').AsString;
      cdsNotas.FieldByName('DATACRIACAO').AsDateTime := qAux.FieldByName('DATACRIACAO').AsDateTime;
      cdsNotas.FieldByName('CODTMV').AsString := qAux.FieldByName('CODTMV').AsString;
      cdsNotas.FieldByName('IDMOV_TMOV').AsInteger := qAux.FieldByName('IDMOV').AsInteger;
      cdsNotas.FieldByName('NOME').AsString := qAux.FieldByName('NOME').AsString;
      cdsNotas.FieldByName('VALOR').AsFloat := qAux.FieldByName('VLRTOT').AsFloat;
      cdsNotas.FieldByName('IDMOV_CRMMOVIMENTO').AsInteger := CRMMOVIMENTO_IDMOV;
      cdsNotas.Post;
    end;

    qAux.Next;
  end;

  if not cdsNotas.IsEmpty then
    cdsNotas.First;

  lbTotalNotas.Caption := IntToStr(cdsNotas.RecordCount) +  ' Nota(s) listada(s)';
end;

procedure TfVisaoIntegracaoEmbracal.btIntegrarClick(Sender: TObject);
var i : Integer;
begin
  if cdsNotas.IsEmpty then
    Exit;

  if Application.MessageBox('Confirma a integração da(s) Nota(s) listada(s)?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    fMain.TimerIntegracaoSGA.Enabled := False;

    i := 1;
    pbProgresso.Max := cdsNotas.RecordCount;
    pbProgresso.Position := 0;
    lbStatusIntegracao.Caption := IntToStr(i) +  ' de ' + IntToStr(cdsNotas.RecordCount);

    pnlIntegracao.Top := Round(fVisaoIntegracaoEmbracal.Height / 2) - Round(pnlIntegracao.Height / 2) - 20;
    pnlIntegracao.Left := Round(fVisaoIntegracaoEmbracal.Width / 2) - Round(pnlIntegracao.Width / 2);
    pnlIntegracao.Visible := True;

    Application.ProcessMessages;

    cdsNotas.DisableControls;
    cdsNotas.First;

    while not cdsNotas.Eof do
    begin
      lbStatusIntegracao.Caption := IntToStr(i) +  ' de ' + IntToStr(cdsNotas.RecordCount);

      verificaNotaFiscalSGA(cdsNotas.FieldByName('IDMOV_CRMMOVIMENTO').AsInteger, cdsNotas.FieldByName('IDMOV_TMOV').AsInteger, False);
      cdsNotas.Next;

      pbProgresso.Position := i;
      Inc(i);
      Application.ProcessMessages;
    end;

    cdsNotas.EnableControls;
    btPesquisarClick(Nil);

    pnlIntegracao.Visible := False;

    fMain.TimerIntegracaoSGA.Enabled := True;

    Application.MessageBox('Processo finalizado!', 'CRMi', MB_ICONINFORMATION);
  end;
end;

function TfVisaoIntegracaoEmbracal.RetornaIDMOVCRMMOVIMENTO(IdMovTMOV,
  Coligada: Integer): Integer;
begin
  qAuxFuncoes.Close;
  qAuxFuncoes.SQL.Clear;
  qAuxFuncoes.SQL.Add(' SELECT IDMOVORIGEM FROM CRMRELAC WHERE CODCOLDESTINO = ' +  IntToStr(Coligada) + ' AND IDMOVDESTINO = ' + IntToStr(IdMovTMOV));
  qAuxFuncoes.Open;

  Result := qAuxFuncoes.FieldByName('IDMOVORIGEM').AsInteger;
end;

function TfVisaoIntegracaoEmbracal.NotaIntegradaSGA(IdMovCRMMOVIMENTO,
  Coligada: Integer): Boolean;
begin
  qAuxFuncoes.Close;
  qAuxFuncoes.SQL.Clear;
  qAuxFuncoes.SQL.Add(' SELECT * FROM CRMRELMOVIMENTODELPHI WHERE NOTAFISCAL = 1 AND CODCOLIGADA = ' +  IntToStr(Coligada) + ' AND TMOVIDMOV = ' + IntToStr(IdMovCRMMOVIMENTO));
  qAuxFuncoes.Open;

  Result := not qAuxFuncoes.IsEmpty;
end;

procedure TfVisaoIntegracaoEmbracal.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu(fVisaoIntegracaoEmbracal);
  fVisaoIntegracaoEmbracal := Nil;
  Action := caFree;
end;

procedure TfVisaoIntegracaoEmbracal.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #27 then
    Close;
end;

procedure TfVisaoIntegracaoEmbracal.FormShow(Sender: TObject);
begin
  Ajustatela ( fVisaoIntegracaoEmbracal );

  dtInicio.Date := Now;
  dtFim.Date := Now;
end;

procedure TfVisaoIntegracaoEmbracal.cdsNotasAfterOpen(DataSet: TDataSet);
begin
  (DataSet.FieldByName('VALOR') as TNumericField).DisplayFormat := '###,###,##0.00';
end;

end.
