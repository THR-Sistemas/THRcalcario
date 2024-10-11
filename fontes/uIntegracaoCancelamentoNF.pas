unit uIntegracaoCancelamentoNF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Grids, DBGrids, JvExDBGrids, JvDBGrid, AdvGlowButton,
  StdCtrls, Mask, JvExMask, JvToolEdit, AdvToolBar, DB, JvExControls,
  JvDBLookup, DBTables;

type
  TfVisaoIntegracaoCancelamentoNF = class(TForm)
    Panel1: TPanel;
    lbTotalNota: TLabel;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer2: TAdvToolBarContainer;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    btPesquisar: TAdvGlowButton;
    AdvToolBarContainer3: TAdvToolBarContainer;
    btIntegrar: TAdvGlowButton;
    Panel2: TPanel;
    dbgNotas: TJvDBGrid;
    Panel3: TPanel;
    Shape2: TShape;
    Label9: TLabel;
    Label1: TLabel;
    edSerie: TEdit;
    Label2: TLabel;
    qFilial: TQuery;
    dsFilial: TDataSource;
    lcbFilial: TJvDBLookupCombo;
    qFilialCODFILIAL: TSmallintField;
    qFilialNOME: TStringField;
    lcbTMV: TJvDBLookupCombo;
    lcbTMV2: TJvDBLookupCombo;
    qTTmv: TQuery;
    qTTmvCODTMV: TStringField;
    qTTmvNOME: TStringField;
    dsTTmv: TDataSource;
    dsNotas: TDataSource;
    qNotas: TQuery;
    qNotasNUMEROMOV: TStringField;
    qNotasDATAEMISSAO: TDateTimeField;
    qNotasVALORBRUTO: TFloatField;
    qNotasCODCFO: TStringField;
    qNotasNOMEFANTASIA: TStringField;
    qNotasCODTMV: TStringField;
    qAux: TQuery;
    qNotasIDMOV: TIntegerField;
    qNotasCODCOLIGADA: TSmallintField;
    qNotasCODFILIAL: TSmallintField;
    qAuxIB: TQuery;
    qNotasQUANTIDADE: TFloatField;
    qNotasIDMOVNUCLEUS: TIntegerField;
    qNotasSERIE: TStringField;
    qNotasSTATUS: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btPesquisarClick(Sender: TObject);
    procedure lcbTMVChange(Sender: TObject);
    procedure lcbTMV2Change(Sender: TObject);
    procedure VerificaCampos;
    procedure qNotasAfterOpen(DataSet: TDataSet);
    procedure btIntegrarClick(Sender: TObject);
    function PegaNumeroProcesso(IdMov : Integer): String;
    function PegaNumeroPedidoDelphi(NumeroFormulario: String): String;
    procedure CancelaNotaDelphi(NumeroPedido: String; NumeroNota: String);
    procedure AtualizaQuantidadeCRM(IdMov: Integer);
    procedure InsereNotaCancelada(IdMov: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlPadrao : String;
  end;

var
  fVisaoIntegracaoCancelamentoNF: TfVisaoIntegracaoCancelamentoNF;

implementation

uses uMain, uFuncCustom, udmEmbracal;

{$R *.dfm}

procedure TfVisaoIntegracaoCancelamentoNF.FormCreate(Sender: TObject);
begin
  sqlPadrao := ' SELECT A.IDMOV, ' +
               '        A.STATUS, ' +
               '        C.IDMOV IDMOVNUCLEUS, ' +
               '        A.SERIE, ' +
               '        A.CODCOLIGADA, ' +
               '        A.CODFILIAL, ' +
               '        A.NUMEROMOV, ' +
               '        A.DATAEMISSAO, ' +
               '        A.VALORBRUTO, ' +
               '        A.CODCFO, ' +
               '        B.NOMEFANTASIA, ' +
               '        A.CODTMV, ' +
               '        E.QUANTIDADE ' +
               '   FROM TMOV A, FCFO B, CRMMOVIMENTO C, CRMRELAC D, TITMMOV E ' +
               '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.CODCFO = B.CODCFO ' +
               '    AND A.IDMOV = D.IDMOVDESTINO ' +
               '    AND A.CODCOLIGADA = D.CODCOLDESTINO ' +
               '    AND C.IDMOV = D.IDMOVORIGEM ' +
               '    AND C.CODCOLIGADA = D.CODCOLORIGEM ' +
               '    AND A.IDMOV = E.IDMOV ' +
               '    AND A.CODCOLIGADA = E.CODCOLIGADA ';

  qFilial.Close;
  qFilial.ParamByName('P_COLIGADA').Value := fmain.Empresa;
  qFilial.Open;

  qTTmv.Close;
  qTTmv.ParamByName('P_CODCOLIGADA').Value := fmain.Empresa;
  qTTmv.Open;
end;

procedure TfVisaoIntegracaoCancelamentoNF.FormShow(Sender: TObject);
begin
  Ajustatela ( fVisaoIntegracaoCancelamentoNF );

  dtInicio.Date := Now;
  dtFim.Date := Now;

  dtInicio.SetFocus;
end;

procedure TfVisaoIntegracaoCancelamentoNF.btPesquisarClick(
  Sender: TObject);
begin
  VerificaCampos;

  qNotas.Close;
  qNotas.SQL.Clear;
  qNotas.SQL.Add(sqlPadrao);
  qNotas.SQL.Add('    AND A.STATUS = ''C'' ' +
                 '    AND A.IDMOV NOT IN (SELECT NUMERONOTA FROM CRMNOTACANCELADA WHERE CODCOLIGADA = :CODCOLIGADA)');

  if (dtInicio.Date <> 0) and (dtFim.Date <> 0) then
    qNotas.SQL.Add(' AND A.DATAEMISSAO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)))
  else if (dtInicio.Date <> 0) and (dtFim.Date = 0) then
    qNotas.SQL.Add(' AND A.DATAEMISSAO >= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)))
  else if (dtInicio.Date = 0) and (dtFim.Date <> 0) then
    qNotas.SQL.Add(' AND A.DATAEMISSAO <= ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

  qNotas.SQL.Add(' AND A.CODFILIAL = ' + lcbFilial.KeyValue);

  if lcbTMV.Text <> '' then
    qNotas.SQL.Add(' AND A.CODTMV = ' + QuotedStr(lcbTMV.KeyValue));

  if Trim(edSerie.Text) <> '' then
    qNotas.SQL.Add(' AND A.SERIE = ' + QuotedStr(edSerie.Text));

  qNotas.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qNotas.Open;
end;

procedure TfVisaoIntegracaoCancelamentoNF.lcbTMVChange(Sender: TObject);
begin
  lcbTMV2.KeyValue := lcbTMV.KeyValue;
end;

procedure TfVisaoIntegracaoCancelamentoNF.lcbTMV2Change(Sender: TObject);
begin
  lcbTMV.KeyValue := lcbTMV2.KeyValue;
end;

procedure TfVisaoIntegracaoCancelamentoNF.VerificaCampos;
begin
  if lcbFilial.Text = '' then
  begin
    Application.MessageBox('Favor informar a Filial!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;
end;

procedure TfVisaoIntegracaoCancelamentoNF.qNotasAfterOpen(
  DataSet: TDataSet);
begin
  lbTotalNota.Caption := IntToStr(qNotas.RecordCount) + ' Nota(s) listada(s)';
end;

procedure TfVisaoIntegracaoCancelamentoNF.btIntegrarClick(Sender: TObject);
var i : Integer;
    NumeroProcesso, NumeroPedidoDelphi : String;

  function ExisteNota(NFNUMM: String; NFSNF: String {Série}): Boolean;
  var qryConsultaIb : TQuery;
  begin
    qryConsultaIb := TQuery.Create(nil);
    qryConsultaIb.DatabaseName := dmEmbracal.dbIB.DatabaseName;

    qryConsultaIb.Close;
    qryConsultaIb.SQL.Clear;
    qryConsultaIb.SQL.Add(' SELECT * ' +
                          '   FROM NOTAFISCAL A, ' +
                          '        SERIEDOCSAIDA B ' +
                          '  WHERE A.NFSNF = B.SDSCOD ' +
                          '    AND A.NFNUM = ' + QuotedStr(NFNUMM) +
                          '    AND B.SDSSERIE = ' + QuotedStr(NFSNF));
    qryConsultaIb.Open;

    Result := not qryConsultaIb.IsEmpty;

    qryConsultaIb.Free;
  end;

  function IntegraDelphi: Boolean;
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * ' +
                 '   FROM CRMSERIECALCFILIAL ' +
                 '  WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND CODFILIAL = ' + lcbFilial.KeyValue);
    qAux.Open;

    Result := not qAux.IsEmpty;
  end;
begin
  if dbgNotas.SelectedRows.Count = 0 then
  begin
    Application.MessageBox('Favor selecionar a(s) Nota(s) para integração!', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if Application.MessageBox('Confirma integração das Nota(s) Fiscal(is) selecionada(s)?', 'CRMi', MB_ICONWARNING + MB_YESNO) = idNo then
    Abort;

  qNotas.DisableControls;

  try
    for i := 0 to Pred(dbgNotas.SelectedRows.Count) do
    begin
      qNotas.GotoBookmark(Pointer(dbgNotas.SelectedRows.Items[i]));

      if IntegraDelphi then
      begin
        NumeroProcesso := PegaNumeroProcesso(qNotasIDMOV.Value);

        if Trim(NumeroProcesso) <> '' then
        begin
          NumeroPedidoDelphi := PegaNumeroPedidoDelphi(NumeroProcesso);

          if Trim(NumeroPedidoDelphi) <> '' then
            CancelaNotaDelphi(NumeroPedidoDelphi, IntToStr(qNotasNUMEROMOV.AsInteger));
        end;

        AtualizaQuantidadeCRM(qNotasIDMOV.Value);

        InsereNotaCancelada(qNotasIDMOV.Value);
      end;
    end;
  except on e: exception do
    Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
  end;

  qNotas.EnableControls;

  Application.MessageBox('Processo finalizado!', 'CRMi', MB_ICONINFORMATION);

  btPesquisarClick(Nil);
end;

function TfVisaoIntegracaoCancelamentoNF.PegaNumeroProcesso(
  IdMov: Integer): String;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT NUMPROCESSO ' +
               '   FROM CRMMOVIMENTO ' +
               '  WHERE IDMOV = (SELECT IDMOVORIGEM FROM CRMRELAC WHERE IDMOVDESTINO = ' + IntToStr(IdMov) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ')');
  qAux.Open;

  Result := qAux.FieldByName('NUMPROCESSO').AsString;
end;

function TfVisaoIntegracaoCancelamentoNF.PegaNumeroPedidoDelphi(
  NumeroFormulario: String): String;
begin
  qAuxIB.Close;
  qAuxIB.SQL.Clear;
  qAuxIB.SQL.Add(' SELECT PEDNUM ' +
                 '   FROM PEDIDO ' +
                 '  WHERE PEDNUMFORM = ' + NumeroFormulario);
  qAuxIB.Open;

  Result := qAuxIB.FieldByName('PEDNUM').AsString;
end;

procedure TfVisaoIntegracaoCancelamentoNF.CancelaNotaDelphi(NumeroPedido,
  NumeroNota: String);
begin
  qAuxIB.Close;
  qAuxIB.SQL.Clear;
  qAuxIB.SQL.Add(' UPDATE NOTAFISCAL SET NFSIT = 2, NFCENTSTATUS = 2 WHERE NFPED = ' + NumeroPedido + ' AND NFNUM = ' + NumeroNota);
  qAuxIB.ExecSQL;

  qAuxIB.Close;
  qAuxIB.SQL.Clear;
  qAuxIB.SQL.Add(' COMMIT ');
  qAuxIB.ExecSQL;

  qAuxIB.Close;
  qAuxIB.SQL.Clear;
  qAuxIB.SQL.Add(' UPDATE ITEMPEDIDO SET IPEDQUANTDESP =  IPEDQUANTDESP - ' + Decimal(qNotasQUANTIDADE.Value) +  ' WHERE IPEDPED = ' + NumeroPedido);
  qAuxIB.ExecSQL;

  qAuxIB.Close;
  qAuxIB.SQL.Clear;
  qAuxIB.SQL.Add(' COMMIT ');
  qAuxIB.ExecSQL;

  qAuxIB.Close;
  qAuxIB.SQL.Clear;
  qAuxIB.SQL.Add(' UPDATE PEDIDO SET PEDCENTSTATUS =  2 WHERE PEDNUM = ' + NumeroPedido);
  qAuxIB.ExecSQL;

  qAuxIB.Close;
  qAuxIB.SQL.Clear;
  qAuxIB.SQL.Add(' COMMIT ');
  qAuxIB.ExecSQL;
end;

procedure TfVisaoIntegracaoCancelamentoNF.AtualizaQuantidadeCRM(
  IdMov: Integer);
var IdMovCRM, IdMovCRM2, Aux : Integer;
    StatusAux : String;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT IDMOVORIGEM FROM CRMRELAC WHERE IDMOVDESTINO = ' + IntToStr(IdMov) + ' AND CODCOLDESTINO = ' + IntToStr(fMain.Empresa));
  qAux.Open;

  IdMovCRM := qAux.FieldByName('IDMOVORIGEM').AsInteger;
  IdMovCRM2 := IdMovCRM;

  if IdMovCRM <> 0 then
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT IDMOVORIGEM FROM CRMMOVIMENTO WHERE IDMOV = ' + IntToStr(IdMovCRM) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' ORDER BY IDMOV DESC ');
    qAux.Open;

    { IDMOV Original }
    IdMovCRM := qAux.FieldByName('IDMOVORIGEM').AsInteger;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMMOVIMENTO WHERE IDMOVORIGEM = ' + IntToStr(IdMovCRM) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND STATUS IN (''P'', ''O'') ORDER BY IDMOV DESC ');
    qAux.Open;

    if qAux.IsEmpty then
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT * FROM CRMMOVIMENTO WHERE IDMOVORIGEM = ' + IntToStr(IdMovCRM) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' ORDER BY IDMOV DESC ');
      qAux.Open;
    end;

    if not qAux.IsEmpty then
    begin
      Aux := qAux.FieldByName('IDMOV').AsInteger;

      if (qAux.FieldByName('STATUS').AsString = 'P') or (qAux.FieldByName('STATUS').AsString = 'O') then
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' UPDATE CRMITMMOVIMENTO SET QUANTIDADE = QUANTIDADE + ' + Decimal(qNotasQUANTIDADE.Value) + ' WHERE IDMOV = ' + IntToStr(Aux) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAux.ExecSQL;
      end
      else
      begin
//        qAux.Close;
//        qAux.SQL.Clear;
//        qAux.SQL.Add(' UPDATE CRMPESAGEM SET STATUS = 2 WHERE IDPESAGEM = ( SELECT IDPESAGEM FROM CRMITMMOVIMENTO WHERE IDMOV = ' + IntToStr(IdMovCRM2) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ') AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
//        qAux.ExecSQL;

        if qAux.FieldByName('IDTIPONF').AsString = '3' then
          StatusAux := 'O'
        else
          StatusAux := 'P';

        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' UPDATE CRMITMMOVIMENTO SET QUANTIDADE = ' + Decimal(qNotasQUANTIDADE.Value) + ', IDPESAGEM = NULL, INTEGRADO = NULL WHERE IDMOV = ' + IntToStr(IdMovCRM2) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAux.ExecSQL;
        
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' UPDATE CRMMOVIMENTO SET IDMOVGERADO = NULL, BLOQUEIO = ''N'', STATUS = ' + QuotedStr(StatusAux) + ', ' +
                     '        OBSERVACAO = ''SALDO RETORNADO PARA CANCELAMENTO DA NF ' + IntToStr(IdMov) + ' em ' + FormatDateTime('DD/MM/YYYY', Now) + '''' +
                     '  WHERE IDMOV = ' + IntToStr(IdMovCRM2) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAux.ExecSQL;
      end;
    end;
  end;
end;

procedure TfVisaoIntegracaoCancelamentoNF.InsereNotaCancelada(
  IdMov: Integer);
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add('INSERT INTO CRMNOTACANCELADA(CODCOLIGADA, NUMERONOTA) VALUES (' + IntToStr(fMain.Empresa) + ', ' + IntToStr(IdMov) + ')');
  qAux.ExecSQL;
end;

procedure TfVisaoIntegracaoCancelamentoNF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu(fVisaoIntegracaoCancelamentoNF);

  fVisaoIntegracaoCancelamentoNF := Nil;
  Action := caFree;
end;

procedure TfVisaoIntegracaoCancelamentoNF.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    Close;
end;

end.
